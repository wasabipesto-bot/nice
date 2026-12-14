#!/usr/bin/env python3
"""Referee A, PR 12: numerical tests of the Fourier steps in PROOF.md sections 2 and 3 (small m).

T1 (sec. 2): for every linear block (B, s, beta, length N <= M) on Z/m, labels N_i + lambda(N_i), the
    pointwise domination |A^(h)| <= (K*V)(h mod m) for all h in Z/b, with K(j) = 6/(1+|j|_m),
    V(x) = 1/(g(1+|x s/g|_M)); also |w_h^(j)| <= K(j); also l^{101/100} norm.
T2 (sec. 3, (4)): for quadratic phases nu*phi with second difference nu X/m, |S| <= J^{-1/2} + 2J/m
    for every 1 <= J <= d, d = order of nu X / m.
T3 (sec. 3): binning identity e(hd/b) = sum_j c_j e((h+jb)phi) for phi in (1/M)Z, M = m^3, and
    |c_j| <= min(1, 2/(1+|j|)).
T4 (sec. 3, e_0 step): for z = p/r, the sum over an interval of e(z F_3(k)) is at most r m/|e_0|.
Floating point (tolerance 1e-9); these are tests, not proofs. Standard library only.
"""
import cmath, math, random, sys
from fractions import Fraction

TAU = 2 * math.pi


def e(x):
    return cmath.exp(1j * TAU * x)


def dist(x, M):
    x %= M
    return min(x, M - x)


def t1(rnd, out):
    worst_ratio = 0.0
    worst_norm = 0.0
    worst_w = 0.0
    tests = 0
    for m in list(range(2, 31)) + [36]:
        b = m + 1
        K = [6.0 / (1 + dist(j, m)) for j in range(m)]
        for s in range(m):
            g = math.gcd(s, m)
            M = m // g
            sg = s // g
            V = [1.0 / (g * (1 + dist(x * sg, M))) for x in range(m)]
            KV = [sum(K[j] * V[(h - j) % m] for j in range(m)) for h in range(m)]
            betas = [0.0, 0.5, 1 - 1e-9, rnd.random(), Fraction(1, m) if m > 1 else 0]
            for beta in betas:
                beta = float(beta)
                for B in {0, rnd.randrange(m), m - 1}:
                    for N in {1, M, max(1, M // 2), rnd.randint(1, M)}:
                        labs = []
                        for i in range(N):
                            y = (B + s * i) % m
                            lam = math.floor(beta + y / m + beta / m)
                            assert lam in (0, 1)
                            labs.append(y + lam)
                        assert len(set(labs)) == N
                        tot = 0.0
                        for h in range(b):
                            A = sum(e(-h * d / b) for d in labs) / b
                            env = KV[h % m]
                            if abs(A) > env + 1e-9:
                                out.write(f'T1 FAIL m={m} s={s} beta={beta} B={B} N={N} h={h} {abs(A)} > {env}\n')
                            if env > 0:
                                worst_ratio = max(worst_ratio, abs(A) / env)
                            tot += abs(A) ** 1.01
                        worst_norm = max(worst_norm, tot ** (1 / 1.01))
                        tests += 1
                # envelope of w_h (independent of s: run once per m and beta)
                for h in ([] if s else range(-(b // 2), b // 2 + 1)):
                    w = []
                    for y in range(m):
                        lam = math.floor(beta + y / m + beta / m)
                        w.append(e((h / b) * (lam - y / m)))
                    for j in range(m):
                        wh = sum(w[y] * e(-j * y / m) for y in range(m)) / m
                        worst_w = max(worst_w, abs(wh) / K[j])
    out.write(f'T1 blocks={tests} max |A|/env={worst_ratio:.4f} max l^1.01 norm={worst_norm:.4f} '
              f'max |w^|/K={worst_w:.4f}\n')


def t2(rnd, out):
    fails = 0
    tests = 0
    for _ in range(1500):
        m = rnd.randint(5, 300)
        b = m + 1
        X = rnd.randint(-m * m, m * m)
        nu = rnd.randint(-5 * b, 5 * b)
        if nu == 0:
            continue
        d = m // math.gcd(nu * X, m)
        N = rnd.randint(1, m)
        k0 = rnd.randint(-50, 50)
        a1 = Fraction(rnd.randint(0, m**3), m**3)
        a0 = Fraction(rnd.randint(0, m**3), m**3)
        # phase nu*phi(k) with second difference nu X / m
        S = sum(e(float((Fraction(nu * X, m) * (k * (k - 1) // 2) + a1 * k + a0) % 1))
                for k in range(k0, k0 + N)) / b
        for J in range(1, d + 1):
            tests += 1
            if abs(S) > J ** -0.5 + 2 * J / m + 1e-9:
                fails += 1
                out.write(f'T2 FAIL m={m} X={X} nu={nu} N={N} J={J} |S|={abs(S)}\n')
    out.write(f'T2 tests={tests} fails={fails}\n')


def t3(rnd, out):
    fails = 0
    cbound = 0.0
    for m in range(2, 9):
        b = m + 1
        M = m ** 3
        for h in range(-(b // 2), b // 2 + 1):
            if h % b == 0:
                continue
            c = []
            for j in range(M):
                cj = sum(e(-(h / b) * x / M - j * x / M) for x in range(M)) / M
                c.append(cj)
                jr = j if j <= M // 2 else j - M
                cbound = max(cbound, abs(cj) / min(1.0, 2 / (1 + abs(jr))))
            for _ in range(10):
                phi = Fraction(rnd.randrange(10 * M), M)
                d = math.floor(b * (phi % 1))
                lhs = e(h * d / b)
                rhs = sum(c[j] * e(float(((h + (j if j <= M // 2 else j - M) * b) * phi) % 1))
                          for j in range(M))
                if abs(lhs - rhs) > 1e-8:
                    fails += 1
    out.write(f'T3 fails={fails} max |c_j|/min(1,2/(1+|j|))={cbound:.4f}\n')


def t4(rnd, out):
    fails = 0
    tests = 0
    for _ in range(3000):
        m = rnd.randint(5, 400)
        r = rnd.randint(1, 6)
        p = rnd.randint(-20, 20)
        if p == 0 or math.gcd(abs(p), r) != 1:
            continue
        X = rnd.randint(-m * m, m * m)
        e0 = (2 * p * X) % m
        if e0 > m // 2:
            e0 -= m
        if e0 == 0:
            continue
        # F_3(k) = P(k) + (U-(k+1)X)/m + X/m^2 with P(k) = sum Z_e binom(e-k-1,2), frozen index set
        Zs = [(rnd.randint(-50, 50) + 400, rnd.randint(-m, m)) for _ in range(3)]
        Xs = sum(z for _, z in Zs)
        if Xs != X:
            Zs.append((rnd.randint(400, 450), X - Xs))
        U = sum(ee * z for ee, z in Zs)
        lo = rnd.randint(0, 100)
        N = rnd.randint(1, min(m, 300))
        tot = 0
        for k in range(lo, lo + N):
            P = sum(z * ((ee - k - 1) * (ee - k - 2) // 2) for ee, z in Zs)
            F = P + Fraction(U - (k + 1) * X, m) + Fraction(X, m * m)
            tot += e(float((Fraction(p, r) * F) % 1))
        tests += 1
        if abs(tot) > r * m / abs(e0) + 1e-6:
            fails += 1
            out.write(f'T4 FAIL m={m} p={p} r={r} X={X} N={N} |sum|={abs(tot)} bound={r*m/abs(e0)}\n')
    out.write(f'T4 tests={tests} fails={fails}\n')


def main():
    rnd = random.Random(int(sys.argv[2]) if len(sys.argv) > 2 else 7)
    which = sys.argv[1]
    out = sys.stdout
    {'t1': t1, 't2': t2, 't3': t3, 't4': t4}[which](rnd, out)


if __name__ == '__main__':
    main()
