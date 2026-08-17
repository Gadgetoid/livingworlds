#pragma once
#include <cstdint>
#include <vector>
namespace lw {
bool WritePng(const char* path, int width, int height, const std::uint8_t* rgb);
}
