// cStream and its two backings, cHandle (global memory) and cFile (a Win16
// file handle).
//
// cStream declares thirteen virtual slots. Slot roles were read from the two
// implementations; slots 4, 6, 10 and 12 are inherited unchanged by both
// subclasses and their bodies have not been transcribed, so they are named
// after their addresses and left pure-virtual-free.
//
//   slot  cStream       cHandle       cFile         role
//   ----  ------------  ------------  ------------  ------------------------
//   0     seg21:0000    seg6:0000     seg6:048C     Init
//   1     inherited from cObject
//   2     seg2:21E1     seg6:0049     seg2:2231     destructor
//   3     seg21:0041    seg6:016E     seg6:04C7     Read
//   4     seg21:00E5    inherited     inherited     -
//   5     seg21:011A    inherited     seg6:0548     Write
//   6     seg21:0194    inherited     inherited     -
//   7     seg21:01B1    inherited     seg6:05F8     Seek(pos)
//   8     seg21:0267    inherited     seg6:0654     SeekToBegin
//   9     seg21:0290    inherited     seg6:06B7     SeekToEnd
//   10    seg21:02CA    inherited     inherited     -
//   11    seg21:02E7    seg6:00B8     seg6:071A     SetSize
//   12    seg21:0A38    inherited     inherited     -
#pragma once

#include <cstdint>
#include <string>
#include <vector>

#include "lw/object.hpp"

namespace lw {

// cStream, size 14. Binary +4/+6 is a u32 size, +8/+0xA a u32 position, +0xC a
// byte-order flag.
//
// The flag is why the format is portable: seg21:009F reads a raw word through
// slot 4 and byte-swaps it unless the flag is 1, and seg21:0A71 sets the flag
// from a byte in the file header. Seize the Day shipped on Mac as well as
// Windows, and the same .ART reads on both.
class cStream : public cObject {
public:
    cStream() = default;

    std::uint32_t Size() const { return size_; }
    std::uint32_t Tell() const { return pos_; }   // vf6

    virtual void Read(std::uint32_t count, void* buf) = 0;   // vf3
    virtual void Write(std::uint32_t count, const void* buf) = 0;  // vf5
    virtual void Seek(std::uint32_t pos) = 0;                // vf7
    virtual void SeekToBegin() = 0;                          // vf8
    virtual void SeekToEnd() = 0;                            // vf9
    virtual void SetSize(std::uint32_t bytes) = 0;           // vf11

    void Init() override { size_ = 0; pos_ = 0; littleEndian_ = true; }

    // seg21:0A71. Anything other than 1 selects the swapping path.
    void SetByteOrder(int flag) { littleEndian_ = (flag == 1); }
    bool LittleEndian() const { return littleEndian_; }

    void SeekRelative(std::int32_t delta);   // seg21:0227

    std::uint8_t  ReadU8();    // seg21:055D
    std::uint16_t ReadU16();   // seg21:009F, honours the byte-order flag
    std::uint32_t ReadU32();

protected:
    std::uint32_t size_ = 0;
    std::uint32_t pos_ = 0;
    bool littleEndian_ = true;
};

// cHandle, size 16. Binary +0xE holds the HGLOBAL.
//
// seg6:0274 and seg6:02C1 also used the block as an array of far pointers with
// a stride of four, which is how cList stored its elements. That does not
// survive the move to 64-bit pointers, so cList keeps its own vector and only
// the byte-stream role is ported here. seg6:0315 / seg6:034E are the
// GlobalLock / GlobalUnlock pair.
class cHandle : public cStream {
public:
    ~cHandle() override;

    void Read(std::uint32_t count, void* buf) override;
    void Write(std::uint32_t count, const void* buf) override;
    void Seek(std::uint32_t pos) override { pos_ = pos; }
    void SeekToBegin() override { pos_ = 0; }
    void SeekToEnd() override { pos_ = size_; }

    // seg6:00B8. Note the original truncates the high word of `bytes` on the
    // GlobalReAlloc path but not on the GlobalAlloc path, so growing an
    // existing block past 64K silently reallocated it to `bytes & 0xFFFF`.
    // Reproduced, because callers may depend on the resulting sizes.
    void SetSize(std::uint32_t bytes) override;

    void Init() override;

    std::uint8_t* Lock() { return blob_.empty() ? nullptr : blob_.data(); }
    void Unlock() {}

private:
    std::vector<std::uint8_t> blob_;
};

// cFile, size 22. Binary +0xE HFILE, +0x10 open mode, +0x12 far char* name.
class cFile : public cStream {
public:
    ~cFile() override;

    void SetName(std::string name) { name_ = std::move(name); }
    const std::string& Name() const { return name_; }
    void SetMode(std::uint16_t mode) { mode_ = mode; }

    void Open();    // seg6:03AE, KERNEL._lopen
    void Create();  // seg6:0405, KERNEL._lcreat
    void Close();   // seg6:045C, KERNEL._lclose

    void Read(std::uint32_t count, void* buf) override;   // seg6:04C7
    void Write(std::uint32_t count, const void* buf) override;  // seg6:0548
    void Seek(std::uint32_t pos) override;                // seg6:05F8
    void SeekToBegin() override;                          // seg6:0654
    void SeekToEnd() override;                            // seg6:06B7
    void SetSize(std::uint32_t) override {}               // seg6:071A, a stub

    void Init() override;

    bool IsOpen() const { return fp_ != nullptr; }

private:
    std::string name_;
    std::uint16_t mode_ = 0;
    void* fp_ = nullptr;
};

}  // namespace lw
