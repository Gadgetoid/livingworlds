// The Borland runtime's generator, which is the only source of randomness in the
// program.
//
// `rtl_rand` (seg1:1197) is a 32-bit LCG over the seed at DS:0x8DD0:
//
//     seed = seed * 0x015A4E35 + 1
//     return (seed >> 16) & 0x7FFF
//
// The seed is **1** in the image and `srand` is never called anywhere, so the
// first value a freshly launched process produces is always the same one.
//
// `RandomBelowImpl` (seg5:1B89) is the only caller: it computes
// `(long)rand() * n / 0x8000` through rtl_lmul and rtl_ldiv.
//
// `RandomBelow` (seg5:1AE0) has exactly three call sites in the whole image:
//
//     seg20:0417  cSStar::Load, picking the sprite when the object has no span
//     seg24:0A64  cArtFile::LoadRandomPoint,     called only by cSStar::Load
//     seg24:15A4  cArtFile::LoadRandomPointInto, called by cTOver::Load mode 3
//                                                and cTDiss::Spawn mode 2
//
// In the shipped data that is narrower still. No cTDiss arm passes mode 2, and
// of the twenty-two cTOver-family arms twenty pass mode 1 and one passes 2, so
// the only mode-3 arm in the file is March's kind 42. Everything else that
// consumes a value is a cSStar.
#pragma once

#include <cstdint>

namespace lw {

class Lcg {
public:
    // The value the image ships with. A process that has just started is here.
    static constexpr std::uint32_t kInitialSeed = 1;

    void Reset() { seed_ = kInitialSeed; }

    std::uint16_t Next() {
        seed_ = seed_ * 0x015A4E35u + 1u;
        return static_cast<std::uint16_t>((seed_ >> 16) & 0x7FFF);
    }

    // seg5:1B89. Signed 32-bit throughout, and rand() is at most 0x7FFF, so the
    // product cannot overflow for any point count in the file.
    int Below(int n) {
        if (n <= 0) return 0;
        return static_cast<int>(static_cast<std::int32_t>(Next()) * n / 0x8000);
    }

private:
    std::uint32_t seed_ = kInitialSeed;
};

}  // namespace lw
