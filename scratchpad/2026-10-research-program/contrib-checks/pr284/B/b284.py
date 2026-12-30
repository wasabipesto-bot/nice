"""Referee B, pull request 284: own check of the weighted interval sum at one frequency.
Written from TRANSFER.md §1-§2.3 and the Lean statements as printed; not from the contributed check.py.
Exact rationals for grids, cuts, counts, weights, hypotheses; exponential sums at 70-digit Decimal
(each term to within 1e-64, so every sum of n <= 10^4 terms to within 1e-59; stated as < 1e-50).
Standard library only. Size limits asserted inside."""
import sys, random
from fractions import Fraction as F
from decimal import Decimal as Dm, getcontext
from math import floor, ceil

getcontext().prec = 72
MAXN = 6000          # size limit: N
MAXCASES = 60000     # size limit: number of exponential-sum cases

def pi_dec():
    getcontext().prec += 10
    def arctan_inv(x):
        x = Dm(x); s = t = 1 / x; x2 = x * x; n = 1; sign = 1
        while True:
            t /= x2; n += 2; sign = -sign
            term = t / n
            if term < Dm(10) ** -85: break
            s += sign * term
        return s
    p = 4 * (4 * arctan_inv(5) - arctan_inv(239))
    getcontext().prec -= 10
    return +p
PI = pi_dec(); TWOPI = 2 * PI
EPS = Dm(10) ** -78

def sincos(x):  # x in [0, pi/4]
    x2 = x * x; s = x; c = Dm(1); ts = x; tc = Dm(1); n = 1
    while True:
        ts = -ts * x2 / ((2 * n) * (2 * n + 1)); tc = -tc * x2 / ((2 * n - 1) * (2 * n))
        s += ts; c += tc; n += 1
        if abs(ts) < EPS and abs(tc) < EPS: break
    return s, c

def wave(fr):  # e(fr) for a Fraction, exact reduction mod 1 first
    num, den = fr.numerator % fr.denominator, fr.denominator
    # octant reduction on y = num/den in [0,1)
    k = (8 * num) // den                    # octant index 0..7
    r = F(8 * num - k * den, 8 * den)       # r in [0, 1/8)
    if k % 2 == 1: r = F(1, 8) - r          # reflect to [0,1/8]
    th = TWOPI * Dm(r.numerator) / Dm(r.denominator)
    s, c = sincos(th)
    # angle = k*pi/4 + phi (k even) or (k+1)*pi/4 - phi (k odd), phi = th
    if k in (0, 7): base = (c, s) if k == 0 else (c, -s)
    if k in (1, 2): base = (s, c) if k == 1 else (-s, c)
    if k in (3, 4): base = (-c, s) if k == 3 else (-c, -s)
    if k in (5, 6): base = (-s, -c) if k == 5 else (s, -c)
    return base

def samples(N, xi, lo, hi):
    """integers j with lo <= (j+xi)/N < hi, by exact test over a padded range."""
    a = floor(lo * N - xi) - 2; b = ceil(hi * N - xi) + 2
    return [j for j in range(a, b + 1) if lo <= F(j) / N + xi / N < hi]

def partition(m, N, xi):
    w = F(1, 4 * m)
    I = samples(N, xi, F(1, 2), F(3, 4))
    xs = [F(1, 2) + i * w for i in range(m)]
    pieces = [[j for j in I if xs[i] <= (j + xi) / N < xs[i] + w] for i in range(m)]
    closed = [[j for j in I if xs[i] <= (j + xi) / N <= xs[i] + w] for i in range(m)]
    return w, I, xs, pieces, closed

def H(m): return sum(F(1, k) for k in range(1, m + 1))

def run(seed=1):
    rnd = random.Random(seed)
    out = []; P = lambda *a: out.append(" ".join(str(x) for x in a))
    st = dict(parts=0, samples=0, maxPw=F(0), minNI_over_N=None, closed_dbl=0, empty=0,
              ownmut_fail=0, cases=0, ext=0, vtx=0, onCut=0, eqFar=0, near4strict=0,
              c_quarter=0, c_one=0, c_out=0, v0=0, m1=0, maxNear=0, maxNearW=F(0))
    worst = {}
    def upd(key, val, where):
        if key not in worst or val > worst[key][0]: worst[key] = (val, where)
    ms = [1, 2, 3, 4, 6, 8, 12, 24]
    nws = [F(2), F(17, 7), F(5, 2), F(4), F(73, 10), F(16)]
    xis = [F(0), F(1, 2), F(-5, 7), F(1000, 3), F(999, 1000)]
    special = [(1, 0), (-1, 0), (0, 1), (-3, 1), (3, -1), (-3, 4), (3, -4), (-3, 2), (3, -2),
               (-15, 8), (15, -8), (-6, 4), (-9, 4), (-12, 8), (-21, 8), (-9, 8), (-5, 4), (6, -4),
               (2, 1), (-2, 1), (1, 1), (-1, -1), (-7, 3), (7, -3), (-30, 16), (-45, 16), (-27, 16)]
    Ks = [F(1), F(3, 2), F(2), F(5), F(8), F(16), F(32)]
    cases = 0
    for m in ms:
        for nw in nws:
            w = F(1, 4 * m); N = nw / w
            assert N <= MAXN
            for xi in xis:
                w, I, xs, pieces, closed = partition(m, N, xi)
                st['parts'] += 1; st['samples'] += len(I)
                flat = sorted(j for p in pieces for j in p)
                assert flat == sorted(I) and len(set(flat)) == len(flat), ("cover/disjoint", m, N, xi)
                nI = len(I)
                assert F(nI) >= N / 8, ("N/8", m, N, xi)
                r = F(nI) / N
                st['minNI_over_N'] = r if st['minNI_over_N'] is None else min(st['minNI_over_N'], r)
                Pw = [F(len(p), nI) for p in pieces]
                assert sum(Pw) == 1
                for i, p in enumerate(pieces):
                    assert abs(len(p) - N * w) < 1, ("count", m, N, xi, i)
                    if len(p) == 0: st['empty'] += 1
                    assert len(p) >= 2
                    q = Pw[i] / w
                    if q > st['maxPw']: st['maxPw'] = q; worst['Pw'] = (float(q), (m, str(N), str(xi), i))
                    assert Pw[i] <= 12 * w
                if sum(len(p) for p in closed) > nI: st['closed_dbl'] += 1
                # exponential sums for a selection of modes
                for K in Ks:
                    shell = [(u, v) for (u, v) in special if K <= max(abs(u), abs(v)) < 2 * K]
                    # plus random shell modes
                    hiK = ceil(2 * K) - 1
                    for _ in range(4):
                        while True:
                            u = rnd.randint(-hiK, hiK); v = rnd.randint(-hiK, hiK)
                            if K <= max(abs(u), abs(v)) < 2 * K: break
                        shell.append((u, v))
                    Rmax = N / (16 * K * w)          # 16 beta K w = 1 exactly
                    for (u, v) in shell:
                        for Rf in (F(1), F(1, 3), F(1, 17)):
                            R = Rmax * Rf
                            cases += 1; assert cases <= MAXCASES
                            one_case(m, N, xi, w, I, xs, pieces, Pw, K, u, v, R, st, upd, P)
    st['cases'] = cases
    return st, worst, out

def one_case(m, N, xi, w, I, xs, pieces, Pw, K, u, v, R, st, upd, P):
    beta = R / N
    # Scales, exact
    assert R > 0 and N > 0 and w > 0 and K > 0 and m * w == F(1, 4) and N * w >= 2
    assert R * K / N ** 2 <= F(1, 4) and R / N * w * 16 * K <= 1
    assert K <= max(abs(u), abs(v)) < 2 * K
    S = []; absS2 = []
    for i, p in enumerate(pieces):
        re = im = Dm(0)
        for j in p:
            t = F(j) / N + xi / N
            c_, s_ = wave(R * (u * t * t + v * t * t * t))
            re += c_; im += s_
        n = len(p)
        a2 = (re * re + im * im) / (n * n)
        absS2.append(a2)
    E = [Dm(Pw[i].numerator) / Dm(Pw[i].denominator) * absS2[i] for i in range(m)]
    tot = sum(E)
    den = w * w * R * K
    Dd = lambda f: Dm(f.numerator) / Dm(f.denominator)
    Hm = H(m)
    if m == 1: st['m1'] += 1
    vertex = v != 0 and F(1, 4) <= F(-u, 3 * v) <= 1
    where = (m, str(N), str(xi), str(K), u, v, str(R))
    if v == 0: st['v0'] += 1
    if not vertex:
        st['ext'] += 1
        if v != 0: st['c_out'] += 1
        # curvature on the closed hull of I: linear, endpoints suffice
        for t in (F(1, 2), F(3, 4)):
            assert abs(2 * u + 6 * v * t) >= K / 4 and abs(2 * u + 6 * v * t) <= 16 * K
        b = Dd(F(2704) / den)
        upd('exterior', float(tot / b), where)
        assert tot <= b
        # mutant: weights by own count (P_i = 1)
        if sum(absS2) > b: st['ownmut_fail'] += 1
        upd('ext_const', float(tot * Dd(den)), where)   # smallest constant that would do
        return
    st['vtx'] += 1
    c = F(-u, 3 * v)
    if c == F(1, 4): st['c_quarter'] += 1
    if c == 1: st['c_one'] += 1
    if any(c == x for x in xs) or c == F(3, 4): st['onCut'] += 1
    left = [i for i in range(m) if xs[i] + 2 * w <= c]
    right = [i for i in range(m) if c + w <= xs[i]]
    mid = [i for i in range(m) if xs[i] - w < c < xs[i] + 2 * w]
    assert sorted(left + right + mid) == list(range(m)) and len(mid) <= 3
    st['eqFar'] += sum(1 for i in range(m) if xs[i] + 2 * w == c or c + w == xs[i])
    st['maxNear'] = max(st['maxNear'], len(mid))
    nearW = sum(Pw[i] for i in mid)
    assert nearW <= 36 * w
    if nearW / w > st['maxNearW']: st['maxNearW'] = nearW / w
    strict_mid = [i for i in range(m) if not (xs[i] + 2 * w < c) and not (c + w < xs[i])]
    if len(strict_mid) == 4: st['near4strict'] += 1
    # far: per-piece with rank, and the sum
    far = Dm(0); farH = Dm(0)
    for side in (sorted(left, reverse=True), sorted(right)):
        for rank, i in enumerate(side):
            # distance of the half-open piece from c (infimum), exact
            dist = c - (xs[i] + w) if i in left else xs[i] - c
            assert dist >= (rank + 1) * w
            # curvature >= K*(rank+1)*w on the piece (closed hull, linear)
            for t in (xs[i], xs[i] + w):
                assert abs(2 * u + 6 * v * t) >= K * (rank + 1) * w
            bnd = Dd(F(8112) / den / (rank + 1))
            assert E[i] <= bnd
            upd('ranked', float(E[i] / bnd), where + (i,))
            far += E[i]
    fb = Dd(16224 * Hm / den)
    assert far <= fb
    upd('far', float(far / fb), where)
    upd('far_const', float(far * Dd(den)), where)   # mutant H_m -> 1 needs this <= 16224
    # per_mode with T = largest |S_i| over the premise set (closed)
    prem = [i for i in range(m) if xs[i] - w <= c <= xs[i] + 2 * w]
    T2 = max([absS2[i] for i in prem], default=Dm(0))
    pm = Dd((2704 + 16224 * Hm) / den) + Dd(36 * w) * T2
    assert tot <= pm
    upd('per_mode', float(tot / pm), where)
    # mode_cubic: a = (RK)^(-1/3) at 70 digits (Newton), bound monotone in a: use a rounded up
    lam = Dd(R * K)
    a = Dm(1) / lam ** (Dm(1) / 3)
    a = a * (1 + Dm(10) ** -60)
    if 96 * beta * K * w * w <= 1:
        # near_cubic of 282 on each premise piece
        for i in prem:
            assert absS2[i].sqrt() <= 57 * a / Dd(w)
            upd('near_cubic', float(absS2[i].sqrt() / (57 * a / Dd(w))), where + (i,))
        mc = Dd((2704 + 16224 * Hm) / den) + Dd(36 * w) * (57 * a / Dd(w)) ** 2
        assert tot <= mc
        upd('mode_cubic', float(tot / mc), where)
    # mode_off for D in a few values
    for D in (F(1), F(2), F(3)):
        if beta > 1: break
        delta = min(beta, 1 / D)
        if not (24 * beta * K * w * w <= delta): continue
        X = beta * u * u / (3 * v)
        z = floor(X + F(1, 2))
        reson = abs(X - z) <= 2 * delta or abs(X - (z - 1)) <= 2 * delta or abs(X - (z + 1)) <= 2 * delta
        T = 4 * D / (R * w)
        mo = Dd((2704 + 16224 * Hm) / den) + Dd(36 * w * T * T)
        if not reson:
            for i in prem:
                assert absS2[i].sqrt() <= Dd(T)
                upd('near_off', float(absS2[i].sqrt() / Dd(T)), where + (i, str(D)))
            assert tot <= mo
            upd('mode_off', float(tot / mo), where + (str(D),))
        else:
            st['reson'] = st.get('reson', 0) + 1
            upd('mode_off_on_resonance(mutant)', float(tot / mo), where + (str(D),))

if __name__ == "__main__":
    st, worst, out = run()
    for k in sorted(st): print(k, st[k])
    for k in sorted(worst): print("max ratio", k, worst[k])
    print("DONE")
