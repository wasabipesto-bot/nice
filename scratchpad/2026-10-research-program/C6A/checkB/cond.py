# Referee B: Lemma 1.1(v)/1.2/3.2/4.1 side conditions for every canonical member, own code; head inequalities of Lemma 1.2.
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from rb import *
bad = []; n = 0
for k in range(22, int(sys.argv[1]) + 1):
    if k % 4 == 0: continue
    j = canon_j(k)
    if j is None: bad.append((k, 'no canonical')); continue
    P = params(k, j); n += 1
    p, s, m, b, cs, L, E = P['p'], P['s'], P['m'], P['b'], P['cstar'], P['L'], P['E']
    c = {'10S<4b': 10 * (s + 1 + 2 * cs) < 4 * b, '6(v0+m+1)<=5p': 6 * (P['v0'] + m + 1) <= 5 * p,
         'v2+m<p': P['v2'] + m < p, 'v1c-2(m-1)>=2': P['v1c'] - 2 * (m - 1) >= 2, 'o>=0': P['o'] >= 0,
         'z>=1': P['z'] >= 1, 'v0+v2+2>=p/6': 6 * (P['v0'] + P['v2'] + 2) >= p, 'v2>0': P['v2'] > 0,
         'e0 odd': P['e0'] % 2 == 1, 'steps>=s': P['e0'] + 66 >= s and P['e2'] + 66 >= s and P['e1'] + 30 >= s,
         'cstar>=2': cs >= 2}
    r = k % 4
    if r == 1: c['head'] = (cs + 2) ** 2 < b and (cs + 2) ** 3 < b
    if r == 3: c['head'] = cs ** 3 * p ** 6 >= b ** 7 and (cs + 2) ** 2 < b and (cs + 2) ** 3 < b * b
    if r == 2: c['head'] = cs ** 2 * p ** 4 >= b ** 5 and (cs + 2) ** 2 < b * b and cs ** 3 * p ** 6 >= b ** 7 and (cs + 2) ** 3 < b * b
    x = m ** 3 * 216 >= b and 27 * m ** 3 < 512 * b
    c['window'] = x
    for kk, v in c.items():
        if not v: bad.append((k, kk))
print(f"canonical members checked: {n} (k = 22..{sys.argv[1]}); failures: {bad}")
