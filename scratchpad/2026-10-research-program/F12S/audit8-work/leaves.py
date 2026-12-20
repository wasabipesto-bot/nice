"""Audit INT8: statements of the declarations of the sketch SmoothBig.lean against Smooth/Leaves.lean + Smooth/Big.lean
(token level, up to ':='), and the proved part of the sketch (tau27 ... c12_46_holds') verbatim.
Usage: python3 -I leaves.py <F12S dir>"""
import re, sys
from pathlib import Path

root = Path(sys.argv[1])
sk = (root / 'sketch/SmoothBig.lean').read_text()
lv = (root / 'conj12s/F12S/Smooth/Leaves.lean').read_text()
bg = (root / 'conj12s/F12S/Smooth/Big.lean').read_text()

def stmts(txt):
    out = {}
    for m in re.finditer(r'^theorem (\S+)(.*?):=', txt, re.S | re.M):
        out[m.group(1)] = ' '.join(m.group(2).split())
    return out

S = stmts(sk)
P = stmts(lv)
P.update(stmts(bg))
print('sketch declarations:', len(S), list(S))
leaves = [n for n in S if re.search(r'theorem ' + re.escape(n) + r'\b.*?:= by sorry', sk, re.S) and
          re.search(r'theorem ' + re.escape(n) + r'\b[^\n]*(\n[^\n]*)*?:= by sorry', sk)]
sorry_names = re.findall(r'^theorem (\S+)(?:(?!^theorem).)*?:= by sorry', sk, re.S | re.M)
print('sorry leaves in sketch:', len(sorry_names), sorry_names)
bad = 0
for n, s in S.items():
    if n not in P:
        print('MISSING in package:', n); bad += 1
    elif P[n] != s:
        print('DIFFERENT statement:', n, '\n  sketch ', s, '\n  package', P[n]); bad += 1
print('statements compared:', len(S), 'differences:', bad)
# proved part of the sketch: from "## The sign of τ" to the end of namespace, against Big.lean
a = sk[sk.index('/-! ## The sign of τ'):sk.rindex('end F12S.Round5B')]
b = bg[bg.index('/-! ## The sign of τ'):bg.rindex('end F12S.Smooth')]
print('proved part of sketch verbatim in Big.lean:', a == b)
extra = [n for n in stmts(lv) if n not in S]
print('helpers added in Leaves (not in sketch):', extra)
