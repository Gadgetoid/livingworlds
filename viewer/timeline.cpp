#include "timeline.hpp"

#include "imgui.h"

#include <algorithm>
#include <cmath>
#include <cstdio>

namespace lwui {
namespace {

// Row heights at a 13px font; everything scales off that so the strip keeps its
// proportions when the display content scale is not 1.
constexpr float kBandH = 26.0f;
constexpr float kMoonH = 6.0f;
constexpr float kTipH = 15.0f;
constexpr float kStripH = kBandH + kMoonH + kTipH + 2.0f;
constexpr float kLabelH = 14.0f;

// The intervals a gridline is allowed to fall on, coarsest that still leaves
// room for a label winning.
constexpr std::uint32_t kTickSteps[] = {60,       300,      900,       1800,
                                        3600,     3 * 3600, 6 * 3600,  12 * 3600,
                                        86400,    5 * 86400};

// ADDITION. Moments worth watching that section 9 does not name.
//
// Held as a date and a time, which keeps the table readable.
//
// The strip draws these in a colour of their own, so none is passed off as one
// of the file's Time Travel Tips.
struct Pick {
    int month, day, hour, minute;
    const char* title;
    // The end, left zero for a moment. `endDay` is a day of the month, so a span
    // can run past midnight.
    int endDay = 0, endHour = 0, endMinute = 0;
};
constexpr Pick kPicks[] = {
    // Seven cSStar bursts between 21:10 and 21:55, the only kind 19 events in
    // January.
    { 1, 17, 21, 10, "Blink and you'll miss it",  17, 21, 55},
    { 2, 29,  8,  0, "Frosty Leap Day"},
    { 3, 15, 12, 10, "End of a Rainy Morning"},
    { 4, 17,  9,  0, "Morning Rain"},
    { 4, 23, 22, 53, "Drifting Orb"},
    { 5, 28, 19, 45, "Summer Dusk"},
    { 7, 21,  5, 30, "Cloudy Morning"},
    { 8, 21, 23, 30, "Moonlit Night"},
    { 9, 26,  6, 15, "Distant Cumulonimbus"},
    { 9, 29, 17,  0, "Shepherd's Delight"},
    {10, 20, 18,  0, "Sunset"},
    // One kind 4 cTDiss, arg 338400. The end here is the expiry.
    {10, 21, 13, 15, "Three days of rain",        25, 11, 15},
    {11,  5, 23, 30, "Rain Upon The Lake"},
    {12, 11,  8, 30, "Sunny Winter Morning"},
    // Three kind 40 events, objects 12080, 12081 and 12082: a bare tree, then
    // lights and baubles, then the full dressing. The span is the progression;
    // the last stage then holds until kind 45 takes over at 04:30.
    {12, 19, 18, 30, "Decorating the tree",       19, 20, 30},
    // Two kind 9 cTDiss events at 06:30, objects 12100 and 12101, arg 16200. The
    // almanac's "Winter Snow Begins" names 5pm on the 24th, a day and a half
    // after the snow is down.
    {12, 23,  6, 30, "The first snow",             23, 11,  0},
};

float Ui() { return ImGui::GetFontSize() / 13.0f; }

void SplitTime(double t, int& day, int& hh, int& mm, int& ss) {
    const long v = static_cast<long>(t < 0 ? 0 : t);
    day = static_cast<int>(v / 86400) + 1;
    const long tod = v % 86400;
    hh = static_cast<int>(tod / 3600);
    mm = static_cast<int>(tod / 60 % 60);
    ss = static_cast<int>(tod % 60);
}

// Readable enough to check a marker against the almanac text, which writes
// times as 8:58:50pm.
void FormatTime(double t, char* out, std::size_t n) {
    int day, hh, mm, ss;
    SplitTime(t, day, hh, mm, ss);
    const int h12 = hh % 12 == 0 ? 12 : hh % 12;
    std::snprintf(out, n, "%d, %d:%02d:%02d%s", day, h12, mm, ss,
                  hh < 12 ? "am" : "pm");
}

}  // namespace

// Measured off the live style rather than assumed, because the panel widens the
// padding and the spacing and the strip has to end up on screen either way.
float Timeline::Height() {
    const ImGuiStyle& style = ImGui::GetStyle();
    return ImGui::GetFrameHeight() + (kStripH * 2 + kLabelH + 4.0f) * Ui() +
           style.ItemSpacing.y * 3.0f + style.WindowPadding.y * 2.0f;
}

void Timeline::Load(lw::Scene& scene, lw::cArtFile& art, int month) {
    curve_ = scene.ColorCurve(kCurveStep);
    span_ = scene.Span();

    marks_.clear();
    if (const lw::ArtRecord* rec = art.Find(9, lw::AlmanacTextId(month))) {
        const auto text = art.Load(*rec);
        for (const lw::AlmanacMoment& t : lw::ParseAlmanac(text.data(), text.size(), month))
            marks_.push_back(Marker{t.start, t.end, t.title, false});
    }
    for (const Pick& p : kPicks) {
        if (p.month != month) continue;
        const std::uint32_t at = static_cast<std::uint32_t>(
            (p.day - 1) * 86400 + p.hour * 3600 + p.minute * 60);
        const std::uint32_t end =
            p.endDay ? static_cast<std::uint32_t>((p.endDay - 1) * 86400 +
                                                  p.endHour * 3600 + p.endMinute * 60)
                     : at;
        marks_.push_back(Marker{at, std::max(at, end), p.title, true});
    }
    std::sort(marks_.begin(), marks_.end(),
              [](const Marker& a, const Marker& b) { return a.start < b.start; });

    moons_.clear();
    for (const auto& m : scene.Moons()) moons_.push_back(Transit{m.start, m.end});

    viewSpan_ = std::min<double>(viewSpan_, span_ ? span_ : 86400.0);
    viewStart_ = 0.0;
}

// Averaged across the pixel rather than sampled at its left edge. At the month
// zoom one pixel is three quarters of an hour, where nearest sampling makes every
// sunrise flicker as the strip resizes.
unsigned Timeline::BandColor(double a, double b) const {
    if (curve_.empty()) return IM_COL32(38, 38, 44, 255);
    const int n = static_cast<int>(curve_.size());
    const double ua = a / kCurveStep, ub = b / kCurveStep;
    const int i0 = std::clamp(static_cast<int>(std::floor(ua)), 0, n - 1);
    const int i1 = std::clamp(static_cast<int>(std::floor(ub)), 0, n - 1);
    if (i1 <= i0) {
        const lw::PaletteEntry& p = curve_[i0];
        const lw::PaletteEntry& q = curve_[std::min(i0 + 1, n - 1)];
        const float f = static_cast<float>(std::clamp(ua - std::floor(ua), 0.0, 1.0));
        const auto mix = [f](std::uint8_t x, std::uint8_t y) {
            return static_cast<int>(x + (y - x) * f);
        };
        return IM_COL32(mix(p.r, q.r), mix(p.g, q.g), mix(p.b, q.b), 255);
    }
    int r = 0, g = 0, bl = 0;
    for (int i = i0; i <= i1; ++i) {
        r += curve_[i].r;
        g += curve_[i].g;
        bl += curve_[i].b;
    }
    const int k = i1 - i0 + 1;
    return IM_COL32(r / k, g / k, bl / k, 255);
}

void Timeline::DrawStrip(const Rect& r, bool detail, bool hoverable,
                         double when) const {
    ImDrawList* dl = ImGui::GetWindowDrawList();
    const float ui = Ui();
    const float w = r.x1 - r.x0;
    if (w < 8.0f) return;

    const float bandBot = r.y0 + kBandH * ui;
    const float moonTop = bandBot + 1.0f * ui;
    const float moonBot = moonTop + kMoonH * ui;
    const float tipTop = moonBot + 1.0f * ui;

    // Day and night. Three-pixel columns, each the mean of the samples it spans.
    const float step = 3.0f;
    for (float x = r.x0; x < r.x1; x += step) {
        const float xr = std::min(x + step, r.x1);
        dl->AddRectFilled(ImVec2(x, r.y0), ImVec2(xr, bandBot),
                          BandColor(r.T(x), r.T(xr)));
    }

    // Gridlines. The coarsest interval that still leaves room to label it.
    std::uint32_t tick = kTickSteps[sizeof(kTickSteps) / sizeof(*kTickSteps) - 1];
    for (std::uint32_t s : kTickSteps) {
        if (w * s / (r.t1 - r.t0) >= 62.0f * ui) { tick = s; break; }
    }
    if (!detail) tick = 86400;   // the overview carries no labels to crowd
    const double first = std::ceil(r.t0 / tick) * tick;
    for (double t = first; t <= r.t1; t += tick) {
        const float x = r.X(t);
        const bool midnight = std::fmod(t, 86400.0) == 0.0;
        dl->AddLine(ImVec2(x, r.y0), ImVec2(x, moonBot),
                    midnight ? IM_COL32(255, 255, 255, 90)
                             : IM_COL32(255, 255, 255, 40));
        if (!detail) continue;
        int day, hh, mm, ss;
        SplitTime(t, day, hh, mm, ss);
        char label[32];
        if (tick >= 86400)
            std::snprintf(label, sizeof(label), "%d", day);
        else if (midnight)
            std::snprintf(label, sizeof(label), "%d 00:00", day);
        else
            std::snprintf(label, sizeof(label), "%02d:%02d", hh, mm);
        dl->AddText(ImVec2(x + 2.0f * ui, r.y1 - kLabelH * ui),
                    IM_COL32(190, 190, 200, 255), label);
    }

    // Moon transits, drawn as the traverse they are: cMoon walks its arc across
    // the whole span, so the bar is the time the sprite is on screen.
    for (const Transit& m : moons_) {
        if (m.end < r.t0 || m.start > r.t1) continue;
        const float a = std::max(r.x0, r.X(m.start));
        const float b = std::min(r.x1, r.X(m.end));
        dl->AddRectFilled(ImVec2(a, moonTop), ImVec2(std::max(b, a + 2.0f * ui), moonBot),
                          IM_COL32(226, 222, 178, 220), 2.0f * ui);
    }

    // The named moments. Amber is section 9, blue an addition from kPicks.
    //
    // A moment with an end gets a bar across the band as well: the ones carrying
    // a span are worth watching for all of it.
    const ImVec2 mouse = ImGui::GetIO().MousePos;
    const bool over = hoverable && mouse.x >= r.x0 && mouse.x <= r.x1 &&
                      mouse.y >= r.y0 && mouse.y <= r.y1;
    const Marker* hovered = nullptr;
    float hoveredDist = 9.0f * ui;
    for (const Marker& m : marks_) {
        if (m.end < r.t0 || m.start > r.t1) continue;
        const ImU32 line = m.added ? IM_COL32(120, 200, 255, 200)
                                   : IM_COL32(255, 214, 120, 200);
        const ImU32 head = m.added ? IM_COL32(120, 200, 255, 255)
                                   : IM_COL32(255, 214, 120, 255);
        const float x = r.X(m.start);
        if (m.Length()) {
            dl->AddRectFilled(ImVec2(x, r.y0), ImVec2(r.X(m.end), bandBot),
                              m.added ? IM_COL32(120, 200, 255, 60)
                                      : IM_COL32(255, 214, 120, 60));
        }
        dl->AddLine(ImVec2(x, r.y0), ImVec2(x, tipTop), line);
        const float k = 4.0f * ui;
        dl->AddTriangleFilled(ImVec2(x - k, tipTop), ImVec2(x + k, tipTop),
                              ImVec2(x, tipTop + k * 1.6f), head);
        if (over && std::fabs(mouse.x - x) < hoveredDist) {
            hoveredDist = std::fabs(mouse.x - x);
            hovered = &m;
        }
    }

    // Titles on the detail strip, where there is room for them. Walking the
    // merged list in time order keeps a title from landing on the one before it.
    if (detail) {
        float used = r.x0;
        for (const Marker& m : marks_) {
            if (m.end < r.t0 || m.start > r.t1) continue;
            const float x = r.X(m.start) + 6.0f * ui;
            if (x < used) continue;
            const ImVec2 size = ImGui::CalcTextSize(m.title.c_str());
            if (x + size.x > r.x1) continue;
            dl->AddText(ImVec2(x, tipTop),
                        m.added ? IM_COL32(170, 215, 255, 255)
                                : IM_COL32(255, 226, 160, 255),
                        m.title.c_str());
            used = x + size.x + 8.0f * ui;
        }
    }

    // The playhead last, so nothing draws over it.
    if (when >= r.t0 && when <= r.t1) {
        const float x = r.X(when);
        dl->AddLine(ImVec2(x, r.y0), ImVec2(x, r.y1), IM_COL32(255, 255, 255, 230),
                    1.5f * ui);
        const float k = 5.0f * ui;
        dl->AddTriangleFilled(ImVec2(x - k, r.y0), ImVec2(x + k, r.y0),
                              ImVec2(x, r.y0 + k * 1.4f), IM_COL32(255, 255, 255, 255));
    }

    dl->AddRect(ImVec2(r.x0, r.y0), ImVec2(r.x1, r.y1), IM_COL32(255, 255, 255, 40));

    if (hovered) {
        char at[48];
        FormatTime(hovered->start, at, sizeof(at));
        ImGui::BeginTooltip();
        ImGui::TextUnformatted(hovered->title.c_str());
        if (hovered->Length())
            ImGui::TextDisabled("%s, %u min", at, hovered->Length() / 60);
        else
            ImGui::TextDisabled("%s", at);
        ImGui::TextDisabled("%s", hovered->added ? "added" : "Time Travel Tips");
        ImGui::EndTooltip();
    }
}

Timeline::Action Timeline::Draw(double& when, int month) {
    Action act;
    const float ui = Ui();
    const double span = span_ ? span_ : 86400.0;

    ImGui::Begin("Timeline", nullptr,
                 ImGuiWindowFlags_NoMove | ImGuiWindowFlags_NoResize |
                     ImGuiWindowFlags_NoCollapse | ImGuiWindowFlags_NoTitleBar |
                     ImGuiWindowFlags_NoScrollbar |
                     ImGuiWindowFlags_NoScrollWithMouse);

    // The name sits in a box the width of the longest month, so the arrows stay
    // put and the name does not slide about under the cursor.
    if (ImGui::SmallButton("<")) act.monthStep = -1;
    ImGui::SameLine();
    const char* name = lw::MonthName(month);
    const float nameW = ImGui::CalcTextSize("September").x + 12.0f * ui;
    const float nameX = ImGui::GetCursorPosX();
    ImGui::SetCursorPosX(nameX +
                         (nameW - ImGui::CalcTextSize(name).x) * 0.5f);
    ImGui::TextUnformatted(name);
    ImGui::SameLine(0.0f, 0.0f);
    ImGui::SetCursorPosX(nameX + nameW);
    if (ImGui::SmallButton(">")) act.monthStep = 1;
    ImGui::SameLine();
    char now[48];
    FormatTime(when, now, sizeof(now));
    ImGui::TextDisabled("|  %s", now);

    ImGui::SameLine();
    const struct { const char* name; double span; } kZooms[] = {
        {"1h", 3600.0}, {"6h", 6 * 3600.0}, {"1d", 86400.0}, {"Month", 0.0}};
    for (const auto& z : kZooms) {
        ImGui::SameLine();
        if (ImGui::SmallButton(z.name)) {
            viewSpan_ = z.span > 0 ? z.span : span;
            viewStart_ = when - viewSpan_ * 0.5;
        }
    }

    // Skip to the next or previous named moment. Right-aligned, which keeps them
    // in place as the month name and the clock change width.
    {
        const ImGuiStyle& style = ImGui::GetStyle();
        const float pair = ImGui::CalcTextSize("|<").x + ImGui::CalcTextSize(">|").x +
                           style.FramePadding.x * 4.0f + style.ItemSpacing.x;
        const Marker* prev = nullptr;
        const Marker* next = nullptr;
        for (const Marker& m : marks_) {
            if (m.start + 1 < when) prev = &m;
            else if (m.start > when + 1 && !next) next = &m;
        }
        ImGui::SameLine(ImGui::GetContentRegionMax().x - pair);
        ImGui::BeginDisabled(!prev);
        if (ImGui::SmallButton("|<") && prev) {
            when = prev->start;
            act.scrubbed = true;
        }
        ImGui::EndDisabled();
        if (ImGui::IsItemHovered() && prev) ImGui::SetTooltip("%s", prev->title.c_str());
        ImGui::SameLine();
        ImGui::BeginDisabled(!next);
        if (ImGui::SmallButton(">|") && next) {
            when = next->start;
            act.scrubbed = true;
        }
        ImGui::EndDisabled();
        if (ImGui::IsItemHovered() && next) ImGui::SetTooltip("%s", next->title.c_str());
    }

    const float w = ImGui::GetContentRegionAvail().x;
    if (w < 32.0f) { ImGui::End(); return act; }

    // Overview: the whole month, fixed.
    ImVec2 at = ImGui::GetCursorScreenPos();
    Rect ov{at.x, at.y, at.x + w, at.y + kStripH * ui, 0.0, span};
    ImGui::InvisibleButton("overview", ImVec2(w, kStripH * ui));
    const bool ovActive = ImGui::IsItemActive();
    const bool ovHover = ImGui::IsItemHovered() && !ovActive;

    ImGui::Dummy(ImVec2(0, 4.0f * ui));

    // Detail: a window into it, wheel to zoom about the cursor.
    at = ImGui::GetCursorScreenPos();
    const float detailH = (kStripH + kLabelH) * ui;
    Rect dv{at.x, at.y, at.x + w, at.y + detailH, viewStart_, viewStart_ + viewSpan_};
    ImGui::InvisibleButton("detail", ImVec2(w, detailH));
    const bool dvActive = ImGui::IsItemActive();
    const bool dvHover = ImGui::IsItemHovered();
    if (dvHover) {
        const float wheel = ImGui::GetIO().MouseWheel;
        if (wheel != 0.0f) {
            const double anchor = dv.T(ImGui::GetIO().MousePos.x);
            const double scale = std::pow(1.25, -wheel);
            const double next = std::clamp(viewSpan_ * scale, 60.0, span);
            viewStart_ = anchor - (anchor - viewStart_) * (next / viewSpan_);
            viewSpan_ = next;
        }
    }

    // Dragging out to an edge pans at a bounded rate. Following the playhead the
    // way playback does would recentre, which moves the window half a span in one
    // frame and leaves the cursor somewhere else in the month.
    if (dvActive) {
        const float margin = (dv.x1 - dv.x0) * 0.10f;
        const float mx = ImGui::GetIO().MousePos.x;
        double push = 0.0;
        if (mx < dv.x0 + margin) push = (mx - (dv.x0 + margin)) / margin;
        else if (mx > dv.x1 - margin) push = (mx - (dv.x1 - margin)) / margin;
        if (push != 0.0) {
            push = std::clamp(push, -1.0, 1.0);
            viewStart_ += push * viewSpan_ * 0.35 * ImGui::GetIO().DeltaTime;
        }
    } else if (when < viewStart_ + viewSpan_ * 0.05 ||
               when > viewStart_ + viewSpan_ * 0.95) {
        viewStart_ = when - viewSpan_ * 0.5;
    }
    viewStart_ = std::clamp(viewStart_, 0.0, std::max(0.0, span - viewSpan_));
    dv.t0 = viewStart_;
    dv.t1 = viewStart_ + viewSpan_;

    if (ovActive) {
        when = std::clamp(ov.T(ImGui::GetIO().MousePos.x), 0.0, span);
        act.scrubbed = true;
    } else if (dvActive) {
        when = std::clamp(dv.T(ImGui::GetIO().MousePos.x), 0.0, span);
        act.scrubbed = true;
    }

    // Both strips drawn after the interaction, so the playhead and the view box
    // are this frame's rather than the last one's.
    DrawStrip(ov, false, ovHover, when);
    {
        ImDrawList* dl = ImGui::GetWindowDrawList();
        const float a = ov.X(viewStart_);
        const float b = std::max(ov.X(viewStart_ + viewSpan_), a + 2.0f);
        dl->AddRectFilled(ImVec2(a, ov.y0), ImVec2(b, ov.y1),
                          IM_COL32(120, 190, 255, 40));
        dl->AddRect(ImVec2(a, ov.y0), ImVec2(b, ov.y1), IM_COL32(120, 190, 255, 190));
    }
    DrawStrip(dv, true, dvHover && !dvActive, when);

    ImGui::End();
    return act;
}

}  // namespace lwui
