"""Referee B, pull request 294 (boundary strips).  Own program, written from the recorded statements
(the definitions as the assignment and the compile reports print them), not from the contributed check.py.

Objects (exact rationals throughout for positions, shifts, widths, lattice distances):
  window(xi, N)  = the integers j with ceil(N/2 - xi) <= j < ceil(3N/4 - xi)
  sample t       = (j + xi)/N;  points = (frac(R t^2), frac(R t^3))
  closeTo(B,d,x) : some integer a has |x - a/B| <= d       (closed)
  boundary       = the j with closeTo in coordinate 1 OR coordinate 2 (union, counted once)
  modes(s,z,L,eps): every nonzero k with |k|_inf <= L has |sum_j e(k.z_j)| <= #s * eps
  strips         : modes, B > 0, Y >= 16, B*Y <= L, B*d <= 4/Y, 0 <= eps <= 1/Y  =>  #boundary <= 9 pi^2 #s / Y
  Fejer.count    : 0 < H, eta <= 1/(2H) => #{|x_j - a| <= eta} <= pi^2/(4H) (#s + 2 sum_{1<=h<H} |sum_j e(h x_j)|)
Sums: Decimal at 70 digits (hp.py), error stated there; the box maximum of the modes is first located in
double precision with a rigorous error allowance and then recomputed at 70 digits.
"""
import cmath
import math
import sys
import time
from fractions import Fraction as Q
from itertools import product

import os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))   # own folder only (run with -I)
from hp import e as e_hp, mul, absval, dec, PI2_UP, PI2_LO, Dm

NMAX = 20000         # size limits
LMAX = 64
T0 = time.time()
OUT = []


def say(*a):
    s = " ".join(str(x) for x in a)
    OUT.append(s)
    print(s, flush=True)


def ceil_q(x):
    x = Q(x)
    return -((-x.numerator) // x.denominator)


def floor_q(x):
    x = Q(x)
    return x.numerator // x.denominator


def frac(x):
    return Q(x) - floor_q(x)


def window(xi, N):
    lo, hi = ceil_q(Q(N) / 2 - xi), ceil_q(Q(3) * N / 4 - xi)
    return list(range(lo, hi))


def points(R, N, xi):
    pts = []
    for j in window(xi, N):
        t = (j + Q(xi)) / Q(N)
        assert Q(1, 2) <= t < Q(3, 4)
        pts.append((frac(R * t * t), frac(R * t * t * t)))
    assert len(pts) <= NMAX
    return pts


def dist_lattice(B, x):
    """exact min_a |x - a/B| over all integers a (direct, nearest two candidates and their neighbours)."""
    a0 = floor_q(B * Q(x))
    return min(abs(Q(x) - Q(a, B)) for a in range(a0 - 1, a0 + 3))


def close_to(B, d, x):
    return dist_lattice(B, x) <= d


def close_open(B, d, x):
    return dist_lattice(B, x) < d


def boundary(pts, B, d, coords=(0, 1), test=close_to):
    return [j for j, p in enumerate(pts) if any(test(B, d, p[v]) for v in coords)]


# ---------- modes ----------
U = 2.0 ** -53


def box_modes_float(pts, L):
    """max over 0<|k|_inf<=L of |sum e(k.z)|/n in double precision, with a rigorous error allowance."""
    n = len(pts)
    assert L <= LMAX and n > 0
    xs = [float(p[0]) for p in pts]
    ys = [float(p[1]) for p in pts]
    best, arg = -1.0, None
    for k1 in range(0, L + 1):
        for k2 in range(-L, L + 1):
            if k1 == 0 and k2 <= 0:
                continue          # k and -k have the same modulus
            s = 0j
            for x, y in zip(xs, ys):
                s += cmath.exp(2j * math.pi * (k1 * x + k2 * y))
            a = abs(s) / n
            if a > best:
                best, arg = a, (k1, k2)
    # per term: phase error <= 2pi*((|k1|+|k2|)*2U + 2U*(2L+1)) , exp error <= 4U; summation <= n*U*n
    per = 2 * math.pi * (2 * L * 2 * U + 2 * U * (2 * L + 1)) + 4 * U
    allowance = per + n * U * 2 + 1e-15
    return best, arg, allowance


def mode_hp(pts, k):
    s = (Dm(0), Dm(0))
    for p in pts:
        v = e_hp(k[0] * p[0] + k[1] * p[1])
        s = (s[0] + v[0], s[1] + v[1])
    return absval(s)


def axis_moments_hp(pts, v, B, H):
    """|sum_j e(h B z_v)| for 1 <= h < H at 70 digits (powers of e(B z_v))."""
    base = [e_hp(B * p[v]) for p in pts]
    cur = list(base)
    res = []
    for h in range(1, H):
        s = (Dm(0), Dm(0))
        for c in cur:
            s = (s[0] + c[0], s[1] + c[1])
        res.append(absval(s))
        cur = [mul(c, b) for c, b in zip(cur, base)]
    return res


HP_ERR = Dm(10) ** -60   # generous bound for any 70-digit sum used below (n <= 5000, h <= 64)


# ---------- T1: Fejer count (C4.74 as printed) on shifted curve samples, at its equality eta = 1/(2H) ----------
def t1():
    cases = fails = 0
    worst = Dm(0)
    for R, N, xi in product((Q(8), Q(11, 3), Q(1000, 7), Q(4096)), (Q(64), Q(601, 3)), (Q(0), Q(-4, 3), Q(85, 2))):
        pts = points(R, N, xi)
        n = len(pts)
        for B, H in product((1, 2, 3, 5), (1, 2, 5, 8)):
            eta = Q(1, 2 * H)
            d = eta / B
            for v in (0, 1):
                hits = sum(1 for p in pts if close_to(B, d, p[v]))
                # the same set by the rescaled test |B z - a| <= B d (rescale)
                assert hits == sum(1 for p in pts if dist_lattice(1, B * p[v]) <= B * d)
                mom = axis_moments_hp(pts, v, B, H)
                bound = PI2_LO / (4 * H) * (n + 2 * sum(mom)) - HP_ERR * H
                cases += 1
                if Dm(hits) > bound:
                    fails += 1
                if bound > 0:
                    worst = max(worst, Dm(hits) / bound)
    say(f"T1 Fejer.count at eta = 1/(2H), curve samples: {cases} cases, {fails} failures, largest hits/bound {float(worst):.4f}")


# ---------- T2: strips on curve samples with eps COMPUTED as the largest normalised nonzero mode in the box ----------
def t2():
    rows = []
    tested = vacuous = fails = 0
    worst = 0.0
    params = [(Q(10**6 + 1, 3), Q(48000), Q(0), (16, 24, 32), (1, 2)), (Q(777777, 7), Q(48001, 2), Q(-4, 3), (16, 24), (1,)),
              (Q(2**20), Q(40000), Q(1, 2), (16, 24), (1,)), (Q(123457), Q(120001, 3), Q(85, 2), (16, 24, 32), (1, 2)),
              (Q(10**7, 11), Q(44000), Q(7, 11), (16, 24), (1,))]
    for R, N, xi, Ls, Bs in params:
        pts = points(R, N, xi)
        n = len(pts)
        for L in Ls:
            best, arg, allow = box_modes_float(pts, L)
            hp = float(mode_hp(pts, arg)) / n
            assert abs(hp - best) < allow + 1e-12, (hp, best)
            eps = Q(best + allow).limit_denominator(10**12) + Q(1, 10**12)   # rigorous upper bound
            for B in Bs:
                Ymax = min(Q(L, B), 1 / eps)
                if Ymax < 16:
                    vacuous += 1
                    rows.append(f"  R={R} N={N} xi={xi} n={n} L={L} B={B}: eps={float(eps):.4f} -> Y<16, hypotheses fail")
                    continue
                Y = Ymax
                d = Q(4) / (B * Y)               # the largest width allowed (equality B d = 4/Y)
                cnt = len(boundary(pts, B, d))
                c1 = len(boundary(pts, B, d, (0,)))
                c2 = len(boundary(pts, B, d, (1,)))
                lhs = Dm(cnt)
                rhs = 9 * PI2_LO * Dm(n) / dec(Y)
                tested += 1
                fails += lhs > rhs
                r = float(Dm(cnt) * dec(Y) / (PI2_LO * n))
                worst = max(worst, r)
                rows.append(f"  R={R} N={N} xi={xi} n={n} L={L} B={B}: eps={float(eps):.4f} (k={arg}) Y={float(Y):.2f} "
                            f"count={cnt} (c1={c1}, c2={c2}) bound={float(rhs):.1f} ratio count*Y/(pi^2 n)={r:.3f}")
    say(f"T2 strips on curve samples (eps computed): {tested} cases with hypotheses met, {vacuous} with eps > 1/16 "
        f"(statement vacuous), {fails} failures, largest count*Y/(pi^2 n) = {worst:.3f} (bound 9)")
    for r in rows:
        say(r)


# ---------- T3: samples whose nonzero box modes vanish exactly (product lattices), union counted directly ----------
def lattice_hits(q, s, B, d):
    return sum(1 for a in range(q) if close_to(B, d, frac(Q(a) / q + s)))


def t3():
    worst, where, cases, fails = 0.0, None, 0, 0
    Ys = [Q(16), Q(20), Q(23999, 1000), Q(24), Q(40), Q(64), Q(8883, 100), Q(100), Q(257, 2)]
    for B in (1, 2, 3, 5):
        for Y in Ys:
            L = ceil_q(B * Y)
            d = Q(4) / (B * Y)
            for q in (L + 1, L + 2, L + 7):
                # shifts: a fine rational grid and the shift that puts a point at distance exactly d from 0
                best = (-1, None)
                for s in [Q(k, 97 * q) for k in range(97)] + [d, -d, frac(-d)]:
                    h = lattice_hits(q, s, B, d)
                    if h > best[0]:
                        best = (h, s)
                h, s = best
                n = q * q
                union = 2 * h * q - h * h       # product lattice, both shifts equal: |X x [q] U [q] x Y|
                cases += 1
                fails += Dm(union) > 9 * PI2_LO * Dm(n) / dec(Y)
                r = float(Dm(union) * dec(Y) / (PI2_UP * n))
                if r > worst:
                    worst, where = r, (B, Y, q, s, union, n)
    say(f"T3 vanishing modes (product lattices q x q, q > L = ceil(BY), width at equality Bd = 4/Y): {cases} cases, "
        f"{fails} failures, largest count*Y/(pi^2 n) = {worst:.4f} at B,Y,q,shift,count,n = {where}")
    # brute-force confirmation of the product formula and of the vanishing modes on small cases (70 digits)
    for B, Y, q, s in ((1, Q(16), 17, Q(1, 4)), (2, Q(16), 33, Q(0)), (3, Q(17), 52, Q(1, 3))):
        L = ceil_q(B * Y)
        assert q > L
        d = Q(4) / (B * Y)
        pts = [(frac(Q(a) / q + s), frac(Q(b) / q + s)) for a in range(q) for b in range(q)]
        cnt = len(boundary(pts, B, d))
        h = lattice_hits(q, s, B, d)
        assert cnt == 2 * h * q - h * h
        mx = max(mode_hp(pts, (k1, k2)) for k1, k2 in ((1, 0), (0, 1), (L, L), (-L, 3), (L, 0)))
        assert mx < HP_ERR * 10, mx
    say("T3b product formula confirmed by enumeration on 3 cases; sampled box modes vanish to 1e-59 at 70 digits")


# ---------- T4: rank-one lattices (correlated coordinates, union may exceed the product's) ----------
def t4():
    worst, where, tried = 0.0, None, 0
    for Y in (Q(16), Q(20), Q(24)):
        L = ceil_q(Y)          # B = 1
        d = Q(4) / Y
        for q in range(L + 1, 900):
            good = 0
            for g in range(1, q):
                if any((g * k2) % q <= L or (g * k2) % q >= q - L for k2 in range(1, L + 1)):
                    continue
                pts = [(Q(a, q), frac(Q(g * a, q))) for a in range(q)]
                cnt = len(boundary(pts, 1, d))
                tried += 1
                r = float(Dm(cnt) * dec(Y) / (PI2_UP * q))
                if r > worst:
                    worst, where = r, (Y, q, g, cnt)
                good += 1
                if good >= 4:
                    break
    say(f"T4 rank-one lattices z=(a/q, ga/q) with no nonzero box mode (B=1, {tried} lattices): largest count*Y/(pi^2 n) = {worst:.4f} at Y,q,g,count = {where}")


# ---------- degenerate cases ----------
def degenerate():
    # exact hits, both endpoints, wraparound, simultaneous hits, open strips, one coordinate, B = 1, empty sample
    B, d = 3, Q(1, 40)
    probes = [(Q(0), Q(1, 2)), (Q(1, 3) + d, Q(1, 2)), (Q(2, 3) - d, Q(1, 2)), (1 - d, Q(1, 2)),
              (Q(1, 2), d), (d, 1 - d), (Q(1, 3) + d + Q(1, 10**9), Q(1, 2))]
    closed = boundary(probes, B, d)
    opened = boundary(probes, B, d, test=close_open)
    one = boundary(probes, B, d, (0,))
    assert closed == [0, 1, 2, 3, 4, 5], closed
    assert opened == [0], opened          # only the exact lattice point survives an open strip
    assert one == [0, 1, 2, 3, 5]
    say(f"D  probes at B=3, d=1/40: closed union {closed}, open union {opened} (exact boundary hits lost), "
        f"first coordinate only {one} (probe 4, hit only in coordinate 2, lost); probe 5 hit in both, counted once; "
        f"probe 3 = 1 - d hit through a = B (wraparound); probe 6 just outside: not counted")
    # B = 1 (coarse shape) and an empty sample
    assert boundary([(Q(1, 100), Q(1, 2)), (Q(99, 100), Q(1, 2))], 1, Q(1, 100)) == [0, 1]
    assert boundary([], 1, Q(1, 100)) == []
    say("D  B=1: distances to 0 and to 1 both counted; empty sample: count 0 <= 0 (Lean's probability is 0/0 = 0)")
    # empty windows: N so small that no j fits; the record's grid is never empty
    assert window(Q(0), Q(1)) == [] and len(window(Q(1, 2), Q(2))) == 0
    say("D  window(0, N=1) and window(1/2, N=2) are empty: strips/by_scale hold trivially there")


# ---------- mutants ----------
def mutants():
    pi2 = float(PI2_UP)
    # M1: a harmonic outside the box.  q = L+1 lattice in both coordinates, B = q: every point is an exact hit,
    # every nonzero mode with |k| <= L vanishes (eps = 0), but (H-1)B <= L and B*Y <= L fail.
    Y, L = Q(100), 100
    q = L + 1
    B = q
    d = Q(4) / (B * Y)
    h = lattice_hits(q, Q(0), B, d)
    union = 2 * h * q - h * h
    say(f"M1 harmonic outside the box: Y=100, L=100, B=101, lattice q=101: count {union} of n={q*q}, bound 9pi^2 n/Y = "
        f"{9*pi2*q*q/100:.1f}: FAILS (as it must)")
    # minimal violation (H-1)B = L+1: lattice q = L+1 cannot fail; scan
    worst = 0.0
    for Yv in (Q(100), Q(200), Q(1000)):
        H = floor_q(Yv / 8)
        for Bv in (1, 2, 3, 7):
            Lv = (H - 1) * Bv - 1
            dv = Q(4) / (Bv * Yv)
            for qv in (Lv + 1, (H - 1) * Bv, Bv * (H - 1) + Bv):
                best = max(lattice_hits(qv, Q(k, 13 * qv), Bv, dv) for k in range(13))
                un = 2 * best * qv - best * best
                worst = max(worst, float(un * Yv) / (pi2 * qv * qv))
    say(f"M1b (H-1)B = L+1 (one step outside): largest count*Y/(pi^2 n) on lattices {worst:.3f} < 9: cannot fail here (room)")
    # with L = 100, Y = 100 fixed: the smallest B at which a lattice q = 101 (shift grid) beats the bound
    first = None
    for Bv in range(1, 102):
        dv = Q(4) / (Bv * Y)
        best = max(lattice_hits(q, Q(k, 13 * q), Bv, dv) for k in range(13))
        un = 2 * best * q - best * best
        if un > Q(9) * Q(98696044, 10**7) * q * q / 100:
            first = (Bv, best, un)
            break
    say(f"M1c L=100, Y=100, lattice q=101 with shifts: the smallest B that beats 9pi^2 n/Y is {first} (B, hits per coordinate, union); "
        f"strips asks B <= L/Y = 1, the argument needs (H-1)B = 11B <= 100, i.e. B <= 9")
    # M2: eta just above 1/(2H) -- the kernel lower bound F_H(eta) >= 4H/pi^2 fails at once, the count on lattices does not
    # F_H(1/(2H)) = 1/(H sin^2(pi/(2H))) >= 4H/pi^2; locate eta* with F_H(eta*) = 4H/pi^2 by bisection
    def F(H, x):
        return (math.sin(math.pi * H * x) ** 2) / (H * math.sin(math.pi * x) ** 2)
    rows = []
    for H in (2, 3, 5, 12, 100, 10**4):
        lo, hi = 1 / (2 * H), 1 / H
        assert F(H, lo) >= 4 * H / math.pi ** 2
        for _ in range(200):
            mid = (lo + hi) / 2
            if F(H, mid) >= 4 * H / math.pi ** 2:
                lo = mid
            else:
                hi = mid
        rows.append(f"H={H}: eta*·2H={2*H*lo:.6f}")
    say("M2 the kernel step F_H(eta) >= 4H/pi^2 holds up to eta* > 1/(2H): " + "; ".join(rows) +
        " (equality only in the limit H -> infinity): room above 1/(2H), small for large H")
    # smallest eta*2H at which a lattice (moments 1..H-1 vanish: q >= H) breaks Fejer.count
    res = []
    for H in (5, 12, 50):
        best = None
        for qv in range(H, 6 * H):
            for k in range(1, qv // 2):
                if Q(2 * k + 1, qv) > Q(98696045, 10**7) / (4 * H):
                    r = Q(2 * H * k, qv)
                    if best is None or r < best[0]:
                        best = (r, qv, k)
                    break
        res.append(f"H={H}: eta*2H={float(best[0]):.3f} (q={best[1]}, k={best[2]})")
    say("M2b lattice failures of Fejer.count begin at " + "; ".join(res) + "; just above 1/(2H) none: room for lattices")
    # M3: Y just below 16: H = floor(Y/8) = 1; conclusion trivial for Y <= 9 pi^2
    say(f"M3 Y=15.99: H=floor(Y/8)=1 (Y<8: H=0, Fejer.count's 0<H fails); 9pi^2/Y = {9*pi2/15.99:.2f} >= 1, "
        f"so the conclusion is trivially true for every Y <= 9pi^2 = {9*pi2:.2f}: cannot fail (room), strips is empty there")
    # M4: H = floor(Y/4) and floor(Y/16)
    badY4 = [Y for Y in range(16, 2000) if not Q(4, Y) <= Q(1, 2 * (Y // 4))]
    badY16 = [Y for Y in range(16, 2000) if not Y <= 16 * (Y // 16)]
    say(f"M4 H=floor(Y/4): B d = 4/Y <= 1/(2H) fails for {len(badY4)} of 1984 integer Y in [16,2000) (all); "
        f"on the lattice q=H, eta=1/H the Fejer bound pi^2 n/(4H) is beaten by 3n/H: the step fails")
    say(f"M4b H=floor(Y/16): Y <= 16H fails for {len(badY16)} of 1984 integer Y (every Y not a multiple of 16); "
        f"the argument then gives at most (pi^2/2)(Y/H + 2) <= 17 pi^2 per Y, not 9 pi^2")
    # M5: least constant of the generic argument with H = floor(Y/8), eps = 1/Y:  sup (pi^2/2)(Y/H + 2(H-1)/H)
    sup, at = Q(0), None
    for num in range(16 * 1000, 400 * 1000):
        Yv = Q(num, 1000)
        H = floor_q(Yv / 8)
        c = (Yv / H + Q(2 * (H - 1), H)) / 2
        if c > sup:
            sup, at = c, Yv
    say(f"M5 least constant the generic argument gives (H=floor(Y/8), eps=1/Y, Y on a 1/1000 grid in [16,400)): "
        f"{float(sup):.4f} pi^2 at Y={float(at)} (sup 6.5 pi^2 as Y->24-); with eps=0: (pi^2/2)Y/H <= 6 pi^2; "
        f"for large Y it tends to 5 pi^2 (eps=1/Y) and 4 pi^2 (eps=0)")
    # M8/M9 at the smallest record parameters (exact integers): gamma = 100/50001, c = 1/5, i = d = 50001, b = 500010
    b, gi, m = 500010, 100, 10000            # gamma*i = 100 exactly, m = floor(c i) = 10000
    D = b ** (m + gi)                         # cutoff = ceil(b^(m+gamma i)), an integer here
    assert Q(100) * Q(100, 50001) < min(Q(1, 5), 1 - Q(4, 5)) and ceil_q(Q(100) / Q(100, 50001)) == 50001
    assert 50001 <= 500010 // 10
    # fine: B = b^m, Y = b^50 ; coarse: B = 1, Y = b^100
    assert b ** m * b ** 50 <= 2 * D and 1 * b ** 100 <= 2 * D
    # largest B allowed by B*b^y <= 2D at y = gamma i (by_scale asks B <= b^m)
    Bmax = 2 * D // b ** gi
    say(f"M8 smallest record parameters (b=500010, i=d=50001, gamma=100/50001, c=1/5, m=10000, gamma i=100): "
        f"B*b^y <= 2D holds for B up to {Bmax // b ** m} * b^m at y = gamma i (by_scale asks B <= b^m: room factor 2), "
        f"and for B up to 2 b^(m+50) at the fine y = 50")
    ylog = gi + math.log(2) / math.log(b)
    say(f"M9 y > gamma i with B = b^m: the box condition b^(m+y) <= 2D holds up to y = gamma i + log_b 2 = {ylog:.4f}; "
        f"eps = b^(-5 gamma i) <= b^(-y) up to y = 5 gamma i = 500; with B = 1 (coarse) both hold up to y = 500")
    # M10: eps = Y^(-1/2) in place of eps <= 1/Y (the fine case with b^(-gamma i/4)): a point mass on a lattice
    Yv = Q(10000)
    Lv = 10000
    qv = Lv + 1
    Mm = (qv * qv) // 99                    # M copies of the point (0,0): every box mode equals M exactly
    n = qv * qv + Mm
    eps = Q(Mm, n)
    assert eps <= Q(1, 100)                 # = Y^(-1/2)
    hl = lattice_hits(qv, Q(1, 2 * qv), 1, Q(4) / Yv)   # lattice shifted off the strip centre
    union = Mm + 2 * hl * qv - hl * hl
    say(f"M10 eps = Y^(-1/2) (Y=10^4, B=1, L=10^4): lattice 10001^2 plus {Mm} points at (0,0): every nonzero box mode is "
        f"{Mm} = {float(eps):.5f} n <= n/100; count {union} = {union/n:.5f} n > 9pi^2/Y = {9*pi2/10000:.5f}: FAILS (as it must); "
        f"needs Y > (9pi^2)^2 = {(9*pi2)**2:.0f}, met by b^(gamma i/2) >= 2^50 in the record's range")


def main():
    which = sys.argv[1:] or ["deg", "t1", "t3", "mut", "t2", "t4"]
    for w in which:
        {"deg": degenerate, "t1": t1, "t2": t2, "t3": t3, "t4": t4, "mut": mutants}[w]()
        say(f"   [{w} done at {time.time()-T0:.0f} s]")


if __name__ == "__main__":
    main()
