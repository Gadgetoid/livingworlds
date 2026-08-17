#include "lw/object.hpp"

#include "lw/error.hpp"

namespace lw {
namespace {
std::int32_t g_live = 0;   // DS:0x10 in the original
}

cObject::cObject() { Retain(); }
cObject::cObject(const cObject&) { Retain(); }
cObject& cObject::operator=(const cObject&) { return *this; }
cObject::~cObject() { Release(); }

void cObject::Retain() { ++g_live; }
void cObject::Release() { --g_live; }
std::int32_t cObject::LiveCount() { return g_live; }

[[noreturn]] void Raise(ErrorCode code) {
    const char* msg = "Gallery error";
    switch (code) {
        case ErrorCode::OpenFailed:    msg = "Couldn't open requested file"; break;
        case ErrorCode::CreateFailed:  msg = "Couldn't create requested file"; break;
        case ErrorCode::SeekFailed:    msg = "File seek error"; break;
        case ErrorCode::ReadFailed:    msg = "File read error"; break;
        case ErrorCode::UnexpectedEof: msg = "Unexpected end of file"; break;
        case ErrorCode::OutOfMemory:   msg = "Not enough available memory"; break;
    }
    throw Error(code, msg);
}

}  // namespace lw
