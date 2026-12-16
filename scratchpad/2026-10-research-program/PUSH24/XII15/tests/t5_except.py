#!/usr/bin/env python3
"""XII-15 test 5: exact ends of the exceptional unit digits E(m) of Theorem S(b), and of x = 1, m - 1 (Lemma T).

E1: 9 | m:   x = m/3 +- 1, 2m/3 +- 1
E2: 4 | m:   x = m/2 +- 1
E3a: 27 | m: x = +-1 + a m/9, a in {1,2,4,5,7,8}
E3b: 3 || m: x = Z + a m/3 (Z = +-1, a in {1,2}) with a m/3 = Z (mod 3)
For every m in a range (and random large m) with the divisibility, J(x) and K(x) exactly ([C12] definitions), capped at
ceil(m/10) + 1.  Reported: the largest end/ceil(m/10) and the largest end/sqrt(m) per class.  This is evidence about
the digits the theorem does NOT exclude; it is not part of any proof.
Usage: t5_except.py [mmax_all] [nrandom] [seed]
"""
import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from math import gcd, sqrt
from t4_data import J_end, K_end

def exceptional(m):
    out = []
    if m % 9 == 0:
        out += [('E1', m // 3 + 1), ('E1', m // 3 - 1), ('E1', 2 * m // 3 + 1), ('E1', 2 * m // 3 - 1)]
    if m % 4 == 0:
        out += [('E2', m // 2 + 1), ('E2', m // 2 - 1)]
    if m % 27 == 0:
        for a in (1, 2, 4, 5, 7, 8):
            out += [('E3a', a * m // 9 + 1), ('E3a', a * m // 9 - 1)]
    if m % 3 == 0 and m % 9 != 0:
        for Z in (1, -1):
            for a in (1, 2):
                if (a * (m // 3) - Z) % 3 == 0: out.append(('E3b', Z + a * m // 3))
    return [(c, x) for (c, x) in out if 1 <= x < m and gcd(x, m) == 1]

def run(ms, tag):
    stat = {}
    for m in ms:
        cap = -(-m // 10) + 1
        for (c, x) in exceptional(m) + [('T', 1), ('T', m - 1)]:
            j = J_end(x, m, cap); k = K_end(x, m, cap)
            e = max(j, k)
            s = stat.setdefault(c, [0, 0.0, 0.0, None, 0])
            s[0] += 1
            if e / (cap - 1) > s[1]: s[1] = e / (cap - 1); s[3] = (m, x, j, k)
            s[2] = max(s[2], e / sqrt(m))
            if e >= cap - 1: s[4] += 1
    for c in sorted(stat):
        s = stat[c]
        print('%s %-4s digits %7d | max end/ceil(m/10) = %.4f at (m, x, J, K) = %s | max end/sqrt(m) = %.3f | long ends: %d' % (tag, c, s[0], s[1], s[3], s[2], s[4]), flush=True)

if __name__ == '__main__':
    mmax = int(sys.argv[1]) if len(sys.argv) > 1 else 20000
    nr = int(sys.argv[2]) if len(sys.argv) > 2 else 300
    rng = random.Random(int(sys.argv[3]) if len(sys.argv) > 3 else 5)
    run([m for m in range(200, mmax + 1) if m % 3 == 0 or m % 4 == 0], 'all m in [200, %d] with 3 | m or 4 | m:' % mmax)
    for (lo, hi, cnt) in ((10**6, 10**7, nr), (10**8, 10**9, nr), (10**10, 10**11, max(4, nr // 40))):
        ms = []
        while len(ms) < cnt:
            m = rng.randrange(lo, hi)
            m -= m % rng.choice([4, 9, 27, 3, 36, 108, 8, 81])
            ms.append(m)
        run(ms, '%d random m in [%.0e, %.0e):' % (cnt, lo, hi))
