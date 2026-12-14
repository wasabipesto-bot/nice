# Referee B, experiment 1: Lemmas 14-16 and the sublattice counting of Theorem A1, built from the text of
# PROOF-v1 §6 (not from lib13.py), checked against exact digits computed by b-adic / long division.
import sys, random
from math import ceil, floor, sqrt, isqrt

def isprime(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0: return n == p
    d, s = n - 1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else: return False
    return True

def badic(A, B, b, n):
    """first n b-adic digits of A/B (gcd(B, b) = 1), digit 0 first."""
    Binv = pow(B, -1, b)
    out = []
    for _ in range(n):
        d = (A * Binv) % b
        out.append(d)
        A = (A - d * B) // b
    return out

def frac_digits(A, B, b, n):
    """digits 1..n after the point of A/B (0 <= A < B); out[j] = digit j."""
    out = [None]
    r = A % B
    for _ in range(n):
        r *= b
        out.append(r // B)
        r %= B
    return out

def C2(k): return k * (k - 1) // 2

def run(M, x, end, stats):
    m = 3 * M; b = m + 1
    E = -(-7 * m // 100)
    X = x ** 3
    P, tau = divmod(X, m)
    if tau > m // 2: P += 1; tau -= m
    s = x * x % m; q2 = x * x // m
    assert x % 3 and abs(tau) <= 22
    # exact digits
    if end == 'low':
        sq = badic(x * x, m * m, b, E + 2)            # sq[p] = digit p of x^2/m^2
        cu = badic(-X, m ** 3, b, E + 2)              # cu[j] = digit j of -x^3/m^3 = D(-j-1)
        Dk = lambda k: cu[-k - 1]
        ysq = lambda p: sq[p]
        klo, khi = -E, -1
        sig, n0 = s, (s - q2 - 1) % m
        T20 = (E - 3) // 2
    else:
        sq = frac_digits(x * x, m * m, b, E + 2)      # sq[j] = digit j after the point
        cu = frac_digits(X, m ** 3, b, E + 2)
        Dk = lambda k: cu[k + 1]
        ysq = lambda p: sq[p]
        klo, khi = 2, E - 5
        sig, n0 = m - s, (q2 - s) % m
        T20 = (E - 3) // 2
    # Lemma 14(d) check on a few positions
    for p in range(2, 2 * T20 + 1, max(1, T20 // 7)):
        Np = (n0 + p * s) % m
        assert ysq(p) == Np + (Np >= sig), ("14d", M, x, end, p)
    # Lemma 16: traverse geometry
    N0 = khi - klo + 1
    at = abs(tau)
    D0 = at * (N0 - 1) / m
    g = 1 - D0
    lam = min(D0, (1 - max(0, g) / 2) / 2)
    lam3 = 1 - lam - max(0, g) / 2
    c1 = int(lam * m // at)
    G1 = tau * klo + P + sig - m
    best = None
    base = G1 % m
    for lift in range(-3, 3):
        P0 = base + lift * m
        vals_lo = P0
        # values along positions: P0 + tau*i, i = 0..N0-1; windows of c1 consecutive i
        for i0 in range(0, N0 - c1 + 1):
            v1 = P0 + tau * i0; v2 = P0 + tau * (i0 + c1 - 1)
            lo, hi = min(v1, v2), max(v1, v2)
            if abs(lo) >= 2 * m and abs(hi) >= 2 * m: continue
            W = max(hi, 0) - min(lo, 0)
            if best is None or W < best[0]:
                best = (W, P0, i0, lo, hi)
    W, P0, i0, d1, d2 = best
    dm, dp = min(d1, 0), max(d2, 0)
    ok16 = W <= (1 - lam3) * m + 1e-9 and W <= m - 8
    stats['lemma16_ok'] += ok16
    stats['ends'] += 1
    if not ok16:
        stats['lemma16_fail'].append((M, x, end, W / m, 1 - lam3))
        return
    poslist = [klo + i0 + i for i in range(c1)]
    lifts = {klo + i0 + i: P0 + tau * (i0 + i) for i in range(c1)}
    first = poslist[0]
    sub = [k for k in poslist if (k - first) % 3 == 0]
    k0 = sub[(len(sub) - 1) // 2]
    eta0, rho0 = divmod(tau * k0 + P, m)
    dd0 = lifts[k0]
    dl, r = divmod(dd0 - rho0 - sig, m)
    assert r == 0
    delta = dl + 1
    assert delta in (-1, 0, 1), delta
    # Q0, the sublattice polynomial
    Q0 = lambda k: tau * C2(k) + P * k + eta0
    rr = Q0(k0) % 3
    nmin = (sub[0] - k0) // 3; nmax = (sub[-1] - k0) // 3
    T1 = ((len(sub)) + 1) // 2
    # A: residues z = sig - dm + 4 + i (mod m), 0 <= i <= m - (dp - dm) - 8
    Alen = m - (dp - dm) - 7
    zstart = (sig - dm + 4) % m
    def inA(z): return (z - zstart) % m < Alen
    # z' arc: z = 3z' + rr in A
    zps = [zp for zp in range(M) if inA(3 * zp + rr)] if M < 400000 else None
    # arc of z' is contiguous mod M; find its start
    # start = smallest t such that 3*z'+rr == zstart + j for small j
    j = 0
    while (zstart + j - rr) % 3: j += 1
    zp_start = ((zstart + j - rr) % m) // 3
    cnt = 0
    while inA(3 * ((zp_start + cnt) % M) + rr) and cnt < M: cnt += 1
    if zps is not None: assert len(zps) == cnt
    T3p = int((lam3 * M - 3) // 2)
    T3 = T3p
    assert 2 * T3 - 1 <= cnt, (T3, cnt)
    zp0 = (zp_start + (cnt - 1) // 2) % M
    def w3(zp):
        d = (zp - zp0) % M
        d = min(d, M - d)
        return max(T3 - d, 0)
    # squares on the sublattice
    rd = rr - delta
    dlt2, rho_d = divmod(rd, 3)
    sinv3 = pow(s % 3, -1, 3)
    pbar = ((rho_d - n0) * sinv3) % 3
    pb = 2 + ((pbar - 2) % 3)
    A0, rem = divmod(n0 + pb * s, 3)
    assert rem == rho_d
    pmax = 2 * T20
    cntp = (pmax - pb) // 3 + 1
    T2 = (((2 * T20 - 1) // 3) + 1) // 2
    assert 2 * T2 - 1 <= cntp
    pp0 = (cntp - 1) // 2
    def u(pp): return (A0 + pp * s) % M
    for pp in range(0, cntp, max(1, cntp // 9)):
        p = pb + 3 * pp
        assert (n0 + p * s) % m == 3 * u(pp) + rho_d
    def w2(pp): return max(T2 - abs(pp - pp0), 0)
    def w1(n): return max(T1 - abs(n), 0)
    assert -nmin >= T1 - 1 and nmax >= T1 - 1, (nmin, nmax, T1)
    # predicted (congruence) weighted count and true weighted collision count
    sinvM = pow(s, -1, M)
    sqidx = {}
    for pq in range(max(0, pp0 - T2 + 1), pp0 + T2):
        sqidx.setdefault(ysq(pb + 3 * pq), []).append(pq)
    pred = 0; pred_n = 0; true_w = 0; viol = 0; excl = 0
    for n in range(-(T1 - 1), T1):
        k = k0 + 3 * n
        q = Q0(k)
        assert (q - rr) % 3 == 0
        zp = ((q - rr) // 3) % M
        wz = w3(zp)
        if wz == 0: continue
        # congruence: u(pp) = zp + dlt2  <=>  pp = (zp + dlt2 - A0) s^-1 mod M
        pp = ((zp + dlt2 - A0) * sinvM) % M
        if pp - pp0 > M // 2: pp -= M
        wp = w2(pp)
        if wp:
            wt = w1(n) * wp * wz
            pred += wt; pred_n += 1
            if zp in (0, M - 1):
                excl += 1
            elif Dk(k) != ysq(pb + 3 * pp):
                viol += 1
        # true collisions on the sublattice with this n (any pp in range, weight > 0)
        for pq in sqidx.get(Dk(k), ()):
            true_w += w1(n) * w2(pq) * wz
    S2 = sum(w2(pp) * w3((u(pp) - dlt2) % M) for pp in range(max(0, pp0 - T2 + 1), pp0 + T2))
    main = T1 * T1 * S2 / M
    err = abs(pred - main) / (sqrt(M) * T1 * T2 * T3)
    stats['rows'].append((M, x, tau, end, T1, T2, T3, pred_n, pred, true_w, round(main), round(err, 4), viol, excl, delta))
    stats['viol'] += viol
    stats['maxerr'] = max(stats['maxerr'], err)

if __name__ == "__main__":
    rng = random.Random(20261214)
    primes = [p for p in (20011, 20021, 30011, 30013, 40009, 50021, 50023, 60013, 70001, 80021) if isprime(p)]
    stats = dict(ends=0, lemma16_ok=0, lemma16_fail=[], rows=[], viol=0, maxerr=0.0)
    TAUS = [1, 2, 4, 5, 7, 8, 10]
    per = {t: 0 for t in TAUS}
    for M in primes:
        m = 3 * M
        cubes = {}
        for xr in range(1, M):
            cubes.setdefault(xr * xr * xr % M, []).append(xr)
        for t in TAUS:
            for sg in (1, -1):
                tau = sg * t
                for xr in cubes.get(tau % M, []):
                    # lift: x = xr (mod M), x = tau (mod 3)
                    for x in (xr, xr + M, xr + 2 * M):
                        if x % 3 == tau % 3 and x % M:
                            X0 = x ** 3 % m
                            c = X0 if X0 <= m // 2 else X0 - m
                            if c != tau: continue
                            if x in (1, 2, m - 1, m - 2): continue
                            if per[t] >= 14: continue
                            per[t] += 1
                            for end in ('low', 'high'):
                                run(M, x, end, stats)
    print("digit-ends", stats['ends'], "lemma16 ok", stats['lemma16_ok'], "fails", stats['lemma16_fail'][:5])
    print("violations (congruence solution that is not a real collision):", stats['viol'], " max |count-main|/(sqrt(M)T1T2T3):", round(stats['maxerr'], 4))
    print("M x tau end T1 T2 T3 #sol pred_w true_w main err viol excl delta")
    for r in stats['rows']:
        print(*r)
    eq = sum(1 for r in stats['rows'] if r[8] == r[9])
    print("pred_w == true_w on", eq, "of", len(stats['rows']))
