"""Build the class model: names, sizes, inheritance, vtables, virtual methods.

A vtable lives in the data segment and is laid out:

    +0x00  far pointer to the class __tpdsc__ record
    +0x04  four bytes of Borland bookkeeping
    +0x08  virtual slot 0, then one far pointer per slot

Slot 2 is the destructor, which is also named by the type descriptor, so the
descriptor-to-vtable match is exact rather than heuristic.
"""
import json, os, struct, sys
from ne import NEFile, target_str
from rtti import find_descriptors

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
VT_HEADER = 8


def build(ne):
    descs = find_descriptors(ne)
    by_addr = {(d['seg'], d['desc']): d for d in descs}

    for d in descs:
        d['base'] = None
        base_ref = d['relocs'].get(d['words'][5])
        if base_ref and base_ref.startswith('seg'):
            s, o = base_ref[3:].split(':')
            d['base_addr'] = (int(s), int(o, 16))
        else:
            d['base_addr'] = None
    for d in descs:
        b = by_addr.get(d['base_addr'])
        d['base'] = b['name'] if b and b['name'] != d['name'] else None
        d['depth'] = d['words'][13]
        dtor = d['relocs'].get(0x1E)
        d['dtor'] = dtor

    # --- locate vtables ---
    dseg = ne.autodata
    blob = ne.segbytes(dseg)
    rel = ne.relocs[dseg]
    offs = sorted(rel)

    vtables = {}
    for off in offs:
        t = rel[off]['target']
        if t[0] != 'seg':
            continue
        key = (t[1], t[2])
        d = by_addr.get(key)
        if d is None:
            continue
        # a vtable header points at the descriptor; walk the far-pointer run
        slots = []
        p = off + VT_HEADER
        while p in rel and rel[p]['target'][0] == 'seg':
            nxt = rel[p]['target']
            if (nxt[1], nxt[2]) in by_addr:
                break                      # start of the next vtable
            slots.append((nxt[1], nxt[2]))
            p += 4
        if not slots:
            continue
        vtables.setdefault(d['name'], []).append({
            'addr': off,
            'header': struct.unpack_from('<HH', blob, off + 4),
            'slots': slots,
        })

    classes = {}
    for d in descs:
        vts = vtables.get(d['name'], [])
        vt = max(vts, key=lambda v: len(v['slots'])) if vts else None
        classes[d['name']] = {
            'name': d['name'],
            'size': d['size'],
            'base': d['base'],
            'depth': d['depth'],
            'desc': f"seg{d['seg']}:{d['desc']:04X}",
            'dtor': d['dtor'],
            'vtable': f"{vt['addr']:04X}" if vt else None,
            'vt_header': vt['header'] if vt else None,
            'methods': [f"seg{s}:{o:04X}" for s, o in vt['slots']] if vt else [],
        }
    return classes


def annotate_ownership(classes):
    """Mark each virtual slot as declared here or inherited from a base."""
    for c in classes.values():
        base = classes.get(c['base'])
        c['owned'] = []
        for i, m in enumerate(c['methods']):
            inherited = base and i < len(base['methods']) and base['methods'][i] == m
            c['owned'].append(not inherited)
    return classes


def symbol_table(classes):
    """address -> best name, preferring the class that declares the slot."""
    syms = {}
    for c in sorted(classes.values(), key=lambda x: x['depth']):
        for i, m in enumerate(c['methods']):
            if c['owned'][i] and m not in syms:
                syms[m] = f"{c['name']}::vf{i}"
    for c in classes.values():
        for i, m in enumerate(c['methods']):
            syms.setdefault(m, f"{c['name']}::vf{i}")
        if c['dtor']:
            syms.setdefault(c['dtor'], f"{c['name']}::~{c['name']}")
    return syms


if __name__ == '__main__':
    ne = NEFile(os.path.join(ROOT, 'LVNGWRLD.SCR'))
    classes = annotate_ownership(build(ne))
    json.dump(classes, open(os.path.join(ROOT, 'tools', 'classes.json'), 'w'), indent=1)
    syms = symbol_table(classes)
    json.dump(syms, open(os.path.join(ROOT, 'tools', 'symbols.json'), 'w'), indent=1)

    roots = [c for c in classes.values() if not c['base']]
    def show(c, ind=0):
        v = c['vtable'] or '----'
        n = len(c['methods'])
        print(f"{'  '*ind}{c['name']:<18s} size={c['size']:<5d} vt={v} slots={n}")
        for k in sorted(classes.values(), key=lambda x: x['name']):
            if k['base'] == c['name']:
                show(k, ind+1)
    for r in sorted(roots, key=lambda x: x['name']):
        show(r)
    print(f"\n{len(classes)} classes, {len(syms)} named virtual methods")
