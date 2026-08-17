#include "lw/almanac.hpp"

#include <cctype>
#include <string_view>

namespace lw {
namespace {

const char* kMonthNames[12] = {"January", "February", "March",     "April",
                               "May",     "June",     "July",      "August",
                               "September", "October", "November", "December"};

bool Literal(std::string_view s, std::size_t& p, std::string_view lit) {
    if (p + lit.size() > s.size()) return false;
    if (s.substr(p, lit.size()) != lit) return false;
    p += lit.size();
    return true;
}

void Spaces(std::string_view s, std::size_t& p) {
    while (p < s.size() && (s[p] == ' ' || s[p] == '\t')) ++p;
}

bool Number(std::string_view s, std::size_t& p, int& out) {
    std::size_t q = p;
    int v = 0;
    while (q < s.size() && std::isdigit(static_cast<unsigned char>(s[q])))
        v = v * 10 + (s[q++] - '0');
    if (q == p) return false;
    p = q;
    out = v;
    return true;
}

// h[:mm[:ss]]am|pm, as seconds since midnight.
bool Clock(std::string_view s, std::size_t& p, int& sec) {
    std::size_t q = p;
    int h = 0, m = 0, ss = 0;
    if (!Number(s, q, h)) return false;
    if (q < s.size() && s[q] == ':') {
        ++q;
        if (!Number(s, q, m)) return false;
    }
    if (q < s.size() && s[q] == ':') {
        ++q;
        if (!Number(s, q, ss)) return false;
    }
    Spaces(s, q);
    int pm = 0;
    if (Literal(s, q, "pm")) pm = 1;
    else if (!Literal(s, q, "am")) return false;
    sec = (h % 12 + pm * 12) * 3600 + m * 60 + ss;
    p = q;
    return true;
}

}  // namespace

const char* MonthName(int month) {
    return month >= 1 && month <= 12 ? kMonthNames[month - 1] : "";
}

std::vector<AlmanacMoment> ParseAlmanac(const std::uint8_t* text, std::size_t size,
                                        int month) {
    std::vector<AlmanacMoment> out;
    if (!text || month < 1 || month > 12) return out;

    const std::string_view body(reinterpret_cast<const char*>(text), size);
    std::vector<std::string_view> lines;
    for (std::size_t at = 0; at <= body.size();) {
        std::size_t nl = body.find_first_of("\r\n", at);
        if (nl == std::string_view::npos) nl = body.size();
        lines.push_back(body.substr(at, nl - at));
        at = nl + 1;
    }

    const std::string_view name = kMonthNames[month - 1];
    for (std::size_t i = 0; i + 1 < lines.size(); ++i) {
        const std::string_view line = lines[i];
        std::size_t p = 0;
        int day = 0, first = 0;
        // The heading opens with the month name too, and carries no day number,
        // so it drops out on the next test.
        if (!Literal(line, p, name)) continue;
        Spaces(line, p);
        if (!Number(line, p, day)) continue;
        if (p >= line.size() || line[p] != ',') continue;
        ++p;
        Spaces(line, p);
        if (!Clock(line, p, first)) continue;

        AlmanacMoment m;
        m.start = static_cast<std::uint32_t>((day - 1) * 86400 + first);
        m.end = m.start;
        Spaces(line, p);
        if (p < line.size() && line[p] == '-') {
            ++p;
            Spaces(line, p);
            int last = 0;
            if (Clock(line, p, last))
                m.end = static_cast<std::uint32_t>((day - 1) * 86400 + last);
        } else if (p < line.size() && line[p] == '(') {
            ++p;
            int mins = 0;
            if (Number(line, p, mins)) {
                Spaces(line, p);
                if (Literal(line, p, "min")) m.end = m.start + mins * 60;
            }
        }

        if (lines[i + 1].empty()) continue;
        m.title.assign(lines[i + 1]);
        out.push_back(std::move(m));
    }
    return out;
}

}  // namespace lw
