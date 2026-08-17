"""Recover Borland C++ 16-bit RTTI type descriptors and vtables from the NE image.

A Borland `__tpdsc__` record is laid out (all little-endian words):

    +0x00  object size in bytes
    +0x02  kind/flags
    +0x04  offset of the NUL-terminated class name, relative to the record
    ...
    +0x24  total record length (records are emitted contiguously)

The name offset at +0x04 is the reliable signature: it is the only field whose
value is fully determined by the record's own position.
"""
import json, os, re, struct, sys
from ne import NEFile, target_str

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
NAME_RE = re.compile(rb'(c[A-Z][A-Za-z0-9_]{1,30})\x00')


def find_descriptors(ne):
    found = []
    for s in ne.segments:
        if not s['code']:
            continue
        segno = s['no']
        blob = ne.segbytes(segno)
        for m in NAME_RE.finditer(blob):
            npos = m.start()
            for d in range(max(0, npos - 0x80), npos):
                if struct.unpack_from('<H', blob, d)[0 if False else 0] is None:
                    continue
                if d + 6 > len(blob):
                    break
                if struct.unpack_from('<H', blob, d + 4)[0] == npos - d:
                    found.append({
                        'seg': segno,
                        'desc': d,
                        'name': m.group(1).decode(),
                        'size': struct.unpack_from('<H', blob, d)[0],
                        'kind': struct.unpack_from('<H', blob, d + 2)[0],
                        'reclen': struct.unpack_from('<H', blob, d + 0x24)[0] if d + 0x26 <= len(blob) else 0,
                        'words': [struct.unpack_from('<H', blob, d + o)[0]
                                  for o in range(0, min(0x26, len(blob) - d), 2)],
                        'relocs': {o - d: target_str(r['target'])
                                   for o, r in sorted(ne.relocs[segno].items())
                                   if d <= o < d + 0x40},
                    })
                    break
    return found


if __name__ == '__main__':
    ne = NEFile(os.path.join(ROOT, 'LVNGWRLD.SCR'))
    ds = find_descriptors(ne)
    print(f"{len(ds)} descriptors")
    for d in sorted(ds, key=lambda x: x['name']):
        w = ' '.join(f'{v:04X}' for v in d['words'])
        print(f"{d['name']:<18s} seg{d['seg']:<3d} @{d['desc']:04X} size={d['size']:<6d} "
              f"kind={d['kind']:04X} reclen={d['reclen']:<4d}")
        print(f"    words: {w}")
        if d['relocs']:
            print(f"    relocs: " + ', '.join(f"+{k:02X}={v}" for k, v in d['relocs'].items()))
