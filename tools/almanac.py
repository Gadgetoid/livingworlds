"""Parse the Time Travel Tips out of section 9 and emit the moments they name.

Each month's record is `<Month> Time Travel Tips:` then repeated
`<Month> D, <time>[ - <time>]` / `<title>` pairs. Times appear as 10am,
2:15am, 5:59:45pm, and ranges as `11:14:40am - 11:19am` or `2:50am-3:20am`.

Emits: month, start seconds, end seconds or -, title.
"""
import re, struct, sys

MONTHS = ['January', 'February', 'March', 'April', 'May', 'June', 'July',
          'August', 'September', 'October', 'November', 'December']
TIME = r'(\d{1,2})(?::(\d{2}))?(?::(\d{2}))?\s*(am|pm)'


def sections(path):
    d = open(path, 'rb').read()
    p = 7 + 8
    def u16():
        nonlocal p
        v = struct.unpack_from('<H', d, p)[0]; p += 2; return v
    u16()
    out = []
    for _ in range(10):
        n = u16()
        out.append([struct.unpack_from('<HII', d, p + k * 10) for k in range(n)])
        p += n * 10
    return d, out


def to_seconds(day, h, m, s, ap):
    h = int(h) % 12
    if ap == 'pm':
        h += 12
    return (int(day) - 1) * 86400 + h * 3600 + int(m or 0) * 60 + int(s or 0)


def parse(text, month):
    name = MONTHS[month - 1]
    body = text.replace('\r', '\n')
    pat = re.compile(rf'{name}\s+(\d{{1,2}}),\s*{TIME}(?:\s*-\s*{TIME})?[^\n]*\n([^\n]+)')
    out = []
    for m in pat.finditer(body):
        day = m.group(1)
        start = to_seconds(day, m.group(2), m.group(3), m.group(4), m.group(5))
        end = None
        if m.group(6):
            end = to_seconds(day, m.group(6), m.group(7), m.group(8), m.group(9))
        title = m.group(10).strip()
        if title and not title.endswith('Tips:'):
            out.append((start, end, title))
    return out


if __name__ == '__main__':
    d, secs = sections(sys.argv[1])
    for month in range(1, 13):
        rec = [r for r in secs[9] if r[0] == month * 1000]
        if not rec:
            continue
        _, off, size = rec[0]
        text = d[off:off + size].decode('latin1')
        for start, end, title in parse(text, month):
            print(f"{month}\t{start}\t{end if end else '-'}\t{title}")
