// Section 9, the Time Travel Tips. One plain-text record per month, at the id
// cFerrari::AlmanacIdFor builds at seg10:09EA: scene index plus one, times a
// thousand, so month * 1000.
//
// Lines are CR separated and the record reads:
//
//   <Month> Time Travel Tips:
//
//   <Month> D, <time>[ - <time>][ (N min.)]
//   <title>
//
// A time is 10am or 2:15am or 5:59:45pm. A range may be spaced or not. May 16's
// watchman is the one entry giving a length in parentheses instead of an end.
//
// This is the file's list of what is worth watching, and tools/clips.tsv is cut
// from it.
#pragma once

#include <cstdint>
#include <string>
#include <vector>

namespace lw {

struct AlmanacMoment {
    std::uint32_t start = 0;
    std::uint32_t end = 0;      // equal to start when the tip names an instant
    std::string title;

    std::uint32_t Length() const { return end > start ? end - start : 0; }
};

const char* MonthName(int month);

inline std::uint16_t AlmanacTextId(int month) {
    return static_cast<std::uint16_t>(month * 1000);
}

std::vector<AlmanacMoment> ParseAlmanac(const std::uint8_t* text, std::size_t size,
                                        int month);

}  // namespace lw
