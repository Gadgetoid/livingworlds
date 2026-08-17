#include "lw/stream.hpp"

#include <algorithm>
#include <cstdio>
#include <cstring>

#include "lw/error.hpp"

namespace lw {

std::uint8_t cStream::ReadU8() {
    std::uint8_t v = 0;
    Read(1, &v);
    return v;
}

std::uint16_t cStream::ReadU16() {
    std::uint8_t b[2];
    Read(2, b);
    const std::uint16_t raw = static_cast<std::uint16_t>(b[0] | (b[1] << 8));
    if (littleEndian_) return raw;
    return static_cast<std::uint16_t>((raw >> 8) | ((raw << 8) & 0xFF00));
}

std::uint32_t cStream::ReadU32() {
    std::uint8_t b[4];
    Read(4, b);
    if (littleEndian_) {
        return static_cast<std::uint32_t>(b[0]) | (static_cast<std::uint32_t>(b[1]) << 8) |
               (static_cast<std::uint32_t>(b[2]) << 16) | (static_cast<std::uint32_t>(b[3]) << 24);
    }
    return static_cast<std::uint32_t>(b[3]) | (static_cast<std::uint32_t>(b[2]) << 8) |
           (static_cast<std::uint32_t>(b[1]) << 16) | (static_cast<std::uint32_t>(b[0]) << 24);
}

void cStream::SeekRelative(std::int32_t delta) {
    Seek(static_cast<std::uint32_t>(static_cast<std::int32_t>(Tell()) + delta));
}

// ---- cHandle ----------------------------------------------------------------

cHandle::~cHandle() = default;

void cHandle::Init() {
    cStream::Init();
    blob_.clear();
}

void cHandle::SetSize(std::uint32_t bytes) {
    if (bytes == 0) {
        blob_.clear();
        size_ = 0;
        return;
    }
    // seg6:00B8: GlobalReAlloc receives only the low word of the request.
    std::uint32_t request = blob_.empty() ? bytes : (bytes & 0xFFFFu);
    blob_.resize(request, 0);
    size_ = request;
}

void cHandle::Read(std::uint32_t count, void* buf) {
    if (pos_ + count > size_) Raise(ErrorCode::UnexpectedEof);
    std::memcpy(buf, blob_.data() + pos_, count);
    pos_ += count;
}

void cHandle::Write(std::uint32_t count, const void* buf) {
    if (pos_ + count > size_) SetSize(pos_ + count);
    std::memcpy(blob_.data() + pos_, buf, count);
    pos_ += count;
}

// ---- cFile ------------------------------------------------------------------

cFile::~cFile() { Close(); }

void cFile::Init() {
    cStream::Init();
    fp_ = nullptr;
    mode_ = 0;
}

void cFile::Open() {
    if (name_.empty()) Raise(ErrorCode::OpenFailed);
    fp_ = std::fopen(name_.c_str(), "rb");
    if (!fp_) Raise(ErrorCode::OpenFailed);
    SeekToEnd();
    size_ = pos_;
    SeekToBegin();
}

void cFile::Create() {
    fp_ = std::fopen(name_.c_str(), "wb");
    if (!fp_) Raise(ErrorCode::CreateFailed);
    size_ = 0;
    pos_ = 0;
}

void cFile::Close() {
    if (fp_) {
        std::fclose(static_cast<std::FILE*>(fp_));
        fp_ = nullptr;
    }
}

void cFile::Read(std::uint32_t count, void* buf) {
    if (!fp_) Raise(ErrorCode::ReadFailed);
    const std::size_t got = std::fread(buf, 1, count, static_cast<std::FILE*>(fp_));
    if (got != count) Raise(ErrorCode::UnexpectedEof);
    pos_ += count;
}

void cFile::Write(std::uint32_t count, const void* buf) {
    if (!fp_) Raise(ErrorCode::CreateFailed);
    std::fwrite(buf, 1, count, static_cast<std::FILE*>(fp_));
    pos_ += count;
}

void cFile::Seek(std::uint32_t pos) {
    if (!fp_ || std::fseek(static_cast<std::FILE*>(fp_), static_cast<long>(pos), SEEK_SET) != 0)
        Raise(ErrorCode::SeekFailed);
    pos_ = pos;
}

void cFile::SeekToBegin() {
    if (!fp_ || std::fseek(static_cast<std::FILE*>(fp_), 0, SEEK_SET) != 0)
        Raise(ErrorCode::SeekFailed);
    pos_ = 0;
}

void cFile::SeekToEnd() {
    if (!fp_ || std::fseek(static_cast<std::FILE*>(fp_), 0, SEEK_END) != 0)
        Raise(ErrorCode::SeekFailed);
    pos_ = static_cast<std::uint32_t>(std::ftell(static_cast<std::FILE*>(fp_)));
}

}  // namespace lw
