"""Write docs/classes.md: every class, its layout facts and its virtual slots."""
import json, os
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
C = json.load(open(os.path.join(ROOT, 'tools', 'classes.json')))
S = json.load(open(os.path.join(ROOT, 'tools', 'symbols.json')))
os.makedirs(os.path.join(ROOT, 'docs'), exist_ok=True)
out = ['# Class reference\n',
       '\nRecovered from the Borland RTTI records and vtables in `LVNGWRLD.SCR`.\n',
       'Sizes are `sizeof` in the 16-bit build. Field offsets in the disassembly\n',
       'are four higher than the ported ones because of the `cObject` header.\n']
def kids(n):
    return sorted(k for k, v in C.items() if v['base'] == n)
def emit(n, depth=0):
    c = C[n]
    out.append(f"\n## {n}\n\n")
    out.append(f"- size `{c['size']}`, vtable `0x{int(c['vtable'],16):04X}`, "
               f"descriptor `{c['desc']}`\n")
    out.append(f"- base: `{c['base'] or '(root)'}`\n")
    if c['dtor']:
        out.append(f"- destructor: `{c['dtor']}`\n")
    if c['methods']:
        out.append('\n| slot | address | origin |\n|---|---|---|\n')
        for i, (m, own) in enumerate(zip(c['methods'], c['owned'])):
            note = 'declared here' if own else 'inherited'
            out.append(f"| vf{i} | `{m}` | {note} |\n")
    for k in kids(n):
        emit(k, depth+1)
for r in sorted(n for n, v in C.items() if not v['base']):
    emit(r)
open(os.path.join(ROOT, 'docs', 'classes.md'), 'w').write(''.join(out))
print('docs/classes.md')
