#!/usr/bin/env python3
"""XII-16 test W2: Proposition 4 (two-pair criterion) and Corollary 5 on exact cube digits.
For every base in the list, every digit x, every q <= QMAX (tau = centred residue and, for a part of the cases, a
shifted representative), every divisor D < m, both wall types, a set of pair choices (j1, j2), and walls s in a
window: if pair_rule (Proposition 4) says "collision guaranteed", check it; otherwise record whether a collision
happened anyway (so that the table shows that the criterion can fail to hold AND that collisions then do fail).
Separately: Corollary 5 (a)-(e) with their stated hypotheses, and the two data statements that are NOT theorems:
[W-D] with q D = 2 and pairs (2, 4), and anything with q D = 1 and pairs (2, 4) / (1, 3).
usage: w2_criterion.py MODE ARGS
   range LO HI QMAX NW      every m in [LO, HI)
   list QMAX NW m1 m2 ...   the listed m"""
import sys, random
from collections import defaultdict
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from wl import *

random.seed(16)
PAIRS = {'I': [(2, 4), (2, 6), (2, 10), (4, 12), (6, 18), (4, 8)], 'H': [(1, 3), (1, 7), (3, 9), (1, 5), (3, 5)]}
st = defaultdict(lambda: [0, 0])      # key -> [walls, no collision]
ex = {}


def cor5(m, q, t, D, typ, j1, j2):
    """the hypotheses of Corollary 5 as stated in PROOF.md; returns the item letter or None."""
    qD = q * D
    a = abs(t)
    mm = Fr(m)
    if typ == 'I':
        if (j1, j2) == (2, 4) and qD >= 3 and 3 * D * a * (qD + 2 + Fr(2, m)) <= mm:
            return 'a'
        if (j1, j2) == (2, 6) and qD >= 2 and D * a * (4 * qD + 4 + Fr(4, m)) <= mm:
            return 'b'
        if (j1, j2) == (2, 10) and D * a * (12 * qD + 6 + Fr(6, m)) <= mm:
            return 'c'
    else:
        if (j1, j2) == (1, 3) and qD >= 3 and D * a * (qD + 2 + Fr(2, m)) <= mm:
            return 'd'
        if (j1, j2) == (1, 7) and D * a * (6 * qD + 4 + Fr(4, m)) <= mm:
            return 'e'
    return None


def run(ms, QMAX, NW):
    for m in ms:
        b = m + 1
        for x in range(1, m):
            X = x ** 3
            for q in range(1, QMAX + 1):
                t0 = centred(q * X, m)
                reps = [t0] if t0 else []
                if t0 and random.random() < 0.15:
                    reps.append(t0 + m if t0 < 0 else t0 - m)
                for t in reps:
                    z = (q * X - t) // m
                    for D in divisors(m):
                        if D == m:
                            continue
                        qD = q * D
                        for typ in 'IH':
                            W = walls(m, q, t, z, D, typ)
                            if W is None:
                                continue
                            for (j1, j2) in PAIRS[typ]:
                                guar = pair_rule(m, q, t, D, typ, j1, j2)
                                c5 = cor5(m, q, t, D, typ, j1, j2)
                                if c5 and not guar:
                                    st[('COR5-NOT-IMPLIED', c5)][0] += 1
                                for _ in range(NW):
                                    s = W[0] + W[1] * random.randrange(-3 * m, 3 * m)
                                    ok = pair_collides(b, X, q, D, s, j1) or pair_collides(b, X, q, D, s, j2)
                                    key = ('P4 guaranteed' if guar else 'P4 silent', typ, (j1, j2))
                                    st[key][0] += 1
                                    if not ok:
                                        st[key][1] += 1
                                        ex.setdefault(key, (m, x, q, t, D, s))
                                    if c5:
                                        k5 = ('Cor5', c5)
                                        st[k5][0] += 1
                                        if not ok:
                                            st[k5][1] += 1
                                            ex.setdefault(k5, (m, x, q, t, D, s))
                                    # the data statements
                                    if typ == 'I' and (j1, j2) == (2, 4) and 6 * abs(t) * q * D * D <= m:
                                        kd = ('[W-D] as in the data, qD=%s' % (qD if qD < 4 else '>=4'),)
                                        st[kd][0] += 1
                                        if not ok:
                                            st[kd][1] += 1
                                            ex.setdefault(kd, (m, x, q, t, D, s))
                                    if typ == 'H' and (j1, j2) == (1, 3) and 6 * abs(t) * q * D * D <= m:
                                        kd = ('[W-D half] as in the data, qD=%s' % (qD if qD < 3 else '>=3'),)
                                        st[kd][0] += 1
                                        if not ok:
                                            st[kd][1] += 1
                                            ex.setdefault(kd, (m, x, q, t, D, s))


mode = sys.argv[1]
if mode == 'range':
    lo, hi, QMAX, NW = map(int, sys.argv[2:6])
    run(range(lo, hi), QMAX, NW)
else:
    QMAX, NW = int(sys.argv[2]), int(sys.argv[3])
    run([int(a) for a in sys.argv[4:]], QMAX, NW)
print("key: [walls tested, walls with NO collision in either pair]   first example (m, x, q, tau, D, s)")
for k in sorted(st, key=str):
    print(k, st[k], ex.get(k, ''))
