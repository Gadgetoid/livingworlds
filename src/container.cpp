#include "lw/container.hpp"

namespace lw {

// ---- cList ------------------------------------------------------------------

cList::~cList() { Clear(); }

void cList::Init() {
    items_.clear();
    count_ = 0;
    flag_ = 1;
}

void cList::Construct() {
    items_.clear();
    count_ = 0;
}

cObject* cList::At(std::int32_t index) const {
    if (index < 0 || index >= count_) return nullptr;
    return items_[static_cast<std::size_t>(index)];
}

void cList::Add(cObject* p) {
    items_.push_back(p);
    count_ = static_cast<std::int32_t>(items_.size());
}

void cList::Remove(std::int32_t index) {
    if (index < 0 || index >= count_) return;
    items_.erase(items_.begin() + index);
    count_ = static_cast<std::int32_t>(items_.size());
}

void cList::Clear() {
    if (flag_) {
        for (cObject* p : items_) delete p;
    }
    items_.clear();
    count_ = 0;
}

// ---- cWorkList --------------------------------------------------------------

cWorkList::~cWorkList() = default;

void cWorkList::Init() { items_.clear(); }
void cWorkList::Construct() { items_.clear(); }
void cWorkList::Reset() { items_.clear(); }

cObject* cWorkList::At(std::int32_t index) const {
    if (index < 0 || index >= static_cast<std::int32_t>(items_.size())) return nullptr;
    return items_[static_cast<std::size_t>(index)];
}

}  // namespace lw
