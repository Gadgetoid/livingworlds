#include "lw/geometry.hpp"

#include <algorithm>
#include <limits>

namespace lw {

bool cRect::Intersect(const cRect& a, const cRect& b) {
    const std::int16_t l = std::max(a.left_, b.left_);
    const std::int16_t t = std::max(a.top_, b.top_);
    const std::int16_t r = std::min(a.right_, b.right_);
    const std::int16_t bo = std::min(a.bottom_, b.bottom_);
    if (r <= l || bo <= t) {
        left_ = top_ = right_ = bottom_ = 0;
        return false;
    }
    left_ = l; top_ = t; right_ = r; bottom_ = bo;
    return true;
}

void cRect::Union(const cRect& a, const cRect& b) {
    if (a.IsEmpty()) { *this = b; return; }
    if (b.IsEmpty()) { *this = a; return; }
    left_   = std::min(a.left_, b.left_);
    top_    = std::min(a.top_, b.top_);
    right_  = std::max(a.right_, b.right_);
    bottom_ = std::max(a.bottom_, b.bottom_);
}

void cRect::Offset(std::int16_t dx, std::int16_t dy) {
    left_ = static_cast<std::int16_t>(left_ + dx);
    right_ = static_cast<std::int16_t>(right_ + dx);
    top_ = static_cast<std::int16_t>(top_ + dy);
    bottom_ = static_cast<std::int16_t>(bottom_ + dy);
}

void cRgn::Add(const cRect& r) {
    if (!r.IsEmpty()) rects_.push_back(r);
}

void cRgn::Offset(std::int16_t dx, std::int16_t dy) {
    for (cRect& r : rects_) r.Offset(dx, dy);
}

bool cRgn::Intersects(const cRect& r) const {
    cRect tmp;
    for (const cRect& c : rects_) {
        if (tmp.Intersect(c, r)) return true;
    }
    return false;
}

cRect cRgn::Bounds() const {
    if (rects_.empty()) return cRect(0, 0, 0, 0);
    cRect out = rects_.front();
    for (std::size_t i = 1; i < rects_.size(); ++i) out.Union(out, rects_[i]);
    return out;
}

}  // namespace lw
