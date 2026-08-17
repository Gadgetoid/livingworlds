"""Dump section 6 events overlapping a time window.

  evwin.py <art> <month> <from> <to>
"""
import struct, sys

sys.path.insert(0, __file__.rsplit('/', 1)[0])
from almanac import sections


def events(d, secs, month):
    rec = [r for r in secs[6] if r[0] == month * 1000]
    if not rec:
        return []
    _, off, size = rec[0]
    n = struct.unpack_from('<H', d, off)[0]
    out = []
    for i in range(n):
        p = off + 2 + i * 14
        out.append(struct.unpack_from('<IHiHH', d, p))
    return out


def hms(t):
    return 'd%02d %02d:%02d:%02d' % (t // 86400 + 1, t // 3600 % 24, t // 60 % 60, t % 60)


def main():
    d, secs = sections(sys.argv[1])
    month = int(sys.argv[2])
    lo, hi = int(sys.argv[3]), int(sys.argv[4])
    for t, kind, arg, obj, param in events(d, secs, month):
        end = t + arg if arg > 0 else t
        if end < lo or t > hi:
            continue
        print('%s  end %s  kind %2d  arg %8d  obj %5d  param %5d'
              % (hms(t), hms(end) if arg > 0 else '-', kind, arg, obj, param))


if __name__ == '__main__':
    main()
