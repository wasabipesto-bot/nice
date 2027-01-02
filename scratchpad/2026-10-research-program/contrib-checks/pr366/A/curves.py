"""Referee A, pull request 366: the sufficient phase test (FAArc `minorant`) against 356's `Long` on exact
power curves. Standard library only. Every decision is an exact rational comparison; roots are bracketed by
integer roots at 40 decimal digits (lower and upper rational bounds), never rounded."""
from fractions import Fraction as Q
from math import isqrt, floor
import sys

K = 40
def icbrt(X):
    lo, hi = 0, 1
    while hi**3 <= X: hi *= 2
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid**3 <= X: lo = mid
        else: hi = mid
    return lo
def root_br(x, n):
    """rationals lo <= x^(1/n) <= hi for rational x >= 0"""
    X = (x.numerator * 10**(n * K)) // x.denominator
    r = isqrt(X) if n == 2 else icbrt(X)
    return Q(r, 10**K), Q(r + 1, 10**K)

def d(a): return Q(31, 100) + Q(3, 10) / a
def p(a): return Q(2, 5) + Q(19, 50) * a
def left(a): return Q(7, 10) - Q(31, 100) * a
def right(a): return Q(13, 10) - Q(69, 100) * a
def fr(x): return x - floor(x)

class Curve:
    """Y(t) = m((x0+t)/m)^q on the unit t in [0,1]; q = 3/2 or 2/3; x0, m rational."""
    def __init__(s, q, m, x0): s.q, s.m, s.x0 = q, Q(m), Q(x0)
    def le(s, t, c):   # Y(t) <= c, exact, c >= 0
        x = s.x0 + t
        return x**3 <= s.m * c**2 if s.q == '3/2' else s.m * x**2 <= c**3
    def lt(s, t, c):
        x = s.x0 + t
        return x**3 < s.m * c**2 if s.q == '3/2' else s.m * x**2 < c**3
    def floorY0(s):
        lo, hi = 0, 1                      # invariant: lo <= Y0 < hi
        while not s.lt(0, Q(hi)): hi *= 2
        while hi - lo > 1:
            mid = (lo + hi) // 2
            if s.lt(0, Q(mid)): hi = mid
            else: lo = mid
        return lo
    def speed_br(s, x):  # bracket of the slope F at absolute position x (= x0 + t)
        if s.q == '3/2':
            l, h = root_br(x / s.m, 2); return Q(3, 2) * l, Q(3, 2) * h
        l, h = root_br(s.m / x, 3); return Q(2, 3) * l, Q(2, 3) * h
    def cross_br(s, c):  # bracket of the absolute position x with Y = c
        if s.q == '3/2': return root_br(s.m * c**2, 3)
        return root_br(c**3 / s.m, 2)
    def inband(s):  # 2/3 <= F <= 1 on the closed unit (F monotone: check both ends exactly)
        if s.q == '3/2':   # F increasing; F(x)>=2/3 iff 81x >= 16m ; F(x) <= 1 iff 9x <= 4m
            return 81 * s.x0 >= 16 * s.m and 9 * (s.x0 + 1) <= 4 * s.m
        return 8 * s.m <= 27 * s.x0 and s.x0 + 1 <= s.m   # F decreasing
    def long_status(s, j):
        """returns ('yes', branch) if Long certified, ('no', None) if non-Long certified, ('?', None) otherwise.
        Within one unit Y rises by at most 1 (speed <= 1), so the only admissible r are 0 and the crossing of j+1."""
        # branch r = 0
        Fl, Fh = s.speed_br(s.x0)
        dhi, dlo = Q(31, 100) + Q(3, 10) / Fl, Q(31, 100) + Q(3, 10) / Fh
        if dhi <= 1 and s.le(dhi, Q(j + 1)): return ('yes', 1)
        first_no = (not s.le(dlo, Q(j + 1)))          # Y(depth(F0)) >= Y(dlo) > j+1
        # branch r = crossing of j+1 (if Y0 is an integer, r = 0 is also this crossing: covered above)
        cl, ch = s.cross_br(Q(j + 1))
        rl, rh = cl - s.x0, ch - s.x0
        Fl2 = min(s.speed_br(cl)[0], s.speed_br(ch)[0]); Fh2 = max(s.speed_br(cl)[1], s.speed_br(ch)[1])
        ehi = rh + Q(31, 100) + Q(3, 10) / Fl2
        elo = rl + Q(31, 100) + Q(3, 10) / Fh2
        if rh <= 1 and ehi <= 1 and s.le(ehi, Q(j + 2)): return ('yes', 2)
        second_no = (rl > 1) or (elo > 1) or (not s.le(elo, Q(j + 2)))
        if first_no and second_no: return ('no', None)
        return ('?', None)

def test(s, j, a, eps):
    """the Lean test accept(-(2 eps)) a (Y 0): fract Y0 <= left a - 2eps or right a + 2eps <= fract Y0"""
    lo, hi = left(a) - 2 * eps, right(a) + 2 * eps
    if s.le(0, j + lo): return 1
    if not s.lt(0, j + hi): return 2
    return 0

def controls():
    """check.py's grid: b = B = 10^4, refs as there, offsets r = 0, 17, ... < b; my own classification."""
    b = B = 10**4; m = b * B; eps = Q(16, B)
    tot = {'off': 0, 'b1': 0, 'b2': 0, 'gap': 0, 'masks': 0, 'acc_notcert': 0, 'inband_fail': 0,
           'long_rej': 0, 'mut0_bad': [], 'mut_small_bad': 0}
    lines = []
    for q, refs in (('3/2', [Q(i, 100) for i in (51, 55, 60, 65)]), ('2/3', [Q(i, 100) for i in (70, 75, 80, 90, 99)])):
        for t0 in refs:
            z = t0**2 if q == '3/2' else t0**3
            a = Q(3, 2) * t0 if q == '3/2' else Q(2, 3) / t0
            P = floor(B * z)
            assert Q(2, 3) <= a <= 1 and Q(P, B) <= z <= Q(P + 1, B) and Q(B, 8) <= P and P + 1 <= B
            c = [0, 0, 0]; verdict = []
            for r in range(0, b, 17):
                s = Curve(q, m, b * P + r)
                if not s.inband(): tot['inband_fail'] += 1
                j = s.floorY0()
                t = test(s, j, a, eps)
                c[t] += 1; tot['off'] += 1
                st = s.long_status(j)
                if t:
                    if st[0] != 'yes': tot['acc_notcert'] += 1
                elif st[0] == 'yes': tot['long_rej'] += 1
                verdict.append(1 if t else 0)
                # mutant: the test without the 2 eps margin, and with eps/20
                if test(s, j, a, Q(0)) and st[0] == 'no': tot['mut0_bad'].append((q, t0, r))
                if test(s, j, a, eps / 20) and st[0] == 'no': tot['mut_small_bad'] += 1
            n = len(verdict)
            for D in (set(), set(range(n)), set(range(0, n, 4)), {0, n - 1}):
                for u, v in ((0, n), (1, n - 1), (0, 0), (n - 1, n)):
                    kept = sum(verdict[i] for i in range(u, v) if i not in D)
                    assert kept == sum(verdict[u:v]) - sum(verdict[i] for i in D if u <= i < v)
                    assert v - u - len(D) <= sum(1 for i in range(u, v) if i not in D)
                    tot['masks'] += 1
            tot['b1'] += c[1]; tot['b2'] += c[2]; tot['gap'] += c[0]
            lines.append(f"q={q} ref={t0} a={a} P={P}: offsets {n}, test branch1 {c[1]}, branch2 {c[2]}, rejected {c[0]}; "
                         f"accepted share {float((c[1]+c[2])/Q(n)):.4f} vs p_a-4eps {float(p(a)-4*eps):.4f}")
    return lines, tot

def ties():
    """exact ties fract Y0 = lo(a) or = hi(a) on an actual unit, a the slope at a point z of the parent."""
    found = []
    # q = 3/2: b = B = 10^4, m = 10^8, x0 = (s/t)^2, Y0 = (s/t)^3/10^4, all rational
    b = B = 10**4; m = b * B; eps = Q(16, B)
    for which in ('lo', 'hi'):
        got = 0
        for t in range(1, 21):
            if got >= 3: break
            for s_ in range(4445 * t, 6667 * t):
                x0f = (s_ / t)**2
                Yf = (s_ / t)**3 / 1e4
                f = Yf - floor(Yf)
                af = (0.7 - 0.0032 - f) / 0.31 if which == 'lo' else (1.3 + 0.0032 - f) / 0.69
                if not (0.66 < af < 1.01): continue
                zf = (2 * af / 3)**2
                if abs(m * zf - x0f) > b + 2: continue
                x0 = Q(s_, t)**2; Y0 = Q(s_, t)**3 / 10**4; fY = fr(Y0)
                a = (Q(7, 10) - 2 * eps - fY) * Q(100, 31) if which == 'lo' else (Q(13, 10) + 2 * eps - fY) * Q(100, 69)
                if not (Q(2, 3) <= a <= 1): continue
                z = (Q(2, 3) * a)**2
                rmin = x0 - m * z                 # need r in [x0 - m z, x0 - m z + b], 0 <= r <= b-1
                r = max(0, -((-rmin.numerator) // rmin.denominator))
                if not (r <= b - 1 and r <= rmin + b): continue
                P = (x0 - r) / b
                if not (Q(B, 8) <= P and P + 1 <= B and P / B <= z <= (P + 1) / B): continue
                cv = Curve('3/2', m, x0)
                if not cv.inband(): continue
                j = floor(Y0); assert cv.floorY0() == j
                tst = test(cv, j, a, eps)
                lo, hi = left(a) - 2 * eps, right(a) + 2 * eps
                assert (fY == lo) if which == 'lo' else (fY == hi)
                # 1 - miss(lo, hi, Y0): miss = 1 iff 0 < fract(Y0 - lo) < hi - lo
                miss = 1 if (0 < fr(Y0 - lo) < hi - lo) else 0
                st = cv.long_status(j)
                found.append(f"q=3/2 tie at {which}: x0=({s_}/{t})^2 r={r} P={P} a={a} test={tst} 1-miss={1-miss} Long={st}")
                got += 1
                if got >= 3: break
    # q = 2/3: b = 10^4, m = M^3 with M = 500 (B = m/b = 12500), x0 = (c/e)^3, Y0 = 500 (c/e)^2
    M = 500; b = 10**4; m = M**3; B = Q(m, b); eps = 16 / B
    for which in ('lo', 'hi'):
        got = 0
        for e in range(1, 121):
            if got >= 3: break
            for c_ in range(334 * e, 500 * e):
                x0f = (c_ / e)**3
                Yf = 500 * (c_ / e)**2
                f = Yf - floor(Yf)
                epsf = float(eps)
                af = (0.7 - 2 * epsf - f) / 0.31 if which == 'lo' else (1.3 + 2 * epsf - f) / 0.69
                if not (0.66 < af < 1.01): continue
                zf = (2 / (3 * af))**3
                if abs(m * zf - x0f) > b + 2: continue
                x0 = Q(c_, e)**3; Y0 = 500 * Q(c_, e)**2; fY = fr(Y0)
                a = (Q(7, 10) - 2 * eps - fY) * Q(100, 31) if which == 'lo' else (Q(13, 10) + 2 * eps - fY) * Q(100, 69)
                if not (Q(2, 3) <= a <= 1): continue
                z = (Q(2, 3) / a)**3
                rmin = x0 - m * z
                r = max(0, -((-rmin.numerator) // rmin.denominator))
                if not (r <= b - 1 and r <= rmin + b): continue
                P = (x0 - r) / b
                if not (B / 8 <= P and P + 1 <= B and P / B <= z <= (P + 1) / B): continue
                cv = Curve('2/3', m, x0)
                if not cv.inband(): continue
                j = floor(Y0); assert cv.floorY0() == j
                tst = test(cv, j, a, eps)
                lo, hi = left(a) - 2 * eps, right(a) + 2 * eps
                assert (fY == lo) if which == 'lo' else (fY == hi)
                miss = 1 if (0 < fr(Y0 - lo) < hi - lo) else 0
                st = cv.long_status(j)
                found.append(f"q=2/3 tie at {which}: x0=({c_}/{e})^3 B=12500 r={r} P={P} a={a} test={tst} 1-miss={1-miss} Long={st}")
                got += 1
                if got >= 3: break
    return found

if __name__ == "__main__":
    lines, tot = controls()
    print("\n".join(lines))
    print(f"TOTAL offsets {tot['off']}, branch1 {tot['b1']}, branch2 {tot['b2']}, rejected {tot['gap']}, mask/cut checks {tot['masks']}")
    print(f"accepted by the test but Long not certified: {tot['acc_notcert']}; units failing InBand: {tot['inband_fail']}")
    print(f"rejected by the test yet Long certified (allowed, test is only sufficient): {tot['long_rej']}")
    print(f"MUTANT margin 0 (test with eps=0): accepted and certified NON-Long: {len(tot['mut0_bad'])}; first instances {tot['mut0_bad'][:3]}")
    print(f"MUTANT margin eps/20: accepted and certified NON-Long: {tot['mut_small_bad']}")
    sys.stdout.flush()
    for l in ties(): print(l)
