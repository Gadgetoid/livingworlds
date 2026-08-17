// The scrub bar under the scene: the whole month, and a zoomable window into it.
//
// The day and night band is Scene::ColorCurve. The moon bars are the spans of the
// cMoon effects the month spawns. The markers are the Time Travel Tips out of
// section 9, plus the added ones in kPicks, which carry their own colour.
#pragma once

#include <cstdint>
#include <string>
#include <vector>

#include "lw/almanac.hpp"
#include "lw/artfile.hpp"
#include "lw/color.hpp"
#include "lw/scene.hpp"

namespace lwui {

class Timeline {
public:
    struct Action {
        bool scrubbed = false;   // the drag moved `when`; the caller reseeks
        int monthStep = 0;       // -1 or +1, from the month buttons
    };

    void Load(lw::Scene& scene, lw::cArtFile& art, int month);
    Action Draw(double& when, int month);

    // The window height this wants, in ImGui units.
    static float Height();

    // Coarse enough that a whole month is a few thousand samples and fine enough
    // that a sunrise is a dozen of them.
    static constexpr std::uint32_t kCurveStep = 300;

private:
    struct Transit {
        std::uint32_t start = 0;
        std::uint32_t end = 0;
    };

    // A moment named on the strip. `added` marks one that section 9 does not
    // carry, which is drawn in a colour of its own.
    struct Marker {
        std::uint32_t start = 0;
        std::uint32_t end = 0;
        std::string title;
        bool added = false;

        std::uint32_t Length() const { return end > start ? end - start : 0; }
    };

    // A strip's screen rect and the span of scene time laid across it.
    struct Rect {
        float x0 = 0, y0 = 0, x1 = 0, y1 = 0;
        double t0 = 0, t1 = 1;

        float X(double t) const {
            return x0 + static_cast<float>((t - t0) / (t1 - t0)) * (x1 - x0);
        }
        double T(float x) const {
            return t0 + static_cast<double>(x - x0) / (x1 - x0) * (t1 - t0);
        }
    };

    unsigned BandColor(double a, double b) const;
    void DrawStrip(const Rect& r, bool detail, bool hoverable, double when) const;

    std::vector<lw::PaletteEntry> curve_;
    std::vector<Marker> marks_;
    std::vector<Transit> moons_;
    std::uint32_t span_ = 0;
    double viewStart_ = 0.0;
    double viewSpan_ = 6 * 3600.0;
};

}  // namespace lwui
