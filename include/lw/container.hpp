// cList, cWorkList and their subclasses.
//
// cList is a dynamic array of far pointers stored in a global-memory block: it
// owns a cHandle (allocated in vf1, not in the constructor, because the 16-bit
// build could not throw out of a constructor) and indexes it with a stride of
// four bytes via seg6:0274 / seg6:02C1.
//
//   cList            seg12:1868 vf0 Init, 18C7 vf1 Construct, 197B vf2 dtor,
//                    1A91 vf3 At(index)
//   cColorList       seg15:238A, overrides all four
//   cCycleEventList  seg15:2224, overrides all four
//
// cWorkList is a separate five-slot hierarchy at seg22:066E and is not derived
// from cList.
#pragma once

#include <cstdint>
#include <memory>
#include <vector>

#include "lw/object.hpp"
#include "lw/stream.hpp"

namespace lw {

// cList, size 12: binary +4/+6 far cHandle*, +8 count, +0xA element flag
// (Init leaves it 1).
class cList : public cObject {
public:
    cList() = default;
    ~cList() override;

    void Init() override;        // vf0
    void Construct() override;   // vf1, allocates the backing cHandle

    virtual cObject* At(std::int32_t index) const;   // vf3

    std::int32_t Count() const { return count_; }
    void Add(cObject* p);
    void Remove(std::int32_t index);
    void Clear();

protected:
    std::vector<cObject*> items_;
    std::int32_t count_ = 0;
    std::uint16_t flag_ = 1;
};

class cColorList : public cList {};        // seg15:238A
class cCycleEventList : public cList {};   // seg15:2224

// cWorkList, size 14.
//   seg22:066E vf0, 06E0 vf1, 0794 vf2 dtor, 0946 vf3, 095E vf4
class cWorkList : public cObject {
public:
    ~cWorkList() override;

    void Init() override;
    void Construct() override;

    virtual cObject* At(std::int32_t index) const;   // vf3
    virtual void Reset();                            // vf4

    std::int32_t Count() const { return static_cast<std::int32_t>(items_.size()); }
    void Add(cObject* p) { items_.push_back(p); }

protected:
    std::vector<cObject*> items_;
};

class cEventWorkList : public cWorkList {};  // seg15:226E

// cPointList, size 14. vf3 at seg18:1A62 builds cPoint objects, vf4 at
// seg18:1B7B forwards to seg25:02B6.
class cPointList : public cWorkList {};

}  // namespace lw
