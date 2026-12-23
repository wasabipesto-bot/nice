# classcheck.py: compares fam6's per-class minima of Phi_p (per tau, level 6) with the member-level dual lines
# l_p(q) of evenlp.py (valid for every q by weak duality). Usage: python3 -I classcheck.py fam6_output...
import sys, re
sys.path.insert(0, '.')
from fractions import Fraction as Fr
import evenlp
q0 = Fr(10**6) + Fr(37, 100)
bad = 0; n = 0; cache = {}
for fn in sys.argv[1:]:
    for line in open(fn):
        if not line.startswith('CLS'): continue
        kv = dict(re.findall(r'(\w+)=(-?\d+)', line))
        b, d, w, x, y = (int(kv[k]) for k in ('b', 'd', 'w', 'x', 'y'))
        q = b // 2; dd = 'inf' if d == 0 else d
        key = (dd, w, x, y)
        if key not in cache: cache[key] = evenlp.family_line(6, dd, w, x, y, q0)[0]
        l = evenlp.peval(cache[key], q)
        if dd == 1 and x == y: l = min(l, 0)
        n += 1
        if int(kv['minPhi']) < l:
            bad += 1; print('VIOLATION', line.strip(), 'line value', l)
print(f"classes compared: {n}; violations: {bad}")
