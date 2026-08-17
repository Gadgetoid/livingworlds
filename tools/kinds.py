#!/usr/bin/env python3
"""Extract each month's event-kind dispatch from cXxx::vf8.

Every month's vf8 calls cArtEvent::Kind (seg23:0795) and then switches on the
result. Borland 4.5 emits one of three shapes depending on how many and how
spread out the kinds are, and all three appear here:

  sparse table   mov cx, <count> ; mov bx, <table> ; mov ax, cs:[bx] ; ...
                 jmp cs:[bx + count*2]
                 -> `count` kinds followed by `count` near targets

  dense table    dec ax ; mov bx, ax ; cmp bx, <max> ; jbe hit ; jmp <default>
                 hit: add bx, bx ; jmp cs:[bx + <table>]
                 -> max+1 near targets indexed by kind-1; entries equal to
                    <default> are kinds the month does not handle

  compare chain  cmp ax, <kind> ; je <arm>            (few kinds)
                 cmp ax, <kind> ; jne skip ; jmp <arm>

Each arm constructs exactly one effect object. The last
`mov word ptr es:[bx+2], imm16` in the arm is that object's most-derived vtable;
an object's stored vptr points at slot 0, which is the descriptor address plus
eight, so the class is the recovered table's entry for `imm16 - 8`.

Every arm then hands the new object to one routine, and that call is where the
month's constants live: the class supplies the mechanism, the arm supplies the
numbers. The shape is always

    push <constants, right to left>
    push <object far pointer>
    lcall <class routine>            or  lcall [bx + 0xc], virtual slot 3

immediately after the arm's cGraphic::Attach. Arms that share a tail set their
arguments up and jump to another arm's call instead of emitting their own, so
the walk follows the closing jmp. Only `[bp+0x0E]` is 32 bits: cMonth::PumpEvents
(seg15:198F, the call at 0x1AC4) passes the scene clock as vf8's third argument
and every arm forwards it as a pair of pushes.
"""
import json
import os
import re
import struct
import sys

from capstone import Cs, CS_ARCH_X86, CS_MODE_16

TOOLS = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(TOOLS)
sys.path.insert(0, TOOLS)
from ne import NEFile  # noqa: E402

SPARSE = re.compile(rb'\xb9(..)\xbb(..)\x2e\x8b\x07', re.S)
DENSE = re.compile(rb'\x48\x8b\xd8(?:\x83\xfb(.)|\x81\xfb(..))\x76.\xe9(..)'
                   rb'\x03\xdb\x2e\xff\xa7(..)', re.S)
CHAIN_JE = re.compile(rb'\x3d(..)\x74(.)', re.S)
CHAIN_JNE = re.compile(rb'\x3d(..)\x75(.)\xe9(..)', re.S)
VPTR_STORE = b'\x26\xc7\x47\x02'

MD = Cs(CS_ARCH_X86, CS_MODE_16)

# The frames vf8 works from. `bp + 6` is the month, `bp + 0xa` the cArtEvent and
# `bp + 0xe` the scene clock; anything below bp is the arm's own temporaries,
# where the new object's far pointer lives.
FRAME = {6: 'month', 0xA: 'ev'}
NOW = ('param', 0x0E)
NOW_HI = ('param', 0x10)

MEM = re.compile(r'^(?:word ptr )?(es:)?\[b([px]) ([-+]) (\S+)\]$')
VSLOT = re.compile(r'^\[bx \+ (\S+)\]$')
SETUP = ('operator_new', 'ConstructObject', 'cGraphic::Attach',
         'rtl_push_unwind_frame', 'PushErrorFrame', 'rtl_setjmp')


def _int(text):
    return int(text, 16) if text.startswith('0x') else int(text)


def push_operand(ops, base):
    """One push, as (source, value). `base` is whatever the last `les bx` read."""
    m = MEM.match(ops)
    if not m:
        if re.match(r'^(0x[0-9a-f]+|\d+)$', ops):
            return ('imm', _int(ops))
        return ('reg', ops)
    disp = _int(m.group(4)) * (-1 if m.group(3) == '-' else 1)
    if m.group(2) == 'p':
        return ('param' if disp > 0 else 'local', disp)
    return (base or 'far', disp)


def call_target(ins, rel, names, methods):
    """What an arm calls, direct or through vtable slot 3."""
    for k in range(ins.address, ins.address + ins.size):
        r = rel.get(k)
        if r and r['target'][0] == 'seg':
            at = 'seg%d:%04X' % (r['target'][1], r['target'][2])
            return names.get(at, at)
    m = VSLOT.match(ins.op_str)
    if m and methods:
        slot = _int(m.group(1)) // 4
        if slot < len(methods):
            return names.get(methods[slot], methods[slot])
    return None


def call_args(seq):
    """A pushed sequence as a C argument list, the object's own pointer dropped.

    Pushes run right to left, so the last two are the far `this` and the rest
    read backwards. The scene clock is the only 32-bit argument."""
    if len(seq) < 2:
        return None
    rest = seq[:-2]
    out, i = [], len(rest) - 1
    while i >= 0:
        if i and rest[i] == NOW and rest[i - 1] == NOW_HI:
            out.append(('now', 0))
            i -= 2
            continue
        out.append(rest[i])
        i -= 1
    return out


def arm_load(b, rel, lo, hi, names, methods):
    """(routine, args) for the one call an arm hands its new object to.

    Walks from the top of the arm so the setup calls clear the pushes they
    consume, and follows the closing jmp for the arms that share a tail."""
    off, limit, hops = lo, hi, 0
    seq, base = [], None
    while off < limit:
        ins = next(MD.disasm(b[off:off + 16], off), None)
        if ins is None:
            off += 1
            continue
        off = ins.address + ins.size
        if ins.mnemonic == 'les' and ins.op_str.startswith('bx, '):
            m = MEM.match(ins.op_str[4:].replace('ptr ', ''))
            base = None
            if m and m.group(2) == 'p' and not m.group(1):
                disp = _int(m.group(4)) * (-1 if m.group(3) == '-' else 1)
                base = FRAME.get(disp, 'obj')
        elif ins.mnemonic == 'push':
            seq.append(push_operand(ins.op_str, base))
        elif ins.mnemonic in ('call', 'lcall'):
            name = call_target(ins, rel, names, methods)
            if name is None or name in SETUP:
                seq = []
                continue
            return name, call_args(seq)
        elif ins.mnemonic == 'jmp':
            m = re.match(r'^0x([0-9a-f]+)$', ins.op_str)
            if not m or not seq or hops >= 4:
                break
            off = int(m.group(1), 16)
            limit = min(off + 0x40, len(b))
            hops += 1
    return None, None


SLOT_STORE = b'\x26\x89\x47'          # mov word ptr es:[bx + disp8], ax
SLOT_STORE16 = b'\x26\x89\x87'        # ... + disp16, which is what 0x80 and up need


def arm_slot(b, lo, hi):
    """The cMonth field the arm parks its new object in.

    Every arm ends by storing the far pointer it just built into one of the
    month's own slots, `mov es:[bx+N+2], dx` then `mov es:[bx+N], ax`. cMonth
    itself is 116 bytes, so a subclass slot is always at 0x74 or above, and the
    low word of the pair is the smallest such offset in the arm. That slot is
    the month's whole notion of what is on screen: an arm overwrites it, so a
    second event of the same kind replaces the first rather than joining it.
    """
    return _lowest_field(b, lo, hi, (SLOT_STORE, SLOT_STORE16))


SLOT_PUSH = b'\x26\xff\x77'            # push word ptr es:[bx + disp8]
SLOT_PUSH16 = b'\x26\xff\xb7'          # ... + disp16


def _lowest_field(b, lo, hi, forms):
    """Smallest cMonth field offset touched by one of `forms` in [lo, hi).

    A disp8 is signed, so a field at 0x80 or above is emitted as a disp16. The
    first cut of this only decoded the disp8 form and so found two slots a month
    instead of eight.
    """
    best = None
    end = min(hi, len(b))
    for i in range(lo, end):
        off = None
        if b[i:i + 3] == forms[0] and i + 4 <= end and b[i + 3] >= 0x74:
            off = b[i + 3]
        elif b[i:i + 3] == forms[1] and i + 5 <= end:
            off = struct.unpack_from('<H', b, i + 3)[0]
        if off is not None and 0x74 <= off < 0x200:
            if best is None or off < best:
                best = off
    return best


def arm_list_slot(b, rel, lo, hi, names):
    """The month field a list-holding arm appends into.

    Those arms never store the object in a field of their own: they hand it to
    one of the month's cLists, so the field is the one pushed last before that
    cList::Append. Taking the lowest field pushed anywhere in the arm reads the
    tail that the highest-numbered arm shares with the rest of the switch,
    which is how March's storm clouds and February's kind 44 both landed in
    slot 0x74 and collided with those months' cStars.
    """
    end = min(hi, len(b))
    for i in range(lo, max(lo, end - 4)):
        if b[i] != 0x9A:
            continue
        r = rel.get(i + 1)
        if not r or r['target'][0] != 'seg':
            continue
        at = 'seg%d:%04X' % (r['target'][1], r['target'][2])
        if names.get(at) != 'cList::Append':
            continue
        return _lowest_field(b, lo, i, (SLOT_PUSH, SLOT_PUSH16))
    return None


def draw_order(b, lo, hi):
    """The month field offsets cXxx::vf6 touches, in the order it touches them.

    vf6 is a flat hand-written sequence of null-checked draws, not a loop over a
    container, so the order the fields appear in is the z-order: the last one
    drawn is the one on top. Nothing else in the port knows this, and drawing in
    event order instead composites in an order the engine never used.

    A slot is a far pointer, so vf6 touches both its halves; the caller keeps
    only the offsets that are slots some arm writes, which drops the high
    halves. Filtering on four-byte alignment from 0x74 does the same job for
    most months and the wrong job for September, whose lists are at +82, +86
    and +92.

    `hi` has to be the end of vf6 and not a fixed window. cJun::vf6 is 47
    bytes and draws one slot; a 0x400 window ran on into cJun::vf9 and picked
    up the firefly list, which vf6 never draws because cFireFly paints itself
    during the update half of the frame.
    """
    out, end = [], min(hi, len(b))
    for i in range(lo, end):
        off = None
        if (b[i:i + 3] in (b'\x26\x8b\x47', SLOT_PUSH) and i + 4 <= end
                and b[i + 3] >= 0x74):
            off = b[i + 3]
        elif b[i:i + 3] in (b'\x26\x8b\x87', SLOT_PUSH16) and i + 5 <= end:
            off = struct.unpack_from('<H', b, i + 3)[0]
        if off is not None and 0x74 <= off < 0x200 and off not in out:
            out.append(off)
    return out


STENCIL_PUSH = b'\x26\xff\x77\x46\x26\xff\x77\x44\x68'


def month_stencil(b, lo, hi):
    """The section 0 id the month's vf7 loads into cMonth+0x44.

    Ten months load `month*1000 + 2`, the sky stencil that cCloud, cStars,
    cMoon and cTMOver mask against. June loads 6105, one of cFairy's own
    stage stencils, because June has no sky effects and cFairy reuses the
    field. April and May load nothing at all, so their +0x44 stays the empty
    image cMonth::CreateMembers built and nothing is masked.
    """
    for i in range(lo, min(hi, len(b)) - 10):
        if b[i:i + 9] == STENCIL_PUSH:
            return struct.unpack_from('<H', b, i + 9)[0]
    return 0


def class_table():
    with open(os.path.join(TOOLS, 'classes.json')) as fh:
        raw = json.load(fh)
    items = raw.values() if isinstance(raw, dict) else raw
    out = {}
    for c in items:
        vt = c.get('vtable')
        if vt is None:
            continue
        out[(vt if isinstance(vt, int) else int(vt, 16)) + 8] = c['name']
    return out


def month_vf8(names):
    out = {}
    for addr, name in names.items():
        m = re.match(r'^c([A-Z][a-z]{2})::vf8$', name)
        if m:
            seg, off = addr.split(':')
            out[m.group(1)] = (int(seg[3:]), int(off, 16))
    return out


def dispatch(b, start, limit):
    """(kind, target) pairs plus the address the arms end before."""
    m = SPARSE.search(b, start, limit)
    if m:
        count = struct.unpack('<H', m.group(1))[0]
        table = struct.unpack('<H', m.group(2))[0]
        kinds = struct.unpack_from('<%dH' % count, b, table)
        targets = struct.unpack_from('<%dH' % count, b, table + count * 2)
        return list(zip(kinds, targets)), table

    m = DENSE.search(b, start, limit)
    if m:
        hi = m.group(1)[0] if m.group(1) else struct.unpack('<H', m.group(2))[0]
        default = m.end(3) + struct.unpack('<h', m.group(3))[0]
        table = struct.unpack('<H', m.group(4))[0]
        targets = struct.unpack_from('<%dH' % (hi + 1), b, table)
        pairs = [(i + 1, t) for i, t in enumerate(targets) if t != default]
        return pairs, table

    k = re.search(rb'\x83\xc4\x04\x3d', b[start:limit])
    if not k:
        return None, None
    pos = start + k.start() + 3
    pairs = []
    while pos < limit:
        m = CHAIN_JNE.match(b, pos) or CHAIN_JE.match(b, pos)
        if not m:
            break
        kind = struct.unpack('<H', m.group(1))[0]
        if m.re is CHAIN_JNE:
            target = m.end() + struct.unpack('<h', m.group(3))[0]
        else:
            target = m.end() + struct.unpack('<b', m.group(2))[0]
        pairs.append((kind, target))
        pos = m.end()
    return (pairs, limit) if pairs else (None, None)


def arg_str(arg):
    source, value = arg
    if source == 'imm':
        return str(value)
    if source == 'now':
        return 'now'
    return '%s+0x%02X' % (source, value) if value else source


def placement(routine, args):
    """The cTOver::Load shape, kept separate because tests cross-check it.

    The call is Load(id, mode), so the mode is the second argument and the
    first says where the id came from. cTMOver overrides slot 3 with the same
    signature; every other routine passes its own arguments and mode stays 0.
    """
    if routine not in ('cTOver::Load', 'cTMOver::Load') \
            or len(args) < 2 or args[1][0] != 'imm':
        return 0, '-'
    return args[1][1], 'imm' if args[0][0] == 'imm' else arg_str(args[0])


def classify(b, rel, pairs, end, byvt, classes, names):
    order = sorted(range(len(pairs)), key=lambda i: pairs[i][1])
    out = []
    for n, i in enumerate(order):
        lo = pairs[i][1]
        hi = pairs[order[n + 1]][1] if n + 1 < len(pairs) else end
        if hi <= lo:
            hi = min(lo + 0x300, len(b))
        win = b[lo:hi]
        vts = [struct.unpack_from('<H', win, j + 4)[0]
               for j in range(len(win) - 6) if win[j:j + 4] == VPTR_STORE]
        chain = list(dict.fromkeys(byvt.get(v, '%04X' % v) for v in vts))
        methods = classes.get(chain[-1], {}).get('methods', []) if chain else []
        routine, args = arm_load(b, rel, lo, hi, names, methods)
        slot = arm_slot(b, lo, hi)
        isList = slot is None
        if isList:
            slot = arm_list_slot(b, rel, lo, hi, names)
        out.append((pairs[i][0], lo, hi, chain, routine, args or [],
                    slot, isList))
    return sorted(out)


MONTHS = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
          'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec']


def emit_header(tables, orders, stencils, out):
    out.write('// Generated by tools/kinds.py from LVNGWRLD.SCR. Do not edit.\n')
    out.write('//\n// Each month\'s cXxx::vf8 switches on the event kind and each arm builds one\n')
    out.write('// effect object; this is that switch, with the class named by the vtable the\n')
    out.write('// arm stores. See tools/kinds.py for the three switch shapes Borland emits.\n')
    out.write('#pragma once\n\n#include <cstdint>\n\nnamespace lw::binary {\n\n')
    out.write('struct EventKind {\n    std::uint16_t kind;\n'
              '    std::uint16_t arm;      // offset in the month\'s segment\n'
              '    const char* effect;\n'
              '    std::uint16_t mode;     // cTOver::Load placement mode, 0 if not that shape\n'
              '    const char* placedBy;   // where the mode takes its id from\n'
              '    const char* routine;    // what the arm hands its new object to\n'
              '    const char* args;       // that call\'s argument list\n'
              '    std::uint16_t slot;     // the cMonth field the arm stores it in\n'
              '    std::uint8_t isList;    // the month keeps these in a cList\n};\n\n')
    out.write('struct MonthKinds {\n    const char* month;\n    const EventKind* kinds;\n'
              '    std::size_t count;\n'
              '    const std::uint16_t* order;   // cXxx::vf6 z-order, back to front\n'
              '    std::size_t orderCount;\n'
              '    std::uint16_t stencil;        // what vf7 loads into cMonth+0x44\n};\n\n')
    for name in MONTHS:
        seq = orders.get(name, [])
        out.write('inline constexpr std::uint16_t k%sOrder[] = {%s};\n'
                  % (name, ', '.join('0x%03X' % v for v in seq) or '0'))
    out.write('\n')
    for name in MONTHS:
        rows = tables.get(name, [])
        out.write('inline constexpr EventKind k%sKinds[] = {\n' % name)
        for kind, lo, _hi, chain, routine, args, slot, isList in rows:
            mode, ident = placement(routine, args)
            out.write('    {%2d, 0x%04X, "%s", %d, "%s", "%s", "%s", 0x%03X, %d},\n'
                      % (kind, lo, chain[-1] if chain else "?", mode, ident,
                         routine or "?", ', '.join(arg_str(a) for a in args),
                         slot or 0, 1 if isList else 0))
        out.write('};\n\n')
    out.write('inline constexpr MonthKinds kMonthKinds[12] = {\n')
    for name in MONTHS:
        out.write('    {"%s", k%sKinds, sizeof(k%sKinds) / sizeof(EventKind), '
                  'k%sOrder, sizeof(k%sOrder) / sizeof(std::uint16_t), %d},\n'
                  % (name, name, name, name, name, stencils.get(name, 0)))
    out.write('};\n\n}  // namespace lw::binary\n')


def main():
    with open(os.path.join(TOOLS, 'names.json')) as fh:
        names = json.load(fh)
    byvt = class_table()
    with open(os.path.join(TOOLS, 'classes.json')) as fh:
        classes = json.load(fh)
    f = NEFile(os.path.join(ROOT, 'LVNGWRLD.SCR'))

    wanted = month_vf8(names)
    if not wanted:
        print('no cXxx::vf8 named in names.json yet', file=sys.stderr)
        return 1

    with open(os.path.join(TOOLS, 'classes.json')) as fh:
        cls = json.load(fh)
    with open(os.path.join(TOOLS, 'functions.json')) as fh:
        sizes = {(fn['seg'], fn['off']): fn['size'] for fn in json.load(fh)}
    orders = {}
    tables = {}
    stencils = {}
    for month, (seg, off) in sorted(wanted.items()):
        b = f.segbytes(seg)
        pairs, end = dispatch(b, off, min(off + 0x300, len(b)))
        rel = f.relocs[seg]
        tables[month] = (classify(b, rel, pairs, end, byvt, classes, names)
                         if pairs else [])
        slots = {row[6] for row in tables[month]}
        vf6 = cls['c' + month]['methods'][6]
        vseg, voff = int(vf6.split(':')[0][3:]), int(vf6.split(':')[1], 16)
        vend = voff + sizes.get((vseg, voff), 0x400)
        orders[month] = [o for o in draw_order(f.segbytes(vseg), voff, vend)
                         if o in slots]
        vf7 = cls['c' + month]['methods'][7]
        lseg, loff = int(vf7.split(':')[0][3:]), int(vf7.split(':')[1], 16)
        stencils[month] = month_stencil(
            f.segbytes(lseg), loff, loff + sizes.get((lseg, loff), 0x400))

    if '--header' in sys.argv:
        with open(os.path.join(ROOT, 'include', 'lw', 'kinds.hpp'), 'w') as fh:
            emit_header(tables, orders, stencils, fh)
        print('wrote include/lw/kinds.hpp')
        return 0

    for month in MONTHS:
        seg, off = wanted[month]
        print('c%s::vf8  seg%d:%04X' % (month, seg, off))
        if not tables[month]:
            print('  dispatch not recognised')
        for kind, lo, hi, chain, routine, args, slot, isList in tables[month]:
            print('  kind %2d  arm %04X..%04X  slot %s  %-9s %s(%s)'
                  % (kind, lo, hi, ('%s0x%02X' % ('L' if isList else '+', slot))
                     if slot else '  -  ',
                     chain[-1] if chain else '?', routine or '?',
                     ', '.join(arg_str(a) for a in args)))
    return 0


if __name__ == '__main__':
    sys.exit(main())
