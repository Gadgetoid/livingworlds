// cArtFile -- the .ART container reader.
//
// Layout, from cArtFile::Init at seg24:0000:
//   binary +0x04  cHandle* section[10]      ten typed section blobs
//   binary +0x2C  u16       count[10]       records per section
//   binary +0x40  u16       subtype         header byte 6
//   binary +0x42  cStream*  stream
//   binary +0x46  u32       recordSize      seg21:0AF7 returns 10
//   binary +0x4A  u16       scenes
//
// Vtable: seg24:0000 vf0 Init, 009B vf1 Construct, 016D vf2 dtor,
//         056F vf3 (a section accessor that builds objects on demand).
// Open is seg24:0258.
#pragma once

#include <array>
#include <cstdint>
#include <memory>
#include <vector>

#include "lw/object.hpp"
#include "lw/stream.hpp"

namespace lw {

// One directory record. Ten bytes on disk: u16 id, u32 offset, u32 size.
struct ArtRecord {
    std::uint16_t id = 0;
    std::uint32_t offset = 0;
    std::uint32_t size = 0;
};

class cArtFile : public cObject {
public:
    static constexpr int kSections = 10;
    static constexpr std::uint32_t kRecordSize = 10;   // seg21:0AF7
    static constexpr std::uint8_t kMajorVersion = 4;

    void Init() override;
    void Construct() override;

    // seg24:0258. Reads the header, then every section directory into its own
    // blob. Throws lw::Error when the first four bytes do not read "Day!" or the
    // major version is not 4; the original also put up a message box first.
    void Open(cStream* stream);

    std::uint16_t Scenes() const { return scenes_; }
    std::uint8_t Subtype() const { return subtype_; }

    int Count(int section) const;
    const std::vector<ArtRecord>& Section(int section) const;

    // Linear search by id, as the engine's by-id lookups do.
    const ArtRecord* Find(int section, std::uint16_t id) const;

    // Reads a record's payload through the stream.
    std::vector<std::uint8_t> Load(const ArtRecord& rec);

private:
    std::array<std::vector<ArtRecord>, kSections> sections_{};
    std::uint8_t subtype_ = 0;
    std::uint16_t scenes_ = 0;
    cStream* stream_ = nullptr;
};

}  // namespace lw
