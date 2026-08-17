// cImage and the bitmap codec.
//
//   seg3:02D6  vf0  Init
//   seg3:0344  vf1  Construct, allocates the owned cRect at binary +4
//   seg3:03DC  vf2  destructor
//
// cImage is 21 bytes and packed, so most of its words sit at odd offsets. The
// loader at seg3:0721 names them:
//
//   +0x04  cRect*  bounds, allocated by vf1
//   +0x08  u16     unread
//   +0x0A  u8      bits per pixel, compared against 8 at seg3:0831
//   +0x0B  u16     stride, computed from the width at seg3:083B
//   +0x0D  u16     width
//   +0x0F  u16     unread
//   +0x11  u16     height
//   +0x13  u16     state, set to 3 on the 8bpp path and 1 otherwise
//
// The decompressor is seg23:0D47, called from seg3:08EC and seg3:0A03.
#pragma once

#include <cstdint>
#include <vector>

#include "lw/geometry.hpp"
#include "lw/object.hpp"

namespace lw {

// Index 0 is transparent. BuildMask (seg3:0AD4) builds its monochrome mask by
// selecting the sprite into a DC, calling SetBkColor with the COLORREF
// 0x01000000 -- PALETTEINDEX(0) -- and blitting, so every pixel equal to
// palette entry 0 becomes a hole. That is the whole of the rule.

// A section 0 bitmap record: an eight-byte header then compressed pixels.
//
//   +0  u16  zero in every record in LVNGWRLD.ART
//   +2  u16  (1 << 8) | bits per pixel; 0x0108 or 0x0101
//   +4  u16  width
//   +6  u16  height
struct BitmapHeader {
    std::uint16_t reserved = 0;
    std::uint16_t format = 0;
    std::uint16_t width = 0;
    std::uint16_t height = 0;

    int Depth() const { return format & 0xFF; }
    // In the file, 1bpp rows pad to whole bytes and 8bpp rows do not pad at
    // all: every bitmap decodes to exactly this many bytes.
    std::size_t Stride() const {
        return Depth() == 1 ? (static_cast<std::size_t>(width) + 7) / 8 : width;
    }

    // What the original stored at cImage+0x0B before handing the buffer to
    // GDI.SetBitmapBits. seg3:083B rounds the width up to a multiple of four,
    // the usual DIB rule, so the in-memory bitmap is wider than the decoded
    // pixels for any width not already a multiple of four. 345-wide scenes
    // become 348. Decoding here keeps the unpadded form and indexes by Stride.
    std::size_t GdiStride() const {
        return (static_cast<std::size_t>(width) + 3) & ~std::size_t{3};
    }
    std::size_t PixelBytes() const { return Stride() * height; }
};

// seg23:0D47. A PackBits variant over a signed control byte:
//   c >= 0   copy the next c + 1 bytes
//   c <  0   repeat the next byte 2 - c times, i.e. 258 - (unsigned)c
// Both branches re-test the destination cursor before every byte, so a run that
// overshoots the end is truncated rather than overflowing.
std::vector<std::uint8_t> RleDecode(const std::uint8_t* src, std::size_t srcLen,
                                    std::size_t outLen);

class cImage : public cObject {
public:
    void Init() override;
    void Construct() override;

    const cRect& Bounds() const { return bounds_; }
    cRect& Bounds() { return bounds_; }

    // Decodes a whole section 0 record.
    bool LoadRecord(const std::uint8_t* data, std::size_t size);

    int Width() const { return header_.width; }
    int Height() const { return header_.height; }
    int Depth() const { return header_.Depth(); }
    const BitmapHeader& Header() const { return header_; }
    const std::vector<std::uint8_t>& Pixels() const { return pixels_; }

    // Index 0 is transparent when the image is used as an overlay. For a 1bpp
    // stencil the sense is the other way round: a set bit is scene, a clear bit
    // is sky.
    std::uint8_t PixelAt(int x, int y) const;

    // seg3:00A8 is the sprite draw. It builds a mask from the source with
    // seg3:0AD4, hands it to seg3:0111, which selects it into a memory DC and
    // does the classic Win16 pair of BitBlts with SetTextColor and SetBkColor,
    // then deletes the mask. The net effect on an 8bpp surface is a copy that
    // skips index 0, which is what this reproduces. The real BitBlt paths are
    // seg3:0DA2 (clipped by a region) and seg3:0EDC (unclipped).
    // `sky` is the month's 1bpp stencil at month*1000 + 2, held at cMonth+0x44.
    // Where its bit is SET the scene occludes the effect, and where it is clear
    // the effect shows. Measured on January: the clear 4.7% has mean luma 174
    // and a standard deviation of 19 and sits at mean row 36, and the set 95.3%
    // has luma 69, deviation 71, mean row 236. The clear side is the sky between
    // the mountains and the trees.
    void DrawOnto(std::uint8_t* dst, int dstW, int dstH, int atX, int atY,
                  const cImage* sky = nullptr, int scale = 1) const;

private:
    cRect bounds_;
    BitmapHeader header_{};
    std::vector<std::uint8_t> pixels_;

    std::uint16_t f08_ = 0;    // binary +0x08, unread
    std::uint16_t f0F_ = 0;    // binary +0x0F, unread
    std::uint16_t state_ = 0;  // binary +0x13
};

}  // namespace lw
