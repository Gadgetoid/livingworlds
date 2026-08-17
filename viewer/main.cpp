// SDL3 + Dear ImGui front end for the port. Everything on screen comes out of
// lw::Scene, so this is a window onto the same code the renderers use rather
// than a second implementation of it.
#include <SDL3/SDL.h>

#include "imgui.h"
#include "imgui_impl_sdl3.h"
#include "imgui_impl_sdlrenderer3.h"

#include <algorithm>
#include <cfloat>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <ctime>
#include <string>
#include <vector>

#ifdef __EMSCRIPTEN__
#include <emscripten.h>
#endif

#include "crt.hpp"
#include "scalers.hpp"
#include "timeline.hpp"
#include "lw/artfile.hpp"
#include "lw/error.hpp"
#include "lw/scene.hpp"
#include "lw/sha256.hpp"
#include "lw/stream.hpp"

namespace {

// Only the debug panel picks a month by name; the timeline's arrows and
// lw::MonthName cover the rest.
#ifdef LW_DEBUG
const char* kMonths[12] = {"January", "February", "March", "April", "May",
                           "June", "July", "August", "September", "October",
                           "November", "December"};
#endif
const float kPanelWidth = 340.0f;

struct App {
    lw::cFile file;
    lw::cArtFile art;
    lw::Scene scene;
    int month = 1;
    bool loaded = false;

    double when = 12 * 3600.0;      // scene seconds since 00:00 on day 1
    double rate = 1.0;              // scene seconds per real second
    bool running = true;
    bool followClock = false;
    bool overlays = true;
    bool smoothPalette = true;
    bool blendCycling = true;
    bool stepAtKey = true;
    int super = 1;                  // subpixel motion: compose at N x, downsample
    bool feather = false;           // phase-stable downsample, see Scene::SetFeather
    double wallSecond = -1.0;       // the whole second std::time last reported

    lw::CrtSettings crt;
    int scaler = 5;                 // index into lw::kScalers; Super2xSaI
    // There is no blend-motion setting. Scene::RenderAveragedMs exists and the
    // renderers use it, but averaging the sub-frames an output frame spans buys
    // the viewer nothing: it is a no-op at 1x, where the 62ms span holds one
    // engine frame, and above that it averages the palette cycling across
    // unrelated band offsets and smears January's smoke and February's snow.
    // Subpixel fixes the position outright where this only averaged over it.

    bool texNearest = true;         // how SDL fits the texture to the window
    bool showFps = true;

    std::vector<std::uint8_t> rgb;
    std::vector<std::uint32_t> native;   // the scene widened to 0xAARRGGBB
    std::vector<std::uint32_t> shown;    // after the scaler and the filter
    SDL_Texture* texture = nullptr;
    int texW = 0, texH = 0;
    double filterMs = 0.0;

    lwui::Timeline timeline;

    // ADDITION. The engine hard-cuts between months: cFerrari::vf4 (seg10:0274)
    // deletes the live cMonth and constructs the next one from a jump table,
    // then cMonth::Start seeks it. Nothing fades -- the only fader in the image,
    // cFader::Blend, is the palette keyframe blend and its three callers are all
    // inside seg15's BuildPaletteForTime.
    //
    // Held after the scaler and the filter, not before, so both ends of
    // the fade are a properly upscaled frame; blending first would hand the
    // pixel-art scaler, which compares pixels for equality, half a second of
    // images that match nothing.
    std::vector<std::uint32_t> fadeFrom;
    double fadeLeft = 0.0;
    static constexpr double kFadeSecs = 0.8;

    // What the pixels on screen are a function of. The scene clock is
    // quantised to the engine's 62ms frame, so at 1x the whole
    // scene-scaler-filter pipeline runs sixteen times a second however fast the
    // display refreshes. Without this the viewer burns a core redrawing frames
    // identical to the one before.
    struct Key {
        std::uint64_t frame = ~0ull;
        std::uint32_t seek = 0;
        int month = 0, scaler = -1;
        bool overlays = false, smooth = false, cycling = false, stepAtKey = false;
        bool crt = false, feather = false;
        int super = 1;
        bool operator==(const Key&) const = default;
    } shownKey;

    std::string artSha;
    bool artMismatch = false;

    // Both entry points come through here: argv on a desktop build, and the
    // file the page hands over on a web one. The digest is checked but not
    // enforced -- a different .ART still renders, it just may not match what the
    // port was read against.
    bool OpenArt(const char* path) {
        artSha = lw::Sha256File(path);
        artMismatch = artSha != lw::kArtSha256;
        file.Close();
        file.Init();
        file.SetName(path);
        art.Init();
        try {
            file.Open();
            art.Open(&file);
        } catch (const lw::Error& e) {
            std::fprintf(stderr, "%s\n", e.what());
            return false;
        }
        const std::time_t tt = std::time(nullptr);
        if (const std::tm* lt = std::localtime(&tt)) {
            when = (lt->tm_mday - 1) * 86400.0 + lt->tm_hour * 3600.0 +
                   lt->tm_min * 60.0 + lt->tm_sec;
            month = lt->tm_mon + 1;
        }
        return Load(month);
    }

    bool Load(int m) {
        lw::Scene fresh;
        if (!fresh.Load(art, m)) return false;
        scene = std::move(fresh);
        month = m;
        rgb.assign(static_cast<std::size_t>(scene.Width()) * scene.Height() * 3, 0);
        loaded = true;
        scene.SetBlendCycling(blendCycling);
        scene.SetStepAtKey(stepAtKey);
        scene.SetSupersample(super);
        scene.SetFeather(feather);
        if (scene.Span() && when > scene.Span()) when = scene.Span();
        Seek();
        timeline.Load(scene, art, m);
        return true;
    }

    // Every month change, wherever it comes from. The outgoing frame is already
    // scaled and filtered in `shown`, so the crossfade is the two of those.
    bool GoToMonth(int m) {
        while (m < 1) m += 12;
        while (m > 12) m -= 12;
        if (m == month) return true;
        std::vector<std::uint32_t> outgoing = shown;
        if (!Load(m)) return false;
        fadeFrom = std::move(outgoing);
        fadeLeft = kFadeSecs;
        return true;
    }

    // Every jump in the clock is cMonth::SeekTo. cFerrari calls it on a month
    // change (seg10:08D5) and on a time change from the dialog (seg10:0986).
    // cMonth::Start calls it when the scene opens. Without it the cycling
    // bands keep an offset accumulated from the 1st of the month, which is a
    // state the engine is never in: everything that lives by a band offset --
    // October's ghosts, July's fireworks, the twinkles -- then comes up at a
    // moment that depends on where the scrub came from.
    void Seek() { scene.SeekTo(static_cast<std::uint32_t>(when < 0 ? 0 : when)); }
};

void EnsureTexture(SDL_Renderer* r, App& app, int w, int h) {
    if (app.texture && app.texW == w && app.texH == h) return;
    if (app.texture) SDL_DestroyTexture(app.texture);
    app.texture = SDL_CreateTexture(r, SDL_PIXELFORMAT_ABGR8888,
                                    SDL_TEXTUREACCESS_STREAMING, w, h);
    SDL_SetTextureScaleMode(app.texture, app.texNearest ? SDL_SCALEMODE_NEAREST
                                                        : SDL_SCALEMODE_LINEAR);
    app.texW = w;
    app.texH = h;
}

// The scene clock is seconds since 00:00 on day 1. Sections 3, 6 and 7 are all
// authored on it, so the day and the time of day are a division.
void SplitWhen(double when, int& day, int& hh, int& mm, int& ss) {
    const long t = static_cast<long>(when);
    day = static_cast<int>(t / 86400) + 1;
    const long tod = t % 86400;
    hh = static_cast<int>(tod / 3600);
    mm = static_cast<int>(tod / 60 % 60);
    ss = static_cast<int>(tod % 60);
}

void Tip(const char* text) {
    if (ImGui::IsItemHovered()) ImGui::SetTooltip("%s", text);
}

void Section(const char* title) {
    ImGui::Dummy(ImVec2(0.0f, 8.0f));
    ImGui::SeparatorText(title);
    ImGui::Spacing();
}

// ImGui puts a widget's label to its right, which at this width both crops the
// widget and leaves the labels ragged. This puts the label above, hard left,
// and the widget gets the whole row.
void Labelled(const char* title) {
    ImGui::TextUnformatted(title);
    // Pull the control up under its label. The row gap is the gap between
    // unrelated settings, and at that distance a label reads as belonging to
    // whatever sits above it.
    const float gap = ImGui::GetStyle().ItemSpacing.y - 2.0f;
    if (gap > 0.0f) ImGui::SetCursorPosY(ImGui::GetCursorPosY() - gap);
    ImGui::SetNextItemWidth(-FLT_MIN);
}

void DrawPanel(App& app) {
    ImGui::Begin("Living Worlds", nullptr,
                 ImGuiWindowFlags_NoMove | ImGuiWindowFlags_NoResize |
                     ImGuiWindowFlags_NoCollapse | ImGuiWindowFlags_NoTitleBar);
    ImGui::TextUnformatted("LIVING WORLDS");
    ImGui::Spacing();
    ImGui::PushStyleColor(ImGuiCol_Text, ImGui::GetStyle().Colors[ImGuiCol_TextDisabled]);
    ImGui::TextWrapped(
        "A modern C++ reimplementation of Seize The Day's enigmatic Living "
        "Worlds. Original art by Mark Ferrari.");
    ImGui::PopStyleColor();
    ImGui::PushItemWidth(-90.0f);

    int day, hh, mm, ss;
    SplitWhen(app.when, day, hh, mm, ss);

    Section("Playback");
    ImGui::Checkbox("Run", &app.running);
    Tip("Space toggles this.");
    ImGui::SameLine();
    ImGui::Checkbox("System clock", &app.followClock);
    Tip("Follow the wall clock, the way the screensaver ran.");
    float rate = static_cast<float>(app.rate);
    Labelled("Time scale");
    if (ImGui::SliderFloat("##rate", &rate, 1.0f, 3600.0f, "%.0fx",
                           ImGuiSliderFlags_Logarithmic))
        app.rate = rate;
    ImGui::Spacing();
    if (ImGui::Button("Midnight")) { app.when = (day - 1) * 86400.0; app.Seek(); }
    ImGui::SameLine();
    if (ImGui::Button("Noon")) {
        app.when = (day - 1) * 86400.0 + 12 * 3600.0;
        app.Seek();
    }
    ImGui::SameLine();
    if (ImGui::Button("Dusk")) {
        app.when = (day - 1) * 86400.0 + 19 * 3600.0;
        app.Seek();
    }

    Section("Display");
    Labelled("Upscaling Filter");
    if (ImGui::BeginCombo("##upscale", lw::kScalers[app.scaler].name)) {
        for (int i = 0; i < lw::kScalerCount; ++i)
            if (ImGui::Selectable(lw::kScalers[i].name, i == app.scaler))
                app.scaler = i;
        ImGui::EndCombo();
    }
    Tip("Pixel-art upscaler, applied to the finished frame.");
    ImGui::Spacing();
    ImGui::Checkbox("CRT", &app.crt.on);
    Tip("Scanlines and a soft glow.");
    ImGui::SameLine();
    ImGui::Checkbox("FPS", &app.showFps);
    Tip("Frame rate, over the top right of the scene.");
    ImGui::SameLine();
    ImGui::TextDisabled("%.1f ms", app.filterMs);

    // Everything here makes the scene smoother than the original was. None of it
    // is in the binary, and each carries a tooltip covering what it buys.
    Section("Smoothing");
    static const char* kSuper[] = {"Off", "2x", "3x", "4x", "6x", "8x"};
    static const int kSuperN[] = {1, 2, 3, 4, 6, 8};
    int si = 0;
    for (int i = 0; i < 6; ++i) if (kSuperN[i] == app.super) si = i;
    Labelled("Motion Supersampling");
    if (ImGui::Combo("##subpixel", &si, kSuper, 6)) {
        app.super = kSuperN[si];
        app.scene.SetSupersample(app.super);
    }
    Tip("Move the moon and the clouds by fractions of a pixel.\n"
        "Cost rises with the square of the setting.");
    ImGui::Spacing();
    if (ImGui::Checkbox("Feather", &app.feather)) app.scene.SetFeather(app.feather);
    Tip("Stop moving sprites pulsing between sharp and soft.\n"
        "Softens the still artwork too. Needs Motion Supersampling.");
    if (ImGui::Checkbox("Blend keys", &app.smoothPalette))
        app.scene.SetSmoothPalette(app.smoothPalette);
    Tip("Fade between the palette keyframes that carry day into night.");
    ImGui::SameLine();
    if (ImGui::Checkbox("Blend cycling", &app.blendCycling))
        app.scene.SetBlendCycling(app.blendCycling);
    Tip("Smooth each step of an animating colour band.");

    Section("Palette");
    {
        const auto& pal = app.scene.Palette();
        ImDrawList* dl = ImGui::GetWindowDrawList();
        const ImVec2 at = ImGui::GetCursorScreenPos();
        // Room for the scrollbar whether or not one is up, and whole pixels. The
        // block is square and sized from the width, so measuring the width that
        // is actually free oscillates: scrollbar appears -> content narrows ->
        // block shortens -> content fits -> scrollbar goes -> block grows.
        const ImGuiStyle& style = ImGui::GetStyle();
        const float room = ImGui::GetWindowWidth() - style.WindowPadding.x * 2.0f -
                           style.ScrollbarSize - 4.0f;
        const float cell = std::floor(room / 16.0f);
        for (int i = 0; i < 256; ++i) {
            const auto& c = pal[i];
            const ImVec2 a(at.x + (i % 16) * cell, at.y + (i / 16) * cell);
            dl->AddRectFilled(a, ImVec2(a.x + cell - 1, a.y + cell - 1),
                              IM_COL32(c.r, c.g, c.b, 255));
        }
        // Cycling bands boxed, so it is obvious which slots are animating. A band
        // with low above high is one that rotates the other way, and 183 of the
        // 1051 in the file are like that, so the ends have to be sorted before
        // they are walked.
        for (const auto* b : app.scene.Bands()) {
            const int lo = std::min(b->low, b->high);
            const int hi = std::max(b->low, b->high);
            for (int i = lo; i <= hi && i < 256; ++i) {
                const ImVec2 a(at.x + (i % 16) * cell, at.y + (i / 16) * cell);
                dl->AddRect(a, ImVec2(a.x + cell - 1, a.y + cell - 1),
                            IM_COL32(255, 255, 255, 160));
            }
        }
        ImGui::Dummy(ImVec2(cell * 16.0f, cell * 16.0f + 4.0f));
    }

    // A look at the port, not at the scene, so it needs -DCMAKE_BUILD_TYPE=Debug.
#ifdef LW_DEBUG
    if (ImGui::CollapsingHeader("Debug")) {
        Section("Engine");
        ImGui::Checkbox("Overlays", &app.overlays);
        Tip("Off leaves the painting and its palette with nothing moving on top.");
        // The one place this port knowingly disagrees with the binary. Off is
        // what the engine does; see BracketColorKeys in event.hpp.
        if (ImGui::Checkbox("Key step fix", &app.stepAtKey))
            app.scene.SetStepAtKey(app.stepAtKey);
        Tip("Stop September's rain flashing white as the storm opens.\n"
            "Off is exactly what the original did.");

        Section("Exact time");
        int m = app.month - 1;
        if (ImGui::Combo("Scene", &m, kMonths, 12)) app.GoToMonth(m + 1);
        bool moved = false;
        // Off the palette timeline, not a civil calendar. February runs to the
        // 29th here.
        const int days = static_cast<int>(app.scene.Span() / 86400) + 1;
        moved |= ImGui::SliderInt("Day", &day, 1, days);
        moved |= ImGui::SliderInt("Hour", &hh, 0, 23);
        moved |= ImGui::SliderInt("Minute", &mm, 0, 59);
        moved |= ImGui::SliderInt("Second", &ss, 0, 59);
        if (moved) {
            app.when = (day - 1) * 86400.0 + hh * 3600.0 + mm * 60.0 + ss;
            app.Seek();
        }

        Section("State");
        ImGui::Text("t %.0f / %u", app.when, app.scene.Span());
        ImGui::Text("set %d, %zu bands", app.scene.ActiveSet(),
                    app.scene.Bands().size());
        ImGui::Text("seek at %u", app.scene.SeekTime());
        // What Compose drew, not a second guess at the rules. Filtering the
        // overlay list here instead listed all 65 of October's ghosts whenever any
        // of them had fired, where two were on screen: they live by their cycling
        // band, not by the expiry.
        const auto& drawn = app.scene.Drawn();
        ImGui::Text("%zu drawn of %zu placed", drawn.size(),
                    app.scene.Overlays().size());
        ImGui::BeginChild("events", ImVec2(0, 180), ImGuiChildFlags_Borders);
        for (std::size_t i : drawn) {
            const auto& o = app.scene.Overlays()[i];
            ImGui::Text("k%-2u obj %5u %03X%s", o.kind, o.obj, o.slot,
                        o.isList ? " L" : "");
        }
        ImGui::EndChild();
    }
#endif

    ImGui::PopItemWidth();
    ImGui::End();
}

// Over the top right of the scene, in the renderer's debug font, so it does
// not need the ImGui frame to have worked out where the scene landed.
void DrawFps(SDL_Renderer* renderer, const SDL_FRect& scene, float density,
             double dt) {
    char text[32];
    std::snprintf(text, sizeof(text), "%.0f fps", dt > 0 ? 1.0 / dt : 0.0);
    const float scale = density * 2.0f;
    const float w = SDL_DEBUG_TEXT_FONT_CHARACTER_SIZE * std::strlen(text);
    const float x = (scene.x + scene.w) / scale - w - 5.0f;
    const float y = scene.y / scale + 5.0f;
    SDL_SetRenderScale(renderer, scale, scale);
    SDL_SetRenderDrawColor(renderer, 0, 0, 0, 255);
    SDL_RenderDebugText(renderer, x + 1.0f, y + 1.0f, text);
    SDL_SetRenderDrawColor(renderer, 255, 255, 255, 255);
    SDL_RenderDebugText(renderer, x, y, text);
}

}  // namespace

namespace {

// Everything a frame needs. Emscripten drives the loop through a bare callback,
// so this is reached through a pointer instead of being captured.
struct Host {
    App app;
    SDL_Window* window = nullptr;
    SDL_Renderer* renderer = nullptr;
    float mainScale = 1.0f;
    std::uint64_t last = 0;
    bool quit = false;
};

Host* g_host = nullptr;

}  // namespace

#ifdef __EMSCRIPTEN__
// The page writes the chosen file into MEMFS and calls this. 0 on success, 1 if
// the file will not open, 2 if it opens but is not the .ART this port was read
// against, which is a warning and not a refusal.
extern "C" EMSCRIPTEN_KEEPALIVE int lw_open_art(const char* path) {
    if (!g_host) return 1;
    if (!g_host->app.OpenArt(path)) return 1;
    return g_host->app.artMismatch ? 2 : 0;
}
#endif

namespace {

// One frame. A browser build cannot sit in a loop of its own, so the loop body
// is a function either side can call.
void Frame(void* arg) {
    Host& host = *static_cast<Host*>(arg);
    App& app = host.app;
    SDL_Window* window = host.window;
    SDL_Renderer* renderer = host.renderer;
    const float mainScale = host.mainScale;
    (void)window;
        SDL_Event ev;
        while (SDL_PollEvent(&ev)) {
            ImGui_ImplSDL3_ProcessEvent(&ev);
            if (ev.type == SDL_EVENT_QUIT) host.quit = true;
            if (ev.type == SDL_EVENT_KEY_DOWN &&
                ev.key.scancode == SDL_SCANCODE_ESCAPE)
                host.quit = true;
        }

        const std::uint64_t now = SDL_GetTicksNS();
        const double dt = (now - host.last) / 1e9;
        host.last = now;

        // A web build comes up before it has an .ART, so everything below, which
        // reads the scene, waits for the page to hand one over.
        if (!app.loaded) {
            ImGui_ImplSDLRenderer3_NewFrame();
            ImGui_ImplSDL3_NewFrame();
            ImGui::NewFrame();
            ImGui::SetNextWindowPos(ImVec2(20, 20));
            ImGui::Begin("Living Worlds", nullptr,
                         ImGuiWindowFlags_AlwaysAutoResize |
                             ImGuiWindowFlags_NoMove | ImGuiWindowFlags_NoTitleBar);
            ImGui::TextUnformatted("LIVING WORLDS");
            ImGui::Spacing();
            ImGui::TextUnformatted("Choose or drop LVNGWRLD.ART to begin.");
            ImGui::End();
            ImGui::Render();
            SDL_SetRenderScale(host.renderer, 1.0f, 1.0f);
            SDL_SetRenderDrawColor(host.renderer, 18, 18, 22, 255);
            SDL_RenderClear(host.renderer);
            const ImGuiIO& waiting = ImGui::GetIO();
            SDL_SetRenderScale(host.renderer, waiting.DisplayFramebufferScale.x,
                               waiting.DisplayFramebufferScale.y);
            ImGui_ImplSDLRenderer3_RenderDrawData(ImGui::GetDrawData(), host.renderer);
            SDL_RenderPresent(host.renderer);
            return;
        }

        if (app.followClock) {
            // How the original ran: the scene clock is the wall clock.
            //
            // std::time is whole seconds, and taking `when` straight from it
            // pins the scene to a one-second grid. The engine's frame counter is
            // not on that grid -- the cycling bands advance once per accepted
            // 62ms frame, sixteen times a second -- so the palette has to keep
            // moving between ticks. Re-sync on the second and run free inside it.
            const std::time_t tt = std::time(nullptr);
            const std::tm* lt = std::localtime(&tt);
            const double wall = (lt->tm_mday - 1) * 86400.0 + lt->tm_hour * 3600.0 +
                                lt->tm_min * 60.0 + lt->tm_sec;
            const double was = app.when;
            if (wall != app.wallSecond) {
                app.wallSecond = wall;
                app.when = wall;
            } else {
                app.when += dt;
            }
            if (app.when < was) app.Seek();
        } else if (app.running) {
            app.when += dt * app.rate;
            // Off the end of a month is the start of the next one. The year is
            // twelve scenes and the almanac numbers them as one run, so running
            // past the 31st advancing the scene is the reading; the crossfade
            // is what makes it watchable.
            if (app.scene.Span() && app.when > app.scene.Span()) {
                app.when -= app.scene.Span();
                app.GoToMonth(app.month + 1);
            }
        }
        if (app.fadeLeft > 0.0) app.fadeLeft = std::max(0.0, app.fadeLeft - dt);
        app.scene.SetOverlays(app.overlays);
        const std::uint64_t nowMs = static_cast<std::uint64_t>(app.when * 1000.0);
        const App::Key key{nowMs / lw::Scene::kFrameMs, app.scene.SeekTime(),
                           app.month,     app.scaler,   app.overlays,
                           app.smoothPalette, app.blendCycling, app.stepAtKey,
                           app.crt.on,        app.feather,      app.super};
        const bool redraw =
            !(key == app.shownKey) || !app.texture || app.fadeLeft > 0.0;
        app.shownKey = key;
        if (redraw) {
        app.scene.Render(nowMs, app.rgb.data());

        // Scene, then upscaler, then filter. That order matters: the pixel-art
        // scalers compare pixels for exact equality, so any softening applied
        // first would defeat them entirely.
        const int sw = app.scene.Width(), sh = app.scene.Height();
        const std::uint64_t t0 = SDL_GetTicksNS();
        app.native.resize(static_cast<std::size_t>(sw) * sh);
        // ABGR8888, which as a uint32 on a little-endian machine is
        // (A << 24) | (B << 16) | (G << 8) | R. Packing it the other way round
        // swaps red and blue, which turns February's lavender snow pink.
        for (std::size_t i = 0; i < app.native.size(); ++i)
            app.native[i] = 0xFF000000u |
                            (static_cast<std::uint32_t>(app.rgb[i * 3 + 2]) << 16) |
                            (static_cast<std::uint32_t>(app.rgb[i * 3 + 1]) << 8) |
                            static_cast<std::uint32_t>(app.rgb[i * 3]);

        const lw::Scaler& scaler = lw::kScalers[app.scaler];
        const int w = sw * scaler.factor, h = sh * scaler.factor;
        app.shown.assign(static_cast<std::size_t>(w) * h, 0xFF000000u);
        scaler.fn(app.native.data(), sw, sh, app.shown.data(), w);
        if (app.crt.on) lw::CrtApply(app.shown.data(), w, h, scaler.factor, app.crt);
        if (app.fadeLeft > 0.0 && app.fadeFrom.size() == app.shown.size()) {
            const int mix =
                static_cast<int>(255.0 * (app.fadeLeft / App::kFadeSecs));
            for (std::size_t i = 0; i < app.shown.size(); ++i) {
                const std::uint32_t a = app.shown[i], b = app.fadeFrom[i];
                std::uint32_t out = 0xFF000000u;
                for (int s = 0; s <= 16; s += 8) {
                    const int ca = (a >> s) & 0xFF, cb = (b >> s) & 0xFF;
                    out |= static_cast<std::uint32_t>(ca + (cb - ca) * mix / 255) << s;
                }
                app.shown[i] = out;
            }
        }
        app.filterMs = (SDL_GetTicksNS() - t0) / 1e6;

        EnsureTexture(renderer, app, w, h);
        SDL_UpdateTexture(app.texture, nullptr, app.shown.data(), w * 4);
        }  // redraw

        ImGui_ImplSDLRenderer3_NewFrame();
        ImGui_ImplSDL3_NewFrame();
        ImGui::NewFrame();
        ImGui::SetNextWindowPos(ImVec2(0, 0));
        int winW = 0, winH = 0;
        SDL_GetWindowSize(window, &winW, &winH);
        ImGui::SetNextWindowSize(
            ImVec2(kPanelWidth * mainScale, static_cast<float>(winH)));
        DrawPanel(app);

        // Asked for inside the frame so a widget holding the keyboard wins: the
        // arrows are how ImGui moves a slider, and space is how it clicks one.
        if (!ImGui::GetIO().WantTextInput && !ImGui::IsAnyItemActive()) {
            if (ImGui::IsKeyPressed(ImGuiKey_Space, false))
                app.running = !app.running;
            // Repeat on, so holding an arrow scrubs.
            double step = 0.0;
            if (ImGui::IsKeyPressed(ImGuiKey_LeftArrow, true)) step = -60.0;
            if (ImGui::IsKeyPressed(ImGuiKey_RightArrow, true)) step = 60.0;
            if (step != 0.0) {
                app.when = std::clamp(app.when + step, 0.0,
                                      static_cast<double>(app.scene.Span()));
                app.followClock = false;
                app.Seek();
            }
        }

        const float panelW = kPanelWidth * mainScale;
        const float stripH = lwui::Timeline::Height();
        ImGui::SetNextWindowPos(ImVec2(panelW, winH - stripH));
        ImGui::SetNextWindowSize(ImVec2(winW - panelW, stripH));
        const lwui::Timeline::Action act = app.timeline.Draw(app.when, app.month);
        if (act.scrubbed) {
            app.followClock = false;
            app.Seek();
        }
        if (act.monthStep) app.GoToMonth(app.month + act.monthStep);
        ImGui::Render();

        // The two draws need different scales. The scene is placed in pixels
        // with the scale at 1; ImGui's vertices are in logical points, and
        // imgui_impl_sdlrenderer3 only applies DisplayFramebufferScale itself
        // when the renderer scale is already 1, in which case it uses it for
        // the clip rects and not for the geometry. Left at 1 the whole panel
        // draws at half size on a Retina display, so the density goes on the
        // renderer just before RenderDrawData.
        int pxW = 0, pxH = 0;
        SDL_GetRenderOutputSize(renderer, &pxW, &pxH);
        SDL_SetRenderScale(renderer, 1.0f, 1.0f);
        SDL_SetRenderDrawColor(renderer, 18, 18, 22, 255);
        SDL_RenderClear(renderer);

        const ImGuiIO& io = ImGui::GetIO();
        const float density = io.DisplayFramebufferScale.x;
        const float panelPx = kPanelWidth * mainScale * density;
        const float availW = pxW - panelPx, availH = pxH - stripH * density;
        // The texture's size, which outlives the redraw block above.
        const float tw = static_cast<float>(app.texW);
        const float th = static_cast<float>(app.texH);
        // A whole-number fit wherever the window can hold one, so the scaler's
        // and the CRT's output lands on the display's pixels. There is no
        // filtering setting because no filter rescues a fractional fit: nearest
        // doubles some rows and not others, linear softens the lot. On this
        // display the natural fit is a couple of per cent over 2, so flooring it
        // costs a few pixels of size and buys an exact picture.
        float fit = std::min(availW / tw, availH / th);
        const bool exact = fit >= 1.0f;
        if (exact) fit = std::floor(fit);
        if (exact != app.texNearest) {
            app.texNearest = exact;
            SDL_SetTextureScaleMode(app.texture, exact ? SDL_SCALEMODE_NEAREST
                                                       : SDL_SCALEMODE_LINEAR);
        }
        SDL_FRect dst;
        dst.w = tw * fit;
        dst.h = th * fit;
        dst.x = panelPx + (availW - dst.w) * 0.5f;
        dst.y = (availH - dst.h) * 0.5f;
        SDL_RenderTexture(renderer, app.texture, nullptr, &dst);
        if (app.showFps) DrawFps(renderer, dst, density, dt);

        SDL_SetRenderScale(renderer, density, io.DisplayFramebufferScale.y);
        ImGui_ImplSDLRenderer3_RenderDrawData(ImGui::GetDrawData(), renderer);
        SDL_RenderPresent(renderer);
}

}  // namespace

int main(int argc, char** argv) {
    static Host host;
    g_host = &host;
    App& app = host.app;

#ifndef __EMSCRIPTEN__
    if (argc < 2) {
        std::fprintf(stderr, "usage: lwviewer <LVNGWRLD.ART> [month]\n");
        return 2;
    }
    if (!app.OpenArt(argv[1])) return 1;
    if (argc > 2 && !app.Load(std::atoi(argv[2]))) {
        std::fprintf(stderr, "month failed to load\n");
        return 1;
    }
    if (app.artMismatch)
        std::fprintf(stderr,
                     "warning: sha256 %s\n         expected %s\n",
                     app.artSha.c_str(), lw::kArtSha256);
#else
    // The page supplies the file through lw_open_art, so the window comes up
    // first and the scene arrives later.
    (void)argc;
    (void)argv;
#endif

    if (!SDL_Init(SDL_INIT_VIDEO)) {
        std::fprintf(stderr, "SDL_Init: %s\n", SDL_GetError());
        return 1;
    }
    host.mainScale = SDL_GetDisplayContentScale(SDL_GetPrimaryDisplay());
    if (host.mainScale <= 0.0f) host.mainScale = 1.0f;
    const float mainScale = host.mainScale;

    // Sized so the scene sits at exactly the scaler's factor with no fit scaling
    // either way, with the panel beside it and the timeline under it.
    // kTimelineHint tracks Timeline::Height at a 13px font, which is not
    // callable before there is a frame to ask.
    const float sceneW = static_cast<float>(app.loaded ? app.scene.Width() : 345) *
                         lw::kScalers[app.scaler].factor;
    const float sceneH = static_cast<float>(app.loaded ? app.scene.Height() : 454) *
                         lw::kScalers[app.scaler].factor;
    constexpr float kTimelineHint = 200.0f;
    host.window = SDL_CreateWindow(
        "Living Worlds",
        static_cast<int>((kPanelWidth + sceneW + 8.0f) * mainScale),
        static_cast<int>((sceneH + kTimelineHint + 8.0f) * mainScale),
        SDL_WINDOW_RESIZABLE | SDL_WINDOW_HIGH_PIXEL_DENSITY);
    host.renderer = SDL_CreateRenderer(host.window, nullptr);
    if (!host.window || !host.renderer) {
        std::fprintf(stderr, "SDL create: %s\n", SDL_GetError());
        return 1;
    }
    SDL_SetRenderVSync(host.renderer, 1);

    IMGUI_CHECKVERSION();
    ImGui::CreateContext();
    ImGui::StyleColorsDark();
    // Display content scale and pixel density are different things and each
    // wants handling once. The content scale is the user's UI scaling and
    // belongs in the style; the pixel density belongs on the renderer, below.
    // Putting the density in the style as well draws every widget at twice its
    // logical size while the mouse stays in points, and nothing lines up.
    ImGui::GetStyle().ScaleAllSizes(mainScale);
    ImGui::GetStyle().FontScaleDpi = mainScale;
    // Room to breathe. ScaleAllSizes has already applied the content scale, so
    // these are scaled too rather than set over the top of it.
    ImGuiStyle& style = ImGui::GetStyle();
    style.ItemSpacing.y = 7.0f * mainScale;
    style.ItemInnerSpacing.x = 8.0f * mainScale;
    style.FramePadding.y = 5.0f * mainScale;
    style.WindowPadding = ImVec2(12.0f * mainScale, 12.0f * mainScale);
    ImGui_ImplSDL3_InitForSDLRenderer(host.window, host.renderer);
    ImGui_ImplSDLRenderer3_Init(host.renderer);

    host.last = SDL_GetTicksNS();

#ifdef __EMSCRIPTEN__
    // 0 means "match the display refresh", which requestAnimationFrame gives.
    // The loop never returns, so the shutdown below is desktop-only.
    emscripten_set_main_loop_arg(Frame, &host, 0, 1);
    return 0;
#else
    while (!host.quit) Frame(&host);

    ImGui_ImplSDLRenderer3_Shutdown();
    ImGui_ImplSDL3_Shutdown();
    ImGui::DestroyContext();
    if (app.texture) SDL_DestroyTexture(app.texture);
    SDL_DestroyRenderer(host.renderer);
    SDL_DestroyWindow(host.window);
    SDL_Quit();
    return 0;
#endif
}
