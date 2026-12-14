"""Test 1 of turn 2: the advisor's truncated arithmetic certificate (29) for the hexagon count.
C_cert = 1 - sum_{|j|<=160,|z|<=24} p_j P(z) saving(j,z), saving = 1 if v = 3j - z r^2 = 0 else 1 - Ufast(1/v);
claim: C_cert < 0.38 (then the l != 0 error of the count is <= 0.38 sqrt(M)).  Exact finite-M weights.
usage: python3 -I t6_cert.py  (prints one line per (M, r))"""
import math, sys

def c(D):
    return (1 + 0.00857 * D + 0.000029 * D * D) / math.sqrt(D)

def hex_marginal(M, a, J):
    # p_j = (1/(M B)) sum_{u=-a..a} (sin(pi j L_u/M)/sin(pi j/M))^2, L_u = 6a+1-3|u|; p_0 = sum L_u^2/(M B).
    # sum_u sin^2(pi j L_u/M) = (2a+1)/2 - (1/2) sum_u cos(2 pi j L_u/M), the cosine sum in closed form
    # (checked against the direct sum for small a below).
    import cmath
    B = 9 * a * a + 5 * a + 1
    p = [sum((6 * a + 1 - 3 * abs(u)) ** 2 for u in range(-a, a + 1)) / (M * B)] if a < 10 ** 5 else \
        [((6 * a + 1) ** 2 + 2 * sum_sq(a)) / (M * B)]
    for j in range(1, J + 1):
        th = 2 * math.pi * j / M
        # sum_{u=1}^{a} exp(i th (6a+1-3u)) = exp(i th (6a+1)) * sum_{u=1}^a q^u, q = exp(-3 i th)
        q = cmath.exp(-3j * th)
        geo = q * (1 - q ** a) / (1 - q)
        cs = math.cos(th * (6 * a + 1)) + 2 * (cmath.exp(1j * th * (6 * a + 1)) * geo).real
        s = math.sin(math.pi * j / M)
        p.append(((2 * a + 1) / 2 - cs / 2) / s ** 2 / (M * B))
    return p

def sum_sq(a):
    # sum_{u=1}^{a} (6a+1-3u)^2 = sum_{u=1}^a (K - 3u)^2, K = 6a+1
    K = 6 * a + 1
    return a * K * K - 6 * K * a * (a + 1) // 2 + 9 * a * (a + 1) * (2 * a + 1) // 6

def hex_marginal_direct(M, a, J):
    B = 9 * a * a + 5 * a + 1
    Ls = [6 * a + 1 - 3 * abs(u) for u in range(-a, a + 1)]
    p = [sum(L * L for L in Ls) / (M * B)]
    for j in range(1, J + 1):
        s = math.sin(math.pi * j / M)
        p.append(sum((math.sin(math.pi * j * L / M) / s) ** 2 for L in Ls) / (M * B))
    return p

def fejer_marginal(M, N, Z):
    P = [N / M]
    for z in range(1, Z + 1):
        P.append((math.sin(math.pi * N * z / M) / math.sin(math.pi * z / M)) ** 2 / (M * N))
    return P

def cabs(x, M):
    x %= M
    return min(x, M - x)

def ufast(d, M, a):
    h0, L = 51, 1.0
    for h in range(1, 51):
        e = cabs(h * d, M)
        if e <= 2 * a:
            h0 = min(h0, h)
            L += (1 + (h <= 25)) * (1.0 if e <= a else 0.5)
    return min(1.0, c(h0), c(51) * math.sqrt(L))

def cert(M, r, A0=0.00472, sig=0.19499, J=160, Z=24):
    a = math.floor(A0 * M); N = math.floor(sig * M)
    p = hex_marginal(M, a, J); P = fejer_marginal(M, N, Z)
    R = r * r % M
    sav = sav0 = 0.0; wsum = 0.0; worst = []
    for z in range(-Z, Z + 1):
        for j in range(-J, J + 1):
            w = p[abs(j)] * P[abs(z)]
            wsum += w
            v = (3 * j - z * R) % M
            if v == 0:
                g = 1.0
            else:
                U = ufast(pow(v, -1, M), M, a)
                g = 1 - U
                if U > 0.5: worst.append((w, j, z, U))
            sav += w * g
            if z == 0: sav0 += w * g
    worst.sort(reverse=True)
    main = N * (9 * a * a + 5 * a + 1) / M ** 2 / math.sqrt(M)
    return 1 - sav, sav0, wsum, main, worst[:4]

def cube_roots_of_3(M):
    if M % 3 == 2:
        return [pow(3, (2 * M - 1) // 3, M)]
    return [r for r in range(1, M) if pow(r, 3, M) == 3] if M < 3 * 10 ** 7 else []

if __name__ == '__main__':
    pa = hex_marginal(100003, 472, 20); pb = hex_marginal_direct(100003, 472, 20)
    assert max(abs(x - y) for x, y in zip(pa, pb)) < 1e-12, 'closed form'
    pa = hex_marginal(10 ** 6 + 3, 4720, 160); assert abs(sum(pa[1:]) * 2 + pa[0] - 1) < 0.05, sum(pa)
    cases = [(1000003, None), (2000003, None), (5000081, None), (10000019, None)]
    for line in sys.stdin:
        f = line.split()
        if f: cases.append((int(f[0]), int(f[1]) if len(f) > 1 else None))
    for M, r in cases:
        roots = [r] if r is not None else cube_roots_of_3(M)
        for r in roots:
            assert pow(r, 3, M) == 3
            C, s0, ws, main, worst = cert(M, r)
            print(f"M={M} r={r} (centred {r if r <= M//2 else r - M}): C_cert={C:.4f} [claim < 0.38]  z=0 saving {s0:.4f}  "
                  f"box weight {ws:.4f}  main/sqrtM={main:.4f}  worst-heavy U>0.5: {[(round(w,5), j, z, round(U,3)) for w, j, z, U in worst]}",
                  flush=True)
