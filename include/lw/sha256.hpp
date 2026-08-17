// SHA-256, for checking an .ART is the one this port was read against.
//
// The file is not in the tree and is not ours to ship, so the port has to take
// whatever it is handed. A digest turns "the scene looks wrong" into "this is a
// different file", which is worth the ninety lines.
#pragma once

#include <cstdint>
#include <string>
#include <vector>

namespace lw {

// The 8.1MB LVNGWRLD.ART from the screensaver and from Seize the Day, lowercase
// hex. README.md carries the same digest for anyone checking by hand.
inline constexpr const char* kArtSha256 =
    "4e64fc1b17275669f65da52aa4a3b2e4a69358bcd07cabd7bd12177e93513e17";

std::string Sha256Hex(const std::uint8_t* data, std::size_t size);

// Empty when the file cannot be read.
std::string Sha256File(const char* path);

}  // namespace lw
