#!/usr/bin/env python3
"""referee B, experiment 1: Theorem A's rectangle (Lemmas 2-4) and the count of Lemma R (Proposition 5) against
true digit collisions.  Own code, from the definitions:
  - the cube and square digits of both ends from the b-adic / ordinary expansions (recursions on exact integers);
  - the rectangle: for each residue class of k mod q0 and each lift of the coset phase G(k)/M near 0, the window of
    c1 consecutive n minimising W = max(d2,0) - min(d1,0) (Lemma 4 promises W <= (1 - ell) M);
  - N_cong = weighted number of (n, p) with Q(n) = u_p + delta (mod M) (exact), pred = (T1^2/M) S2;
    Lemma R: |N_cong - pred| <= sqrt(M) T1 T2 T3;  each counted pair with 2 <= z <= M-3 must be a real collision.
usage: exp1.py Mlo ndig   (primes from Mlo up, until ndig digits per class)"""
import sys, math, random
from math import gcd, isqrt

def isprime(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0: return n == p
    d, s = n - 1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17):
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else: return False
    return True

CLASSES = [(2, 3), (4, 1), (4, 3), (6, 3), (8, 1)]

def digits_low(x, m, b, n):
    """b-adic digits 0..n-1 of x^2/m^2 and of -x^3/m^3 (m^2 = 1, m^3 = -1 mod b)."""
    B2, B3 = m * m, m ** 3
    R2, R3 = x * x, -x ** 3
    s, c = [], []
    for _ in range(n):
        d = R2 % b; s.append(d); R2 = (R2 - B2 * d) // b
        d = (-R3) % b; c.append(d); R3 = (R3 - B3 * d) // b
    return s, c

def digits_high(x, m, b, n):
    """digits 1..n after the point of (x/m)^2 and (x/m)^3 (index 0 unused)."""
    B2, B3 = m * m, m ** 3
    r2, r3 = x * x, x ** 3
    s, c = [None], [None]
    for _ in range(n):
        r2 *= b; s.append(r2 // B2); r2 %= B2
        r3 *= b; c.append(r3 // B3); r3 %= B3
    return s, c

def run_end(M, x, q0, t, a, end, stats):
    m = 9 * M; b = m + 1
    E = (177 * m + 1999) // 2000
    xp = x // 3
    cc, y = divmod(xp ** 3, 3 * M)
    q2, sp = divmod(xp * xp, M)
    if end == 'low':
        klo, khi = -E, -1
        rhoS, sig, u0 = (-q2 - 1) % 9, sp, (-q2 - 1) // 9 + sp
        sq, cu = digits_low(x, m, b, E)
        def Dk(k): return cu[-k - 1]
        def yp(p): return sq[p]
    else:
        klo, khi = 2, E - 5
        rhoS, sig, u0 = q2 % 9, M - sp, q2 // 9 - sp
        sq, cu = digits_high(x, m, b, E)
        def Dk(k): return cu[k + 1]
        def yp(p): return sq[p]
    at = abs(t)
    ginf = (9 - 3 * at * 0.7965) / q0
    epsg = 3 * at * (6 + 2 * q0) / (q0 * M)
    ell = (1 - (ginf + epsg) / 2) / 2
    ell1 = ell - 1.5 * at / M
    c1 = int(ell1 * M / (3 * at))
    N0 = (khi - klo + 1) // q0
    def G(k): return 3 * y * k + cc - M * (rhoS + 1) + sig
    best = None
    for i in range(q0):
        ks = klo + i
        P = G(ks) % (9 * M)
        for lift in range(-3, 2):
            base = P + 9 * M * lift
            # d_n = base + 3 t n, n = 0..N0-1 (n counts from ks)
            for s0 in range(0, N0 - c1 + 1):
                d1 = base + 3 * t * s0; d2 = base + 3 * t * (s0 + c1 - 1)
                lo, hi = min(d1, d2), max(d1, d2)
                if lo > M or hi < -M: continue
                W = max(hi, 0) - min(lo, 0)
                if best is None or W < best[0]:
                    best = (W, i, lift, s0, lo, hi, base)
    W, i, lift, s0, lo, hi, base = best
    stats['Wmax'] = max(stats.get('Wmax', 0), W / ((1 - ell) * M))
    assert W <= (1 - ell) * M + 1e-9, ('Lemma 4 fails', M, x, end, W / M, 1 - ell)
    k0 = klo + i + q0 * s0
    d0 = base + 3 * t * s0                     # the lift at n = 0 (k = k0)
    eta0, rho0 = divmod(3 * y * k0 + cc, M)
    cdeg = eta0 % 9
    num = d0 - (M * (cdeg - rhoS - 1) + rho0 + sig)
    assert num % (9 * M) == 0
    delta = num // (9 * M)
    assert delta in (-1, 0, 1), delta
    dminus, dplus = min(lo, 0), max(hi, 0)
    T1 = (c1 + 1) // 2
    T3 = int((ell * M - 6) // 2)
    T2 = (E - 3) // 2
    arcstart = sig - dminus + 4
    assert 2 * T3 - 1 <= M - (dplus - dminus) - 7
    n0 = T1 - 1
    z0 = (arcstart + T3 - 1) % M
    p0 = T2 + 1
    def w3(z):
        dz = (z - z0) % M
        dz = min(dz, M - dz)
        return max(T3 - dz, 0)
    def Q(n):
        k = k0 + q0 * n
        return 3 * y * (k * (k - 1) // 2) + cc * k + a * n + eta0 // 9
    sinv = pow(sp, -1, M)
    Ncong = 0; Nreal = 0; viol = 0; edge = 0; npairs = 0
    # square digit value -> positions in the window
    pos = {}
    for p in range(p0 - T2 + 1, p0 + T2):
        pos.setdefault(yp(p), []).append(p)
    for n in range(n0 - T1 + 1, n0 + T1):
        w1 = T1 - abs(n - n0)
        z = Q(n) % M
        ww3 = w3(z)
        if ww3 == 0: continue
        k = k0 + q0 * n
        assert klo <= k <= khi
        d = Dk(k)
        for p in pos.get(d, []):
            Nreal += w1 * (T2 - abs(p - p0)) * ww3
        p = ((z - delta - u0) * sinv) % M
        # the representative of p in the window (window length < M)
        for pp in (p, p - M, p + M):
            if p0 - T2 < pp < p0 + T2:
                wt = w1 * (T2 - abs(pp - p0)) * ww3
                Ncong += wt; npairs += 1
                if 2 <= z <= M - 3:
                    if d != yp(pp): viol += 1
                else:
                    edge += 1
    S2 = 0
    for p in range(p0 - T2 + 1, p0 + T2):
        S2 += (T2 - abs(p - p0)) * w3((u0 + p * sp + delta) % M)
    pred = T1 * T1 * S2 / M
    bound = math.sqrt(M) * T1 * T2 * T3
    ratio = abs(Ncong - pred) / bound
    stats['ratio'] = max(stats.get('ratio', 0), ratio)
    stats['viol'] = stats.get('viol', 0) + viol
    stats['pairs'] = stats.get('pairs', 0) + npairs
    stats['edge'] = stats.get('edge', 0) + edge
    stats['n'] = stats.get('n', 0) + 1
    stats['real_lt_cong'] = stats.get('real_lt_cong', 0) + (Nreal < Ncong - 8 * T1 * T2 * T3)
    return Ncong, pred, Nreal, ratio, W / M, delta

def class_digits(M):
    out = {c: [] for c in CLASSES}
    M3 = 3 * M
    for xp in range(1, M3):
        if xp % M == 0: continue
        y = pow(xp, 3, M3)
        for q0, t in CLASSES:
            v = q0 * y % M3
            tc = v - M3 if v > M3 // 2 else v
            if abs(tc) != t: continue
            a = (q0 * y - tc) // M3
            if gcd(a, q0) != 1: continue
            out[(q0, t)].append((3 * xp, tc, a))
    return out

def main():
    Mlo, ndig = int(sys.argv[1]), int(sys.argv[2])
    rng = random.Random(1)
    have = {c: 0 for c in CLASSES}
    stats = {c: {} for c in CLASSES}
    M = Mlo
    while min(have.values()) < ndig:
        M += 1
        if not isprime(M): continue
        dg = class_digits(M)
        for c in CLASSES:
            for x, tc, a in dg[c]:
                if have[c] >= ndig: break
                have[c] += 1
                for end in ('low', 'high'):
                    r = run_end(M, x, c[0], tc, a, end, stats[c])
                    print('M=%d (%d;%d) x=%d %s Ncong=%d pred=%.1f Nreal=%d |Ncong-pred|/(sqrtM T1T2T3)=%.4f W/M=%.4f delta=%d'
                          % ((M, c[0], tc, x, end) + r), flush=True)
    for c in CLASSES:
        s = stats[c]
        print('class (%d;+-%d): %d digit-ends; max ratio %.4f; congruence pairs %d (edge z %d), violations of Lemma 3: %d; '
              'W/((1-ell)M) max %.4f; Nreal < Ncong - 8T1T2T3: %d' % (c[0], c[1], s['n'], s['ratio'], s['pairs'], s['edge'],
                                                                       s['viol'], s['Wmax'], s['real_lt_cong']))
    print('EXP1-END')

main()
