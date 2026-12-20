"""Audit INT8: compare the field lists of Remaining7, Remaining8, Remaining9 (text level).
Usage: python3 -I fields.py <package dir>"""
import re, sys
from pathlib import Path

root = Path(sys.argv[1])

def fields(fname, sname):
    txt = (root / fname).read_text()
    m = re.search(r'^structure ' + sname + r' : Prop where\n(.*?)\n\n', txt, re.S | re.M)
    body = m.group(1)
    # strip doc comments
    body_nodoc = re.sub(r'/--.*?-/', '', body, flags=re.S)
    out = []
    cur = None
    for line in body_nodoc.split('\n'):
        mm = re.match(r'^  (\w+) : (.*)$', line)
        if mm:
            cur = [mm.group(1), mm.group(2)]
            out.append(cur)
        elif line.strip():
            cur[1] += ' ' + line.strip()
    return [(n, ' '.join(t.split())) for n, t in out]

r7 = fields('F12S/Remaining7.lean', 'Remaining7')
r8 = fields('F12S/Remaining8.lean', 'Remaining8')
r9 = fields('F12S/Remaining9.lean', 'Remaining9')
print('counts', len(r7), len(r8), len(r9))
r7m = [f for f in r7 if f[0] != 'c12_55f']
print('R8 == R7 minus c12_55f (names, types, order):', r8 == r7m)
for a, b in zip(r7m, r8):
    if a != b:
        print('  DIFF', a, b)
d = []
for k, (a, b) in enumerate(zip(r8, r9)):
    if a != b:
        d.append(k)
        print(f'R8/R9 position {k}:\n  R8 {a[0]} : {a[1]}\n  R9 {b[0]} : {b[1]}')
print('R8/R9 differing positions:', d, '; same length:', len(r8) == len(r9))
print('R8 names:', [n for n, _ in r8])
