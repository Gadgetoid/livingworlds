"""Per-function summary: size, and every external/known call it makes.

Function bodies are taken as the span between consecutive discovered starts,
which is exact for Borland output because the compiler emits functions
contiguously in source order.
"""
import os, sys
from ne import target_str
import nedis as D


def spans(segno):
    starts = sorted(D.FUNCS[segno])
    end = len(D.NE.segbytes(segno))
    for i, s in enumerate(starts):
        yield s, (starts[i+1] if i+1 < len(starts) else end)


def calls_in(segno, lo, hi):
    out = []
    for off, r in sorted(D.NE.relocs[segno].items()):
        if not (lo <= off < hi):
            continue
        t = r['target']
        if t[0] == 'imp':
            out.append(f'{t[1]}.{t[2]}')
        elif t[0] == 'seg':
            out.append(D.label(t[1], t[2]))
    return out


def report(segno, show_internal=True):
    for lo, hi in spans(segno):
        name = D.sym(segno, lo) or f'sub_{segno}_{lo:04X}'
        cs = calls_in(segno, lo, hi)
        if not show_internal:
            cs = [c for c in cs if '.' in c and not c.startswith('seg')]
        seen, uniq = set(), []
        for c in cs:
            if c not in seen:
                seen.add(c); uniq.append(c)
        print(f'seg{segno}:{lo:04X}  {name:<28s} len={hi-lo:<5d} {", ".join(uniq)}')


if __name__ == '__main__':
    args = sys.argv[1:]
    ext_only = '-e' in args
    args = [a for a in args if a != '-e']
    segs = [int(a) for a in args] if args else range(1, D.NE.nseg + 1)
    for s in segs:
        if D.NE.seg(s)['data']:
            continue
        print(f'\n===== SEGMENT {s} =====')
        report(s, not ext_only)
