#!/usr/bin/env python3
"""XII-16 test W5: Proposition 6 wall by wall on small bases, exhaustively: every digit x, q <= QMAX, tau the centred
residue, every divisor D < m.  rule_I / rule_H (wl.py) return the pairs (2r, 6r) / (r, 3r) or the translation case
exactly as in Proposition 6, under the inequalities its proof uses (r^2 |w| <= N/2, 6 r eps < 1; these follow from
N >= 2 (4|tau| + 2)^2 but are tested here in their own right, so that small N are included).  For every wall s in a
window the predicted collision is checked.  Separately counted: the cases with N >= 2 (4|tau| + 2)^2 (the hypothesis
of Proposition 6 as stated), where a rule must exist.
usage: w5_rules.py LO HI QMAX NW"""
import sys, random
from collections import defaultdict
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from wl import *

lo, hi, QMAX, NW = map(int, sys.argv[1:5])
random.seed(5)
st = defaultdict(lambda: [0, 0])
norule_under_hyp = 0
ex = {}
for m in range(lo, hi):
    b = m + 1
    for x in range(1, m):
        X = x ** 3
        for q in range(1, QMAX + 1):
            t = centred(q * X, m)
            if t == 0:
                continue
            z = (q * X - t) // m
            for D in divisors(m):
                if D == m:
                    continue
                N = m // D
                hyp = N >= 2 * (4 * abs(t) + 2) ** 2
                for typ in 'IH':
                    if typ == 'H' and (q * D) % 2 == 0:
                        continue
                    rule = rule_I(m, q, t, D) if typ == 'I' else rule_H(m, q, t, D)
                    if rule is None:
                        if hyp:
                            norule_under_hyp += 1
                        continue
                    W = walls(m, q, t, z, D, typ)
                    if W is None:
                        continue
                    qD = q * D
                    for _ in range(NW):
                        s = W[0] + W[1] * random.randrange(-2 * m, 2 * m)
                        if rule[0] == 'trans':
                            if typ == 'I':
                                c = s // 2
                                v = [Z(b, X, c - qD), Z(b, X, c + qD), Z(b, X, c + 3 * qD)]
                            else:
                                v = [Z(b, X, (s - qD) // 2), Z(b, X, (s + qD) // 2), Z(b, X, (s + 3 * qD) // 2)]
                            ok = v[0] == v[1] or v[1] == v[2]
                        else:
                            r = rule[1]
                            j1, j2 = (2 * r, 6 * r) if typ == 'I' else (r, 3 * r)
                            ok = pair_collides(b, X, q, D, s, j1) or pair_collides(b, X, q, D, s, j2)
                        key = (typ, rule[0] if rule[0] == 'trans' else ('r=1' if rule[1] == 1 else 'r>1'),
                               'N>=Nmin' if hyp else 'N<Nmin')
                        st[key][0] += 1
                        if not ok:
                            st[key][1] += 1
                            ex.setdefault(key, (m, x, q, t, D, s))
print("key (type, rule, hypothesis of Prop. 6): [walls tested, no collision]")
for k in sorted(st):
    print(k, st[k], ex.get(k, ''))
print("cases with N >= 2(4|tau|+2)^2 and no rule (must be 0):", norule_under_hyp)
