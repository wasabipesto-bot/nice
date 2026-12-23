# evenlp.py -- level i (even, i >= 6) for b = 2q by the grandparent flip, with rigorous LP-duality certificates.
#
# Objects (see P1T-EVEN.md §2). A grandparent g in Y_{i-2} (letters: 2(i-2), w_g odd among the non-digit-0 ones,
# parities x_g, y_g; type of r0 = 2s: d = ord_q(3s), 1 = special, 'inf' = plain, i.e. d >= 2i). Its children p
# (parents, depth i-1) have w_p = o_g = w_g + x_g + y_g odd letters; their own parities (x_p, y_p). Each parent's
# family (children at depth i) has per-tau value Phi_p >= V_p(q) := min over the member polytope (four Lemma-8 caps)
# of sum v_pattern m_pattern; for special r0 with x_p = y_p, Phi_p >= min(V_p, 0).
#
# Certificates.
#  (1) member level: any dual-feasible u >= 0 (G^T u <= v) gives V_p(q) >= u^T h_p(q) =: l_p(q), affine in q, for ALL q.
#      u is taken as an optimal dual vertex at a large q0 (found by exact vertex enumeration).
#  (2) grandparent level: G(g) >= min over the parent polytope P_g(q) of sum_xy n_xy c_xy(q), c_xy = l_p (or the right
#      branch of min(l_p, 0)). For any u(q) >= 0 with G^T u(q) <= c(q): G(g) >= u(q)^T h_g(q). u(q) is the optimal dual
#      basis at q0, expressed as an affine function of q; its validity (u(q) >= 0, G^T u(q) <= c(q)) is checked as affine
#      inequalities, giving a threshold. The bound u(q)^T h_g(q) is a quadratic in q.
#  (3) theta_g pairs: P(type, w_g, y_g) >= Ghat(w,0,y) + Ghat(w,1,y) (min(., 0) for special with x_g = y_g); the least Q
#      with P >= 0 on [Q, oo) is computed exactly from the quadratics.
import sys
from fractions import Fraction as Fr
from itertools import combinations

# ---------- affine / quadratic helpers: polynomials in q as lists of Fractions [c0, c1, c2] ----------
def padd(a, b):
    n = max(len(a), len(b)); return [(a[k] if k < len(a) else 0) + (b[k] if k < len(b) else 0) for k in range(n)]
def pmul(a, b):
    r = [Fr(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b): r[i + j] += x * y
    return r
def pscale(a, s): return [x * s for x in a]
def peval(a, q): return sum(c * Fr(q) ** k for k, c in enumerate(a))
def ptrim(a):
    a = list(a)
    while len(a) > 1 and a[-1] == 0: a.pop()
    return a

def nonneg_from(p):
    """least integer Q >= 0 such that p(q) >= 0 for every real q >= Q (p of degree <= 2); None if never."""
    p = ptrim([Fr(x) for x in p])
    if len(p) == 1: return 0 if p[0] >= 0 else None
    if p[-1] < 0: return None
    if len(p) == 2:
        r = -p[0] / p[1]; return max(0, int(r) + (0 if r == int(r) else 1)) if r > 0 else 0
    a, b, c = p[2], p[1], p[0]
    disc = b * b - 4 * a * c
    if disc < 0: return 0
    # largest root (b^2 - 4ac >= 0): find by exact bisection on integers
    lo, hi = 0, 1
    while peval(p, hi) < 0 or (2 * a * hi + b) < 0: hi *= 2
    # p >= 0 and increasing at hi; find least Q with p(q) >= 0 for all q >= Q (beyond the vertex)
    vert = -b / (2 * a)
    lo = max(0, int(vert))
    if peval(p, lo) >= 0 and lo >= vert: return lo
    while lo < hi:
        m = (lo + hi) // 2
        if m >= vert and peval(p, m) >= 0: hi = m
        else: lo = m + 1
    return lo

# ---------- exact LP by vertex enumeration: max c^T x s.t. A x <= b ----------
def solve(M, rhs):
    n = len(M); T = [list(map(Fr, row)) + [Fr(r)] for row, r in zip(M, rhs)]
    for c in range(n):
        p = next((r for r in range(c, n) if T[r][c] != 0), None)
        if p is None: return None
        T[c], T[p] = T[p], T[c]
        for r in range(n):
            if r != c and T[r][c] != 0:
                f = T[r][c] / T[c][c]; T[r] = [a - f * bb for a, bb in zip(T[r], T[c])]
    return [T[r][n] / T[r][r] for r in range(n)]

def lp_max(c, A, b):
    n = len(c); best = None
    for S in combinations(range(len(A)), n):
        x = solve([A[k] for k in S], [b[k] for k in S])
        if x is None: continue
        if all(sum(a * xx for a, xx in zip(A[k], x)) <= b[k] for k in range(len(A))):
            val = sum(cc * xx for cc, xx in zip(c, x))
            if best is None or val > best[0]: best = (val, x, S)
    return best

# ---------- the polytope "G m >= h(q)", m >= 0, four patterns (00, 01, 10, 11) ----------
# rows: sum >= q - E ; -sum >= -q ; -(m00+m01) >= -A ; -(m10+m11) >= -A ; -(m00+m10) >= -A ; -(m01+m11) >= -A
Grows = [[1, 1, 1, 1], [-1, -1, -1, -1], [-1, -1, 0, 0], [0, 0, -1, -1], [-1, 0, -1, 0], [0, -1, 0, -1]]
def hvec(E):        # affine in q: [c0, c1]
    A = [Fr(1, 2), Fr(1, 2)]
    return [[Fr(-E), Fr(1)], [Fr(0), Fr(-1)], pscale(A, -1), pscale(A, -1), pscale(A, -1), pscale(A, -1)]

def dual_line(v, E, q0):
    """optimal dual u >= 0 of min v.m s.t. G m >= h(q0), m >= 0; returns (u, affine line u.h(q))."""
    h0 = [peval(hh, q0) for hh in hvec(E)]
    # dual: max h0.u s.t. G^T u <= v, u >= 0  ->  A x <= b with x = u (6 vars)
    A = [[Grows[k][j] for k in range(6)] for j in range(4)] + [[-1 if k == kk else 0 for k in range(6)] for kk in range(6)]
    bb = list(v) + [0] * 6
    best = lp_max(h0, A, bb)
    u = best[1]
    line = [Fr(0), Fr(0)]
    for uk, hh in zip(u, hvec(E)): line = padd(line, pscale(hh, uk))
    return u, line, best[0]

# ---------- level-i member values (Step 2 of the level-5 report, Lemma 6') ----------
def lb(i, o, pat, d):
    e = 2 * i - o
    if pat in ('01', '10'): return 2 * max(e, o)
    u = e if pat == '00' else o
    if u >= 3:
        return 2 * u if (d != 'inf' and d >= 2 and (u - 1) % d == 0) else 2 * (u + 1)
    if u == 2: return 6
    if d == 1: return 4 if u == 1 else 0
    return 2

def E_of(nletters, w, x, y, special):
    ev = nletters - w
    cnt = lambda par: ev if par == 0 else w
    return cnt(x) + cnt(y) + (1 if (x == y and not special) else 0)

PATS = ((0, 0), (0, 1), (1, 0), (1, 1))
def family_line(i, d, wp, xp, yp, q0):
    o = wp + xp + yp
    v = [Fr(lb(i, o, '%d%d' % pt, d) - 2 * i) for pt in PATS]
    E = E_of(2 * (i - 1), wp, xp, yp, d == 1)
    u, line, val = dual_line(v, E, q0)
    return line, E, v

def grand_bound(i, d, wg, xg, yg, q0):
    """returns (quadratic lower bound Ghat(q), validity threshold Qv) for G(g) of the class."""
    og = wg + xg + yg
    special = (d == 1)
    Qv = 0
    costs = []
    for (xp, yp) in PATS:
        line, E, v = family_line(i, d, og, xp, yp, q0)
        if special and xp == yp:            # Phi_p >= min(line, 0): pick the branch valid for large q
            if line[1] > 0 or (line[1] == 0 and line[0] >= 0):
                r = nonneg_from(line); Qv = max(Qv, r); line = [Fr(0), Fr(0)]
            else:
                r = nonneg_from(pscale(line, -1)); Qv = max(Qv, r)   # line <= 0 from r on: min = line
        costs.append(line)
    Eg = E_of(2 * (i - 2), wg, xg, yg, special)
    hg = hvec(Eg)
    # dual at q0: max h(q0).u s.t. G^T u <= c(q0), u >= 0
    c0 = [peval(cc, q0) for cc in costs]
    A = [[Grows[k][j] for k in range(6)] for j in range(4)] + [[-1 if k == kk else 0 for k in range(6)] for kk in range(6)]
    best = lp_max([peval(hh, q0) for hh in hg], A, c0 + [0] * 6)
    S = best[2]
    # affine u(q): solve the same active set with right-hand sides affine in q
    rhs_poly = costs + [[Fr(0)]] * 6
    M = [A[k] for k in S]
    u0 = solve(M, [peval(rhs_poly[k], 0) if len(rhs_poly[k]) else 0 for k in S])
    u1 = solve(M, [(rhs_poly[k][1] if len(rhs_poly[k]) > 1 else 0) for k in S])
    uq = [[a, bq] for a, bq in zip(u0, u1)]
    # validity: u(q) >= 0 and G^T u(q) <= c(q) for q >= Qv
    for k in range(6): Qv = max(Qv, nonneg_from(uq[k]) if nonneg_from(uq[k]) is not None else 10**18)
    for j in range(4):
        lhs = [Fr(0), Fr(0)]
        for k in range(6): lhs = padd(lhs, pscale(uq[k], Grows[k][j]))
        slack = padd(costs[j], pscale(lhs, -1))
        r = nonneg_from(slack); Qv = max(Qv, r if r is not None else 10**18)
    Ghat = [Fr(0)]
    for k in range(6): Ghat = padd(Ghat, pmul(uq[k], hg[k]))
    Ghat = ptrim(Ghat)
    assert peval(Ghat, q0) == best[0], 'strong duality at q0'
    return Ghat, Qv

def run(i, types, q0=Fr(10**6) + Fr(37, 100)):
    res = {}
    for d in types:
        worstQ, fails, minlead = 0, [], None
        for wg in range(0, 2 * i - 5):
            for yg in (0, 1):
                G0, Q0 = grand_bound(i, d, wg, 0, yg, q0)
                G1, Q1 = grand_bound(i, d, wg, 1, yg, q0)
                Qv = max(Q0, Q1)
                cand = []
                if d == 1 and yg == 0:      # x_g = y_g = 0 for G0: min(G0, 0) + G1
                    cand = [padd(G0, G1), G1]
                elif d == 1 and yg == 1:    # x_g = y_g = 1 for G1
                    cand = [padd(G0, G1), G0]
                else:
                    cand = [padd(G0, G1)]
                Qs = [nonneg_from(c) for c in cand]
                P = ptrim(padd(G0, G1))
                print(f"  PAIR i={i} d={d} w={wg} y={yg} P={[str(x) for x in P]} G0={[str(x) for x in G0]} G1={[str(x) for x in G1]} Qvalid={Qv}", flush=True)
                lead = P[2] if len(P) > 2 else Fr(0)
                minlead = lead if minlead is None or lead < minlead else minlead
                if any(x is None for x in Qs):
                    fails.append((wg, yg, [str(x) for x in P]))
                else:
                    worstQ = max(worstQ, Qv, *Qs)
        res[d] = (worstQ, fails, minlead)
        print(f"i={i} type={d}: threshold Q = {worstQ}; least leading coefficient of the pair bounds {minlead}; "
              f"failing classes {len(fails)}: {fails[:3]}", flush=True)
    return res

if __name__ == '__main__':
    i = int(sys.argv[1])
    types = []
    for a in sys.argv[2:]:
        types.append('inf' if a == 'plain' else int(a))
    run(i, types)
