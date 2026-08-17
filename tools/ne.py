"""NE (Windows 3.x New Executable) loader with Win16 ordinal resolution."""
import os, re, struct

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TOOLS = os.path.join(ROOT, 'tools')

RELOC_KIND = {0: 'INTERNAL', 1: 'IMPORDINAL', 2: 'IMPNAME', 3: 'OSFIXUP'}
RELOC_TYPE = {0: 'LOBYTE', 2: 'SEG16', 3: 'FAR48', 5: 'OFF16', 11: 'OFF32', 13: 'FAR32'}


def _wine_spec(fn):
    m = {}
    for line in open(os.path.join(TOOLS, fn), encoding='utf-8', errors='replace'):
        mm = re.match(r'^(\d+)\s+(\S+)\s+(.*)$', line.strip())
        if not mm:
            continue
        rest = mm.group(3).split()
        while rest and rest[0].startswith('-'):
            rest.pop(0)
        if rest:
            m[int(mm.group(1))] = re.sub(r'\(.*', '', rest[0])
    return m


WIN16 = {
    'KERNEL':   _wine_spec('krnl386.exe16.spec'),
    'USER':     _wine_spec('user.exe16.spec'),
    'GDI':      _wine_spec('gdi.exe16.spec'),
    'SHELL':    _wine_spec('shell.dll16.spec'),
    'COMMDLG':  _wine_spec('commdlg.dll16.spec'),
    'MMSYSTEM': _wine_spec('mmsystem.dll16.spec'),
}
WIN16['KERNEL'].setdefault(113, '__AHSHIFT')
WIN16['KERNEL'].setdefault(114, '__AHINCR')


class NEFile:
    def __init__(self, path):
        self.path = path
        self.data = d = open(path, 'rb').read()
        if d[:2] != b'MZ':
            raise ValueError('not an MZ image')
        self.h = h = self.u32(0x3C)
        if d[h:h+2] != b'NE':
            raise ValueError('not an NE image')

        self.flags      = self.u16(h+0x0C)
        self.autodata   = self.u16(h+0x0E)
        self.heap       = self.u16(h+0x10)
        self.stack      = self.u16(h+0x12)
        self.csip       = self.u32(h+0x14)
        self.sssp       = self.u32(h+0x18)
        self.nseg       = self.u16(h+0x1C)
        self.nmod       = self.u16(h+0x1E)
        self.align      = 1 << (self.u16(h+0x32) or 9)

        self._load_modules()
        self._load_segments()
        self._load_entries()
        self._load_names()
        self._load_relocs()

    def u8(self, o):  return self.data[o]
    def u16(self, o): return struct.unpack_from('<H', self.data, o)[0]
    def u32(self, o): return struct.unpack_from('<I', self.data, o)[0]
    def i16(self, o): return struct.unpack_from('<h', self.data, o)[0]

    def _pstr(self, o):
        n = self.data[o]
        return self.data[o+1:o+1+n].decode('latin1')

    def _load_modules(self):
        h = self.h
        self.modtab = h + self.u16(h+0x28)
        self.imptab = h + self.u16(h+0x2A)
        self.modules = [self._pstr(self.imptab + self.u16(self.modtab + i*2))
                        for i in range(self.nmod)]

    def _load_segments(self):
        h = self.h
        base = h + self.u16(h+0x22)
        self.segments = []
        for i in range(self.nseg):
            sect, length, flags, minalloc = struct.unpack_from('<HHHH', self.data, base + i*8)
            self.segments.append({
                'no': i+1,
                'file': sect * self.align,
                'len': length or (0x10000 if sect else 0),
                'flags': flags,
                'minalloc': minalloc or 0x10000,
                'data': flags & 1,
                'code': not (flags & 1),
            })

    def seg(self, n):
        return self.segments[n-1]

    def segbytes(self, n):
        s = self.seg(n)
        return self.data[s['file']:s['file']+s['len']]

    def _load_entries(self):
        h = self.h
        p = h + self.u16(h+4)
        end = p + self.u16(h+6)
        self.entries = {}
        ordinal = 1
        while p < end:
            cnt, typ = self.data[p], self.data[p+1]
            p += 2
            if cnt == 0:
                break
            if typ == 0:
                ordinal += cnt
                continue
            for _ in range(cnt):
                if typ == 0xFF:
                    seg, off = self.data[p+3], self.u16(p+4)
                    p += 6
                else:
                    seg, off = typ, self.u16(p+1)
                    p += 3
                self.entries[ordinal] = (seg, off)
                ordinal += 1

    def _load_names(self):
        h = self.h
        self.exports = {}
        self.module_name = None
        self.description = None
        for start, end, is_res in ((h + self.u16(h+0x26), None, True),
                                   (self.u32(h+0x2C), self.u32(h+0x2C) + self.u16(h+0x20), False)):
            p = start
            first = True
            while (end is None or p < end) and self.data[p]:
                n = self.data[p]
                name = self.data[p+1:p+1+n].decode('latin1')
                o = self.u16(p+1+n)
                if first:
                    if is_res: self.module_name = name
                    else:      self.description = name
                else:
                    self.exports[o] = name
                first = False
                p += 1 + n + 2

    def _load_relocs(self):
        self.relocs = {}
        for s in self.segments:
            n = s['no']
            self.relocs[n] = {}
            if not (s['flags'] & 0x100):
                continue
            p = s['file'] + s['len']
            count = self.u16(p)
            p += 2
            for _ in range(count):
                rtype = self.data[p]
                rflags = self.data[p+1]
                roff = self.u16(p+2)
                a = self.u16(p+4)
                b = self.u16(p+6)
                p += 8
                kind = rflags & 3
                additive = bool(rflags & 4)
                self.relocs[n][roff] = {
                    'type': RELOC_TYPE.get(rtype, str(rtype)),
                    'kind': RELOC_KIND[kind],
                    'additive': additive,
                    'a': a, 'b': b,
                    'target': self._reloc_target(kind, a, b),
                }

    def _reloc_target(self, kind, a, b):
        if kind == 0:
            if a == 0xFF:
                ent = self.entries.get(b & 0xFF)
                return ('seg', ent[0], ent[1]) if ent else ('entry', b & 0xFF, 0)
            return ('seg', a, b)
        if kind == 1:
            mod = self.modules[a-1]
            name = WIN16.get(mod, {}).get(b)
            return ('imp', mod, name or f'#{b}')
        if kind == 2:
            return ('imp', self.modules[a-1], self._pstr(self.imptab + b))
        return ('osfix', a, b)


def target_str(t):
    if t[0] == 'seg':   return f'seg{t[1]}:{t[2]:04X}'
    if t[0] == 'imp':   return f'{t[1]}.{t[2]}'
    if t[0] == 'entry': return f'ENTRY#{t[1]}'
    return f'OSFIX({t[1]},{t[2]})'
