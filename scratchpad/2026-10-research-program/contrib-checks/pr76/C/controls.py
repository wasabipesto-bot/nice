#!/usr/bin/env python3
"""Referee C (third reading), PR 76, point 3 (adapted from our own pr72/C/controls.py): controls from the definitions
at three real moduli in [9e12, 1e14); the g = 9 part uses the 16-step sweep of divisor-ranks section 5.1 (Hit.lean)
in the new regime 7000H <= R < 50000H.
Digits are computed from first principles (b-adic low digits of x^2/m^2 and -x^3/m^3, real high digits of
(x/m)^2, (x/m)^3), validated against brute-force expansion for the first 40 positions.
Collisions predicted by the proofs are located and confirmed on these digits.  Standard library only."""
import random, sys
from math import gcd, isqrt
random.seed(20261218)

def C2(k): return k*(k-1)//2

class Base:
    def __init__(s, m):
        s.m = m; s.b = m+1; s.m2 = m*m; s.m3 = m*m*m
        s.E = -(-m//10)
    # ---- definitional digits (positions numbered as in [C12]: low j>=0, high j>=1 after the point)
    def sq_low(s, x2, j):   # digit j of the b-adic x^2/m^2 (j >= 3)
        m, m2 = s.m, s.m2
        q = (-x2*(1 - (j+1)*m)) % m2
        return (s.b*q)//m2
    def cu_low(s, X, j):    # digit j of the b-adic -X/m^3 (j >= 3)
        m, m3 = s.m, s.m3
        inv = 1 - (j+1)*m + ((j+1)*(j+2)//2)*m*m
        q = (X*inv) % m3
        t = s.b*q
        d = t//m3
        if t % m3 == 0: d -= 1
        return d
    def sq_high(s, x2, j):  # digit j after the point of x^2/m^2
        r = (x2*(1 + (j-1)*s.m)) % s.m2
        return (s.b*r)//s.m2
    def cu_high(s, X, j):
        m = s.m
        r = (X*(1 + (j-1)*m + ((j-1)*(j-2)//2)*m*m)) % s.m3
        return (s.b*r)//s.m3
    # ---- validation against brute force
    def validate(s, x, K=40):
        b, m = s.b, s.m; x2, X = x*x, x**3
        BK = b**K
        Y = (x2*pow(m*m, -1, BK)) % BK
        Z = (-X*pow(m**3, -1, BK)) % BK
        Hs = (x2*b**K)//(m*m); Hc = (X*b**K)//(m**3)
        def dig(N, j): return (N//b**j) % b
        for j in range(3, K-1):
            assert s.sq_low(x2, j) == dig(Y, j), ("sq_low", j)
            assert s.cu_low(X, j) == dig(Z, j), ("cu_low", j)
            assert s.sq_high(x2, j) == dig(Hs, K-j), ("sq_high", j)
            assert s.cu_high(X, j) == dig(Hc, K-j), ("cu_high", j)
    # cube digit in the k-indexing of [X5.1]: low digit j <-> k = -j-1, high digit j <-> k = j-1
    def Zk(s, X, k):
        return s.cu_low(X, -k-1) if k < 0 else s.cu_high(X, k+1)
    # ---- square-digit membership: smallest position p in [lo, hi] whose square digit equals v, or None
    def sq_find(s, x2, v, end, lo, hi):
        m = s.m; B, sres = divmod(x2, m)
        g = gcd(sres, m)
        best = None
        for N in (v, v-1):
            if not (0 <= N < m): continue
            if end == 'low':
                if (N + (1 if N >= sres else 0)) != v: continue
                rhs = N + B + 1          # (p+1)*s == N+B+1 mod m
                off = 1
            else:
                if (N + (1 if N >= m - sres else 0)) != v: continue
                rhs = N - B              # (p-1)*s == N-B mod m
                off = -1
            if rhs % g: continue
            mg = m//g
            t = (rhs//g * pow(sres//g, -1, mg)) % mg   # = p+1 (low) or p-1 (high) mod m/g
            p0 = t - off
            # smallest p >= lo in class p0 mod mg
            p = p0 + ((lo - p0 + mg - 1)//mg)*mg if p0 < lo else p0 - ((p0 - lo)//mg)*mg
            if p <= hi and (best is None or p < best): best = p
        return best

def is_prime(n):
    if n < 2: return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n % p == 0: return n == p
    d, r = n-1, 0
    while d % 2 == 0: d//=2; r+=1
    for a in (2,3,5,7,11,13,17,19,23,29,31,37):
        x = pow(a, d, n)
        if x in (1, n-1): continue
        for _ in range(r-1):
            x = x*x % n
            if x == n-1: break
        else: return False
    return True

def first_sq_cube(Bs, x, end, maxk=5000, sqhi=None, cuhi=None, partner=None):
    """first cube position (from the start of the end) whose digit equals a square digit of `partner`
    (default x itself) within the window; returns (cube pos, square pos) or None"""
    y = x if partner is None else partner
    x2, X = y*y, x**3
    E = Bs.E
    if end == 'low':
        cu_rng = range(3, min(E-1, 3+maxk)); sq_lo, sq_hi = 3, (E-1 if sqhi is None else sqhi)
        dig = lambda j: Bs.cu_low(X, j)
    else:
        cu_rng = range(3, min(E-5, 3+maxk)); sq_lo, sq_hi = 3, (E-5 if sqhi is None else sqhi)
        dig = lambda j: Bs.cu_high(X, j)
    for j in cu_rng:
        p = Bs.sq_find(x2, dig(j), end, sq_lo, sq_hi)
        if p is not None: return (j, p)
    return None

def main():
    out = open(sys.argv[1], 'w') if len(sys.argv) > 1 else sys.stdout
    P = lambda *a: (print(*a, file=out), out.flush())
    # ---------- moduli
    m1 = 7*2**41
    H2 = 7*13*109
    m2 = 9*H2*2**27
    m3 = 12*2500000000003  # generic: part prime to 6 large and composite
    while m3 % 5 == 0 or m3 % 4 == 2: m3 += 12
    for m in (m1, m2, m3):
        assert 9*10**12 <= m < 10**14 and m % 5 and m % 4 != 2
    P(f"m1 = {m1} = 7*2^41; m2 = {m2} = 2^{(m2 & -m2).bit_length()-1}*3^? *{H2}; m3 = {m3}")
    B1, B2, B3 = Base(m1), Base(m2), Base(m3)
    # ---------- validation of the digit formulas
    for Bs in (B1, B2, B3):
        for _ in range(5):
            Bs.validate(random.randrange(2, Bs.m - 1))
    P("digit formulas validated against brute-force expansion (positions 3..38, 15 digits)")

    # ---------- (A) units: square-cube collision within the window, both ends, all three moduli
    for name, Bs in (("m1", B1), ("m2", B2), ("m3", B3)):
        worst = 0; cnt = 0; fail = 0
        while cnt < 150:
            x = random.randrange(2, Bs.m - 1)
            if gcd(x, Bs.m) != 1: continue
            cnt += 1
            for end in ('low', 'high'):
                r = first_sq_cube(Bs, x, end)
                if r is None: fail += 1
                else: worst = max(worst, r[0], r[1])
        P(f"units {name}: {cnt} digits x 2 ends: collisions found in all but {fail}; largest position used {worst} (window {Bs.E})")

    # ---------- (B) g = 9 at m2: the #66 collision Z(l) = Z(l+2R) with a <= l < l+2R < a+m/20
    m = m2; H = H2; R = m//(9*H); assert R*9*H == m and 7000*H <= R < 50000*H; P(f"g=9 regime at m2: R = {R}, R/H = {R/H:.1f} (7000 <= R/H < 50000)")
    D = 2*m**3; Cc = 216*m*m*H*H
    # all g = 9 class digits: x = 3y, 2X = 9mA + 54e (the reduced form); enumerate y via CRT of cube roots
    # solve y^3 == t (mod m/3)?  2*27y^3 = 9mA + 54e  <=> y^3 == e (mod m/3) [from (1,27)] or 2y^3 == e mod m/3 ... brute: use the class equations directly
    L = m//6
    fac = {}
    t = L
    for p in (2, 3, 7, 13, 109):
        while t % p == 0: fac[p] = fac.get(p, 0) + 1; t //= p
    assert t == 1
    def roots(rhs):  # solutions y mod L of y^3 == rhs, prime power by prime power, then CRT
        sols = [(0, 1)]
        for p, k in fac.items():
            pk = p**k
            rs = [y for y in range(p) if (y**3 - rhs) % p == 0]
            pe = p
            while pe < pk:
                pe2 = pe*p
                rs = [y + i*pe for y in rs for i in range(p) if ((y+i*pe)**3 - rhs) % pe2 == 0]
                pe = pe2
            sols = [((a*pk*pow(pk, -1, M0) + r*M0*pow(M0, -1, pk)) % (M0*pk), M0*pk) for (a, M0) in sols for r in rs]
        return [a for a, _ in sols]
    digits9 = set(); bycls = {}
    for e in (1, -1):
        for y0 in roots(e):
            for y in (y0, y0 + L):
                x = 3*y
                if not (0 < x < m) or gcd(x*x, m) != 9: continue
                X = x**3
                for (Q, T) in ((1, 27), (1, 54), (2, 27), (2, 54), (3, 27)):
                    for ee in (1, -1):
                        if (Q*X - ee*T) % (9*m) == 0:
                            digits9.add(x); bycls[(Q, T)] = bycls.get((Q, T), 0) + 1
    P(f"g=9 class digits by (Q,|tau|): {bycls}")
    P(f"g=9 class digits at m2 (2X = 9mA + 54e or X = 9mA0 + 27e): {len(digits9)}")
    ok = 0; bad = 0; maxdelay = 0; checks = 0
    E = B2.E
    for x in sorted(digits9):
        X = x**3
        e = None
        for ee in (1, -1):
            if (2*X - 54*ee) % (9*m) == 0: e = ee; A = (2*X - 54*ee)//(9*m)
        assert e is not None, x
        for a in (-E, -E + 12345, -(m//20) - 1, 2, 2 + 777, E - 6 - (m//20) - 2):
            # choose k in [a, a+H) with 3 e s + A == 0 mod H, s = 2k + 2R - 1
            k = next(k for k in range(a, a+H) if (3*e*(2*k + 2*R - 1) + A) % H == 0)
            fF = lambda i: (2*e*B2.b*(X*C2(k+2*H*i)*m*m + X*(k+2*H*i)*m + X)) % D
            f0, f1, f2 = fF(0), fF(1), fF(2)
            assert (f2 - 2*f1 + f0 - Cc) % D == 0
            w = (f1 - f0) % D
            assert 512*Cc <= D; y0 = (D//16 - w) % D; n = y0//Cc + 1
            hit = None
            for i in range(n, n+17):
                if 0 < 8*(fF(i) % D) <= D: hit = i; break
            checks += 1
            if hit is None: bad += 1; continue
            maxdelay = max(maxdelay, hit - n)
            l = k + 2*H*hit
            inwin = a <= l and 20*(l + 2*R - a) < m and 6*H*hit <= R
            # convert to digit positions and compare by the definitional digits
            same = B2.Zk(X, l) == B2.Zk(X, l + 2*R)
            # both positions inside an end window: low k in [-E,-1], high k in [2, E-6]
            if l < 0: inside = -E <= l and l + 2*R <= -1
            else: inside = 2 <= l and l + 2*R <= E - 6
            if inwin and same and inside: ok += 1
            else: bad += 1
    P(f"#66 collisions: {checks} (digit, start) cases, confirmed {ok}, failed {bad}; largest delay after n: {maxdelay}")

    # ---------- (C) (4;2;16) digits with R <= 21 at m1 and m2: predicted collisions
    def four_digits(m, Rmax=22):
        M = m//4; res = []
        for R in range(1, Rmax+1, 2):
            if M % R: continue
            Pp = M//R
            for h in range(1, 2*R, 2):
                if gcd(h, R) != 1: continue
                for eps in (1, -1):
                    y = h*Pp + eps
                    if (y*y + eps*y + 1) % R: continue
                    x = 2*y
                    if not (0 < x < m) or gcd(x*x, m) != 4: continue
                    X = x**3
                    if (X - 8*eps) % (2*m): continue
                    A = (X - 8*eps)//(2*m)
                    if A % 2 == 0: continue
                    # R is exactly the reduced denominator of (y-eps)/M
                    if M//gcd(y - eps, M) != R: continue
                    res.append((x, R, eps, A))
        return res
    for name, Bs in (("m1", B1), ("m2", B2)):
        m = Bs.m; N = isqrt(m); Ep = -(-(m//16 + 100*N))  # E' >= m/16 + 100 sqrt m
        Ep = m//16 + 100*N + 1
        fd = four_digits(m)
        P(f"(4;2;16) digits with R <= 21 at {name}: {len(fd)}; R values {sorted(set(r for _, r, _, _ in fd))}")
        for x, R, eps, A in fd:
            X = x**3; x2 = x*x
            for end, lam in (('low', -1), ('high', 1)):
                found = None
                if R in (1, 7):
                    # square-cube match with both positions <= E' - 5
                    r = first_sq_cube(Bs, x, end, maxk=400000, sqhi=Ep - 5)
                    if r is not None: found = ("sq-cube", r)
                else:
                    T = R if R >= 9 else 9
                    d = lam*m//(2*T)
                    # k0 with 2 eps (2k0 + d - 1) + A == 0 mod T
                    k0 = next(k for k in range(T) if (2*eps*(2*k + d - 1) + A) % T == 0)
                    # scan k == k0 mod T with lam*k >= 2 upward
                    k = k0
                    while lam*k < 2: k += lam*T if lam > 0 else -T
                    if lam < 0:
                        k = k0 - T*((k0 + 1)//T + 1)
                        while k > -1: k -= T
                    for _ in range(400000):
                        kk = k + d
                        if (lam > 0 and 2 <= k and kk <= Ep - 6) or (lam < 0 and -Ep <= kk and k <= -1):
                            if Bs.Zk(X, k) == Bs.Zk(X, kk):
                                found = ("cube-cube", (k, kk)); break
                        k += lam*T
                P(f"   x={x} R={R} eps={eps} end={end}: {found}")

    # ---------- (D) gcd 7 at m1: the two class digits (7;1;49) and cross collisions with partners
    m = m1; E085 = -(-(85*m)//1000)
    sev = []
    for e in (1, -1):
        y = (e*pow(7, -1, 2**41)) % 2**41      # 7 y^3 == e mod 2^44  -> y^3 == e/7
        # cube root mod 2^44 of e*7^{-1}: unique for odd values
        t = (e*pow(7, -1, 2**41)) % 2**41
        yy = 1
        for k in range(2, 42):  # lift y^3 == t mod 2^k
            if (yy**3 - t) % 2**k: yy += 2**(k-1)
        assert (yy**3 - t) % 2**41 == 0
        x = 7*yy
        assert (x**3 - 49*e) % (7*m) == 0 and gcd(x*x, m) == 7
        sev.append(x)
    P(f"(7;1;49) digits at m1: {sev}; sum = m: {sum(sev) == m}")
    stats = {}
    partners = []
    while len(partners) < 240:
        a = random.randrange(2, m - 1)
        g = gcd(a*a, m)
        kind = {1: 'unit', 4: 'g4', 7: 'g7'}.get(g)
        if kind is None: continue
        if sum(1 for _, k in partners if k == kind) >= 80: continue
        partners.append((a, kind))
    for s7 in sev:
        for a, kind in partners:
            # orientation 1: partner leading (high square, positions 3..E085-4) vs seven low cube (positions < E)
            # need square positions of the partner at the HIGH end: emulate by searching high square digits
            X7 = s7**3; a2 = a*a; r1 = None
            for j in range(3, 20003):
                p = B1.sq_find(a2, B1.cu_low(X7, j), 'high', 3, E085 - 4)
                if p is not None: r1 = (j, p); break
            r2 = None
            for j in range(3, 20003):
                p = B1.sq_find(a2, B1.cu_high(X7, j), 'low', 3, E085 - 1)
                if p is not None: r2 = (j, p); break
            key = kind
            st = stats.setdefault(key, [0, 0, 0])
            st[0] += 1
            if r1 is not None: st[1] += 1
            if r2 is not None: st[2] += 1
    for k, (n, c1, c2) in stats.items():
        P(f"seven x partner ({k}): {n} pairs; cross collision found (seven low cube vs partner high square) {c1}, (seven high cube vs partner low square) {c2}")
    # the pair of the two sevens (sum m): cross collisions as data
    a, c = sev
    r = None
    for j in range(3, 200003):
        p = B1.sq_find(a*a, B1.cu_low(c**3, j), 'high', 3, E085 - 4)
        if p is not None: r = (j, p); break
    P(f"two sevens (a + c = m): seven c low cube vs a high square first match: {r}")

if __name__ == "__main__":
    main()
