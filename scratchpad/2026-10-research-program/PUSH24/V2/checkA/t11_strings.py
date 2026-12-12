# The two string-dependent terms of Lemma 7.3 evaluated for large m directly from the strings of Lemma 4.1 (b = 20, 26)
import sys, time
sys.path.insert(0, '.')
from formal import strings_41
from design import marginals
from fractions import Fraction as Fr
from math import gcd
from root import base_consts
for b in (20, 26):
    r = marginals(b, full=True); p = b - 1; q = p + 1; d = base_consts(b)[1]; ups = base_consts(b)[2]
    marg = [r['Astar']] + [r['A'][l] for l in range(1, p + 1)] + [r['Astar']]
    t = r['t0']; seg = [t[1]] + [t[l + 1] - t[l] for l in range(1, q)] + [1 - t[q]]
    def omega(kk, delta):
        g = gcd(3 * kk, d * d // p)
        Kc = [xi for xi in range(d * d) if (xi - 3 * kk * delta) % (g * p) == 0]
        v = [Fr(0)] * b
        for xi in Kc: v[(b * xi) // (d * d)] += Fr(1, len(Kc))
        return v
    om = {(kk, dl): omega(kk, dl) for kk in (1, 2) for dl in range(1, p)}
    uk = {kk: [sum(om[(kk, dl)][c] for dl in range(1, p)) / (p - 1) for c in range(b)] for kk in (1, 2)}
    assert [(2 * uk[1][c] + uk[2][c]) / 3 for c in range(b)] == r['u']
    out = []
    for M0 in (1, 2, 5, 10, 19, 40, 200, 1000):
        m = 2 * (p - 1) * M0
        sq = Fr(0); cu = Fr(0); zmax = 0
        for l in range(q + 1):
            s = strings_41(p, M0, marg[l])
            cnt = [0] * p
            for a in s: cnt[a] += 1
            dev = sum(abs(cnt[a] - m * marg[l][a]) for a in range(p))
            assert all(abs(cnt[a] - m * marg[l][a]) < p - 2 for a in range(p))
            sq += seg[l] * dev
            dc = [0] * p
            for i in range(3, m): dc[(ups * (s[i - 1] - s[i])) % p] += 1
            zmax = max(zmax, dc[0]); assert dc[0] <= p - 1
            worst = Fr(0)
            for kk in (1, 2):
                X = [sum(dc[dl] * om[(kk, dl)][c] for dl in range(1, p)) - m * uk[kk][c] for c in range(b)]
                worst = max(worst, sum(abs(x) for x in X))
            assert worst <= 2 * p + 1
            cu = max(cu, worst)
        out.append((m, round(float(sq), 2), round(float(cu), 2), zmax))
    print('b=%d: (m, square string term per band [bound p(p-2)=%d], max_l cube term per band and state [bound 2p+1=%d], max zero differences [bound p-1=%d]):' % (b, p * (p - 2), 2 * p + 1, p - 1))
    print('   ', out)
