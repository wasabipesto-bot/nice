"""Referee A, pull request 242: exact checks written from the Lean definitions
(Lumen.Law fresh/legal/used, Lumen.Bins offset/available, Lumen.Continue rate/density/run/under,
Lumen.Law odds/charge/draw, Lumen.Adjacent roll, Lumen.Fine quota/err/restrict).
Standard library only. Memory: one DFS path at a time plus per-leaf scalars; guard on leaf count."""
from fractions import Fraction as F
import sys

LEAF_CAP = 600_000          # memory/time guard: refuse enumerations above this many leaves


class Model:
    def __init__(s, p, R, m, lower, mut=None):
        s.p, s.R, s.m, s.b = p, R, m, p * R
        s.lower = list(lower)            # x : Fin (2r) -> Letter
        s.r2 = len(lower)
        s.mut = mut or set()

    def avail(s, c):                     # Lumen.Bins.available
        if 'zero_avail' in s.mut and c == 0:
            return s.p
        return s.p - 1 if c == 0 else s.p

    def digit(s, w, k):                  # Lumen.Law.digit
        return (w // s.b ** k) % s.b

    def path(s, w):                      # Lumen.Law.path, as a finite list through 2r+2m
        d = list(s.lower)
        for k in range(s.m):
            d.append(s.digit(w[0], k)); d.append(s.digit(w[1], k))
        return d

    def shift(s, w1, k, a):              # w + b^k R^(m-k) a  mod b^m
        return (w1 + s.b ** k * s.R ** (s.m - k) * a) % (s.b ** s.m)

    def turn(s, w, k, a, bb):
        return (s.shift(w[0], k, a), s.shift(w[1], k, bb))

    def fresh(s, d, n, x):
        if 'zero_fresh' in s.mut:
            return x not in d[:n]
        return x != 0 and x not in d[:n]

    def legal(s, d, n):
        return all(s.fresh(d, j, d[j]) for j in range(n))

    def used(s, d, n, c):
        return sum(1 for j in range(n) if d[j] % s.R == c)

    def rate(s, d, n, x):                # Lumen.Continue.rate (nat subtraction, x/0 = 0)
        c = x % s.R
        if not s.fresh(d, n, x):
            return F(0)
        nn = n
        if 'after' in s.mut:             # mutant: count taken after the letter
            nn = n + 1
        if 'cube_old' in s.mut and (n - s.r2) % 2 == 1:   # mutant: cube ignores the square
            nn = n - 1
        den = max(0, s.avail(c) - s.used(d, nn, c))
        return F(s.p, den) if den else F(0)

    def odds(s, d, n, x):                # Lumen.Law.odds with factor (k < p/2)
        c = x % s.R
        if not s.fresh(d, n, x):
            return F(0)
        k = s.used(d, n, c)
        if not (k < s.p // 2):
            return F(0)
        den = max(0, s.avail(c) - k)
        return F(s.p, den) if den else F(0)

    def under(s, d, n):
        return all(s.used(d, n, c) <= s.p // 2 for c in range(s.R))

    def spare(s, d, n, c):               # #spare = letters of bin c fresh at n
        return sum(1 for x in range(c, s.b, s.R) if s.fresh(d, n, x))


def err(i, a):
    return 4 * (F(3, 2) ** i - 1) * a


def balanced(M, d, j, t, u, D):
    """Lumen.Fine.Balanced, field by field; returns dict of the six fields."""
    p = M.p
    return dict(start=M.legal(d, j), lo=u >= F(3, 4), hi=u <= 1, error=D <= F(1, 10),
                budget=20 * t <= 3 * p,
                bins=all(abs(F(M.spare(d, j, c), p) - u) <= D for c in range(M.R)))


def enumerate_leaves(M, w0, k, l, killed=False):
    """DFS mirroring run/draw/roll: yields (weight_run, weight_draw, endpoint, proposal_prob)."""
    p = M.p
    if p ** (2 * l) > LEAF_CAP:
        raise SystemExit("leaf cap")
    out = []

    def rec(w, kk, ll, wr, wd):
        if ll == 0:
            out.append((wr, wd, w)); return
        for a in range(p):
            for bb in range(p):
                v = M.turn(w, kk, a, bb)
                d = M.path(v)
                J = M.r2 + 2 * kk
                dens = M.rate(d, J, d[J]) * M.rate(d, J + 1, d[J + 1])
                ch = M.odds(d, J, d[J]) * M.odds(d, J + 1, d[J + 1]) if killed else F(0)
                rec(v, kk + 1, ll - 1, wr * dens / (p * p), wd * ch / (p * p))
    rec(w0, k, l, F(1), F(1))
    return out


def case(name, p, R, m, lower, w0, k, l, u, D, payoffs, killed=False, muts=()):
    M = Model(p, R, m, lower)
    j, t = len(lower) + 2 * k, 2 * l
    d0 = M.path(w0)
    bal = balanced(M, d0, j, t, u, D)
    eta = D + F(t, p)
    leaves = enumerate_leaves(M, w0, k, l, killed)
    N = p ** t
    # classification by the first illegal letter, pointwise checks on every prefix
    cnt = dict(legal=0, zero=0, repeat=0)
    worst = F(0); worst_ratio = F(0); point_fail = 0; cap_fail = 0; quota_fail = 0
    worst_leaf = None
    for wr, wd, v in leaves:
        d = M.path(v)
        bad = None
        for q in range(j, j + t):
            if not M.fresh(d, q, d[q]):
                bad = 'zero' if d[q] == 0 else 'repeat'; break
        cnt[bad or 'legal'] += 1
        Lp = F(1)
        for i in range(0, t + 1):
            if i > 0:
                Lp *= M.rate(d, j + i - 1, d[j + i - 1])
            I = 1 if M.legal(d, j + i) else 0
            dev = abs(u ** i * Lp - I)
            if dev > err(i, eta) * I:
                point_fail += 1
            if I and i > 0:
                if dev > worst:
                    worst = dev
                if err(i, eta) > 0 and dev / err(i, eta) > worst_ratio:
                    worst_ratio = dev / err(i, eta)
            # quota / fraction / no_cap on every path (legal or not)
            for c in range(R):
                qv = max(0, M.avail(c) - M.used(d, j + i, c))
                if not (2 * qv >= p and abs(F(qv, p) - u) <= eta):
                    quota_fail += 1
            if not M.under(d, j + i):
                cap_fail += 1
        if bad is None and (worst_leaf is None or abs(u ** t * wr * N - 1) > worst_leaf[0]):
            worst_leaf = (abs(u ** t * wr * N - 1), v)
    res = dict(name=name, p=p, R=R, t=t, u=str(u), D=str(D), balanced=all(bal.values()),
               bal_fields={kk: vv for kk, vv in bal.items() if not vv}, counts=cnt,
               pointwise_failures=point_fail, quota_failures=quota_fail, cap_failures=cap_fail,
               worst_dev=float(worst), worst_dev_over_E=float(worst_ratio))
    P1 = sum(wr for wr, _, _ in leaves)
    res['run(1)'] = str(P1)
    if killed:
        res['draw==run(every leaf weight)'] = all(wr == wd for wr, wd, _ in leaves)
        res['draw(1)'] = str(sum(wd for _, wd, _ in leaves))
    # unmask: mask at pair cut k+n for every n <= l
    mk = []
    for n in range(l + 1):
        lhs = sum(wr for wr, _, v in leaves if M.under(M.path(v), M.r2 + 2 * (k + n)))
        mk.append(lhs == P1)
    res['unmask(all cuts, f=1)'] = all(mk)
    E = err(t, eta)
    pay = dict(payoffs)
    if worst_leaf is not None:
        wl = worst_leaf[1]
        pay['point mass at worst legal leaf'] = lambda v, d, wl=wl: 1 if v == wl else 0
    rows = []
    for pname, f in pay.items():
        P = sum(wr * f(v, M.path(v)) for wr, _, v in leaves)
        Mq = sum(F(1, N) * (f(v, M.path(v)) if M.legal(M.path(v), j + t) else 0)
                 for _, _, v in leaves)
        Qf = sum(F(1, N) * f(v, M.path(v)) for _, _, v in leaves)
        lhs = abs(u ** t * P - Mq)
        row = dict(payoff=pname, P=float(P), M=float(Mq), holds=lhs <= E * Mq,
                   lhs_over_EM=(float(lhs / (E * Mq)) if Mq else ('0/0' if lhs == 0 else 'inf')))
        # bound mutants
        row['mut_no_u^t'] = abs(P - Mq) <= E * Mq
        row['mut_const2'] = lhs <= E / 2 * Mq
        row['mut_1+t'] = lhs <= 4 * t * eta * Mq
        row['mut_Q(f)'] = lhs <= E * Qf
        rows.append(row)
    res['transfer'] = rows
    # rate mutants: same payoffs, original M and err
    mres = {}
    for mu in muts:
        Mm = Model(p, R, m, lower, mut={mu})
        lv = enumerate_leaves(Mm, w0, k, l)
        out = []
        for pname, f in pay.items():
            P = sum(wr * f(v, Mm.path(v)) for wr, _, v in lv)
            Mq = sum(F(1, N) * (f(v, Mm.path(v)) if Mm.legal(Mm.path(v), j + t) else 0)
                     for _, _, v in lv)
            out.append(abs(u ** t * P - Mq) <= E * Mq)
        mres[mu] = dict(all_hold=all(out), run1=str(sum(wr for wr, _, _ in lv)))
    res['rate_mutants'] = mres
    return res


if __name__ == '__main__':
    import json
    which = sys.argv[1]
    def const(v, d): return 1
    def rnd(v, d): return 1 + (v[0] * 7919 + v[1] * 104729) % 13
    out = []
    if which == 'A':
        # (16,3,t=2), lower (3,1,2,4), roots (0,0): square and cube both in bin 0
        base = dict(c=const, rnd=rnd,
                    sq_is_6=lambda v, d: 1 if d[-2] == 6 else 0,
                    sq_is_zero=lambda v, d: 1 if d[-2] == 0 else 0,       # proposal mass 0 after restrict
                    sq_repeat=lambda v, d: 1 if d[-2] in d[:-2] else 0)
        out.append(case('A: p16 R3 t2 hist(3,1,2,4) roots 0,0', 16, 3, 1, (3, 1, 2, 4), (0, 0), 0, 1,
                        F(11, 12), F(1, 24), base, killed=True,
                        muts=('zero_avail', 'after', 'cube_old', 'zero_fresh')))
        # same history, nonzero frozen prefix: lower (3,1), frozen digits 2 and 4, next bins 0 and 2
        b = 48
        out.append(case('A2: p16 R3 frozen pair (2,4), k=1', 16, 3, 2, (3, 1), (2 + b * 0, 4 + b * 5), 1, 1,
                        F(11, 12), F(1, 24), base, killed=True, muts=('after', 'cube_old')))
        # R = 1
        out.append(case('A3: p20 R1 t2 hist(1,2,3)', 20, 1, 1, (1, 2, 3), (0, 0), 0, 1,
                        F(17, 20), F(1, 20), base, killed=True, muts=('after', 'cube_old', 'zero_avail')))
        # composite R not coprime to p: transfer claims no coprimality
        out.append(case('A4: p16 R6 (gcd 2) m2 t2 hist(6,1,2,3,4,5)', 16, 6, 2, (6, 1, 2, 3, 4, 5), (1, 1), 0, 1,
                        F(9, 10), F(3, 80), base, killed=True))
        # thresholds u=3/4, D=1/10 at equality (budget slack at t=2), both letters in bin 1 of spare 26
        hist = tuple(3 * i for i in range(1, 9)) + tuple(3 * i + 1 for i in range(14)) + tuple(3 * i + 2 for i in range(8))
        out.append(case('A5: p40 R3 t2 u=3/4 D=1/10, bins 1,1', 40, 3, 1, hist, (43, 43), 0, 1,
                        F(3, 4), F(1, 10), base, killed=True, muts=('after', 'cube_old', 'zero_avail')))
        # legal start, NOT balanced: bin 0 at the cap (8 = p/2 uses)
        hist2 = tuple(3 * i for i in range(1, 9))
        out.append(case('A6: p16 R3 unbalanced, bin0 used 8', 16, 3, 1, hist2, (0, 0), 0, 1,
                        F(3, 4), F(1, 10), base, killed=True))
    elif which == 'B':
        base = dict(c=const, rnd=rnd)
        out.append(case('B: p27 R4 t4 hist 1..20 roots 0,0', 27, 4, 2, tuple(range(1, 21)), (0, 0), 0, 2,
                        F(22, 27), F(1, 27), base, killed=True))
    print(json.dumps(out, indent=1, default=str))
