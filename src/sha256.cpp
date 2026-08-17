#include "lw/sha256.hpp"

#include <algorithm>
#include <cstdio>
#include <cstring>

namespace lw {
namespace {

constexpr std::uint32_t kK[64] = {
    0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1,
    0x923f82a4, 0xab1c5ed5, 0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3,
    0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174, 0xe49b69c1, 0xefbe4786,
    0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
    0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147,
    0x06ca6351, 0x14292967, 0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13,
    0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85, 0xa2bfe8a1, 0xa81a664b,
    0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
    0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a,
    0x5b9cca4f, 0x682e6ff3, 0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208,
    0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2};

std::uint32_t Ror(std::uint32_t x, int n) { return (x >> n) | (x << (32 - n)); }

struct State {
    std::uint32_t h[8] = {0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a,
                          0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19};
    std::uint8_t block[64] = {};
    std::size_t held = 0;
    std::uint64_t bits = 0;

    void Compress(const std::uint8_t* p) {
        std::uint32_t w[64];
        for (int i = 0; i < 16; ++i)
            w[i] = (static_cast<std::uint32_t>(p[i * 4]) << 24) |
                   (static_cast<std::uint32_t>(p[i * 4 + 1]) << 16) |
                   (static_cast<std::uint32_t>(p[i * 4 + 2]) << 8) |
                   static_cast<std::uint32_t>(p[i * 4 + 3]);
        for (int i = 16; i < 64; ++i) {
            const std::uint32_t s0 = Ror(w[i - 15], 7) ^ Ror(w[i - 15], 18) ^ (w[i - 15] >> 3);
            const std::uint32_t s1 = Ror(w[i - 2], 17) ^ Ror(w[i - 2], 19) ^ (w[i - 2] >> 10);
            w[i] = w[i - 16] + s0 + w[i - 7] + s1;
        }
        std::uint32_t a = h[0], b = h[1], c = h[2], d = h[3];
        std::uint32_t e = h[4], f = h[5], g = h[6], x = h[7];
        for (int i = 0; i < 64; ++i) {
            const std::uint32_t s1 = Ror(e, 6) ^ Ror(e, 11) ^ Ror(e, 25);
            const std::uint32_t ch = (e & f) ^ (~e & g);
            const std::uint32_t t1 = x + s1 + ch + kK[i] + w[i];
            const std::uint32_t s0 = Ror(a, 2) ^ Ror(a, 13) ^ Ror(a, 22);
            const std::uint32_t maj = (a & b) ^ (a & c) ^ (b & c);
            const std::uint32_t t2 = s0 + maj;
            x = g; g = f; f = e; e = d + t1;
            d = c; c = b; b = a; a = t1 + t2;
        }
        h[0] += a; h[1] += b; h[2] += c; h[3] += d;
        h[4] += e; h[5] += f; h[6] += g; h[7] += x;
    }

    void Add(const std::uint8_t* p, std::size_t n) {
        bits += static_cast<std::uint64_t>(n) * 8;
        while (n) {
            const std::size_t take = std::min(n, 64 - held);
            std::memcpy(block + held, p, take);
            held += take;
            p += take;
            n -= take;
            if (held == 64) { Compress(block); held = 0; }
        }
    }

    std::string Finish() {
        const std::uint64_t total = bits;
        const std::uint8_t one = 0x80;
        Add(&one, 1);
        const std::uint8_t zero = 0;
        while (held != 56) Add(&zero, 1);
        std::uint8_t tail[8];
        for (int i = 0; i < 8; ++i)
            tail[i] = static_cast<std::uint8_t>(total >> (56 - i * 8));
        // Add would fold these into `bits`, and the length is already fixed.
        std::memcpy(block + held, tail, 8);
        Compress(block);

        std::string out(64, '0');
        for (int i = 0; i < 8; ++i)
            std::snprintf(&out[i * 8], 9, "%08x", h[i]);
        return out;
    }
};

}  // namespace

std::string Sha256Hex(const std::uint8_t* data, std::size_t size) {
    State s;
    s.Add(data, size);
    return s.Finish();
}

std::string Sha256File(const char* path) {
    std::FILE* f = std::fopen(path, "rb");
    if (!f) return {};
    State s;
    std::vector<std::uint8_t> buf(1 << 16);
    for (;;) {
        const std::size_t got = std::fread(buf.data(), 1, buf.size(), f);
        if (!got) break;
        s.Add(buf.data(), got);
    }
    std::fclose(f);
    return s.Finish();
}

}  // namespace lw
