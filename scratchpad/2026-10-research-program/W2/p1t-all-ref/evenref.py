# evenref.py (referee of W2/P1T-EVEN.md): independent exact re-implementation of the certificates of P1T-EVEN.md §2–§3
# for given even i and types, and of the payment check of §4. Own code throughout (no import of p1t-even/*); the member
# values Lb are the definition of L5 Step 2 (re-typed here).
# Usage: python3 -I evenref.py i type [type ...]      (type: plain | special | d)
#        python3 -I evenref.py pay i                    (needs pairs_i<i>.txt written by the first form for plain and 2)
import sys, itertools, json
from fractions import Fraction as F
from math import gcd

def Lb(i, o, pat, typ):
    e = 2*i - o
    if pat == 'mix': return 2*max(e, o)
    u = e if pat == '00' else o
    if u >= 3:
        if isinstance(typ, int) and typ >= 2 and (u - 1) % typ == 0: return 2*u
        return 2*(u + 1)
    if u == 2: return 6
    if typ == 'special': return 4 if u == 1 else 0
    return 2

# polynomials in q: lists [c0, c1, ...]
def padd(a, b):
    n = max(len(a), len(b)); return [(a[k] if k < len(a) else F(0)) + (b[k] if k < len(b) else F(0)) for k in range(n)]
def pmul(a, b):
    r = [F(0)] * (len(a) + len(b) - 1)
    for x, ax in enumerate(a):
        for y, by in enumerate(b): r[x + y] += ax * by
    return r
def psc(a, s): return [x * s for x in a]
def pev(a, q): return sum(c * F(q)**k for k, c in enumerate(a))
def trim(a):
    a = list(a)
    while len(a) > 1 and a[-1] == 0: a.pop()
    return a
def first_nonneg(p):
    """least integer Q >= 0 with p(q) >= 0 for every real q >= Q (deg <= 2), or None."""
    p = trim(p)
    if len(p) == 1: return 0 if p[0] >= 0 else None
    if p[-1] < 0: return None
    if len(p) == 2:
        r = -p[0] / p[1]
        if r <= 0: return 0
        n = r.numerator // r.denominator
        return n if n == r else n + 1
    a, b, c = p[2], p[1], p[0]
    if b*b - 4*a*c <= 0: return 0
    v = -b / (2*a)
    lo = max(0, v.numerator // v.denominator)
    hi = max(lo, 1)
    while pev(p, hi) < 0: hi *= 2
    while lo < hi:      # p is increasing on [v, oo); find least integer >= v with p >= 0
        m = (lo + hi) // 2
        if m >= v and pev(p, m) >= 0: hi = m
        else: lo = m + 1
    return lo

def gauss(M, rhs):
    n = len(M); T = [[F(x) for x in row] + [F(r)] for row, r in zip(M, rhs)]
    for c in range(n):
        piv = next((r for r in range(c, n) if T[r][c] != 0), None)
        if piv is None: return None
        T[c], T[piv] = T[piv], T[c]
        for r in range(n):
            if r != c and T[r][c] != 0:
                f = T[r][c] / T[c][c]; T[r] = [x - f*y for x, y in zip(T[r], T[c])]
    return [T[r][n] / T[r][r] for r in range(n)]

# primal: m = (m00, m01, m10, m11) >= 0;  rows G m >= h(q):
G = [[1, 1, 1, 1], [-1, -1, -1, -1], [-1, -1, 0, 0], [0, 0, -1, -1], [-1, 0, -1, 0], [0, -1, 0, -1]]
def h_of(E):
    A = [F(1, 2), F(1, 2)]                       # A = (q+1)/2
    return [[F(-E), F(1)], [F(0), F(-1)], psc(A, -1), psc(A, -1), psc(A, -1), psc(A, -1)]
# dual: max h(q).u  s.t.  G^T u <= c, u >= 0  (u in R^6). Constraint list as (row, rhs-index): 4 rows of G^T, 6 of -u <= 0
DUALROWS = [[G[k][j] for k in range(6)] for j in range(4)] + [[-1 if k == kk else 0 for k in range(6)] for kk in range(6)]
def dual_opt(hq, cq):
    best = None
    rhs = list(cq) + [F(0)] * 6
    for S in itertools.combinations(range(10), 6):
        u = gauss([DUALROWS[s] for s in S], [rhs[s] for s in S])
        if u is None: continue
        if all(sum(a*x for a, x in zip(DUALROWS[r], u)) <= rhs[r] for r in range(10)):
            val = sum(a*x for a, x in zip(hq, u))
            if best is None or val > best[0]: best = (val, u, S)
    return best
def primal_min(v, hq):      # exact primal minimum (checks strong duality)
    best = None
    rows = G + [[1 if k == kk else 0 for k in range(4)] for kk in range(4)]
    rhs = list(hq) + [F(0)] * 4
    for S in itertools.combinations(range(10), 4):
        m = gauss([rows[s] for s in S], [rhs[s] for s in S])
        if m is None: continue
        if all(sum(a*x for a, x in zip(rows[r], m)) >= rhs[r] for r in range(10)):
            val = sum(a*x for a, x in zip(v, m))
            if best is None or val < best: best = val
    return best

def E_of(nlet, w, x, y, special):
    ev = nlet - w
    return (ev if x == 0 else w) + (ev if y == 0 else w) + (1 if (x == y and not special) else 0)
PATS = ((0, 0), (0, 1), (1, 0), (1, 1))
Q0 = F(10**6) + F(37, 100)

def member_line(i, typ, wp, xp, yp):
    o = wp + xp + yp
    v = [F(Lb(i, o, '00' if pt == (0, 0) else '11' if pt == (1, 1) else 'mix', typ) - 2*i) for pt in PATS]
    E = E_of(2*(i - 1), wp, xp, yp, typ == 'special')
    h = h_of(E)
    val, u, S = dual_opt([pev(x, Q0) for x in h], v)
    assert all(x >= 0 for x in u)
    for j in range(4): assert sum(DUALROWS[j][k]*u[k] for k in range(6)) <= v[j]     # dual feasible (exact)
    assert primal_min(v, [pev(x, Q0) for x in h]) == val                               # strong duality at Q0
    line = [F(0), F(0)]
    for uk, hk in zip(u, h): line = padd(line, psc(hk, uk))
    return line

def grand(i, typ, wg, xg, yg):
    og = wg + xg + yg; special = typ == 'special'
    Qv = 0; costs = []
    for (xp, yp) in PATS:
        line = member_line(i, typ, og, xp, yp)
        if special and xp == yp:
            if line[1] > 0 or (line[1] == 0 and line[0] >= 0):
                Qv = max(Qv, first_nonneg(line)); line = [F(0), F(0)]
            else:
                Qv = max(Qv, first_nonneg(psc(line, -1)))
        costs.append(line)
    Eg = E_of(2*(i - 2), wg, xg, yg, special)
    h = h_of(Eg)
    val, u0, S = dual_opt([pev(x, Q0) for x in h], [pev(c, Q0) for c in costs])
    rhs = costs + [[F(0)]] * 6
    M = [DUALROWS[s] for s in S]
    ua = gauss(M, [rhs[s][0] for s in S]); ub = gauss(M, [rhs[s][1] if len(rhs[s]) > 1 else F(0) for s in S])
    uq = [[a, b] for a, b in zip(ua, ub)]
    assert [pev(x, Q0) for x in uq] == u0
    for k in range(6):
        r = first_nonneg(uq[k]); Qv = max(Qv, r if r is not None else 10**18)
    for j in range(4):
        lhs = [F(0), F(0)]
        for k in range(6): lhs = padd(lhs, psc(uq[k], DUALROWS[j][k]))
        r = first_nonneg(padd(costs[j], psc(lhs, -1))); Qv = max(Qv, r if r is not None else 10**18)
    Gh = [F(0)]
    for k in range(6): Gh = padd(Gh, pmul(uq[k], h[k]))
    Gh = trim(Gh)
    assert pev(Gh, Q0) == val
    return Gh, Qv, costs

def run(i, typ):
    worst = 0; fails = []; pairs = []
    for wg in range(0, 2*i - 5):
        for yg in (0, 1):
            G0, Q0v, _ = grand(i, typ, wg, 0, yg); G1, Q1v, _ = grand(i, typ, wg, 1, yg)
            P = trim(padd(G0, G1))
            cands = [P]
            if typ == 'special': cands.append(G1 if yg == 0 else G0)
            Qs = [first_nonneg(c) for c in cands]
            pairs.append((wg, yg, [str(x) for x in P], max(Q0v, Q1v)))
            if any(x is None for x in Qs): fails.append((wg, yg, [str(x) for x in P]))
            else: worst = max(worst, Q0v, Q1v, *Qs)
    print(f"i={i} type={typ}: threshold {worst}; failing classes {len(fails)}; worst failing {min(fails, key=lambda f: F(f[2][-1])) if fails else None}", flush=True)
    return pairs

def phi(n): return sum(1 for k in range(1, n + 1) if gcd(k, n) == 1)
def pay(i):
    data = json.load(open(f'pairs_i{i}.json'))
    Pp = [[F(x) for x in p[2]] for p in data['plain']]; P2 = [[F(x) for x in p[2]] for p in data['2']]
    j = (i - 2) // 2
    npl = [F(-2 - sum(phi(d) for d in range(1, 2*i))), F(1)]
    LB = [F(1)]
    for k in range(2, j + 1): LB = pmul(LB, [F(-(8*(k - 1) + 2)), F(1)])
    for k in range(j + 1, i - 1): LB = pmul(LB, [F(-(8*(k - 1) + 2)), F(2)])
    UB = [F(0)] * (i - 3) + [F(2)**(i - 3) / F(2)**(j - 1)]
    polys = [padd(pmul(pmul(npl, LB), a), pmul(UB, c)) for a in Pp for c in P2]
    def taylor(p, Q):     # coefficients of p(Q + t)
        out = []; cur = list(p)
        for k in range(len(p)):
            out.append(pev(cur, Q))
            cur = [cur[m] * m for m in range(1, len(cur))] or [F(0)]
            # divide derivative values by k! later
        fact = 1; res = []
        for k, val in enumerate(out):
            if k > 0: fact *= k
            res.append(val / fact)
        return res
    def ok(Q): return all(all(c >= 0 for c in taylor(p, Q)) for p in polys)
    Q = 1
    while not ok(Q): Q += 1
    # pointwise: least integer from which every polynomial is >= 0 at every integer up to 2000 (information only)
    pt = next(q for q in range(1, 3000) if all(pev(p, q2) >= 0 for p in polys for q2 in range(q, q + 50)))
    print(f"i={i}: nplain = q - {-npl[0]}, LB = {[str(c) for c in LB]}, UB = {UB[-1]} q^{i-3}; {len(polys)} polynomials;"
          f" shifted-coefficient threshold Q* = {Q}; pointwise sign change near {pt}", flush=True)

if __name__ == '__main__':
    if sys.argv[1] == 'pay':
        pay(int(sys.argv[2]))
    else:
        i = int(sys.argv[1]); out = {}
        for a in sys.argv[2:]:
            typ = a if a in ('plain', 'special') else int(a)
            out['2' if typ == 2 else str(typ)] = run(i, typ)
        json.dump(out, open(f'pairs_i{i}.json', 'w'))
