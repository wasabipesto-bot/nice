# pairs.py (referee, W2/P1T-LEVEL5.md Step 6): recomputes, independently of oddtable.py, every family bound F and every
# theta-pair sum P(type, w, y; q) = F(w,0,y) + F(w,1,y) for odd level i, b = 2q, as exact affine functions of q.
# F = g(q - E) - max(0, g - v_bad) A, A = (q+1)/2 (report, Step 4); for special r0 with x = y, min(F, 0).
# Types: d = ord_q(3s): 1 (special), 2 .. 2i-1, and 'inf' (plain: d >= 2i).
# Also (option --lp) a stronger family bound: the exact minimum of sum_p v_p m_p over the polytope
#   sum m >= q - E, sum m <= q, the four Lemma-8 caps (Pi2 = 0, Pi2 = 1, Pi3 = 0, Pi3 = 1 each <= A), m >= 0,
# to see whether the failing classes are an artefact of using one cap only.
import sys
from fractions import Fraction as Fr
from itertools import combinations

def lb(i, o, pat, d):
    e = 2 * i - o
    if pat in ('01', '10'):
        return 2 * max(e, o)
    u = e if pat == '00' else o
    if u >= 3:
        exc = (d != 'inf' and d >= 2 and (u - 1) % d == 0)
        return 2 * u if exc else 2 * (u + 1)
    if u == 2:
        return 6
    if d == 1:
        return 4 if u == 1 else 0
    return 2

def E_of(i, d, w, x, y):
    ev = 2 * (i - 1) - w
    cnt = lambda par: ev if par == 0 else w
    return cnt(x) + cnt(y) + (1 if (x == y and d != 1) else 0)

def F(i, d, w, x, y, q):
    o = w + x + y
    v = {p: lb(i, o, p, d) - 2 * i for p in ('00', '11', '01', '10')}
    bad = min(v['00'], v['11']); g = min(v['01'], v['10'], max(v['00'], v['11']))
    assert g >= 0, (i, d, w, x, y, v)
    A = Fr(q + 1, 2)
    val = g * (q - E_of(i, d, w, x, y)) - max(0, g - bad) * A
    slope = g - Fr(max(0, g - bad), 2)
    assert slope >= 0
    if d == 1 and x == y:
        val = min(val, Fr(0))
    return val

def solve(M, rhs):          # exact Gaussian elimination, 4x4
    n = len(M); A = [list(map(Fr, row)) + [Fr(r)] for row, r in zip(M, rhs)]
    for c in range(n):
        p = next((r for r in range(c, n) if A[r][c] != 0), None)
        if p is None: return None
        A[c], A[p] = A[p], A[c]
        for r in range(n):
            if r != c and A[r][c] != 0:
                f = A[r][c] / A[c][c]
                A[r] = [a - f * bb for a, bb in zip(A[r], A[c])]
    return [A[r][n] / A[r][r] for r in range(n)]

def F_lp_raw(i, d, w, x, y, q):
    o = w + x + y
    pats = ('00', '01', '10', '11')         # (Pi2, Pi3)
    v = [lb(i, o, p, d) - 2 * i for p in pats]
    A = Fr(q + 1, 2); Emin = q - E_of(i, d, w, x, y)
    # constraints a.m <= c
    cons = [([-1, -1, -1, -1], -Emin), ([1, 1, 1, 1], q),
            ([1, 1, 0, 0], A), ([0, 0, 1, 1], A), ([1, 0, 1, 0], A), ([0, 1, 0, 1], A),
            ([-1, 0, 0, 0], 0), ([0, -1, 0, 0], 0), ([0, 0, -1, 0], 0), ([0, 0, 0, -1], 0)]
    best = None
    for S in combinations(range(len(cons)), 4):
        m = solve([cons[k][0] for k in S], [cons[k][1] for k in S])
        if m is None: continue
        if all(sum(a * mm for a, mm in zip(cons[k][0], m)) <= cons[k][1] for k in range(len(cons))):
            val = sum(vv * mm for vv, mm in zip(v, m))
            best = val if best is None or val < best else best
    if best is None:            # infeasible polytope (cannot happen for q >= q0)
        best = Fr(0)
    return best

def F_lp(i, d, w, x, y, q):
    best = F_lp_raw(i, d, w, x, y, q)
    if d == 1 and x == y:
        best = min(best, Fr(0))
    return best

def run(i, lp=False, QBIG=10**7):
    Ff = F_lp if lp else F
    types = [1] + list(range(2, 2 * i)) + ['inf']
    worst = (0, None); failing = {}
    for d in types:
        for w in range(0, 2 * i - 3):
            for y in (0, 1):
                P = lambda q: Ff(i, d, w, 0, y, q) + Ff(i, d, w, 1, y, q)
                if P(QBIG) < 0:
                    failing.setdefault(d, []).append((w, y, P(QBIG), P(QBIG) - P(QBIG - 2)))
                    continue
                lo, hi = 5, QBIG
                while lo < hi:
                    mid = (lo + hi) // 2
                    if P(mid) >= 0: hi = mid
                    else: lo = mid + 1
                if lo > worst[0]: worst = (lo, (d, w, y))
    return worst, failing

if __name__ == '__main__':
    lp = '--lp' in sys.argv
    for i in [int(a) for a in sys.argv[1:] if not a.startswith('--')]:
        (q0, cls), failing = run(i, lp, 10**5 if lp else 10**7)
        fd = sorted(failing)
        print(f"i={i}{' LP' if lp else ''}: least q with every non-failing pair >= 0: {q0} (class d,w,y = {cls}); "
              f"12i^2-10i+1 = {12*i*i-10*i+1}; failing types {fd}; i-2 = {i-2}")
        for d in fd:
            print(f"   d={d}: " + ', '.join(f"(w={w},y={y}) value {float(val):.0f} slope {float(sl/2):.3g}" for w, y, val, sl in failing[d]))
