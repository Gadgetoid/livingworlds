// SDL3 + Dear ImGui front end for the port. Everything on screen comes out of
// lw::Scene, so this is a window onto the same code the renderers use rather
// than a second implementation of it.
#include <SDL3/SDL.h>

#include "imgui.h"
#include "imgui_impl_sdl3.h"
#include "imgui_impl_sdlrenderer3.h"

#include <algorithm>
#include <cmath>
#include <cstdio>
#include <ctime>
#include <string>
#include <vector>

#include "crt.hpp"
#include "scalers.hpp"
#include "lw/artfile.hpp"
#include "lw/error.hpp"
#include "lw/scene.hpp"
#include "lw/stream.hpp"

namespace {

const char* kMonths[12] = {"January", "February", "March", "April", "May",
                           "June", "July", "August", "September", "October",
                           "November", "December"};
const int kMonthDays[12] = {31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31};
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
    // Off. It averages whole frames, so anything animated by palette cycling --
    // January's chimney smoke, February's snow -- is averaged across unrelated
    // band offsets and smears. It is also a literal no-op at 1x, where the 62ms
    // span holds one engine frame, and Subpixel supersedes it for position by
    // fixing that outright instead of averaging over it.
    bool blendMotion = false;
    bool linearFit = true;          // how SDL fits the texture to the window
    bool showPalette = true;
    bool showEvents = false;

    std::vector<std::uint8_t> rgb;
    std::vector<std::uint32_t> native;   // the scene widened to 0xAARRGGBB
    std::vector<std::uint32_t> shown;    // after the scaler and the filter
    SDL_Texture* texture = nullptr;
    int texW = 0, texH = 0;
    double filterMs = 0.0;

    // What the pixels on screen are a function of. The scene clock is
    // quantised to the engine's own 62ms frame, so at 1x the whole
    // scene-scaler-filter pipeline runs sixteen times a second however fast the
    // display refreshes. Without this the viewer burns a core redrawing frames
    // identical to the one before.
    struct Key {
        std::uint64_t frame = ~0ull;
        std::uint32_t seek = 0;
        int month = 0, scaler = -1;
        bool overlays = false, smooth = false, cycling = false, stepAtKey = false;
        bool motion = false, crt = false, feather = false;
        int super = 1;
        bool operator==(const Key&) const = default;
    } shownKey;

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
        Seek();
        return true;
    }

    // Every jump in the clock is cMonth::SeekTo. cFerrari calls it on a month
    // change (seg10:08D5) and on a time change from the dialog (seg10:0986),
    // and cMonth::Start calls it when the scene opens. Without it the cycling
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
    SDL_SetTextureScaleMode(app.texture, app.linearFit ? SDL_SCALEMODE_LINEAR
                                                       : SDL_SCALEMODE_NEAREST);
    app.texW = w;
    app.texH = h;
}

// The scene clock is seconds since 00:00 on day 1, which is what sections 3, 6
// and 7 are all authored on, so the day and the time of day are just a division.
void SplitWhen(double when, int& day, int& hh, int& mm, int& ss) {
    const long t = static_cast<long>(when);
    day = static_cast<int>(t / 86400) + 1;
    const long tod = t % 86400;
    hh = static_cast<int>(tod / 3600);
    mm = static_cast<int>(tod / 60 % 60);
    ss = static_cast<int>(tod % 60);
}

void DrawPanel(App& app, double dt) {
    // AlwaysVerticalScrollbar breaks a feedback loop, it is not a preference.
    // The palette block is square and sized from the content width, so without
    // it: scrollbar appears -> content narrows -> the block gets shorter ->
    // content fits -> scrollbar goes -> content widens -> the block grows. That
    // oscillates every frame and the panel visibly wobbles.
    ImGui::Begin("Living Worlds", nullptr,
                 ImGuiWindowFlags_NoMove | ImGuiWindowFlags_NoResize |
                     ImGuiWindowFlags_NoCollapse | ImGuiWindowFlags_NoTitleBar |
                     ImGuiWindowFlags_AlwaysVerticalScrollbar);
    ImGui::TextUnformatted("LIVING WORLDS");
    ImGui::Separator();
    ImGui::PushItemWidth(-90.0f);

    int m = app.month - 1;
    if (ImGui::Combo("Scene", &m, kMonths, 12)) app.Load(m + 1);

    int day, hh, mm, ss;
    SplitWhen(app.when, day, hh, mm, ss);
    const int days = kMonthDays[app.month - 1];

    bool moved = false;
    moved |= ImGui::SliderInt("Day", &day, 1, days);
    moved |= ImGui::SliderInt("Hour", &hh, 0, 23);
    moved |= ImGui::SliderInt("Minute", &mm, 0, 59);
    moved |= ImGui::SliderInt("Second", &ss, 0, 59);
    if (moved) {
        app.when = (day - 1) * 86400.0 + hh * 3600.0 + mm * 60.0 + ss;
        app.Seek();
    }

    ImGui::Text("t %.0f / %u", app.when, app.scene.Span());
    ImGui::Text("seek at %u", app.scene.SeekTime());
    ImGui::Separator();

    ImGui::Checkbox("Run", &app.running);
    ImGui::SameLine();
    ImGui::Checkbox("System clock", &app.followClock);
    float rate = static_cast<float>(app.rate);
    if (ImGui::SliderFloat("Time scale", &rate, 1.0f, 3600.0f, "%.0fx",
                           ImGuiSliderFlags_Logarithmic))
        app.rate = rate;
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

    ImGui::Separator();
    ImGui::Checkbox("Overlays", &app.overlays);
    // Two different smoothings, both of them departures from the engine.
    // The first blends between the palette keyframes that carry day into
    // night; the second blends across one step of a cycling band.
    if (ImGui::Checkbox("Blend keys", &app.smoothPalette))
        app.scene.SetSmoothPalette(app.smoothPalette);
    ImGui::SameLine();
    if (ImGui::Checkbox("Blend cycling", &app.blendCycling))
        app.scene.SetBlendCycling(app.blendCycling);
    // The one place this port knowingly disagrees with the binary. Off is what
    // the engine does; see BracketColorKeys in event.hpp.
    if (ImGui::Checkbox("Key step fix", &app.stepAtKey))
        app.scene.SetStepAtKey(app.stepAtKey);
    if (ImGui::IsItemHovered())
        ImGui::SetTooltip(
            "Deviation. Where several palette keys share a time the engine\n"
            "holds the first for that second and steps to the last one the\n"
            "second after, which draws September's rain sheet in its\n"
            "placeholder white for sixteen frames. On, the step lands on the\n"
            "named second.");
    ImGui::Text("set %d, %zu bands", app.scene.ActiveSet(),
                app.scene.Bands().size());
    ImGui::Text("%zu overlays placed", app.scene.Overlays().size());

    // An addition, not a transcription: the engine's positions are integers.
    static const char* kSuper[] = {"Off", "2x", "3x", "4x", "6x", "8x"};
    static const int kSuperN[] = {1, 2, 3, 4, 6, 8};
    int si = 0;
    for (int i = 0; i < 6; ++i) if (kSuperN[i] == app.super) si = i;
    if (ImGui::Combo("Subpixel", &si, kSuper, 6)) {
        app.super = kSuperN[si];
        app.scene.SetSupersample(app.super);
    }
    if (ImGui::IsItemHovered())
        ImGui::SetTooltip(
            "Addition. Composes at N times the size with positions at N times\n"
            "the precision, then downsamples in RGB. Reaches cMoon and cCloud,\n"
            "which interpolate continuously; the list-walking effects step\n"
            "between authored points and cannot be smoothed.");
    if (ImGui::Checkbox("Feather", &app.feather)) app.scene.SetFeather(app.feather);
    if (ImGui::IsItemHovered())
        ImGui::SetTooltip(
            "Addition, needs Subpixel above Off. A box filter one pixel wide is\n"
            "exactly sharp when a sprite is pixel-aligned and half-blended when\n"
            "it is not, so a moving sprite pulses between the two once per pixel\n"
            "crossed. This uses a triangular window two pixels wide, whose\n"
            "response does not depend on where the sprite sits. It softens the\n"
            "still art too: the sharp state was the original pixels.");

    ImGui::Separator();
    if (ImGui::BeginCombo("Upscale", lw::kScalers[app.scaler].name)) {
        for (int i = 0; i < lw::kScalerCount; ++i)
            if (ImGui::Selectable(lw::kScalers[i].name, i == app.scaler))
                app.scaler = i;
        ImGui::EndCombo();
    }
    ImGui::Checkbox("CRT", &app.crt.on);
    ImGui::SameLine();
    ImGui::Checkbox("Blend motion", &app.blendMotion);
    if (ImGui::Checkbox("Linear fit", &app.linearFit) && app.texture)
        SDL_SetTextureScaleMode(app.texture, app.linearFit ? SDL_SCALEMODE_LINEAR
                                                           : SDL_SCALEMODE_NEAREST);
    ImGui::SameLine();
    ImGui::TextDisabled("%.1f ms", app.filterMs);

    ImGui::Separator();
    ImGui::Checkbox("Palette", &app.showPalette);
    if (app.showPalette) {
        const auto& pal = app.scene.Palette();
        ImDrawList* dl = ImGui::GetWindowDrawList();
        const ImVec2 at = ImGui::GetCursorScreenPos();
        // Whole pixels, so the block's height cannot drift by a fraction and
        // put the window one pixel over the scroll threshold.
        const float cell =
            std::floor((ImGui::GetContentRegionAvail().x - 4.0f) / 16.0f);
        for (int i = 0; i < 256; ++i) {
            const auto& c = pal[i];
            const ImVec2 a(at.x + (i % 16) * cell, at.y + (i / 16) * cell);
            dl->AddRectFilled(a, ImVec2(a.x + cell - 1, a.y + cell - 1),
                              IM_COL32(c.r, c.g, c.b, 255));
        }
        // Cycling bands boxed, so it is obvious which slots are animating. A
        // band with low above high is one that rotates the other way, and 183
        // of the 1051 in the file are like that, so the ends have to be sorted
        // before they are walked.
        for (const auto* b : app.scene.Bands()) {
            const int lo = std::min(b->low, b->high), hi = std::max(b->low, b->high);
            for (int i = lo; i <= hi && i < 256; ++i) {
                const ImVec2 a(at.x + (i % 16) * cell, at.y + (i / 16) * cell);
                dl->AddRect(a, ImVec2(a.x + cell - 1, a.y + cell - 1),
                            IM_COL32(255, 255, 255, 160));
            }
        }
        ImGui::Dummy(ImVec2(cell * 16.0f, cell * 16.0f + 4.0f));
    }

    ImGui::Separator();
    ImGui::Checkbox("Event list", &app.showEvents);
    if (app.showEvents) {
        // What Compose drew, not a second guess at the rules. Filtering the
        // overlay list here instead listed all 65 of October's ghosts whenever
        // any of them had fired, where two were on screen: they live by their
        // cycling band, not by the expiry.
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

    ImGui::Text("%.1f fps", dt > 0 ? 1.0 / dt : 0.0);
    ImGui::PopItemWidth();
    ImGui::End();
}

}  // namespace

int main(int argc, char** argv) {
    if (argc < 2) {
        std::fprintf(stderr, "usage: lwviewer <LVNGWRLD.ART> [month]\n");
        return 2;
    }

    App app;
    app.file.Init();
    app.file.SetName(argv[1]);
    app.art.Init();
    try {
        app.file.Open();
        app.art.Open(&app.file);
    } catch (const lw::Error& e) {
        std::fprintf(stderr, "%s\n", e.what());
        return 1;
    }
    if (!app.Load(argc > 2 ? std::atoi(argv[2]) : 1)) {
        std::fprintf(stderr, "month failed to load\n");
        return 1;
    }

    if (!SDL_Init(SDL_INIT_VIDEO)) {
        std::fprintf(stderr, "SDL_Init: %s\n", SDL_GetError());
        return 1;
    }
    float mainScale = SDL_GetDisplayContentScale(SDL_GetPrimaryDisplay());
    if (mainScale <= 0.0f) mainScale = 1.0f;
    SDL_Window* window = SDL_CreateWindow(
        "Living Worlds", static_cast<int>(1400 * mainScale),
        static_cast<int>(1000 * mainScale),
        SDL_WINDOW_RESIZABLE | SDL_WINDOW_HIGH_PIXEL_DENSITY);
    SDL_Renderer* renderer = SDL_CreateRenderer(window, nullptr);
    if (!window || !renderer) {
        std::fprintf(stderr, "SDL create: %s\n", SDL_GetError());
        return 1;
    }
    SDL_SetRenderVSync(renderer, 1);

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
    ImGui_ImplSDL3_InitForSDLRenderer(window, renderer);
    ImGui_ImplSDLRenderer3_Init(renderer);

    std::uint64_t last = SDL_GetTicksNS();
    bool quit = false;
    while (!quit) {
        SDL_Event ev;
        while (SDL_PollEvent(&ev)) {
            ImGui_ImplSDL3_ProcessEvent(&ev);
            if (ev.type == SDL_EVENT_QUIT) quit = true;
            if (ev.type == SDL_EVENT_KEY_DOWN &&
                ev.key.scancode == SDL_SCANCODE_ESCAPE)
                quit = true;
        }

        const std::uint64_t now = SDL_GetTicksNS();
        const double dt = (now - last) / 1e9;
        last = now;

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
            if (app.scene.Span() && app.when > app.scene.Span()) {
                app.when -= app.scene.Span();
                app.Seek();
            }
        }
        app.scene.SetOverlays(app.overlays);
        // Positions are integers, because the engine's are: cMoon interpolates
        // its arc per mille and truncates, so at speed it visibly stair-steps a
        // pixel at a time diagonally. Averaging the sub-frames the output frame
        // actually spans turns that into the blend a long exposure would give.
        // Faithful either way -- the engine really does step -- so it is a
        // choice, not a fix.
        const std::uint64_t nowMs = static_cast<std::uint64_t>(app.when * 1000.0);
        const App::Key key{nowMs / lw::Scene::kFrameMs, app.scene.SeekTime(),
                           app.month,     app.scaler,   app.overlays,
                           app.smoothPalette, app.blendCycling, app.stepAtKey,
                           app.blendMotion,   app.crt.on, app.feather,
                           app.super};
        const bool redraw = !(key == app.shownKey) || !app.texture;
        app.shownKey = key;
        if (redraw) {
        if (app.blendMotion) {
            const std::uint64_t span = std::max<std::uint64_t>(
                static_cast<std::uint64_t>(dt * app.rate * 1000.0), lw::Scene::kFrameMs);
            // Capped against the supersample factor, which costs N squared.
            // At 400x and 4x an uncapped 24 sub-frames is 87ms an output frame,
            // and the stutter that produces reads as jitter in the very motion
            // both settings exist to smooth. Supersampling is the better half of
            // the pair anyway: it fixes the position outright where this only
            // ever averaged over it. What is left here is cycling aliasing at
            // speed, which supersampling does not touch.
            const int budget = std::max(2, 24 / (app.super * app.super));
            const int samples = std::clamp(
                static_cast<int>(span / lw::Scene::kFrameMs), 2, budget);
            app.scene.RenderAveragedMs(nowMs, span, samples, app.rgb.data());
        } else {
            app.scene.Render(nowMs, app.rgb.data());
        }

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
        DrawPanel(app, dt);
        ImGui::Render();

        // The two draws want different scales. The scene is placed in pixels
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
        const float availW = pxW - panelPx, availH = static_cast<float>(pxH);
        // The texture's own size, which outlives the redraw block above.
        const float tw = static_cast<float>(app.texW);
        const float th = static_cast<float>(app.texH);
        const float fit = std::min(availW / tw, availH / th);
        SDL_FRect dst;
        dst.w = tw * fit;
        dst.h = th * fit;
        dst.x = panelPx + (availW - dst.w) * 0.5f;
        dst.y = (availH - dst.h) * 0.5f;
        SDL_RenderTexture(renderer, app.texture, nullptr, &dst);

        SDL_SetRenderScale(renderer, density, io.DisplayFramebufferScale.y);
        ImGui_ImplSDLRenderer3_RenderDrawData(ImGui::GetDrawData(), renderer);
        SDL_RenderPresent(renderer);
    }

    ImGui_ImplSDLRenderer3_Shutdown();
    ImGui_ImplSDL3_Shutdown();
    ImGui::DestroyContext();
    if (app.texture) SDL_DestroyTexture(app.texture);
    SDL_DestroyRenderer(renderer);
    SDL_DestroyWindow(window);
    SDL_Quit();
    return 0;
}
