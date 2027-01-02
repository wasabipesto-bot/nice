"""Referee B, PR 374: rebuild C4.114's pool from the definitions (C4.112 `Long`, C4.113 `successful`,
C4.114 `sq`/`cb`/digits), the seeds of 374, and test covering, cost, start_seeds, guard_slope, gap1000 and
propagate on the ACTUAL child update at the next scale. Own code, standard library only.
Decisions at ties: labels, cutoffs and slope caps are decided in exact rationals; the geometric tests
(Long, Portion fields) at 60 significant digits, every margin below 1e-40 reported as a tie.
usage: python3 pool.py NAME B_num B_den [children:0/1] [window:0/1]"""
import sys
from fractions import Fraction as F
from decimal import Decimal as Dm, getcontext
from math import floor, ceil

getcontext().prec = 60
TIE = Dm(10) ** -40
S = F(2, 3)
L = (S - F(1, 1000))**2
R = (S + F(1, 1000))**3
CAP = F(2000, 2003)
THIRD = Dm(1) / Dm(3)

def dm(x):
    return Dm(x.numerator) / Dm(x.denominator)

class Scale:
    def __init__(self, B):
        self.B = B
        self.Bd = dm(B)
    def height(self, q, x):          # B (x/B)^q
        y = x / self.Bd
        if q == "sq":                 # q = 3/2
            return self.Bd * y * y.sqrt()
        return self.Bd * (y * y) ** THIRD   # q = 2/3
    def inv(self, q, n):             # x with height(x) = n
        z = Dm(n) / self.Bd
        if q == "sq":                 # y = z^(2/3)
            return self.Bd * (z * z) ** THIRD
        return self.Bd * z * z.sqrt()  # y = z^(3/2)
    def slope(self, q, x):           # slope q (x/B)
        y = x / self.Bd
        if q == "sq":
            return Dm(3) / 2 * y.sqrt()
        return Dm(2) / 3 / (y ** THIRD)

def depth(a):
    return Dm(3) / 10 * (1 + 1 / a) + Dm(1) / 100

stats = {"ties": 0, "minmargin": Dm(1), "tags": []}
def margin(v, tag=""):
    v = abs(v)
    if v < stats["minmargin"]:
        stats["minmargin"] = v
    if v < TIE:
        stats["ties"] += 1
        if len(stats["tags"]) < 5:
            stats["tags"].append(tag)

def long_witnesses(sc, q, x):
    """C4.112 Long for the unit [x, x+1] at scale sc: witnesses r (r = 0 or a slow-grid crossing)."""
    xd = Dm(x)
    Y0 = sc.height(q, xd)
    Y1 = sc.height(q, xd + 1)
    n0 = int(round(Y0))
    if abs(Y0 - n0) < Dm(10) ** -30:
        X = F(x)
        exact = (F(n0)**2 == X**3 / sc.B) if q == "sq" else (F(n0)**3 == sc.B * X * X)
        if exact:
            stats["exact_int"] = stats.get("exact_int", 0) + 1
            fl0 = n0
        else:
            margin(Y0 - n0)
            fl0 = n0 if Y0 > n0 else n0 - 1
    else:
        fl0 = floor(Y0)
    Y0 = Dm(fl0) if abs(Y0 - n0) < Dm(10) ** -30 and fl0 == n0 else Y0
    cands = [(Dm(0), fl0)]
    n = floor(Y0) + 1
    while Dm(n) <= Y1:
        r = sc.inv(q, n) - xd
        if Dm(0) <= r <= Dm(1):
            cands.append((r, n))
        n += 1
    wit = []
    for r, fl in cands:
        a = sc.slope(q, xd + r)
        d = depth(a)
        e1 = 1 - (r + d)
        if e1 < 0:
            margin(e1)
            continue
        margin(e1, f"end x={x} B={sc.B}")
        e2 = Dm(fl + 1) - sc.height(q, xd + r + d)
        margin(e2, f"top x={x} B={sc.B} r={float(r)}")
        if e2 >= 0:
            wit.append((r, fl, a, d))
    return wit

def main():
    name, num, den = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
    do_children = len(sys.argv) > 4 and sys.argv[4] == "1"
    window = len(sys.argv) > 5 and sys.argv[5] == "1"
    B = F(num, den)
    sc = Scale(B)
    lines = [f"scale {name}: B = {B} (= {float(B)}), B/8 integral: {(B / 8).denominator == 1}, window mode: {window}"]
    sides = {"sq": (F(1, 4), F(4, 9)), "cb": (F(8, 27), F(199, 200)**3)}
    pool = []            # (side, k, P, Q, square, cube, lo, hi, a)
    multi = 0
    nunits = 0
    for q, (u, v) in sides.items():
        start = ceil(B * u)
        stop = floor(B * v)                  # units k in [start, stop)
        ks = range(start, stop)
        if window:
            if q == "sq":
                ks = list(range(start, min(stop, start + 40))) + list(range(max(start, floor(B * L) - 40), min(stop, floor(B * L) + 40)))
            else:
                ks = list(range(start, min(stop, start + 40))) + list(range(max(start, floor(B * R) - 40), min(stop, floor(B * R) + 40)))
        for k in ks:
            nunits += 1
            wit = long_witnesses(sc, q, k)
            if len(wit) > 1:
                multi += 1
            if not wit:
                continue
            r, fl, a, d = wit[0]
            lo = Dm(k) + r
            hi = lo + d
            P = floor(lo)
            Q = fl
            sqd, cbd = (P, Q) if q == "sq" else (Q, P)
            pool.append((q, k, P, Q, sqd, cbd, lo, hi, a))
    lines.append(f"units scanned {nunits}, pool (long) {len(pool)}, units with more than one witness {multi}")
    # C4.114 facts used: fast label = k, digits, injectivity
    assert all(e[2] == e[1] for e in pool), "fast label differs from unit index"
    assert all(e[5] < e[4] and e[4] < B for e in pool), "digits fails"
    if not window:
        assert len({e[4] for e in pool}) == len(pool) and len({e[5] for e in pool}) == len(pool), "labels not injective"
        lines.append("fast label = unit index on every element; cube < square < B; both columns injective on the pool")
    else:
        lines.append("fast label = unit index on every element; cube < square < B (window: injectivity within window only)")
        assert len({e[4] for e in pool}) == len(pool) and len({e[5] for e in pool}) == len(pool)
    # seeds and reasons
    def is_seed(e):
        q, k, P, Q, sqd, cbd = e[:6]
        if not (B / 8 <= cbd):
            return False
        return (sqd + 1 <= B * L) if q == "sq" else (B * R <= cbd)
    seeds = [e for e in pool if is_seed(e)]
    disc = [e for e in pool if not is_seed(e)]
    strips = {"nearSquare": (floor(B * L - 1), floor(B * S**2)), "nearCube": (floor(B * S**3 - 1), floor(B * R)),
              "bottom": (floor(B / 8 - 1), floor(B / 8))}
    reason = {"nearSquare": 0, "nearCube": 0, "bottom": 0, "uncovered": 0}
    for e in disc:
        q, k, P, Q, sqd, cbd = e[:6]
        hit = False
        lo_, hi_ = strips["bottom"]
        if lo_ <= cbd <= hi_ and cbd < B / 8:
            reason["bottom"] += 1; hit = True
        lo_, hi_ = strips["nearSquare"]
        if lo_ <= sqd <= hi_ and q == "sq" and not (sqd + 1 <= B * L):
            reason["nearSquare"] += 1; hit = True
        lo_, hi_ = strips["nearCube"]
        if lo_ <= cbd <= hi_ and q == "cb" and not (B * R <= cbd):
            reason["nearCube"] += 1; hit = True
        if not hit:
            reason["uncovered"] += 1
    lines.append(f"seeds {len(seeds)}, discarded {len(disc)}; reasons {reason}")
    for nm, (a_, b_) in strips.items():
        w = {"nearSquare": B * S**2 - (B * L - 1), "nearCube": B * R - (B * S**3 - 1), "bottom": F(1)}[nm]
        lines.append(f"  strip {nm}: Icc({a_}, {b_}) has {b_ - a_ + 1} integers; real width + 2 = {float(w + 2):.4f}; within: {b_ - a_ + 1 <= w + 2}")
    if not window:
        lines.append(f"cost at D = empty (the worst D): discarded {len(disc)} <= B/200 = {float(B / 200):.2f}: {len(disc) <= B / 200}; discarded/B = {len(disc) / float(B):.6f}")
        sq_side = [e for e in pool if e[0] == "sq"]
        lines.append(f"  pool share near the split: square side units with k+1 > BL: {sum(1 for e in sq_side if e[2] + 1 > B * L)}, cube side with k < BR: {sum(1 for e in pool if e[0] == 'cb' and e[2] < B * R)}")
    # start_seeds: Guard, Portion, distinct; guard_slope at both unit ends (exact); gap1000 at lo
    bad = []
    max_a = Dm(0)
    for e in seeds:
        q, k, P, Q, sqd, cbd, lo, hi, a = e
        g = (B / 8 <= P and P + 1 <= B and B / 8 <= Q and Q + 1 <= B and
             ((q == "sq" and P + 1 <= B * L) or (q == "cb" and B * R <= P)))
        # slope cap on the closed unit, exactly: monotone, so the relevant end
        cap = (F(9, 4) * F(P + 1) / B <= CAP**2) if q == "sq" else (F(8, 27) * B / P <= CAP**3)
        aL, aH = sc.slope(q, lo), sc.slope(q, hi)
        Ylo, Yhi = sc.height(q, lo), sc.height(q, hi)
        fields = [Dm(P) <= lo, hi <= Dm(P + 1), Dm(Q) <= Ylo, Yhi <= Dm(Q + 1), lo <= hi,
                  Dm(2) / 3 <= min(aL, aH), max(aL, aH) <= 1]
        vs = [P + 1 - hi, Q + 1 - Yhi, min(aL, aH) - Dm(2) / 3, 1 - max(aL, aH)]
        if lo != P:          # r > 0 is a slow crossing: Ylo = Q is an identity there, lo - P is a margin
            vs.append(lo - P)
            fields[2] = True  # bottom: height(lo) = Q exactly at a crossing (identity; numerics give Q - 1e-58)
        else:                # r = 0: lo = P is an identity, Ylo - Q is a margin
            X = F(P)
            exact = (F(Q)**2 == X**3 / B) if q == "sq" else (F(Q)**3 == B * X * X)
            if exact:        # exact integral height at the unit start: bottom holds with equality, decided exactly
                fields[2] = True
            else:
                vs.append(Ylo - Q)
        for v in vs:
            margin(v)
        wide = abs(lo + depth(aL) - hi)   # equality by construction
        ok = g and cap and all(fields) and P != Q and wide < TIE
        if not ok:
            bad.append((q, k, g, cap, fields, P != Q, float(wide)))
        if aL > max_a:
            max_a = aL
    lines.append(f"  first failures: {bad[:4]}")
    lines.append(f"start_seeds on all {len(seeds)} seeds: Guard, Portion (7 fields; wide an identity), distinct labels, slope cap on the closed unit: failures {len(bad)}")
    lines.append(f"  largest localSlope over seeds {max_a:.12f} (cap 2000/2003 = {float(CAP):.12f})")
    if B >= 100000:
        worst = 1000 * (max_a + 16 / sc.Bd)
        lines.append(f"  gap1000: max 1000(a + 16/B) = {worst:.9f} <= 999: {worst <= 999}")
    else:
        worst = 1000 * (max_a + 16 / sc.Bd)
        lines.append(f"  (B < 100000: gap1000 not stated; max 1000(a + 16/B) = {worst:.6f})")
    # controls: untrimmed (discarded by the split) units whose slope breaks the cap or the K = 1000 condition
    c_cap = c_lo = c_k = 0
    for e in disc:
        q, k, P, Q, sqd, cbd, lo, hi, a = e
        if (q == "sq" and not (sqd + 1 <= B * L)) or (q == "cb" and not (B * R <= cbd)):
            capok = (F(9, 4) * F(P + 1) / B <= CAP**2) if q == "sq" else (F(8, 27) * B / P <= CAP**3)
            c_cap += not capok
            c_lo += sc.slope(q, lo) > dm(CAP)
            c_k += 1000 * (sc.slope(q, lo) + 16 / sc.Bd) > 999
    lines.append(f"controls (split-discarded units): unit-end slope above 2000/2003: {c_cap}; slope at lo above 2000/2003: {c_lo}; 1000(a_lo + 16/B) > 999: {c_k}")
    # children on the actual update (natural b = B only)
    if do_children and B.denominator == 1:
        b = int(B)
        sc2 = Scale(B * b)
        sq_seeds = sorted([e for e in seeds if e[0] == "sq"], key=lambda e: e[2])
        cb_seeds = sorted([e for e in seeds if e[0] == "cb"], key=lambda e: e[2])
        low_q = sorted(seeds, key=lambda e: e[5])
        chosen = {id(e): e for e in (sq_seeds[-2:] + cb_seeds[:2] + low_q[:2] + sq_seeds[:1] + cb_seeds[-1:]
                                     + sorted(seeds, key=lambda e: e[3])[-1:])}.values()
        nch = nlong = bad_s = bad_in = bad_g = bad_cap = 0
        smin, smax = b, -1
        for e in chosen:
            q, k, P, Q, sqd, cbd, lo, hi, a = e
            u = ceil(Dm(b) * (lo - P))
            v = floor(Dm(b) * (hi - P))
            if lo != P:
                margin(Dm(b) * (lo - P) - round(Dm(b) * (lo - P)))
            margin(Dm(b) * (hi - P) - round(Dm(b) * (hi - P)))
            for r in range(u, v):
                nch += 1
                x2 = b * P + r
                wit = long_witnesses(sc2, q, x2)
                if not wit:
                    continue
                nlong += 1
                r2, fl2, a2, d2 = wit[0]
                lo2 = Dm(x2) + r2
                hi2 = lo2 + d2
                s = fl2 - b * Q
                smin, smax = min(smin, s), max(smax, s)
                if not (0 <= s < b):
                    bad_s += 1
                    continue
                if not (Dm(b) * lo <= lo2 and hi2 <= Dm(b) * hi):
                    bad_in += 1
                P2, Q2, B2 = b * P + r, b * Q + s, B * b
                g = (B2 / 8 <= P2 and P2 + 1 <= B2 and B2 / 8 <= Q2 and Q2 + 1 <= B2 and
                     ((q == "sq" and P2 + 1 <= B2 * L) or (q == "cb" and B2 * R <= P2)))
                bad_g += not g
                cap = (F(9, 4) * F(P2 + 1) / B2 <= CAP**2) if q == "sq" else (F(8, 27) * B2 / P2 <= CAP**3)
                bad_cap += not cap
        lines.append(f"children on the actual update (scale bB = B^2) of {len(list(chosen))} extreme seeds: {nch} cut units, {nlong} long;"
                     f" slow offset s in [{smin}, {smax}]; s outside [0, b): {bad_s}; child span outside b*w: {bad_in};"
                     f" child Guard fails: {bad_g}; child slope cap fails: {bad_cap}")
    if window:
        for e in pool:
            q, k, P = e[0], e[1], e[2]
            if (q == "sq" and P + 1 == ceil(B * L)) or (q == "cb" and P == ceil(B * R)):
                lines.append(f"  boundary unit {q} k={k}: long, seed={is_seed(e)}, exact tie P+1 = BL: {q == "sq" and P + 1 == B * L}, P = BR: {q == "cb" and P == B * R}")
        lines.append(f"  boundary units scanned: sq k={ceil(B * L) - 1}, cb k={ceil(B * R)} (absent above = not long)")
    lines.append(f"  tie tags: {stats["tags"]}")
    lines.append(f"geometric ties (margin < 1e-40): {stats['ties']}; least margin seen {stats['minmargin']:.3e}; integral heights at integral unit starts decided exactly: {stats.get('exact_int', 0)}")
    print("\n".join(lines))

main()
