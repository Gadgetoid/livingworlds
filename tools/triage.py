#!/usr/bin/env python3
"""Split discovered function starts into code, trivial stubs and unwind tables.

`nedis.py` seeds function starts from far-pointer relocations and near-call
targets, which is what took the visible count from about 500 to 1075. Both
seeds also fire on Borland's local-object destructor unwind tables, which sit
between functions and are pointed at from within the function they belong to.
So a third of the 1075 "functions" are not code, and counting them as unread
work overstates what is left by a factor of three.

An unwind table is a run of records, each

    +0x00  far pointer to the destructor, relocated
    +0x04  bp-relative offset of the local object, negative
    +0x06  scope id, and 0xFFFF for no enclosing scope

emitted after the `retf` of the function that owns the locals and before the
next function's prologue. The far pointers land on destructors: seg3:13C9 and
seg3:141B, the two do-nothing ones, take 41 of the 378 tables between them.

Borland's far prologue is `mov ax, ss; nop` (8C D0 90), with `inc bp; push bp;
mov bp, sp` following when the function has a frame. A DGROUP-relative variant
opens `mov ax, ds` instead, which segment 4 uses. That opening is the
classifier.

Ten entries are a table with a real function behind it, because the function is
only ever reached through a vtable slot the seeding did not resolve, so no seed
landed on its true start. `--split` prints the corrected starts. Two of them,
seg19:0024 and seg19:05EF, are among the largest functions in the binary.
"""
import collections
import json
import os
import struct
import sys

from ne import NEFile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
FAR_PROLOGUE = b'\x8c\xd0\x90'
DS_PROLOGUE = b'\x8c\xd8\x90'
PROLOGUES = (FAR_PROLOGUE, DS_PROLOGUE, b'\x45\x55\x8b\xec', b'\x55\x8b\xec')
STUB_LIMIT = 16
RETURNS = (0xC3, 0xCB, 0xC2, 0xCA)


def call_targets(ne, functions):
    """Every address reached by a near call or a relocated far call.

    It has to be a call and not any relocation: a function points at its own
    unwind table with `mov bx, <table>`, so counting every relocation target
    would make every table look like code.
    """
    out = set()
    for seg in {fn['seg'] for fn in functions}:
        body = ne.segbytes(seg)
        for offset, reloc in ne.relocs[seg].items():
            target = reloc['target']
            if target[0] == 'seg' and offset and body[offset - 1] == 0x9A:
                out.add((target[1], target[2]))
        for i in range(len(body) - 2):
            if body[i] == 0xE8:
                delta = struct.unpack_from('<h', body, i + 1)[0]
                out.add((seg, i + 3 + delta))
    return out


def classify(body, called, heads_reloc=False):
    if any(body.startswith(p) for p in PROLOGUES):
        return 'stub' if len(body) <= STUB_LIMIT else 'code'
    if body[:1] in (b'\xc3', b'\xcb'):
        return 'stub'
    # Every unwind record opens with the relocated far pointer to the
    # destructor, so a span that starts on a fixup and has no prologue is a
    # table however it got seeded. Without this a stray 0xE8 in the record
    # above it is enough to make it look called, and therefore like code.
    if heads_reloc:
        return 'table'
    # The runtime helpers in segment 1 are hand-written assembly with no C
    # prologue: seg1:114A is the 32-bit unsigned shift EngineTick divides by,
    # and seg1:105B is a three-instruction thunk that does not even return.
    # Nothing calls an unwind table, so being a call target settles it.
    if called or any(b in RETURNS for b in body):
        return 'code'
    return 'table'


def triage(ne, functions):
    called = call_targets(ne, functions)
    out = collections.defaultdict(list)
    for fn in functions:
        body = ne.segbytes(fn['seg'])[fn['off']:fn['off'] + fn['size']]
        heads = fn['off'] in ne.relocs[fn['seg']]
        out[classify(body, (fn['seg'], fn['off']) in called, heads)].append(fn)
    return out


def buried_starts(ne, functions):
    """Entries that open as a table with a real function behind them."""
    out = []
    for fn in functions:
        body = ne.segbytes(fn['seg'])[fn['off']:fn['off'] + fn['size']]
        if any(body.startswith(p) for p in PROLOGUES):
            continue
        at = body.find(FAR_PROLOGUE)
        if at > 0:
            out.append((fn['seg'], fn['off'] + at, fn['size'] - at))
    return out


def main():
    ne = NEFile(os.path.join(ROOT, 'LVNGWRLD.SCR'))
    with open(os.path.join(ROOT, 'tools', 'functions.json')) as fh:
        functions = json.load(fh)
    with open(os.path.join(ROOT, 'tools', 'names.json')) as fh:
        names = json.load(fh)

    groups = triage(ne, functions)
    buried = buried_starts(ne, groups['table'])

    print('%-8s %5s %9s %8s' % ('', 'count', 'bytes', 'unread'))
    for kind in ('code', 'stub', 'table'):
        fns = groups[kind]
        unread = sum(1 for fn in fns
                     if 'seg%d:%04X' % (fn['seg'], fn['off']) not in names)
        print('%-8s %5d %9d %8d'
              % (kind, len(fns), sum(fn['size'] for fn in fns), unread))
    print('%d undiscovered function starts buried behind tables' % len(buried))

    if '--split' in sys.argv:
        for seg, off, size in sorted(buried, key=lambda b: -b[2]):
            print('seg%d:%04X %5d' % (seg, off, size))

    if '--list' in sys.argv:
        for fn in sorted(groups['code'], key=lambda f: -f['size']):
            key = 'seg%d:%04X' % (fn['seg'], fn['off'])
            if key not in names:
                print('%-12s %5d' % (key, fn['size']))
    return 0


if __name__ == '__main__':
    sys.exit(main())
