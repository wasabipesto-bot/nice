#!/usr/bin/env python3
"""check2: Lemmas 14-16 and the counting of Theorem A1 (PROOF.md section 6) on real digits, built from the text.
For each digit x (3 !| x, x^3 = tau mod m, |tau| <= 10) and each end: search a window of c1 = floor(lam m/|tau|)
consecutive cube positions and a lift with d+ - d- <= (1 - lam3) m (Lemma 16: must exist); build the sublattice
k = k0 + 3n, Q'(n), the arc of z', the square sublattice p = p_b + 3p', u_p'; then
 - check Q0(k0 + 3n) = 3 Q'(n) + rho and N_p = 3 u_p' + rho_delta (identities of Lemma 15 (ii), (iii)),
 - the weighted count of solutions of Q'(n) = u_p' - delta' (mod M) against the main term (T1^2/M) S2 and the bound
   sqrt(M) T1 T2 T3 of [X7.R],
 - every solution with 1 <= z' <= M-2 is a real collision of exact digits (cube digit at k = square digit at p).
usage: sublat.py NPRIMES SEED"""
import sys, os, random
from math import isqrt, floor, ceil, sqrt
sys.dont_write_bytecode = True; sys.path.insert(0, os.getcwd())
import mkdig
ns = {}; exec(open('verify_wit.py').read().replace('\nmain()\n', '\n'), ns)
low_cube, low_sq, high = ns['low_cube'], ns['low_sq'], ns['high']
al = 0.07

def C2(k): return k * (k - 1) // 2

def one(M, x, end, stats):
    m = 3 * M; b = m + 1; X = x ** 3
    tau = mkdig.cres(X, m); P = (X - tau) // m; at = abs(tau)
    q2, s = divmod(x * x, m)
    E = -(-7 * m // 100); C = E
    if end == 'L': klo, khi, sig, n0 = -C, -1, s, s - q2 - 1
    else: klo, khi, sig, n0 = 2, C - 5, m - s, q2 - s
    Dt = al * at - 7 * at / m; gt = 1 - Dt
    lam = min(Dt, (1 - max(0, gt) / 2) / 2); lam3 = 1 - lam - max(0, gt) / 2
    c1 = floor(lam * m / at)
    best = None
    for ks in range(klo, khi - c1 + 2):
        G = (tau * ks + P + sig) % m
        for v in (G, G - m):
            last = v + tau * (c1 - 1)
            dm, dp = min(v, last, 0), max(v, last, 0)
            if dp - dm <= (1 - lam3) * m and (best is None or dp - dm < best[0]): best = (dp - dm, ks, v, dm, dp)
    if best is None: stats['nowindow'] += 1; print('NO WINDOW', M, x, end, tau); return
    W, ks, v, dm, dp = best
    sub = list(range(ks, ks + c1, 3)); k0 = sub[(len(sub) - 1) // 2]
    d0 = v + tau * (k0 - ks); rho0 = (tau * k0 + P) % m; eta0 = (tau * k0 + P) // m
    assert (d0 - rho0 - sig) % m == 0
    delta = (d0 - rho0 - sig) // m + 1
    assert delta in (-1, 0, 1), delta
    Q0k0 = tau * C2(k0) + P * k0 + eta0; rho = Q0k0 % 3
    def Qp(n): return Q0k0 // 3 + n * (tau * k0 + tau + P) + 3 * tau * C2(n)
    for n in (-3, -1, 0, 2, 5):
        k = k0 + 3 * n; assert tau * C2(k) + P * k + eta0 == 3 * Qp(n) + rho
    A = m - (dp - dm) - 7; zs = (sig - dm + 4) % m
    i0 = (rho - zs) % 3; cnt = (A - 1 - i0) // 3 + 1
    zp_first = ((zs + i0 - rho) % m) // 3
    T3 = floor((lam3 * M - 3) / 2); assert 2 * T3 - 1 <= cnt, (cnt, T3)
    z0 = (zp_first + (cnt - 1) // 2) % M
    def w3(z):
        d = (z - z0) % M; d = min(d, M - d); return max(0, T3 - d)
    T1 = (c1 // 3 + 1) // 2; assert 2 * T1 - 1 <= len(sub)
    T20 = (E - 3) // 2
    dd = rho - delta; dprime, rhod = dd // 3, dd % 3
    pbar = ((rhod - n0) * (s % 3)) % 3
    ps = [p for p in range(2, 2 * T20 + 1) if p % 3 == pbar]
    pb = ps[0]; n0m = n0 % m
    assert (n0m + pb * s - rhod) % 3 == 0
    A0 = (n0m + pb * s - rhod) // 3
    for pp in (0, 1, 7):
        p = pb + 3 * pp; assert (n0 + p * s) % m == 3 * ((A0 + pp * s) % M) + rhod
    T2 = ((2 * T20 - 1) // 3 + 1) // 2; c2 = (len(ps) - 1) // 2
    assert 2 * T2 - 1 <= len(ps)
    def w2(pp): return max(0, T2 - abs(pp - c2))
    sinv = pow(s % M, -1, M)
    main = T1 * T1 / M * sum(w2(pp) * w3((A0 + pp * s - dprime) % M) for pp in range(len(ps)))
    count = 0; nsol = nreal = 0
    for n in range(-T1 + 1, T1):
        k = k0 + 3 * n
        zp = Qp(n) % M; w = (T1 - abs(n)) * w3(zp)
        if w == 0: continue
        u = (zp + dprime) % M
        pp = (u - A0) * sinv % M
        if pp >= len(ps) or w2(pp) == 0: continue
        count += w * w2(pp)
        if 1 <= zp <= M - 2:
            p = pb + 3 * pp; nsol += 1
            if end == 'L': cd, sd = low_cube(b, x, -k - 1), low_sq(b, x, p)
            else: cd, sd = high(X, m ** 3, b, k + 1), high(x * x, m * m, b, p)
            nreal += cd == sd
            if cd != sd and stats['bad'] < 10: print('NOT A COLLISION', M, x, end, k, p, cd, sd)
            stats['bad'] += cd != sd
    bound = sqrt(M) * T1 * T2 * T3
    r = abs(count - main) / bound
    stats['ends'] += 1; stats['sol'] += nsol; stats['real'] += nreal; stats['maxratio'] = max(stats['maxratio'], r)
    stats['case']['1' if W <= lam * m + at else '2'] += 1

def main():
    rng = random.Random(int(sys.argv[2]))
    stats = {'nowindow': 0, 'bad': 0, 'ends': 0, 'sol': 0, 'real': 0, 'maxratio': 0.0, 'case': {'1': 0, '2': 0}}
    nd = 0
    for M in mkdig.primes_sample(int(sys.argv[1]), 20000, 150000, int(sys.argv[2])):
        m = 3 * M
        for t in (1, 2, 4, 5, 7, 8, 10):
            for sg in (1, -1):
                for x in mkdig.class1_digits(M, 1, sg * t):
                    if x in (1, 2, m - 1, m - 2): continue
                    nd += 1
                    for end in 'LH': one(M, x, end, stats)
    print('digits %d, digit-ends %d, no window %d, solutions with 1<=z\'<=M-2 %d, real collisions %d, not %d, max |count-main|/(sqrt(M) T1T2T3) %.4f, cases %s'
          % (nd, stats['ends'], stats['nowindow'], stats['sol'], stats['real'], stats['bad'], stats['maxratio'], stats['case']))

main()
