// Engine errors.
//
// The original raised these through seg5:1ABF, which pushes the code and calls
// the Borland throw helper at seg5:1A29. Message text lives in a table of
// {far char*, u16} records at DS:7EDA. The pairing between the codes seen at
// throw sites (2, 3, 5, 7, 8) and the codes stored in that table (1, 5, 6, 8,
// 11, 14, 10, 2, 4) does not line up under either field order, so the messages
// are transcribed in table order and the mapping is left unresolved. See
// PORT.md, "Unresolved".
#pragma once

#include <stdexcept>
#include <string>

namespace lw {

enum class ErrorCode : int {
    OpenFailed      = 2,   // seg6:03AE, _lopen returned HFILE_ERROR
    CreateFailed    = 3,   // seg6:0405, _lcreat returned HFILE_ERROR
    SeekFailed      = 5,   // seg6:05F8/0654/06B7, _llseek returned -1
    ReadFailed      = 7,   // seg6:04C7, _hread returned -1
    UnexpectedEof   = 8,   // seg6:04C7, _hread returned short
    OutOfMemory     = 100, // seg5:1A98 null check after GlobalAlloc
};

// Table order at DS:7EDA. Indices are positional, not error codes.
inline constexpr const char* kMessageTable[] = {
    "Not enough available memory",
    "Not enough available system resources",
    "File seek error",
    "File read error",
    "Unexpected end of file",
    "Window creation failed",
    "Couldn't find a needed object in file",
    "Bad file handle",
    "Couldn't open requested file",
    "File close failed",
};

class Error : public std::runtime_error {
public:
    explicit Error(ErrorCode code, const std::string& what)
        : std::runtime_error(what), code_(code) {}
    ErrorCode code() const noexcept { return code_; }

private:
    ErrorCode code_;
};

[[noreturn]] void Raise(ErrorCode code);

}  // namespace lw
