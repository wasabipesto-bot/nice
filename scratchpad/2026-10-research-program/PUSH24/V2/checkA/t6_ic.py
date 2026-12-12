import sys, time
sys.path.insert(0, '.')
from design import *
from itertools import combinations_with_replacement as cwr
t0 = time.time()
def is_prime(n): return n >= 2 and all(n % r for r in range(2, int(n ** .5) + 1))
fails = []; worst = {}
for b in range(20, 401):
    ok, ratio = IC(b)
    if not ok: fails.append(b)
    worst[b] = float(ratio)
print('IC(b) fails for b in', fails)
print('fails among b>=216:', [b for b in fails if b >= 216], '; among b-1 prime >= 19:', [b for b in fails if is_prime(b - 1)])
print('smallest margin ratio min_entry/(1/(2(p-1))) for b in [71,400]: %.4f at b=%d' % min((worst[b], b) for b in range(71, 401)))
print('for b>=216: %.4f at b=%d' % min((worst[b], b) for b in range(216, 401)))
print('for b-1 prime >=19, b<=400: %.4f at b=%d' % min((worst[b], b) for b in range(20, 401) if is_prime(b - 1)))
print('ratio at b=20,24,26,30,32,216,217,218,400:', [round(worst[b], 4) for b in (20, 24, 26, 30, 32, 216, 217, 218, 400)])
print('%.1fs' % (time.time() - t0), flush=True)
# full (unreduced) check of IC and of Lemma 5.4 for some b, with the complete vectors A_l
for b in (20, 21, 22, 24, 26, 33, 36, 39, 45, 70, 71, 77, 100, 216, 217):
    r = marginals(b, full=True); p = b - 1; q = p + 1
    thr = Fr(1, 2 * (p - 1))
    full_ok = all(x >= thr for x in r['Astar']) and all(x >= thr for l in range(1, p + 1) for x in r['A'][l])
    assert full_ok == IC(b)[0], b
    assert all(sum(r['A'][l]) == 1 for l in range(1, p + 1)) and sum(r['Astar']) == 1 and sum(r['Aprime']) == 1
    # ideal map S(t) (Definition 5.3) and Lemma 5.4 (a),(b)
    def S(t):
        t1 = t[1]; tq = t[q]
        out = [(1 - t1) * r['Astar'][0]]
        for c in range(1, p):
            out.append((1 + t1 - tq) * r['Astar'][c] + sum((t[l + 1] - t[l]) * r['A'][l][c] for l in range(1, p + 1)))
        out.append(sum((t[l + 1] - t[l]) * r['A'][l][0] for l in range(1, p + 1)) + (2 * t1 - tq) * r['Astar'][0])
        return out
    s0 = S(r['t0'])
    assert sum(s0) == 1 and all(2 * s0[c] + 3 * r['u'][c] == Fr(5, b) for c in range(b)), ('5.4b', b)
    # Jacobian by exact differences (S is affine): dS/dt_j
    J = []
    for j in range(1, p + 1):
        t = list(r['t0']); t[j] += 1
        s1 = S(t); J.append([s1[c] - s0[c] for c in range(b)])
    # structure claimed in the proof of 5.4(c)
    assert J[0][0] == -r['Astar'][0] and all(J[j][0] == 0 for j in range(1, p))
    for j in range(2, p + 1):
        for c in range(1, p):
            assert J[j - 1][c] == r['eps'] * ((1 if c == j - 2 else 0) - (1 if c == j - 1 else 0))
    assert all(sum(abs(x) for x in J[j]) <= 3 for j in range(p))
    t = list(r['t0']); t[q] += 1; sq_ = S(t)
    assert sum(abs(sq_[c] - s0[c]) for c in range(b)) <= 3
    iota = (1 + 3 / r['Astar'][0]) / r['eps']
    if full_ok: assert iota <= 120 * p
    print('b=%d: IC %s; S(t0) gives 5/b in every digit; Jacobian structure ok; iota=%.1f (120p=%d); (A*)_0=%.5f' % (b, full_ok, float(iota), 120 * p, float(r['Astar'][0])), flush=True)
# Lemma 5.1 (a),(b),(c) exact for 20 <= b <= 44 (and a few larger with sampling of (b))
for b in list(range(20, 45)):
    o = offsets(b); p = b - 1; q = p + 1; t = o['t0']; s = o['sigma']; e0 = o['eps0']; z = o['z']
    assert Fr(12, 100) / (p + Fr(2, 10)) <= s <= Fr(12, 100) / (p - Fr(4, 10))
    assert Fr(27, 100) - Fr(24, 1000) / p <= z <= Fr(27, 100) + Fr(52, 1000) / p and (p % 2 == 0 or z >= Fr(27, 100))
    assert all(wl <= Fr(67, 64 * p) for wl in o['wts'][1:]) and sum(o['wts'][1:]) == 1
    # integers: multiply by common denominator
    den = 1
    for x in t[1:]: den = den * x.denominator // gcd(den, x.denominator)
    ti = [0] + [int(x * den) for x in t[1:]]
    sums = sorted(sum(ti[j] for j in S) for r_ in range(4) for S in cwr(range(1, q + 1), r_))
    mingap = min(y - x for x, y in zip(sums, sums[1:]))
    assert Fr(mingap, den) >= e0, ('5.1b', b)
    assert 1 - 3 * z >= e0 and z < 2 * t[1] and sums[-1] == 3 * ti[q]
print('Lemma 5.1 (a),(b) exact for 20<=b<45: all sums of <=3 offsets pairwise >= eps0 apart  (%.1fs)' % (time.time() - t0))
