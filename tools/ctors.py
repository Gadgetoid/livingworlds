"""Find every object construction site.

Borland writes the vtable offset into the object at +2 as it walks the
inheritance chain, so a run of `mov word ptr es:[bx+2], imm` identifies both the
class being built and the function building it. The last write in a run is the
most-derived class.
"""
import json, struct, sys
import nedis as D

CL = json.load(open('classes.json'))
BYVT = {int(c['vtable'], 16) + 8: n for n, c in CL.items() if c['vtable']}
PAT = b'\x26\xc7\x47\x02'
DEPTH = {n: c['depth'] for n, c in CL.items()}

# Borland interleaves the live-object counter update between the vtable writes
# of one construction chain, so writes are grouped by proximity rather than by
# being contiguous. The deepest class in a group is the one being built.
GAP = 32


def enclosing(segno, off):
    best = None
    for s in D.FUNCS[segno]:
        if s <= off and (best is None or s > best):
            best = s
    return best


def sites():
    out = []
    for segno in range(1, D.NE.nseg + 1):
        if D.NE.seg(segno)['data']:
            continue
        code = D.NE.segbytes(segno)
        hits = [(i, struct.unpack_from('<H', code, i + 4)[0])
                for i in range(len(code) - 6) if code[i:i+4] == PAT]
        group = []
        for off, v in hits:
            if group and off - group[-1][0] > GAP:
                out.append((segno, group[0][0], [x[1] for x in group]))
                group = []
            group.append((off, v))
        if group:
            out.append((segno, group[0][0], [x[1] for x in group]))
    return out


if __name__ == '__main__':
    want = sys.argv[1:] 
    per = {}
    for segno, off, run in sites():
        known = [n for n in (BYVT.get(v) for v in run) if n]
        if not known:
            continue
        derived = max(known, key=lambda n: DEPTH.get(n, 0))
        fn = enclosing(segno, off)
        label = D.sym(segno, fn) or f'sub_{segno}_{fn:04X}'
        per.setdefault(derived, []).append((f'seg{segno}:{off:04X}', label))
    for k in sorted(per):
        if want and k not in want: continue
        print(f"{k}  ({len(per[k])} construction site{'s' if len(per[k])>1 else ''})")
        for addr, fn in per[k]:
            print(f"    {addr}  in {fn}")
