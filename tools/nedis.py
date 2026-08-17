"""Annotated 16-bit disassembly of LVNGWRLD.SCR.

Usage:
  nedis.py <seg>[:<off>] [len]   disassemble
  nedis.py -a                    write disasm/segNN.asm for every segment
  nedis.py -x <seg:off>          list callers of an address
  nedis.py -f                    list discovered function starts
  nedis.py -s <text>             find data-segment strings matching text
"""
import json, os, re, struct, sys
from capstone import Cs, CS_ARCH_X86, CS_MODE_16
from ne import NEFile, target_str

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
NE = NEFile(os.path.join(ROOT, 'LVNGWRLD.SCR'))
DSEG = NE.autodata
DBLOB = NE.segbytes(DSEG)

def _load(name):
    p = os.path.join(ROOT, 'tools', name)
    return json.load(open(p)) if os.path.exists(p) else {}

SYMBOLS = _load('symbols.json')
SYMBOLS.update(_load('names.json'))
CLASSES = _load('classes.json')

for _o, _n in NE.exports.items():
    if _o in NE.entries:
        _s, _f = NE.entries[_o]
        SYMBOLS.setdefault(f'seg{_s}:{_f:04X}', _n)

MD = Cs(CS_ARCH_X86, CS_MODE_16)


def sym(seg, off):
    return SYMBOLS.get(f'seg{seg}:{off:04X}')


def label(seg, off):
    s = sym(seg, off)
    return s if s else f'seg{seg}:{off:04X}'


def dstring(off):
    """Printable NUL-terminated string living at DS:off, or None."""
    if not (0 <= off < len(DBLOB)):
        return None
    end = DBLOB.find(b'\0', off)
    if end < 0 or end - off > 200 or end - off < 3:
        return None
    s = DBLOB[off:end]
    if not all(0x20 <= c < 0x7F or c in (9, 10, 13) for c in s):
        return None
    return s.decode('latin1')


def function_starts():
    """Seed set: everything anyone takes the address of, or transfers control to.

    Far pointers in relocations find every function reached through a vtable or
    from another segment. They do not find a function only ever reached by a
    near call inside its own segment, and Borland emits plenty of those: the
    routine that applies a time to a scene is one. Near call targets are
    therefore seeded too, which is the difference between seeing a segment's
    functions and seeing most of them.
    """
    starts = {n: set() for n in range(1, NE.nseg + 1)}
    for segno in range(1, NE.nseg + 1):
        for off, r in NE.relocs[segno].items():
            t = r['target']
            if t[0] == 'seg' and NE.seg(t[1])['code']:
                starts[t[1]].add(t[2])
    for segno in range(1, NE.nseg + 1):
        if NE.seg(segno)['data']:
            continue
        code = NE.segbytes(segno)
        rel = NE.relocs[segno]
        for i in range(len(code) - 3):
            if code[i] != 0xE8 or i in rel:            # near call rel16
                continue
            disp = struct.unpack_from('<h', code, i + 1)[0]
            tgt = (i + 3 + disp) & 0xFFFF
            # Borland precedes a near call with `push cs` for a far-model call.
            if tgt < len(code) and (i == 0 or code[i-1] == 0x0E or code[i-1] == 0x90):
                starts[segno].add(tgt)
    for seg, off in NE.entries.values():
        if seg and NE.seg(seg)['code']:
            starts[seg].add(off)
    cs, ip = NE.csip >> 16, NE.csip & 0xFFFF
    if cs:
        starts[cs].add(ip)
    split_unwind_tables(starts)
    return starts


PROLOGUES = (b'\x8c\xd0\x90', b'\x8c\xd8\x90', b'\x45\x55\x8b\xec', b'\x55\x8b\xec')


def split_unwind_tables(starts):
    """Seed the function hiding behind a Borland unwind table.

    A table sits between two functions and the function that owns the locals
    points at it, so a relocation seed can land on the table rather than on the
    next function. The span then merges the two and the function's own start is
    never discovered, which is how ten of them went unread: seg19:0024 and
    seg23:0024 are among the largest routines in the image. Where a seeded span
    does not open with a prologue but contains one, that prologue is a start.
    """
    for segno, offsets in starts.items():
        if NE.seg(segno)['data']:
            continue
        code = NE.segbytes(segno)
        ordered = sorted(offsets)
        for i, lo in enumerate(ordered):
            hi = ordered[i + 1] if i + 1 < len(ordered) else len(code)
            body = code[lo:hi]
            if not any(body.startswith(p) for p in PROLOGUES):
                at = body.find(PROLOGUES[0])
                if at > 0:
                    offsets.add(lo + at)
            # The same span can hold a second function that nothing references,
            # sitting straight after the first one's `retf`. A prologue in that
            # position is a start; a prologue anywhere else could be data.
            for k in range(len(body) - 4):
                if body[k] in (0xC3, 0xCB) and body[k + 1:k + 4] in PROLOGUES[:2]:
                    offsets.add(lo + k + 1)


FUNCS = function_starts()
IMM = re.compile(r'0x([0-9a-f]+)')
FLOW = re.compile(r'^(j\w+|call|lcall|loop\w*)\s')


def disasm_segment(segno, start=0, length=None):
    code = NE.segbytes(segno)
    rel = NE.relocs[segno]
    end = len(code) if length is None else min(len(code), start + length)
    rows, targets = [], set()
    off = start
    while off < end:
        ins = next(MD.disasm(code[off:off + 16], off), None)
        if ins is None:
            rows.append((off, 1, f'db 0x{code[off]:02x}', ''))
            off += 1
            continue
        text = f'{ins.mnemonic} {ins.op_str}'.rstrip()
        notes = []
        for k in range(ins.address, ins.address + ins.size):
            if k in rel:
                r = rel[k]
                t = r['target']
                name = label(t[1], t[2]) if t[0] == 'seg' else target_str(t)
                # A SEG16 fixup patches only the segment number. The offset in
                # the record still names the symbol, but nothing transfers
                # control there, and annotating it like a FAR48 target reads as
                # a call that does not exist. There are 103 of these.
                if r['type'] == 'SEG16':
                    name = 'SEG ' + name
                notes.append(('+ ' if r['additive'] else '') + name)
        if not notes:
            for m in IMM.finditer(ins.op_str):
                s = dstring(int(m.group(1), 16))
                if s:
                    notes.append('"%s"' % s.replace('\r', '\\r').replace('\n', '\\n'))
        if FLOW.match(text):
            m = re.search(r'\s0x([0-9a-f]+)$', text)
            if m and ins.mnemonic != 'lcall':
                targets.add(int(m.group(1), 16))
        rows.append((ins.address, ins.size, text, '; ' + '  '.join(notes) if notes else ''))
        off = ins.address + ins.size
    return rows, targets


def write_listing(segno, path):
    rows, targets = disasm_segment(segno)
    s = NE.seg(segno)
    with open(path, 'w') as f:
        kind = 'DATA' if s['data'] else 'CODE'
        f.write(f'; ================ SEGMENT {segno} ({kind}) '
                f'len=0x{s["len"]:X} file=0x{s["file"]:X} ================\n')
        for addr, size, text, note in rows:
            if addr in FUNCS[segno]:
                name = sym(segno, addr)
                f.write(f'\n;--- {name or f"sub_{segno}_{addr:04X}"} '
                        f'(seg{segno}:{addr:04X}) ' + '-' * 30 + '\n')
            elif addr in targets:
                f.write(f'L_{addr:04X}:\n')
            f.write(f'  {addr:04X}  {text:<40s}{note}\n')


def callers(seg, off):
    """Every reference to an address, each said to be a call or not.

    Taking a function's address is not calling it, and the two look identical
    in a relocation record. A far call is `9A` with a FAR48 fixup on its
    operand; a SEG16 fixup patches only a segment number and transfers control
    nowhere. Near calls carry no relocation at all, so a function reached only
    by one used to come back from here with no callers listed.
    """
    out = []
    for s in range(1, NE.nseg + 1):
        for o, r in sorted(NE.relocs[s].items()):
            t = r['target']
            if t[0] != 'seg' or t[1] != seg or t[2] != off:
                continue
            code = NE.segbytes(s)
            call = (r['type'] == 'FAR48' and o and code[o - 1] == 0x9A)
            out.append((s, o, 'call' if call else 'ref ' + r['type']))
    if NE.seg(seg)['code']:
        code = NE.segbytes(seg)
        for i in range(len(code) - 2):
            if code[i] == 0xE8 and i + 3 + struct.unpack_from('<h', code, i + 1)[0] == off:
                out.append((seg, i, 'near call'))
    return sorted(out)


def main():
    a = sys.argv[1:]
    if not a:
        print(__doc__)
        return
    if a[0] == '-a':
        os.makedirs(os.path.join(ROOT, 'disasm'), exist_ok=True)
        for n in range(1, NE.nseg + 1):
            p = os.path.join(ROOT, 'disasm', f'seg{n:02d}.asm')
            write_listing(n, p)
            print(p)
        return
    if a[0] == '-f':
        out = []
        for segno in range(1, NE.nseg + 1):
            if NE.seg(segno)['data']:
                continue
            offsets = sorted(FUNCS[segno])
            end = len(NE.segbytes(segno))
            for i, off in enumerate(offsets):
                nxt = offsets[i + 1] if i + 1 < len(offsets) else end
                out.append({'seg': segno, 'off': off, 'size': nxt - off,
                            'name': sym(segno, off) or ''})
        path = os.path.join(ROOT, 'tools', 'functions.json')
        with open(path, 'w') as fh:
            json.dump(out, fh)
        print(f'{path}: {len(out)} spans')
        return
    if a[0] == '-x':
        seg, off = a[1].replace('seg', '').split(':')
        seg, off = int(seg), int(off, 16)
        print(f'references to {label(seg, off)}:')
        for s, o, how in callers(seg, off):
            print(f'  seg{s}:{o:04X}  {how}')
        return
    if a[0] == '-f':
        for s in range(1, NE.nseg + 1):
            for o in sorted(FUNCS[s]):
                print(f'seg{s}:{o:04X}  {sym(s, o) or ""}')
        return
    if a[0] == '-s':
        pat = a[1].lower()
        for i in range(len(DBLOB)):
            s = dstring(i)
            if s and pat in s.lower():
                print(f'DS:{i:04X}  "{s}"')
        return
    spec = a[0].replace('seg', '')
    seg, _, off = spec.partition(':')
    seg = int(seg)
    off = int(off, 16) if off else 0
    ln = int(a[1], 0) if len(a) > 1 else 0x100
    rows, targets = disasm_segment(seg, off, ln)
    for addr, size, text, note in rows:
        mark = ''
        if addr in FUNCS[seg]:
            mark = f'  <<< {sym(seg, addr) or "sub_%d_%04X" % (seg, addr)}'
        elif addr in targets:
            mark = '  <<'
        print(f'{seg}:{addr:04X}  {text:<40s}{note}{mark}')


if __name__ == '__main__':
    main()
