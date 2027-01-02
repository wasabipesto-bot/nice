"""Referee A, pull request 354: own exact checks (standard library only).

Mirrors the Lean definitions of Lumen.Moving as read (cut, Fixed, bin, depth, left, right, rate, accept)
and tests the inner statements on exact data. Usage: python3 check_a.py [part ...]; parts 1..7.
"""
import sys
from fractions import Fraction as Fr
from itertools import combinations_with_replacement
from math import isqrt, floor
import random

# ---------------------------------------------------------------- definitions as read from the Lean text
def depth(t): return Fr(3, 10) * (1 + 1 / t) + Fr(1, 100)
def left(t): return 1 - t * depth(t)
def right(t): return 1 - t * (1 - depth(t))
def rate(t): return Fr(2, 5) + Fr(19, 50) * t
def fract(y): return y - floor(y)

def cut(c, t, u):            # u = fract(y) already
    return 1 if (u < t or (c and u == t)) else 0

def accept(z, t, u):
    return 1 if (u <= left(t) + z or right(t) - z <= u) else 0

def binK(K, y): return floor(y * K)

def fixed_E(us):
    """Lean's Fixed constant: sup over u<=v<=n, c, t in [0,1] of |sum_{Ico u v}(cut c t u_i - t)|.
    For fixed (t, c) it is max P - min P of the prefix sums; in t the function is piecewise affine between
    the values u_i, so the sup is attained at t in {0, 1} U {u_i} with one of the two conventions."""
    best = Fr(0)
    for t in {Fr(0), Fr(1), *us}:
        for c in (False, True):
            y = lo = hi = Fr(0)
            for u in us:
                y += cut(c, t, u) - t
                lo = min(lo, y); hi = max(hi, y)
            best = max(best, hi - lo)
    return best

def fixed_E_grid(us, grid):
    best = Fr(0)
    for t in grid:
        for c in (False, True):
            y = lo = hi = Fr(0)
            for u in us:
                y += cut(c, t, u) - t
                lo = min(lo, y); hi = max(hi, y)
            best = max(best, hi - lo)
    return best

def trend(th):
    inc = all(th[i] <= th[i + 1] for i in range(len(th) - 1))
    dec = all(th[i] >= th[i + 1] for i in range(len(th) - 1))
    return inc or dec

# ---------------------------------------------------------------- part 1: constants, exact
def part1():
    print("== part 1: constants")
    for a in (Fr(2, 3), Fr(7, 10), Fr(3, 4), Fr(5, 6), Fr(9, 10), Fr(1)):
        assert left(a) == Fr(7, 10) - Fr(31, 100) * a and right(a) == Fr(13, 10) - Fr(69, 100) * a
        assert 1 + a - 2 * a * depth(a) == rate(a)
        assert 1 - right(a) + left(a) == rate(a)
    # everything is affine in (a, z) on [2/3,1] x [-1/10,1/10]: extremes at the corners
    corners = [(a, z) for a in (Fr(2, 3), Fr(1)) for z in (Fr(-1, 10), Fr(1, 10))]
    L = [left(a) + z for a, z in corners]; R = [right(a) - z for a, z in corners]
    gap = [right(a) - z - left(a) - z for a, z in corners]
    print(" left+z in [%s, %s]; right-z in [%s, %s]; min gap %s (at a=1, z=1/10)" %
          (min(L), max(L), min(R), max(R), min(gap)))
    assert min(L) >= 0 and max(R) <= 1 and min(gap) == Fr(1, 50)
    # record's claims in C4.38 §2.1: 1/2 < a d(a) <= d(a) < 1 and p_a > 13/20 on [2/3,1]
    for a in (Fr(2, 3), Fr(1)):
        print(" a=%s: a*d=%s d=%s p=%s" % (a, a * depth(a), depth(a), rate(a)))
    # first_count arithmetic: 2*((K+1)*12b/K^2 + b/K) <= 2*(2K*12b/K^2 + b/K) = 50b/K
    for K in range(1, 200):
        exact = 2 * (Fr(K + 1) * Fr(12, K * K) + Fr(1, K))
        assert exact <= Fr(50, K) and 2 * (2 * K * Fr(12, K * K) + Fr(1, K)) == Fr(50, K)
    print(" 2*((K+1)*12/K^2+1/K) at K=1: %s (=50), K=2: %s, K=100: %s (vs 50/K=%s)" %
          (2 * (2 * 12 + 1), 2 * (Fr(3) * 3 + Fr(1, 2)), 2 * (Fr(101) * Fr(12, 10000) + Fr(1, 100)), Fr(50, 100)))
    # thresholds
    bmin = lambda K: (700 * K ** 8) ** 2
    print(" smallest admissible b: K=1: %d, K=2: %d" % (bmin(1), bmin(2)))
    pmax = rate(Fr(1)); triv = max(pmax, 1 - rate(Fr(2, 3)))
    K = 1
    while Fr(50, K) >= triv: K += 1
    print(" trivial bound |count - sum p| <= %s n <= %s b; 50/K < %s first at K=%d; b >= %d (~10^%d)" %
          (triv, triv, triv, K, bmin(K), len(str(bmin(K))) - 1))
    K2 = 51
    print(" (50/K < 1 first at K=51: b >= %d, ~10^%d)" % (bmin(K2), len(str(bmin(K2))) - 1))
    # largest K at a given b: 700^2 K^16 <= b
    for e in (20, 33, 40, 60):
        b = 10 ** e; K = 1
        while bmin(K + 1) <= b: K += 1
        print(" b=10^%d: largest K=%d, 50b/K = %.3g b" % (e, K, 50 / K))

# ---------------------------------------------------------------- part 2: the generic lemma on small exact data
def check_moving(us, th, K, E=None):
    n = len(us)
    if E is None: E = fixed_E(us)
    bins = [binK(K, t) for t in th]
    worst = Fr(0)
    for k in range(K + 1):
        F = [i for i in range(n) if bins[i] == k]
        if F: assert F == list(range(F[0], F[-1] + 1)), ("band not consecutive", k, th)
        for i in F:
            assert Fr(k, K) <= th[i] <= min(Fr(1), Fr(k, K) + Fr(1, K)), "sandwich"
        for c in (False, True):
            s = sum(cut(c, th[i], us[i]) - th[i] for i in F)
            assert abs(s) <= E + Fr(len(F), K), "band_error"
    for c in (False, True):
        s = sum(cut(c, th[i], us[i]) - th[i] for i in range(n))
        bound = (K + 1) * E + Fr(n, K)
        assert abs(s) <= bound, "moving"
        worst = max(worst, abs(s) / bound if bound else Fr(0))
    return worst

def part2():
    print("== part 2: consecutive / sandwich / band_error / moving on exact data")
    cnt = 0
    vals = [Fr(j, 6) for j in range(7)]
    for n in range(0, 7):
        for us in ([Fr((5 * i + 2) % 6, 6) for i in range(n)], [Fr(i % 3, 3) for i in range(n)]):
            E = fixed_E(us)
            for th in combinations_with_replacement(vals, n):
                for order in (list(th), list(th)[::-1]):
                    for K in (1, 2, 3, 6, 7):
                        check_moving(us, order, K, E); cnt += 1
    print(" exhaustive: %d cases (n<=6, theta on sixths incl. bin edges k/K, plateaus, theta=0 and 1, ties)" % cnt)
    rnd = random.Random(354)
    worst = Fr(0)
    for trial in range(400):
        n = rnd.randint(1, 40)
        den = rnd.choice([7, 12, 30, 64])
        us = [Fr(rnd.randrange(den), den) for _ in range(n)]
        th = sorted(Fr(rnd.randrange(den + 1), den) for _ in range(n))
        if rnd.random() < 0.5: th = th[::-1]
        K = rnd.randint(1, 12)
        worst = max(worst, check_moving(us, th, K)); cnt += 1
    print(" random: 400 more; largest |error|/bound seen %.4f" % float(worst))
    # cross-check of the reduction used in fixed_E against a fine grid of t
    for trial in range(30):
        n = rnd.randint(1, 25)
        us = [Fr(rnd.randrange(12), 12) for _ in range(n)]
        assert fixed_E(us) >= fixed_E_grid(us, [Fr(j, 240) for j in range(241)])
        assert fixed_E(us) == fixed_E_grid(us, sorted({Fr(0), Fr(1), *us}))
    print(" fixed_E >= grid value at 241 cutoffs on 30 random sets: ok")

# ---------------------------------------------------------------- part 3: split_test and the ties
def part3():
    print("== part 3: split_test identity, ties at both cutoffs, separated")
    cnt = 0
    for a in (Fr(2, 3), Fr(7, 10), Fr(5, 6), Fr(99, 100), Fr(1)):
        for z in (Fr(-1, 10), Fr(-1, 20), Fr(0), Fr(1, 20), Fr(1, 10)):
            L, R = left(a) + z, right(a) - z
            assert 0 <= L < R <= 1
            for u in (Fr(0), L, (L + R) / 2, R, (1 + R) / 2, R + (1 - R) / 2, L / 2):
                if not (0 <= u < 1): continue
                lhs = accept(z, a, u) - (rate(a) + 2 * z)
                rhs = (cut(True, L, u) - L) - (cut(False, R, u) - R)
                assert lhs == rhs; cnt += 1
            assert accept(z, a, L) == 1 and accept(z, a, R) == 1      # both ties kept
            eps = Fr(1, 10 ** 9)
            assert accept(z, a, L + eps) == 0 and accept(z, a, R - eps) == 0
    print(" %d identity cases; ties u=L and u=R are hits, L+eps and R-eps are not" % cnt)

# ---------------------------------------------------------------- exact phases of the samples
class Phases:
    """x_i = b((A+i)/b)^q for rational A, b. q=3/2: x = sqrt(R), R=(A+i)^3/b; q=2/3: x = cbrt(R), R=b(A+i)^2."""
    def __init__(self, q, A, b):
        self.q, self.A, self.b = q, Fr(A), Fr(b)
        self.m = 2 if q == Fr(3, 2) else 3
    def R(self, i):
        k = self.A + i
        return k ** 3 / self.b if self.m == 2 else self.b * k * k
    def floor_x(self, i):
        r = self.R(i); fl = r.numerator // r.denominator
        if self.m == 2: return isqrt(fl)
        x = int(round(fl ** (1 / 3)))
        while x ** 3 > fl: x -= 1
        while (x + 1) ** 3 <= fl: x += 1
        return x
    def fract_le(self, i, c):   # fract(x_i) <= c, c rational in [0,1]
        F = self.floor_x(i); return self.R(i) <= (F + c) ** self.m
    def fract_ge(self, i, c):
        F = self.floor_x(i); return self.R(i) >= (F + c) ** self.m
    def approx(self, i, bits=200):  # floor(fract(x_i) * 2^bits)
        r = self.R(i); N = (r.numerator << (self.m * bits)) // r.denominator
        if self.m == 2: X = isqrt(N)
        else:
            X = int(round(float(N) ** (1 / 3))) if N < 2 ** 1000 else None
            lo, hi = 0, 1 << (N.bit_length() // 3 + 2)
            while lo < hi:
                mid = (lo + hi + 1) // 2
                if mid ** 3 <= N: lo = mid
                else: hi = mid - 1
            X = lo
        return X - (self.floor_x(i) << bits)

def slope_rounded(P, i, D=10 ** 6):
    """floor(D * q * ((A+i)/b)^(q-1)) / D, exact, clipped to [2/3, 1] (monotone in i)."""
    k = P.A + P.i0 if False else P.A + i
    if P.m == 2:   # 1.5 sqrt(k/b)
        r = Fr(9, 4) * D * D * k / P.b; v = isqrt(r.numerator // r.denominator)
    else:          # (2/3) cbrt(b/k)
        r = Fr(8, 27) * D ** 3 * P.b / k; fl = r.numerator // r.denominator
        v = int(round(fl ** (1 / 3)))
        while v ** 3 > fl: v -= 1
        while (v + 1) ** 3 <= fl: v += 1
    a = Fr(v, D)
    return min(max(a, Fr(2, 3)), Fr(1))

def hit(P, i, a, z):
    return 1 if (P.fract_le(i, left(a) + z) or P.fract_ge(i, right(a) - z)) else 0

# ---------------------------------------------------------------- part 4: the chain with the actual Fixed constant
def part4():
    print("== part 4: two_cuts with the ACTUAL Fixed constant of the sample phases (b far below the threshold)")
    for q in (Fr(3, 2), Fr(2, 3)):
        for (A, b) in ((Fr(125), Fr(1000)), (Fr(1000, 7), Fr(1000)), (Fr(250), Fr(2000))):
            P = Phases(q, A, b)
            n = floor(b - A) + 1
            bits = 200; S = 1 << bits
            ap = [P.approx(i, bits) for i in range(n)]
            # Fixed constant, approximately (2^-200 resolution; not used for any decision at a tie)
            order = sorted(set(ap))
            best = 0
            for T in [0, S] + order:
                for c in (False, True):
                    y = lo = hi = 0
                    for v in ap:
                        y += (S if (v < T or (c and v == T)) else 0) - T
                        lo = min(lo, y); hi = max(hi, y)
                    best = max(best, hi - lo)
            E = best / S
            slopes = [slope_rounded(P, i) for i in range(n)]
            assert trend(slopes)
            for K in (1, 4, 16):
                for z in (Fr(-1, 10), Fr(0), Fr(1, 10)):
                    cntv = sum(hit(P, i, slopes[i], z) for i in range(n))
                    err = abs(cntv - sum(rate(a) + 2 * z for a in slopes))
                    bound = 2 * ((K + 1) * E + n / K)
                    assert float(err) <= bound + 1e-9
                print("  q=%s A=%s b=%s n=%d E=%.3f K=%d: |count-sum| (z=0) = %.3f <= 2((K+1)E+n/K) = %.1f" %
                      (q, A, b, n, E, K, float(abs(sum(hit(P, i, slopes[i], 0) for i in range(n)) -
                                                       sum(rate(a) for a in slopes))), bound))

# ---------------------------------------------------------------- part 5: end statement at the smallest admissible b
def part5():
    print("== part 5: unshifted/first_count at K=1, b=(700*1^8)^2=490000 (admissible, no content: bound 50b)")
    b = Fr(490000)
    for q in (Fr(3, 2), Fr(2, 3)):
        NMAX = int(sys.argv[-1]) if sys.argv[-1].isdigit() and len(sys.argv[-1]) > 2 else 20000
        for A in (b / 8, b - NMAX + 1, Fr(489999)):
            P = Phases(q, A, b)
            n = min(floor(b - A) + 1, NMAX)   # any n with A + n - 1 <= b is admissible
            slopes = [slope_rounded(P, i) for i in range(n)]
            assert trend(slopes)
            out = []
            for z in (Fr(-1, 10), Fr(0), Fr(1, 10)):
                cntv = sum(hit(P, i, slopes[i], z) for i in range(n))
                err = cntv - sum(rate(a) + 2 * z for a in slopes)
                assert abs(err) <= 50 * b
                out.append("z=%s: %.2f" % (z, float(err)))
            print("  q=%s A=%s n=%d  count - sum(p+2z): %s  (bound 50b = 24500000)" % (q, A, n, "; ".join(out)))

# ---------------------------------------------------------------- part 6: the controls of check.py, own code
def part6():
    print("== part 6: controls reported in the notes")
    cnt = sum(1 for n in range(7) for _ in combinations_with_replacement(range(5), n)) * 3 * 2
    print(" mesh count n<=6, 5 cutoff values, K in {1,3,8}, two orders: %d" % cnt)
    us = [Fr((25 * i) % 64, 64) for i in range(1024)]
    E = fixed_E(us)
    K = 8
    bound = (K + 1) * E + Fr(1024, K)
    inc = sum(cut(True, u, u) - u for u in us)
    strict = sum(cut(False, u, u) - u for u in us)
    print(" negative control: E=%s, bound (K+1)E+n/K=%s, inclusive moving error %s, strict %s, trend? %s" %
          (E, bound, inc, strict, trend(us)))

# ---------------------------------------------------------------- part 7: changes that must fail
def part7():
    print("== part 7: mutants")
    # M1: drop monotonicity (Trend) in `moving`: the control above is an instance (part 6).
    # M2: second cutoff counted strictly (u > right - z) instead of >=: tie lost.
    a, z = Fr(1), Fr(0); R = right(a) - z
    mutated = 1 if (R <= left(a) + z or R > R) else 0
    print(" M2 strict second test at u = right(1) = %s: mutated hit %d, Lean accept %d -> the tie is lost" %
          (R, mutated, accept(z, a, R)))
    # M3: shift range widened to |z| <= 11/100: separation fails at a=1
    z = Fr(11, 100); print(" M3 |z|=11/100, a=1: left+z=%s, right-z=%s, strict order %s" %
                           (left(Fr(1)) + z, right(Fr(1)) - z, left(Fr(1)) + z < right(Fr(1)) - z))
    # M4: slope range widened below 2/3: cutoffs stay ordered until a = (0.6-2z)/0.38; d(a) >= 1/2 until 30/19
    print(" M4 gap 0.6-0.38a-2z at z=1/10 is zero at a=%s; left>=0 fails at a=%s (z=-1/10)" %
          ((Fr(6, 10) - Fr(2, 10)) / Fr(38, 100), (Fr(7, 10) - Fr(1, 10)) / Fr(31, 100)))
    # M5: band loss n/K halved in `moving`: search for an instance
    rnd = random.Random(7); found = None
    for trial in range(3000):
        n = rnd.randint(2, 30); K = rnd.randint(1, 6); den = rnd.choice([4, 6, 8, 12])
        us = [Fr(rnd.randrange(den), den) for _ in range(n)]
        th = sorted(Fr(rnd.randrange(den + 1), den) for _ in range(n))
        E = fixed_E(us)
        for c in (False, True):
            s = abs(sum(cut(c, th[i], us[i]) - th[i] for i in range(n)))
            if s > (K + 1) * E + Fr(n, 2 * K):
                found = (n, K, us, th, c, s, E); break
        if found: break
    if found:
        n, K, us, th, c, s, E = found
        print(" M5 loss n/(2K): fails at n=%d K=%d c=%s: error %s > %s; us=%s th=%s" %
              (n, K, c, s, (K + 1) * E + Fr(n, 2 * K), [str(u) for u in us], [str(t) for t in th]))
    else:
        print(" M5 loss n/(2K): no instance in 3000 random trials (not decided)")
    # M6: (K+1)E replaced by K*E
    rnd = random.Random(11); found = None
    for trial in range(3000):
        n = rnd.randint(2, 30); K = rnd.randint(1, 6); den = rnd.choice([4, 6, 8, 12])
        us = [Fr(rnd.randrange(den), den) for _ in range(n)]
        th = sorted(Fr(rnd.randrange(den + 1), den) for _ in range(n))
        E = fixed_E(us)
        for c in (False, True):
            s = abs(sum(cut(c, th[i], us[i]) - th[i] for i in range(n)))
            if s > K * E + Fr(n, K):
                found = (n, K, us, th, c, s, E); break
        if found: break
    print(" M6 (K+1)E -> KE:", ("fails at n=%d K=%d c=%s: error %s > %s; us=%s th=%s" %
          (found[0], found[1], found[4], found[5], found[1] * found[6] + Fr(found[0], found[1]),
           [str(u) for u in found[2]], [str(t) for t in found[3]])) if found else "no instance (not decided)")

# ---------------------------------------------------------------- part 8: exact ties on actual sample phases
def part8():
    print("== part 8: exact threshold ties on actual sample phases (admissible windows, n = 1 and n = 2)")
    # q = 3/2, b = 700^2: at A + i = s^2 the phase is (s^3 mod 700)/700
    b = Fr(490000); q = Fr(3, 2); found = 0
    for s in range(248, 701):
        r = (s ** 3) % 700
        for side in ("left", "right"):
            a = Fr(490 - r, 217) if side == "left" else Fr(910 - r, 483)
            if not (Fr(2, 3) <= a <= 1): continue
            P = Phases(q, Fr(s * s), b)
            cutv = left(a) if side == "left" else right(a)
            assert fract(Fr(s ** 3, 700)) == cutv
            assert P.fract_le(0, cutv) and P.fract_ge(0, cutv) and hit(P, 0, a, 0) == 1
            found += 1
    print("  q=3/2, b=490000: %d windows with u_0 exactly on a cutoff (left or right); all counted as hits" % found)
    # q = 2/3, b = (1000/7)^3: at A + i = c^3 the phase is (6c^2 mod 7)/7
    b = Fr(1000, 7) ** 3; q = Fr(2, 3); found = 0
    for c in range(72, 143):
        r = (6 * c * c) % 7
        for side, num in (("left", 3), ("right", 5)):
            if r != num: continue
            a = (Fr(7, 10) - Fr(3, 7)) / Fr(31, 100) if side == "left" else (Fr(13, 10) - Fr(5, 7)) / Fr(69, 100)
            P = Phases(q, Fr(c ** 3), b)
            cutv = left(a) if side == "left" else right(a)
            assert cutv == Fr(num, 7) and Fr(2, 3) <= a <= 1
            assert P.fract_le(0, cutv) and P.fract_ge(0, cutv) and hit(P, 0, a, 0) == 1
            found += 1
    print("  q=2/3, b=(1000/7)^3: %d windows with u_0 exactly on a cutoff; all counted as hits" % found)

if __name__ == "__main__":
    parts = [p for p in sys.argv[1:] if len(p) == 1] or ["1", "2", "3", "6", "7", "4", "5"]
    for p in parts: globals()["part" + p]()
    print("done")
