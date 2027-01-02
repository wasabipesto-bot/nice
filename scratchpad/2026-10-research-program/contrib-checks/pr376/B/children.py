"""Referee B, pull request 376: actual children on the curved grids, both orientations, two or three levels.
Own model from the record (C4.38 §2.1) and C4.112/C4.114's definitions as read: height q m x = m (x/m)^q,
slope q z = q z^(q-1), depth a = 3/10 (1 + 1/a) + 1/100; a unit [k, k+1] is long if a portion starting at 0, or at
the slow crossing inside it, of fast length depth(slope at its start) keeps one slow floor; the label is that floor.
Decimal arithmetic at 60 digits; every decisive comparison's margin is recorded (reported minimum)."""
import sys, random
from decimal import Decimal as Dd, getcontext
from fractions import Fraction as Fr
getcontext().prec = 60
ONE = Dd(1)
minmargin = [Dd(10)]
def cmp_le(a, b):            # a <= b, recording the margin
    m = abs(b - a)
    if m < minmargin[0]: minmargin[0] = m
    if m < Dd(10) ** -45: raise SystemExit(f"tie below 1e-45: {a} {b}")
    return a <= b

def height(q, m, x): return Dd(m) * (Dd(x) / Dd(m)) ** q
def slope(q, z): return q * z ** (q - ONE)
def depth(a): return Dd(3) / 10 * (1 + 1 / a) + Dd(1) / 100
def floor(x): return int(x.to_integral_value(rounding="ROUND_FLOOR"))
def ceil(x): return int(x.to_integral_value(rounding="ROUND_CEILING"))

from math import isqrt
def icbrt(n):
    r = int(round(n ** (1.0 / 3))) if n < 10**300 else int(Dd(n) ** (ONE / 3))
    while r ** 3 > n: r -= 1
    while (r + 1) ** 3 <= n: r += 1
    return r
def hfloor(q, m, x):
    """Exact floor of height q m x at an integer x."""
    return isqrt(x ** 3 // m) if q == Q32 else icbrt(m * x * x)
def hle(q, m, x, N):
    """Exact test height q m x <= N at integers x, N >= 0."""
    return x ** 3 <= N * N * m if q == Q32 else m * x * x <= N ** 3
def hge(q, m, x, N):
    return N * N * m <= x ** 3 if q == Q32 else N ** 3 <= m * x * x

def long_portion(q, m, k):
    """Long portion of the unit [k, k+1] at scale m: (lo, hi, slow floor) or None."""
    x0 = Dd(k); s0 = hfloor(q, m, k)
    d = depth(slope(q, x0 / m))
    if cmp_le(d, ONE) and cmp_le(height(q, m, x0 + d), Dd(s0 + 1)):
        return (x0, x0 + d, s0)
    xs = Dd(m) * (Dd(s0 + 1) / Dd(m)) ** (ONE / q)    # crossing of the slow level s0+1
    r = xs - x0
    if not cmp_le(r, ONE): return None
    d = depth(slope(q, xs / m))
    if cmp_le(r + d, ONE) and cmp_le(height(q, m, xs + d), Dd(s0 + 2)):
        return (xs, xs + d, s0 + 1)
    return None

LEFT = (Dd(2) / 3 - Dd(1) / 1000) ** 2
RIGHT = (Dd(2) / 3 + Dd(1) / 1000) ** 3
def in_range(B, P): return Fr(B, 8) <= P and P + 1 <= B
def side_ok(q, B, P):
    return (P + 1 <= Dd(B) * LEFT) if q == Q32 else (Dd(B) * RIGHT <= P)
Q32, Q23 = Dd(3) / 2, Dd(2) / 3

def roots(q, b):
    """First level at B = b: units P with a long portion, Guard (both labels in range, side), P != Q."""
    R = []
    for P in range(0, b):
        if not in_range(b, P) or not side_ok(q, b, P): continue
        lp = long_portion(q, b, P)
        if lp is None: continue
        lo, hi, Q = lp
        if not in_range(b, Q) or P == Q: continue
        a = slope(q, lo / b); a1 = slope(q, hi / b)
        assert Dd(2) / 3 <= min(a, a1) and max(a, a1) <= 1
        R.append((P, Q, lo, hi, frozenset({P, Q})))
    return R

stats = {}
def advance(q, b, B, X, D, tag, mutants):
    """Children of every node of X (parents at scale B) at scale bB; checks of PCAdvance's claims."""
    m = b * B; kids = []; st = stats.setdefault(tag, dict(parents=0, children=0, idx_min=b, idx_max=-1,
        lab_min=b, lab_max=-1, cover_fail=0, closed_out=0, leftlabel_coll=0, lab_only_coll=0, fast_only_coll=0))
    for (P, Q, lo, hi, H) in X:
        st["parents"] += 1
        u = ceil(b * (lo - P)); v = floor(b * (hi - P))
        assert 0 <= u <= v <= b
        last = -1; leftlabels = []
        for i in range(u, v):
            k = b * P + i
            # Cover: slow heights of the child unit inside [bQ, bQ+b]
            if not (hge(q, m, k, b * Q) and hle(q, m, k + 1, b * Q + b)):
                st["cover_fail"] += 1
            leftlabels.append(hfloor(q, m, k) - b * Q)
            lp = long_portion(q, m, k)
            if lp is None: continue
            clo, chi, S = lp
            s = S - b * Q
            assert 0 <= s < b, (P, Q, i, s)
            assert s > last, "slow labels not strictly increasing on one cut"
            last = s
            if i in D or s in D or i in H or s in H or i == s: continue      # fresh
            # the child is Live at scale m: Guard and the slope band on its portion
            assert in_range(m, k) and in_range(m, S) and side_ok(q, m, k)
            a0 = slope(q, clo / m); a1 = slope(q, chi / m)
            assert Dd(2) / 3 <= min(a0, a1) and max(a0, a1) <= 1
            Hn = H | {i, s}; assert len(Hn) == len(H) + 2
            kids.append((k, S, clo, chi, frozenset(Hn), (P, i, s)))
            st["idx_min"] = min(st["idx_min"], i); st["idx_max"] = max(st["idx_max"], i)
            st["lab_min"] = min(st["lab_min"], s); st["lab_max"] = max(st["lab_max"], s)
        # mutant C1: label by the floor at the unit's left end (not the long portion's floor)
        if len(set(leftlabels)) < len(leftlabels): st["leftlabel_coll"] += 1
        # mutant C2: closed cut (index v included): does unit v leave the span b*w?
        if v < b and Dd(b * P + v + 1) > b * hi: st["closed_out"] += 1
    fasts = [c[0] for c in kids]; slows = [c[1] for c in kids]
    assert len(set(fasts)) == len(fasts), "fast labels collide"
    assert len(set(slows)) == len(slows), "slow labels collide"
    # mutants C3/C4: drop the parent from a label (digit only)
    st["lab_only_coll"] += len(slows) - len({c[5][2] for c in kids})
    st["fast_only_coll"] += len(fasts) - len({c[5][1] for c in kids})
    st["children"] += len(kids)
    return [(k, S, clo, chi, Hn) for (k, S, clo, chi, Hn, _) in kids]

def run(bs, depth3):
    rng = random.Random(375)
    lines = []
    for q, name in ((Q32, "q=3/2 (fast t^2)"), (Q23, "q=2/3 (fast t^3)")):
        for b in bs:
            for Dkind in ("empty", "3b/10"):
                D = set() if Dkind == "empty" else set(rng.sample(range(b), (3 * b) // 10))
                X = roots(q, b)
                Ps = [x[0] for x in X]; Qs = [x[1] for x in X]
                assert len(set(Ps)) == len(Ps) and len(set(Qs)) == len(Qs)
                Xd = [x for x in X if x[0] not in D and x[1] not in D]
                tag = f"{name} b={b} D={Dkind}"
                X2 = advance(q, b, b, Xd, D, tag + " level1->2", None)
                lines.append(f"{tag}: roots {len(X)} (outside D {len(Xd)}), level-2 children {len(X2)}")
                if depth3 and b in depth3:
                    X3 = advance(q, b, b * b, X2, D, tag + " level2->3", None)
                    lines.append(f"{tag}: level-3 children {len(X3)}")
    return lines

def sides(bs):
    """First level: the two orientations' roots; cross-orientation label collisions; larger side >= half."""
    lines = []
    for b in bs:
        A = roots(Q32, b); C = roots(Q23, b)
        fa = {x[0] for x in A}; fc = {x[0] for x in C}; sa = {x[1] for x in A}; sc = {x[1] for x in C}
        lines.append(f"sides b={b}: square-fast {len(A)}, cube-fast {len(C)}, larger >= half of total: "
                     f"{2*max(len(A),len(C)) >= len(A)+len(C)}; fast-label collisions across sides {len(fa & fc)}, "
                     f"slow-label collisions across sides {len(sa & sc)}, fast(one side)=slow(other) {len(fa & sc)+len(fc & sa)}")
    return lines

if __name__ == "__main__":
    bs = [int(a) for a in sys.argv[1].split(",")]
    d3 = [int(a) for a in sys.argv[2].split(",")] if len(sys.argv) > 2 else []
    for l in sides(bs): print(l)
    lines = run(bs, d3)
    for l in lines: print(l)
    for tag, st in stats.items(): print(tag, st)
    print(f"minimum margin of a decisive comparison: {minmargin[0]:.3e} (60-digit arithmetic)")
