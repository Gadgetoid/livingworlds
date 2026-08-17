// cObject -- the root of the Living Worlds class hierarchy.
//
// seg17:0E1A  vf0  no-op in the base, an "initialise members" hook overridden
//                  by nearly every derived class
// seg17:0E26  vf1  no-op in the base, a "construct owned sub-objects" hook
// seg17:0E32  vf2  destructor
//
// The 16-bit object is four bytes: two of padding and the near vtable offset at
// +2. Derived data therefore starts at +4, which is why every transcribed field
// offset below is four less than the offset seen in the disassembly.
//
// The destructor at seg17:0E32 also decremented a global 32-bit live-object
// counter at DS:0x10. That counter is kept here because several classes assert
// against it during teardown.
#pragma once

#include <cstdint>

namespace lw {

class cObject {
public:
    cObject();
    cObject(const cObject&);
    cObject& operator=(const cObject&);
    virtual ~cObject();

    // vf0: reset members to their default state. The base does nothing.
    virtual void Init() {}

    // vf1: build owned sub-objects. The base does nothing; cList allocates its
    // backing cHandle here rather than in the constructor, because the original
    // could not throw out of a 16-bit constructor.
    virtual void Construct() {}

    // Live instance count, the DS:0x10 counter from the original.
    static std::int32_t LiveCount();

protected:
    static void Retain();
    static void Release();
};

}  // namespace lw
