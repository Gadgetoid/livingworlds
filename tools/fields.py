"""Recover field layout for every class from its own Init (virtual slot 0).

Borland compiles a class's Init as a chain of immediate stores through `es:bx`,
one per member, after delegating to the base. Decoding those stores gives the
offset, the width and the default value of every field the class declares.

Slot 1 (Construct) allocates the owned sub-objects: an `operator new` of a known
size followed by the vtable-write chain of the class being built, then a store
of the resulting far pointer into a field. That names pointer members.

What Init does not touch is not a gap in the class, it is a field the
constructor sets from an argument instead. Those are reported as unknown so the
coverage figure stays honest.
"""
import json, re, struct, sys
import nedis as D

CL = json.load(open('classes.json'))
BYVT = {int(c['vtable'], 16) + 8: n for n, c in CL.items() if c['vtable']}
DEPTH = {n: c['depth'] for n, c in CL.items()}

STORE_W = re.compile(r'^mov word ptr es:\[bx \+ (0x[0-9a-f]+|\d+)\], (0x[0-9a-f]+|-?\d+)$')
STORE_B = re.compile(r'^mov byte ptr es:\[bx \+ (0x[0-9a-f]+|\d+)\], (0x[0-9a-f]+|-?\d+)$')
STORE_R = re.compile(r'^mov word ptr es:\[bx \+ (0x[0-9a-f]+|\d+)\], (ax|dx|cx|si|di)$')


def parse_addr(s):
    seg, off = s.replace('seg', '').split(':')
    return int(seg), int(off, 16)


def span(segno, off):
    starts = sorted(D.FUNCS[segno])
    end = len(D.NE.segbytes(segno))
    for i, s in enumerate(starts):
        if s == off:
            return s, (starts[i + 1] if i + 1 < len(starts) else end)
    return off, min(off + 0x400, end)


def init_fields(addr):
    """Immediate and register stores made by a class's Init."""
    segno, off = parse_addr(addr)
    lo, hi = span(segno, off)
    rows, _ = D.disasm_segment(segno, lo, hi - lo)
    out = {}
    for _, _, text, _ in rows:
        for rx, width in ((STORE_W, 2), (STORE_B, 1)):
            m = rx.match(text)
            if m:
                o = int(m.group(1), 0)
                v = int(m.group(2), 0)
                out.setdefault(o, (width, v))
        m = STORE_R.match(text)
        if m:
            out.setdefault(int(m.group(1), 0), (2, None))
    return out


def construct_members(addr):
    """Sub-objects allocated in Construct.

    Returns (size, class, field offset). Borland stores the new far pointer as a
    `mov es:[bx+N+2], dx` / `mov es:[bx+N], ax` pair right after the allocation,
    so the field the object lands in can be paired with the class built.
    """
    segno, off = parse_addr(addr)
    lo, hi = span(segno, off)
    code = D.NE.segbytes(segno)
    rel = D.NE.relocs[segno]
    out = []
    i = lo
    while i < hi - 6:
        size = None
        if code[i] == 0x68 and code[i + 3] == 0x9a:
            r = rel.get(i + 4)
            if r and r['target'][:3] == ('seg', 1, 0x12E3):
                size = struct.unpack_from('<H', code, i + 1)[0]
        elif code[i] == 0x6a and code[i + 2] == 0x9a:
            r = rel.get(i + 3)
            if r and r['target'][:3] == ('seg', 1, 0x12E3):
                size = code[i + 1]
        if size is not None:
            names = []
            for j in range(i, min(i + 0x120, hi - 6)):
                if code[j:j + 4] == b'\x26\xc7\x47\x02':
                    v = struct.unpack_from('<H', code, j + 4)[0]
                    n = BYVT.get(v)
                    if n:
                        names.append(n)
            derived = max(names, key=lambda n: DEPTH.get(n, 0)) if names else None
            slot = None
            rows, _ = D.disasm_segment(segno, i, min(0x180, hi - i))
            hi_off = None
            for _, _, text, _ in rows:
                m = re.match(r'^mov word ptr es:\[bx \+ (0x[0-9a-f]+|\d+)\], dx$', text)
                if m:
                    hi_off = int(m.group(1), 0)
                    continue
                m = re.match(r'^mov word ptr es:\[bx \+ (0x[0-9a-f]+|\d+)\], ax$', text)
                if m and hi_off is not None and int(m.group(1), 0) + 2 == hi_off:
                    slot = int(m.group(1), 0)
                    break
            out.append((size, derived, slot))
            i += 6
            continue
        i += 1
    return out


def analyse():
    res = {}
    for name, c in CL.items():
        entry = {'size': c['size'], 'base': c['base'], 'fields': {}, 'members': []}
        if c['methods'] and c['owned'][0]:
            try:
                entry['fields'] = init_fields(c['methods'][0])
            except Exception:
                pass
        if len(c['methods']) > 1 and c['owned'][1]:
            try:
                entry['members'] = construct_members(c['methods'][1])
            except Exception:
                pass
        res[name] = entry
    return res


def base_extent(name, res):
    b = CL[name]['base']
    return CL[b]['size'] if b else 4


if __name__ == '__main__':
    res = analyse()
    total_known = total_own = 0
    for name in sorted(res, key=lambda n: (DEPTH.get(n, 0), n)):
        e = res[name]
        lo = base_extent(name, res)
        own = e['size'] - lo
        covered = sum(w for o, (w, _) in e['fields'].items() if o >= lo)
        total_known += min(covered, own)
        total_own += own
        flds = ' '.join(f"+{o:02X}:{'b' if w == 1 else 'w'}"
                        f"{'' if v is None else '=' + str(v)}"
                        for o, (w, v) in sorted(e['fields'].items()) if o >= lo)
        mem = ' '.join(f"+{o:02X}={n or '?'}({s})" if o is not None
                       else f"?={n or '?'}({s})" for s, n, o in e['members'])
        print(f"{name:<18s} size={e['size']:<5d} own={own:<4d} covered={covered:<4d} {flds}")
        if mem:
            print(f"{'':18s}   members: {mem}")
    print(f"\nfields recovered for {total_known}/{total_own} bytes of "
          f"class-declared storage")
