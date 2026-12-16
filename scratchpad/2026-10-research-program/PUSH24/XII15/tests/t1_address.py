#!/usr/bin/env python3
"""XII-15 test 1: digit forms and Lemma A (square-address criterion), exact arithmetic.

Part 0: the cube digit D(k) = floor(b*{F(k)/m}) against long division (high end) and the b-adic expansion (low end);
        the square digit forms y_j (high, j >= 1) and y_kappa (low, kappa >= 2) of XII5 Lemma 1 against the same.
Part A: Lemma A.  For eps = +1 (high) / -1 (low), every integer k and every real lift t with
        F(k) - eps*x^2/m = t + g*j',  -1 < t < 1:  if  floor(z' + t) = 0  and  1/b <= z' < 1 - 1/b  (z' = {z + eps*s/m}),
        then D(k) equals the square digit at every address j-1 = R*j' (mod M) (high) / kappa+1 = R*j' (mod M) (low).
        Also counted: how often the hypothesis holds, by wrap value w = floor(z + eps*s/m), and the converse statistic
        (collision present although (i) fails: allowed, the lemma is one-directional).
Usage: t1_address.py [seed]
"""
import sys, random
from fractions import Fraction as Fr
from math import gcd

def high_digits(num, den, b, n):
    r, out = num, []
    for _ in range(n):
        r *= b; out.append(r // den); r %= den
    return out            # out[j-1] = digit j after the point

def low_digits(num, den, b, n):
    inv = pow(den, -1, b); N = num; out = []
    for _ in range(n):
        dg = (N * inv) % b; out.append(dg); N = (N - dg * den) // b
    return out            # out[j] = b-adic digit j

def Dk(X, m, k):
    b = m + 1
    Nk = X * (k * (k - 1) // 2) * m * m + X * k * m + X      # F(k)/m = Nk / m^3
    return (b * (Nk % m**3)) // m**3, Nk

def run(mlist, seed, per_m, nk):
    rng = random.Random(seed)
    tot = dict(p0c=0, p0s=0, hyp=0, ok=0, bad=0, w0=0, w1=0, wm1=0, lifts=0)
    for m in mlist:
        b = m + 1
        xs = list(range(1, m)) if m <= per_m else [rng.randrange(1, m) for _ in range(per_m)]
        # always include structured digits
        for xx in (1, 2, 3, m - 1, m - 2, m - 3, m // 2, m // 3, 2 * m // 3):
            if 1 <= xx < m: xs.append(xx)
        for x in xs:
            X = x**3; q2, s = divmod(x * x, m); g = gcd(x * x, m); M = m // g
            if s == 0: continue
            R = pow(s // g, -1, M) if M > 1 else 0
            n = nk + 4
            hs = high_digits(x * x, m * m, b, n)          # hs[j-1], j>=1
            hc = high_digits(X, m**3, b, n)               # hc[j-1] = D(j-1)
            ls = low_digits(x * x, m * m, b, n)           # ls[kappa]
            lc = low_digits(-X, m**3, b, n)               # lc[j] = D(-j-1)
            # part 0: cube digits
            for j in range(1, n + 1):
                assert hc[j - 1] == Dk(X, m, j - 1)[0]; tot['p0c'] += 1
            for j in range(0, n):
                assert lc[j] == Dk(X, m, -j - 1)[0]; tot['p0c'] += 1
            # part 0: square digit forms
            for j in range(1, n + 1):
                N = (q2 + (j - 1) * s) % m
                assert hs[j - 1] == N + (1 if N + s >= m else 0); tot['p0s'] += 1
            for kap in range(2, n):
                N = ((kap + 1) * s - q2 - 1) % m
                assert ls[kap] == N + (1 if N >= s else 0); tot['p0s'] += 1
            # full-period square digit tables for the address test (period M)
            per = min(M, 4000)
            hsq = {}   # (j-1) mod M -> digit, j>=1
            for j in range(1, per + 1):
                N = (q2 + (j - 1) * s) % m
                hsq[(j - 1) % M] = N + (1 if N + s >= m else 0)
            lsq = {}   # (kappa+1) mod M -> digit, kappa>=2
            for kap in range(2, per + 2):
                N = ((kap + 1) * s - q2 - 1) % m
                lsq[(kap + 1) % M] = N + (1 if N >= s else 0)
            for eps in (1, -1):
                ks = range(0, nk) if eps == 1 else range(-nk, 0)
                for k in ks:
                    D, Nk = Dk(X, m, k)
                    z = Fr(Nk % m**3, m**3)
                    Tk = Fr(Nk, m * m) - eps * Fr(x * x, m)          # F(k) - eps x^2/m
                    zz = z + eps * Fr(s, m); w = zz.numerator // zz.denominator; zp = zz - w
                    t0 = Tk - g * (Tk.numerator // (Tk.denominator * g))   # in [0, g)
                    for t in (t0, t0 - g):
                        if not (-1 < t < 1): continue
                        tot['lifts'] += 1
                        jp = (Tk - t) / g
                        assert jp.denominator == 1
                        jp = int(jp)
                        hyp = (-zp <= t < 1 - zp) and (Fr(1, b) <= zp < 1 - Fr(1, b))
                        addr = (R * jp) % M
                        tab = hsq if eps == 1 else lsq
                        if addr not in tab: continue
                        if hyp:
                            tot['hyp'] += 1
                            tot['w0' if w == 0 else ('w1' if w == 1 else 'wm1')] += 1
                            if tab[addr] == D: tot['ok'] += 1
                            else:
                                tot['bad'] += 1
                                print('FAIL', m, x, eps, k, t, zp, D, tab[addr])
    return tot

if __name__ == '__main__':
    seed = int(sys.argv[1]) if len(sys.argv) > 1 else 1
    rng = random.Random(seed + 1000)
    adversarial = [720, 840, 1260, 2520, 5040, 1024, 4096, 729, 2187, 3125, 2401, 2 * 3**6, 4 * 3**5, 9 * 2**7,
                   2**5 * 3**3 * 7, 2310, 30030, 4 * 1009, 9 * 1013, 8 * 997, 3 * 2003, 7 * 11 * 13 * 4, 3**4 * 2**4 * 5,
                   1000, 999, 1001, 6561, 8192]
    small_all = list(range(3, 61))
    rand = [rng.randrange(100, 20000) for _ in range(30)]
    t = run(small_all, seed, per_m=10**9, nk=40)
    print('all digits, m = 3..60        :', t)
    t = run(adversarial, seed, per_m=60, nk=60)
    print('adversarial m (60 digits each):', t)
    t = run(rand, seed, per_m=40, nk=60)
    print('random m in [100, 20000)     :', t)
