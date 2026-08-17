// cPoint, cRect, cRgn.
#pragma once

#include <cstdint>
#include <vector>

#include "lw/object.hpp"

namespace lw {

// cPoint, size 8. Two words at binary +4 and +6.
//   seg7:09F6  vf2  destructor
class cPoint : public cObject {
public:
    cPoint() = default;
    cPoint(std::int16_t x, std::int16_t y) : x_(x), y_(y) {}

    std::int16_t X() const { return x_; }
    std::int16_t Y() const { return y_; }
    void Set(std::int16_t x, std::int16_t y) { x_ = x; y_ = y; }

    void Init() override { x_ = 0; y_ = 0; }

private:
    std::int16_t x_ = 0;
    std::int16_t y_ = 0;
};

// cRect, size 12. The four words at binary +4..+0xA are a Win16 RECT verbatim:
// seg18:1CEF copies eight bytes straight out of the object into a stack RECT
// before calling IntersectRect, so the field order is left/top/right/bottom.
//   seg18:1B8C  vf0  Init, defaults to (0,0,1,1)
//   seg3:1470   vf2  destructor
class cRect : public cObject {
public:
    cRect() = default;
    cRect(std::int16_t l, std::int16_t t, std::int16_t r, std::int16_t b)
        : left_(l), top_(t), right_(r), bottom_(b) {}

    std::int16_t Left() const { return left_; }
    std::int16_t Top() const { return top_; }
    std::int16_t Right() const { return right_; }
    std::int16_t Bottom() const { return bottom_; }

    void SetLeft(std::int16_t v) { left_ = v; }     // seg18:1BC7
    void SetTop(std::int16_t v) { top_ = v; }
    void SetRight(std::int16_t v) { right_ = v; }   // seg18:1E30 reads it back
    void SetBottom(std::int16_t v) { bottom_ = v; } // seg18:1E47 reads it back

    std::int16_t Width() const { return static_cast<std::int16_t>(right_ - left_); }
    std::int16_t Height() const { return static_cast<std::int16_t>(bottom_ - top_); }

    bool IsEmpty() const { return right_ <= left_ || bottom_ <= top_; }
    bool Contains(std::int16_t x, std::int16_t y) const {
        return x >= left_ && x < right_ && y >= top_ && y < bottom_;
    }

    // seg18:1E60, via USER.IntersectRect on stack copies of both operands.
    bool Intersect(const cRect& a, const cRect& b);
    // seg18:1F31, via USER.UnionRect.
    void Union(const cRect& a, const cRect& b);

    void Offset(std::int16_t dx, std::int16_t dy);

    void Init() override { left_ = 0; top_ = 0; right_ = 1; bottom_ = 1; }

private:
    std::int16_t left_ = 0;
    std::int16_t top_ = 0;
    std::int16_t right_ = 1;
    std::int16_t bottom_ = 1;
};

// cRgn, size 6. One word at binary +4 holding the GDI HRGN.
//   seg25:02C8  vf0
//   seg25:02F1  vf1
//   seg25:0311  vf2  destructor
//
// The original wrapped CreateRectRgn / CreateRectRgnIndirect / CombineRgn /
// OffsetRgn (all in segment 25). Ported as a rectangle list, which is the same
// thing for the axis-aligned use the engine makes of it.
class cRgn : public cObject {
public:
    cRgn() = default;
    explicit cRgn(const cRect& r) { rects_.push_back(r); }

    void Clear() { rects_.clear(); }
    void Add(const cRect& r);                        // GDI.CombineRgn RGN_OR
    void Offset(std::int16_t dx, std::int16_t dy);   // GDI.OffsetRgn
    bool Intersects(const cRect& r) const;
    cRect Bounds() const;                            // GDI.GetRgnBox
    bool Empty() const { return rects_.empty(); }

    const std::vector<cRect>& Rects() const { return rects_; }

    void Init() override { rects_.clear(); }

private:
    std::vector<cRect> rects_;
};

}  // namespace lw
