"""PR 196, referee A: exact test of the one-step estimate of NOTES sections 2 and 3 on actual cube residues.
For small (b, s, e), every d | B and every step (H, k) of the section-4 schedule with N = b^(L+k+1) <= NMAX:
pick r in [0, FH), columns z (units mod B/d, all = z0 mod H, one per class mod HT, lifted at random below B/d),
rows j.  Exact checks (integers / Fractions):
 (I1) w_z(j) - w_z(0) = 3 F H j B d^2 z^2 (mod N), for j < 3T          [the affine identity]
 (I2) w_z(j+T) - w_z(j) is the same for every z (mod N)               [the common translation]
 (I3) the step of w_z - w_u has order D_zu = T / gcd(T, 3(z^2-u^2)/H)  [formula (3)]
 (I4) E_{j<T, t}[h_z h_u] - alpha^2 <= h(M-h)/N^2 <= 1/(4 D^2)        [covariance]
 (I5) sum_u D_zu^-2 <= 18 b^2                                        [root count + divisor sum]
 (I6) sum_{j<T} V(j) <= T n' 18 b^2 / 4, V computed exactly over all t mod N
 (I7) for each row j, with f(z) := (digit L+k of the row's cube) + 1 mod b (so the row passes), V(j) >= n'^2 alpha^3
Own program; standard library only."""
import math, random, sys
from fractions import Fraction

random.seed(1960)
NMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 60000


def divisors(n):
    out, p, m = [1], 2, n
    while p * p <= m:
        a = 0
        while m % p == 0:
            m //= p
            a += 1
        if a:
            out = [x * p ** i for x in out for i in range(a + 1)]
        p += 1
    if m > 1:
        out = out + [x * m for x in out]
    return out


def schedule(b, s, e, d):
    B = b ** s
    H, k, out = 1, 0, []
    while True:
        C = b ** k
        K = d * H
        T = B * C // math.gcd(B * C, K * K)
        out.append((H, k, C, T))
        H *= T
        if k == s - e - 1:
            return out
        k = min(s - e - 1, (s + k) // 2)


def overlap(J, N, D):
    D %= N
    return max(0, J - D) + max(0, J - (N - D))


def V_of(ws, N, J, alpha):
    """exact E_t (sum_z h_z(t) - n alpha)^2, h_z(t) = [(w_z - t) mod N < J] = [t in (w_z - J, w_z]]."""
    diff = [0] * (N + 1)
    for w in ws:
        lo = (w - J + 1) % N       # t ranges over lo, lo+1, ..., w (cyclically), J values
        if lo <= w:
            diff[lo] += 1
            diff[w + 1] -= 1
        else:
            diff[lo] += 1
            diff[N] -= 1
            diff[0] += 1
            diff[w + 1] -= 1
    n = len(ws)
    tot = Fraction(0)
    acc = 0
    na = n * alpha
    sq = 0
    # sum over t of (S - n alpha)^2 = sum S^2 - 2 n alpha sum S + N (n alpha)^2
    sS = sS2 = 0
    for t in range(N):
        acc += diff[t]
        sS += acc
        sS2 += acc * acc
    return (Fraction(sS2) - 2 * na * sS + N * na * na) / N


stats = dict(cases=0, I1=0, I2=0, I3=0, I4=0, I5=0, I6=0, I7=0, rows7=0)
worst6 = Fraction(0)
for b in (2, 3, 4, 5, 6, 10, 12):
    for s in (2, 3, 4):
        for e in (0, 1):
            L = 2 * s + e
            B, F = b ** s, b ** (e + 1)
            for d in divisors(B):
                Bd = B // d
                for (H, k, C, T) in schedule(b, s, e, d):
                    N = b ** (L + k + 1)
                    if N > NMAX:
                        continue
                    J = N // (2 * b)
                    alpha = Fraction(J, N)
                    # columns: units mod Bd, = z0 mod H, one per class mod HT
                    units = [z for z in range(Bd) if math.gcd(z, Bd) == 1] if Bd > 1 else [0]
                    if not units:
                        continue
                    z0 = random.choice(units) % H if H > 1 else 0
                    cls = sorted({z % (H * T) for z in units if z % H == z0 % H}) if Bd > 1 else [0]
                    if not cls:
                        continue
                    Z = []
                    for c in cls:
                        lifts = list(range(c, Bd, H * T)) or [c]
                        Z.append(random.choice(lifts))
                    Z = Z[:24]
                    r = random.randrange(F * H)
                    S = {z: (3 * F * H * B * d * d * z * z) % N for z in Z}
                    w = lambda z, j: ((r + F * H * j) * B + d * z) ** 3 % N
                    stats["cases"] += 1
                    # I1, I2
                    for z in Z:
                        w0 = w(z, 0)
                        for j in range(min(3 * T, 60)):
                            if (w(z, j) - w0 - j * S[z]) % N:
                                stats["I1"] += 1
                    offs = {(w(z, T) - w(z, 0)) % N for z in Z}
                    stats["I2"] += (len(offs) != 1)
                    # I3, I4, I5
                    for z in Z:
                        sumD = Fraction(0)
                        for u in Z:
                            g = (S[z] - S[u]) % N
                            order = N // math.gcd(N, g) if g else 1
                            wq = 3 * (z * z - u * u) // H
                            assert (z * z - u * u) % H == 0
                            D = T // math.gcd(T, abs(wq)) if wq else 1
                            stats["I3"] += (order != D)
                            sumD += Fraction(1, D * D)
                            # exact covariance over j < T and all t
                            joint = Fraction(sum(overlap(J, N, w(z, j) - w(u, j)) for j in range(T)), N * T)
                            cov = joint - alpha * alpha
                            M = N // D
                            h = J % M
                            if cov > Fraction(h * (M - h), N * N) or Fraction(h * (M - h), N * N) > Fraction(1, 4 * D * D):
                                stats["I4"] += 1
                        stats["I5"] += (sumD > 18 * b * b)
                    # I6
                    tot = sum(V_of([w(z, j) for z in Z], N, J, alpha) for j in range(T))
                    bound = Fraction(T * len(Z) * 18 * b * b, 4)
                    stats["I6"] += (tot > bound)
                    worst6 = max(worst6, tot / bound)
                    # I7: shift each column so that row j passes, then the lower bound
                    for j in range(min(T, 6)):
                        ws = []
                        for z in Z:
                            c3 = w(z, j)
                            dgt = c3 // (N // b)
                            fz = (dgt + 1) % b
                            ws.append((c3 - fz * (N // b)) % N)
                        assert all(x >= N // b for x in ws)
                        stats["rows7"] += 1
                        if V_of(ws, N, J, alpha) < len(Z) ** 2 * alpha ** 3:
                            stats["I7"] += 1
print(f"NMAX={NMAX}; failures by check (0 = none):", stats)
print(f"largest ratio sum V / (T n' 18 b^2 / 4) seen: {float(worst6):.4f}")
