#include "lw/artfile.hpp"

#include "lw/error.hpp"

namespace lw {

void cArtFile::Init() {
    for (auto& s : sections_) s.clear();
    subtype_ = 0;
    scenes_ = 0;
    stream_ = nullptr;
}

void cArtFile::Construct() { Init(); }

void cArtFile::Open(cStream* stream) {
    stream_ = stream;
    if (!stream_) Raise(ErrorCode::OpenFailed);

    if (stream_->ReadU8() != 'D' || stream_->ReadU8() != 'a' ||
        stream_->ReadU8() != 'y' || stream_->ReadU8() != '!') {
        throw Error(ErrorCode::OpenFailed,
                    "This is not a Seize the Day art plug-in");
    }
    if (stream_->ReadU8() != kMajorVersion) {
        throw Error(ErrorCode::OpenFailed,
                    "This version of Seize the Day cannot use this kind of art plug-in");
    }

    stream_->SetByteOrder(stream_->ReadU8());
    subtype_ = stream_->ReadU8();

    // seg24:03AB, eight reserved bytes between the header and the directory.
    stream_->SeekRelative(8);

    scenes_ = stream_->ReadU16();

    for (int i = 0; i < kSections; ++i) {
        const std::uint16_t n = stream_->ReadU16();
        sections_[i].clear();
        sections_[i].reserve(n);
        for (std::uint16_t k = 0; k < n; ++k) {
            ArtRecord r;
            r.id = stream_->ReadU16();
            r.offset = stream_->ReadU32();
            r.size = stream_->ReadU32();
            sections_[i].push_back(r);
        }
    }
}

int cArtFile::Count(int section) const {
    if (section < 0 || section >= kSections) return 0;
    return static_cast<int>(sections_[section].size());
}

const std::vector<ArtRecord>& cArtFile::Section(int section) const {
    static const std::vector<ArtRecord> kEmpty;
    if (section < 0 || section >= kSections) return kEmpty;
    return sections_[section];
}

const ArtRecord* cArtFile::Find(int section, std::uint16_t id) const {
    for (const ArtRecord& r : Section(section)) {
        if (r.id == id) return &r;
    }
    return nullptr;
}

std::vector<std::uint8_t> cArtFile::Load(const ArtRecord& rec) {
    if (!stream_) Raise(ErrorCode::ReadFailed);
    std::vector<std::uint8_t> out(rec.size);
    stream_->Seek(rec.offset);
    if (rec.size) stream_->Read(rec.size, out.data());
    return out;
}

}  // namespace lw
