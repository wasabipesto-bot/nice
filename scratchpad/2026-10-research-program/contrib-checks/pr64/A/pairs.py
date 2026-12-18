"""Referee A, PR 64: §3 (R = 3 and R >= 9, two equal cube digits at distance m/(2T)) at real moduli m >= 1e16.
Own sweep (closed-form lift of F mod m along k = k_start + i*lam*H), target {(b/m)F(k)} = 1/2, then the two cube
digits at k and k + d are computed from the definition and compared; both positions checked inside the window.
Also: the list of admissible R <= 361 (R | z^2+z+1 solvable) and the R = 3 congruence 3 | P.
Usage: python3 -I pairs.py [mexp]"""
import os, sys, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
from math import gcd, isqrt
from common import Digit


def admissible(R):
    return any((z*z + z + 1) % R == 0 for z in range(R))


def run_case(R, h, e, P, lam):
    m = 4*R*P; y = h*P + e; x = 2*y
    X = x**3
    assert (X - 8*e) % (2*m) == 0 and ((X - 8*e)//(2*m)) % 2 == 1 and gcd(x*x, m) == 4
    A = (X - 8*e)//(2*m)
    D = Digit(m, x)
    T = 9 if R == 3 else R
    assert m % (2*T) == 0
    d = lam*m//(2*T)
    H = 2*R*R
    N = isqrt(m); J = N//H
    # residue k0 mod T with 2e(2k0+d-1)+A = 0 mod T  (independent solve by search)
    k0s = [k0 for k0 in range(T) if (2*e*(2*k0 + d - 1) + A) % T == 0]
    assert len(k0s) == 1
    k0 = k0s[0]
    if lam == 1:
        k = 2*H; k += (k0 - k) % T
        while (k - k0) % H and False: pass
    else:
        k = -2*H; k -= (k - k0) % T
    # step lam*H keeps k mod T (T | H)
    assert H % T == 0
    F0 = D.Fmod(k)
    d0 = (D.Fmod(k + lam*H) - F0) % m
    if d0 > Fr(m, 2): d0 -= m
    L = lambda i: F0 + i*d0 + 4*e*H*H*i*(i-1)
    assert abs(d0 + 8*e*H*H*(J-1)) < Fr(m, 2) and (d0 > 0) == (e > 0)
    phi0 = F0 - int(F0)
    target = (Fr(1, 2) - phi0) % 1            # want L/m = target mod 1, so b/m*F = F + F/m has frac ~ 1/2
    L0 = L(0)
    if e > 0:
        goal = (target + (L0/m - target).__ceil__())*m
        lo, hi = 0, J
        assert L(hi) >= goal
        while hi - lo > 1:
            mid = (lo + hi)//2
            if L(mid) >= goal: hi = mid
            else: lo = mid
    else:
        goal = (target + (L0/m - target).__floor__())*m
        lo, hi = 0, J
        assert L(hi) <= goal
        while hi - lo > 1:
            mid = (lo + hi)//2
            if L(mid) <= goal: hi = mid
            else: lo = mid
    kk = k + lam*hi*H
    assert D.in_cube_window(lam, kk) and D.in_cube_window(lam, kk + d)
    Fk = D.Fmod(kk)
    frac = (Fk*(m + 1)/m) % 1
    c1, c2 = D.cube(kk), D.cube(kk + d)
    return c1 == c2, float(frac), kk, d


if __name__ == '__main__':
    mexp = int(sys.argv[1]) if len(sys.argv) > 1 else 16
    rnd = random.Random(64)
    Rs = [R for R in range(3, 362, 2) if R != 7 and admissible(R)]
    bad = [R for R in range(3, 362, 2) if admissible(R) and not all((p == 3 or p % 3 == 1) for p in range(2, R+1) if R % p == 0 and all(p % q for q in range(2, p)))]
    print('admissible odd R in [3,361] other than 7:', len(Rs), Rs[:12], '...', Rs[-3:])
    print('admissible R with a prime factor not 3 and not 1 mod 3:', bad, '; 5 admissible:', admissible(5), '; 9 admissible:', admissible(9))
    # R = 3 forces 3 | P
    viol = 0
    for h in (1, 5):
        for e in (-1, 1):
            for P in range(1, 400):
                y = h*P + e
                if (y*y + e*y + 1) % 3 == 0 and P % 3: viol += 1
    print('R=3 cases with 3 not dividing P:', viol)
    n = fails = 0; worst = 0.0
    for R in Rs:
        hs = sorted({1, 2*R - 1} | {rnd.randrange(1, 2*R, 2) for _ in range(3)})
        hs = [h for h in hs if gcd(h, R) == 1]
        if R <= 13: hs = [h for h in range(1, 2*R, 2) if gcd(h, R) == 1]
        for h in hs:
            for e in (-1, 1):
                P = 10**mexp//(4*R) + 1
                cnt = 0
                while cnt < (R if R <= 13 else 2):
                    y = h*P + e
                    if (y*y + e*y + 1) % R == 0 and (R != 3 or P % 3 == 0):
                        for lam in (-1, 1):
                            ok, frac, kk, d = run_case(R, h, e, P, lam)
                            n += 1
                            worst = max(worst, abs(frac - .5))
                            if not ok:
                                fails += 1
                                print('FAIL', R, h, e, P, lam, frac)
                        cnt += 1
                    P += 1
    print(f'mexp={mexp}: two-cube cases {n}, failures {fails}, max |frac-1/2| {worst:.5f}')
