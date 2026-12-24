#!/usr/bin/env python3
"""Round 11 design, tests of the counting statements and of the two analytic layer statements (floating point,
except the count itself, which is exact rational arithmetic in halves).

  E  tri_mass   (R11Layer C1m): Fourier mass of the weight in n on each parity class modulo N = 2P
  F  count2P    (R11Layer C1):  |count - kappa (H^2/N) sum_p B(p) C(c + p s)| <= kappa' sqrt(P) H S R, both weights
  G  overlap9   (R11Layer C2):  the lower bound of sum_p B(p) C(c + p s) under the separation hypothesis
  H  gauss_gen  (R11Layer Y2):  |U| <= sqrt(r)/T for T <= r, |U| = D_T(h beta/m) for r = 1
  I  cert_cross (R11Layer Y1):  the certificate inequality for an ARBITRARY real phase F
Definitions as in R10Defs / R11Defs:
  triW S p0 p = max(0, S - |p - p0|);  triPer N R z0 z = sum over z' in [z0-R, z0+R], z' = z (mod N), of triW R z0 z'
  triA H pert n = triW H 0 n - (triW (H/2) 0 n)/2 if pert else triW H 0 n
  Fmin t = (2 - |t| + sin(pi|t|)/pi)/4 on |t| <= 2;  wT T k = max(0, T - |k|)/T^2;  DT T z = (sin(pi T z)/(T sin(pi z)))^2
Run: python3 -I t_count.py [seed]
"""
import sys, random, cmath, math
from math import gcd, pi, sin, sqrt, floor

seed = int(sys.argv[1]) if len(sys.argv) > 1 else 11
rnd = random.Random(seed)


def triW(S, p0, p):
    return max(0, S - abs(p - p0))


def triPer(N, R, z0, z):
    # z' in [z0 - R, z0 + R] with z' = z (mod N)
    tot = 0
    zp = z0 - R + ((z - (z0 - R)) % N)
    while zp <= z0 + R:
        tot += triW(R, z0, zp)
        zp += N
    return tot


def triA(H, pert, n):
    return triW(H, 0, n) - triW(H // 2, 0, n) / 2 if pert else triW(H, 0, n)


def eX(t):
    return cmath.exp(2j * pi * t)


def Fmin(t):
    t = abs(t)
    return (2 - t + sin(pi * t) / pi) / 4 if t <= 2 else 0.0


def wT(T, k):
    return max(0, T - abs(k)) / T ** 2


def DT(T, z):
    s = sin(pi * z)
    if abs(s) < 1e-14:
        return 1.0
    return (sin(pi * T * z) / (T * s)) ** 2


PRIMES = [p for p in range(3, 400) if all(p % q for q in range(2, int(p ** .5) + 1))]


def test_E():
    worst = {False: 0.0, True: 0.0}
    cnt = 0
    for P in [5, 7, 11, 13, 19, 23, 37, 53, 97, 151, 211]:
        N = 2 * P
        for H in range(2, P + 1, 2):
            for pert in (False, True):
                if pert and not (H % 4 == 0 and 9 * H <= 2 * P):
                    continue
                kp = 0.849 if pert else 1.0
                for e in (0, 1):
                    mass = 0.0
                    for xi in range(e, N, 2):
                        mass += abs(sum(triA(H, pert, n) * eX(-xi * n / N) for n in range(-H, H + 1)))
                    bound = kp * N * H / 2
                    assert mass <= bound * (1 + 1e-9), ("tri_mass", P, H, pert, e, mass, bound)
                    worst[pert] = max(worst[pert], mass / bound)
                    cnt += 1
    print(f"E tri_mass: {cnt} (P, H, weight, parity); largest mass/bound: triangle {worst[False]:.6f}, "
          f"perturbed {worst[True]:.6f}")
    # the hypotheses are needed: H odd breaks the half-mass identity, 9H > 2P breaks the perturbed bound
    P, H = 11, 5
    N = 2 * P
    m0 = sum(abs(sum(triA(H, False, n) * eX(-xi * n / N) for n in range(-H, H + 1))) for xi in range(0, N, 2))
    print(f"  control (H odd, not allowed): P = {P}, H = {H}, even-parity mass/(N H/2) = {m0 / (N * H / 2):.4f}")
    wc = 0.0
    for P in (11, 13, 19, 23):
        N = 2 * P
        for H in range(4, P + 1, 4):
            if 9 * H <= 2 * P:
                continue
            for e in (0, 1):
                mm = sum(abs(sum(triA(H, True, n) * eX(-xi * n / N) for n in range(-H, H + 1))) for xi in range(e, N, 2))
                wc = max(wc, mm / (0.849 * N * H / 2))
    print(f"  control (perturbed weight with 9H > 2P, not allowed): largest mass/bound = {wc:.4f}")


def test_F(trials=500):
    worst = {False: 0.0, True: 0.0}
    done = {False: 0, True: 0}
    ctrl_fail = 0
    for t in range(trials):
        P = rnd.choice(PRIMES[1:40])
        N = 2 * P
        pert = (t % 2 == 1)
        if pert:
            hs = [H for H in range(4, P + 1, 4) if 9 * H <= 2 * P]
            if not hs:
                continue
            H = rnd.choice(hs)
        else:
            H = rnd.randrange(2, P + 1, 2)
        S = rnd.randrange(1, P + 1)
        R = rnd.randrange(1, P + 1)
        A = rnd.randrange(-3 * P, 3 * P)
        while A % P == 0:
            A = rnd.randrange(-3 * P, 3 * P)
        B = rnd.randrange(-3 * P, 3 * P)
        if (A + B) % 2 == 0:
            B += 1
        Cc = rnd.randrange(-N, N)
        s = rnd.randrange(-3 * P, 3 * P)
        while s % 2 == 0 or s % P == 0:
            s = rnd.randrange(-3 * P, 3 * P)
        c = rnd.randrange(-N, N)
        p0 = rnd.randrange(-N, N)
        z0 = rnd.randrange(-N, N)
        Q = lambda n: A * n * n + B * n + Cc
        count = 0.0
        for n in range(-H, H + 1):
            wn = triA(H, pert, n)
            if wn == 0:
                continue
            qn = Q(n)
            cz = triPer(N, R, z0, qn)
            if cz == 0:
                continue
            # p with qn = c + p s (mod N): s is a unit modulo N
            pr = ((qn - c) * pow(s, -1, N)) % N
            p = p0 - S + ((pr - (p0 - S)) % N)
            while p <= p0 + S:
                count += wn * triW(S, p0, p) * cz
                p += N
        main = (0.875 if pert else 1.0) * (H * H / N) * sum(
            triW(S, p0, p) * triPer(N, R, z0, c + p * s) for p in range(p0 - S, p0 + S + 1))
        err = (0.849 if pert else 1.0) * sqrt(P) * H * S * R
        ratio = abs(count - main) / err
        assert ratio <= 1 + 1e-9, ("count2P", P, H, S, R, A, B, Cc, s, c, p0, z0, pert, count, main, err)
        worst[pert] = max(worst[pert], ratio)
        done[pert] += 1
    print(f"F count2P: {done[False]} triangle and {done[True]} perturbed instances by brute force; largest "
          f"|count - main|/bound: triangle {worst[False]:.4f}, perturbed {worst[True]:.4f}")
    # the main-term factor: at larger P the count divided by (H^2/N) sum_p B(p) C(c + p s) must be near 1
    # (triangle) or 7/8 (perturbed); a wrong factor would show here (the bound alone is too generous at small P)
    for pert in (False, True):
        ratios = []
        relerr = []
        for t in range(40):
            P = rnd.choice([2003, 3001, 4001, 5003])
            N = 2 * P
            H = 4 * rnd.randrange(P // 40, P // 18 - 1)        # 4 | H, 9H <= 2P
            S = rnd.randrange(P // 2, P + 1)
            R = rnd.randrange(P // 2, P + 1)
            A = rnd.randrange(1, P)
            B = A + 1 + 2 * rnd.randrange(0, P)
            Cc = rnd.randrange(0, N)
            s = rnd.randrange(1, N, 2)
            if s % P == 0:
                continue
            c, p0, z0 = rnd.randrange(0, N), rnd.randrange(0, N), rnd.randrange(0, N)
            count = 0.0
            for n in range(-H, H + 1):
                wn = triA(H, pert, n)
                qn = A * n * n + B * n + Cc
                cz = triPer(N, R, z0, qn)
                if wn == 0 or cz == 0:
                    continue
                pr = ((qn - c) * pow(s, -1, N)) % N
                pp = p0 - S + ((pr - (p0 - S)) % N)
                while pp <= p0 + S:
                    count += wn * triW(S, p0, pp) * cz
                    pp += N
            main0 = (H * H / N) * sum(triW(S, p0, pp) * triPer(N, R, z0, c + pp * s) for pp in range(p0 - S, p0 + S + 1))
            kap = 0.875 if pert else 1.0
            err = (0.849 if pert else 1.0) * sqrt(P) * H * S * R
            assert abs(count - kap * main0) <= err * (1 + 1e-9)
            ratios.append(count / main0)
            relerr.append(abs(count - kap * main0) / err)
        print(f"  main-term factor at P in 2003..5003, {'perturbed' if pert else 'triangle'}: count/((H^2/N) sum B C) "
              f"in [{min(ratios):.4f}, {max(ratios):.4f}] over {len(ratios)} instances (expected "
              f"{'0.875' if pert else '1'}); largest |count - main|/bound = {max(relerr):.4f}")


def cdist(a, P):
    """distance from the integer a to P Z"""
    r = a % P
    return min(r, P - r)


def test_G(trials=400):
    worst = -1e9
    tight = 1e9
    done = 0
    for _ in range(trials):
        P = rnd.choice([2003, 3001, 4001, 5003, 7001, 10007, 20011])
        N = 2 * P
        J = rnd.randrange(1, N // 1000 + 1)
        s = rnd.randrange(1, N, 2)
        if s % P == 0:
            continue
        Vtrue = min(cdist(r * s, P) for r in range(1, J + 1))
        V = min(Vtrue, N // 1000)
        if V < 1:
            continue
        V = rnd.randrange(1, V + 1) if rnd.random() < 0.3 else V
        S = rnd.randrange(P // 10, P + 1)
        R = rnd.randrange(P // 10, P + 1)
        c, p0, z0 = rnd.randrange(0, N), rnd.randrange(0, N), rnd.randrange(0, N)
        lhs = S * S * R * R / N - R * N * N / (3.14 ** 2 * V * V) - S * N * N / (3.14 ** 2 * J * J)
        rhs = sum(triW(S, p0, p) * triPer(N, R, z0, c + p * s) for p in range(p0 - S, p0 + S + 1))
        assert lhs <= rhs * (1 + 1e-12) + 1e-6, ("overlap9", P, s, S, R, J, V, lhs, rhs)
        done += 1
        if lhs > 0:
            tight = min(tight, rhs / lhs)
    print(f"G overlap9: {done} instances (P from 2003 to 20011); the bound holds; smallest (true sum)/(bound) "
          f"among instances with a positive bound: {tight:.4f}")


def Ugen(m, F, T, k0, h):
    return sum(wT(T, k) * eX(h * F(k0 + k) / m) for k in range(-T + 1, T))


def test_H(trials=1500):
    w1 = 0.0
    w2 = 0.0
    n1 = n2 = 0
    for _ in range(trials):
        m = rnd.randrange(2, 200)
        T = rnd.randrange(1, 40)
        X = rnd.randrange(-300, 300)
        beta = rnd.uniform(-5, 5)
        gamma = rnd.uniform(-5, 5)
        k0 = rnd.randrange(-50, 50)
        h = rnd.randrange(-2 * m, 2 * m)
        if rnd.random() < 0.25:                 # force r = 1 often
            X = m * rnd.randrange(-3, 4) // max(1, gcd(m, h)) * 1 if h else X
            if (h * X) % m != 0:
                X = m * rnd.randrange(-3, 4)
        F = lambda k: X * (k * (k - 1) / 2) + beta * k + gamma
        r = m // gcd(m, abs(h * X))
        U = abs(Ugen(m, F, T, k0, h))
        if T <= r:
            assert U <= sqrt(r) / T * (1 + 1e-9) + 1e-12, ("gauss_gen i", m, T, X, beta, k0, h, r, U)
            w1 = max(w1, U / (sqrt(r) / T))
            n1 += 1
        if r == 1:
            d = DT(T, h * beta / m)
            assert abs(U - d) <= 1e-7, ("gauss_gen r=1", m, T, X, beta, k0, h, U, d)
            w2 = max(w2, abs(U - d))
            n2 += 1
    print(f"H gauss_gen: {n1} instances with T <= r (largest |U|/(sqrt(r)/T) = {w1:.4f}); {n2} instances with "
          f"r = 1 (largest ||U| - D_T(h beta/m)| = {w2:.1e})")


def test_I(trials=400):
    """cert_cross: for an arbitrary real phase F, if no square label of S equals a cube label digit m (F k / m),
    then V(0)/2 <= sum_{0<|h|<2m} Fmin(h/b) |U(h)| |V(h)| + 8/b^3.  Square labels: any integers in [0, m]
    (the statement uses the package's `square`, whose values are such integers; only the values enter)."""
    done = 0
    worst = 1e9
    viol_ctrl = 0
    ctrl = 0
    for t in range(trials):
        m = rnd.randrange(5, 40)
        b = m + 1
        T = rnd.randrange(1, 6)
        k0 = 0
        Fv = {k: rnd.uniform(0, 50 * m) for k in range(-T + 1, T)}
        cubes = {floor(b * ((Fv[k] / m) % 1.0)) for k in Fv}
        nS = rnd.randrange(1, 8)
        collide = (t % 4 == 3)
        pool = [y for y in range(0, b) if (y in cubes) == False]
        if not pool:
            continue
        ys = [rnd.choice(pool) for _ in range(nS)]
        if collide:
            ys[0] = rnd.choice(sorted(cubes))
        v = [rnd.random() for _ in range(nS)]
        tot = sum(v) * rnd.uniform(1.0, 2.0)
        v = [x / tot for x in v]                # mass <= 1
        V0 = sum(v)
        rhs = 8 / b ** 3
        for h in range(-2 * m + 1, 2 * m):
            if h == 0:
                continue
            U = abs(sum(wT(T, k) * eX(h * Fv[k0 + k] / m) for k in range(-T + 1, T)))
            Vh = abs(sum(v[i] * eX(-h * ys[i] / b) for i in range(nS)))
            rhs += Fmin(h / b) * U * Vh
        if collide:
            ctrl += 1
            if V0 / 2 > rhs:
                viol_ctrl += 1
            continue
        assert V0 / 2 <= rhs * (1 + 1e-9) + 1e-12, ("cert_cross", m, T, ys, V0, rhs)
        worst = min(worst, rhs / (V0 / 2))
        done += 1
    print(f"I cert_cross: {done} collision-free instances with random real phases; smallest rhs/(V(0)/2) = "
          f"{worst:.4f}; control with one collision planted: the inequality fails in {viol_ctrl} of {ctrl}")


def test_I2(trials=20000):
    """the only place where the phase enters cert_cross: for ANY real phi and integer 0 <= y < b = m + 1 with
    floor(b {phi}) != y, Psi_y(phi) = (1/b) sum_{|h| < 2b} Fmin(h/b) e(h (phi - (y + 1/2)/b)) <= 0 (XII5 Lemma 3)."""
    mx = -1e9
    pos = 0
    tot_eq = 0
    for _ in range(trials):
        m = rnd.randrange(2, 60)
        b = m + 1
        phi = rnd.uniform(-10, 10)
        if rnd.random() < 0.3:                      # near a cell boundary
            phi = (rnd.randrange(0, b) + rnd.choice([1e-9, -1e-9, 1e-4, -1e-4])) / b
        d = floor(b * (phi % 1.0))
        y = rnd.randrange(0, b)
        val = sum(Fmin(h / b) * math.cos(2 * pi * h * (phi - (y + 0.5) / b)) for h in range(-2 * b + 1, 2 * b)) / b
        if y != d:
            assert val <= 1e-9, ("kernel positive at a missed digit", m, phi, y, d, val)
            mx = max(mx, val)
        else:
            tot_eq += 1
            pos += val > 1e-9
    print(f"I2 kernel of cert_cross (any real phase): largest value at a missed digit {mx:.2e} (<= 0 required); "
          f"at the hit digit it is positive in {pos} of {tot_eq} instances")


if __name__ == "__main__":
    test_E()
    test_F()
    test_G()
    test_H()
    test_I()
    test_I2()
    print("t_count: all tests passed, seed", seed)
