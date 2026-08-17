"""Validate the cArtFile::Open transcription (seg24:0258) against real files."""
import glob, struct, sys

def parse(path):
    d = open(path,'rb').read()
    assert d[:4] == b'Day!', 'magic'
    major = d[4]
    assert major == 4, f'major {major}'
    little = d[5] == 1
    subtype = d[6]
    p = 7 + 8                      # SeekRelative(8) after the three header bytes
    def u16():
        nonlocal p
        v = struct.unpack_from('<H' if little else '>H', d, p)[0]; p += 2; return v
    scenes = u16()
    sections = []
    for i in range(10):
        n = u16()
        recs = []
        for _ in range(n):
            rid, off, size = struct.unpack_from('<HII' if little else '>HII', d, p)
            p += 10
            recs.append((rid, off, size))
        sections.append(recs)
    return dict(major=major, little=little, subtype=subtype, scenes=scenes,
                sections=sections, size=len(d), consumed=p)

for path in sorted(glob.glob(sys.argv[1])):
    try:
        r = parse(path)
    except AssertionError as e:
        print(f"{path.split('/')[-1]:16s} REJECTED: {e}"); continue
    counts = [len(s) for s in r['sections']]
    bad = 0
    for s in r['sections']:
        for rid, off, size in s:
            if off + size > r['size']: bad += 1
    print(f"{path.split('/')[-1]:16s} v4.{'LE' if r['little'] else 'BE'} sub={r['subtype']} "
          f"scenes={r['scenes']:<4d} counts={counts} hdr_end=0x{r['consumed']:X} "
          f"{'OK' if bad==0 else f'{bad} RECORDS OUT OF RANGE'}")
