#!/usr/bin/env python3
"""XII-15 test 3 (double precision): the analytic lemmas.

C   Lemma C: |sum_kappa w_T(kappa) e(a C(k0+kappa,2)/r + beta (k0+kappa))| <= sqrt(r)/T (r >= T), <= 1/sqrt(r) + r^1.5/(4 T^2) (r < T).
E1  trapezoid U_{a,beta}: values (0 <= U <= 1, plateau, support, integral) and Fourier coefficients (formula vs quadrature);
    numeric S0, Sh against the analytic bounds sqrt(a/beta) - a and (sqrt(1/2+beta) sqrt(a/beta) + 0.5733)/sqrt(beta).
E2  projection: int_0^1 U(V - l0 u)(1 - P(y + n0 u)) du >= w - p; equals the Fourier sum over the line Z*(l0,n0);
    refined bound for |l0| = 1, |n0| = 4:  int U(V - u) P(y - 4u) du <= p (supp U + 1/4).
F   Lemma F: E_T Lambda(beta k + f0) against its lower bound when ||q beta|| > delta for 1 <= q <= Q1.
L   Lambda(f) e(lambda f): Fourier coefficients a0 sinc^2(a0 (j - lambda)), sum = 1.
Usage: t3_analytic.py [seed]
"""
import sys, os, random, cmath
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from math import sin, cos, pi, sqrt, gcd, floor
from ledger_lib import trap_sums, analytic_L, analytic_B, hatU

def e(z): return cmath.exp(2j * pi * z)

def trap(a, beta, y):
    y = abs(((y + 0.5) % 1.0) - 0.5)
    if y <= (a - beta) / 2: return 1.0
    if y >= (a + beta) / 2: return 0.0
    return ((a + beta) / 2 - y) / beta

def frac_dist(y):
    y = y % 1.0
    return min(y, 1 - y)

def main(seed):
    rng = random.Random(seed)
    # ---- C ----
    worst = 0.0; n = 0
    for _ in range(4000):
        r = rng.randrange(1, 400); a = rng.randrange(1, 4 * r + 1)
        if gcd(a, r) != 1: continue
        T = rng.randrange(1, 500); beta = rng.random(); k0 = rng.randrange(-1000, 1000)
        S = 0
        for kap in range(-T + 1, T):
            k = k0 + kap
            S += (T - abs(kap)) / T**2 * e(a * (k * (k - 1) // 2 % r) / r + beta * k)
        bound = sqrt(r) / T if r >= T else 1 / sqrt(r) + r**1.5 / (4 * T * T)
        worst = max(worst, abs(S) / bound); n += 1
        assert abs(S) <= bound * (1 + 1e-9), (r, a, T, abs(S), bound)
    print('C : %d cases, max |S|/bound = %.6f' % (n, worst))
    # adversarial beta: beta = -(t+eta)/r
    worst = 0.0
    for _ in range(1500):
        r = rng.randrange(1, 200); a = rng.randrange(1, 4 * r + 1)
        if gcd(a, r) != 1: continue
        T = rng.randrange(1, 400); t = rng.randrange(0, r); eta = 0.5 if r % 2 == 0 else 0.0
        beta = -(t + eta) / r; k0 = rng.randrange(-50, 50)
        S = 0
        for kap in range(-T + 1, T):
            k = k0 + kap
            S += (T - abs(kap)) / T**2 * e(a * (k * (k - 1) // 2 % r) / r + beta * k)
        bound = sqrt(r) / T if r >= T else 1 / sqrt(r) + r**1.5 / (4 * T * T)
        worst = max(worst, abs(S) / bound)
        assert abs(S) <= bound * (1 + 1e-9)
    print('C : resonant beta, max |S|/bound = %.6f' % worst)
    # ---- E1 ----
    n = 0; wl = 0.0; wb = 0.0
    for _ in range(60):
        a = rng.uniform(0.02, 0.7); beta = rng.uniform(0.003, min(a, 0.95 - a, 0.1))
        K = 20000
        for j in (0, 1, 2, 3, 7, 19):
            q = sum(trap(a, beta, (i + 0.5) / K) * cos(2 * pi * j * (i + 0.5) / K) for i in range(K)) / K
            f = a if j == 0 else sin(pi * a * j) * sin(pi * beta * j) / (pi * pi * beta * j * j)
            assert abs(q - f) < 2e-6, (a, beta, j, q, f)
            assert abs(f) <= hatU(a, beta, j) + 1e-15 and (j == 0 or abs(f) <= 1 / (pi * j) + 1e-15) and (j == 0 or abs(f) <= 1 / (pi * pi * beta * j * j) + 1e-15)
        s0, sh = trap_sums(a, beta, 20000)
        assert a + s0 <= analytic_L(a, beta) * 1.0 + 2 / (pi * pi * beta * 20000) + 1e-9
        wl = max(wl, (a + s0) / analytic_L(a, beta)); wb = max(wb, sh / analytic_B(a, beta)); n += 1
        assert trap(a, beta, 0.0) == 1.0 and trap(a, beta, (a - beta) / 2 * 0.999) == 1.0 and trap(a, beta, (a + beta) / 2 * 1.001) == 0.0
    print('E1: %d trapezoids; coefficients = formula; max (numeric L)/(analytic L) = %.4f, max (numeric B)/(analytic B) = %.4f' % (n, wl, wb))
    # ---- E2 ----
    n = 0; wmin = 9.9; wref = 0.0; wser = 0.0
    for _ in range(400):
        aU = rng.uniform(0.03, 0.12); bU = rng.uniform(0.005, min(aU, 0.03)); aP = rng.uniform(0.03, 0.6); bP = rng.uniform(0.005, min(aP, 0.05, 0.95 - aP))
        l0 = rng.choice([1, -1, 2, -2, 3, 4, -4]); n0 = rng.choice([1, -1, 2, -3, 4, -4, 5])
        V = rng.random(); y = rng.random(); K = 4000
        integ = sum(trap(aU, bU, V - l0 * (i + 0.5) / K) * (1 - trap(aP, bP, y + n0 * (i + 0.5) / K)) for i in range(K)) / K
        wmin = min(wmin, integ - (aU - aP)); assert integ >= aU - aP - 1e-4
        if gcd(abs(l0), abs(n0)) == 1 and n < 60:
            ser = 0
            for j in range(-400, 401):
                nn, ll = j * n0, j * l0
                cu = aU if nn == 0 else sin(pi * aU * nn) * sin(pi * bU * nn) / (pi * pi * bU * nn * nn)
                cp = aP if ll == 0 else sin(pi * aP * ll) * sin(pi * bP * ll) / (pi * pi * bP * ll * ll)
                cpt = (1 - cp) if ll == 0 else -cp
                ser += cu * cpt * e(nn * V + ll * y)
            wser = max(wser, abs(ser.real - integ) + abs(ser.imag)); n += 1
            assert abs(ser.real - integ) < 2e-3, (ser, integ)
        if abs(l0) == 1 and abs(n0) == 4:
            iup = sum(trap(aU, bU, V - l0 * (i + 0.5) / K) * trap(aP, bP, y + n0 * (i + 0.5) / K) for i in range(K)) / K
            wref = max(wref, iup / (aP * (aU + bU + 0.25))); assert iup <= aP * (aU + bU + 0.25) + 1e-4
    print('E2: projection >= w - p in 400 cases (min excess %.4f); line Fourier sum = integral (max diff %.1e, %d cases); refined (1,4) ratio max %.4f' % (wmin, wser, n, wref))
    # ---- F ----
    n = 0; worst = 9.9
    tried = 0
    while n < 300 and tried < 200000:
        tried += 1
        a0 = rng.choice([0.03, 0.035, 0.05, 0.1]); Q1 = rng.choice([8, 12, 20, 30]); T = rng.randrange(200, 2000)
        delta = rng.uniform(0.5, 6.0) / T
        beta = rng.random(); f0 = rng.random()
        if any(frac_dist(q * beta) <= delta for q in range(1, Q1 + 1)): continue
        kc = rng.randrange(-100, 100)
        avg = 0.0
        for kap in range(-T + 1, T):
            f = frac_dist(beta * (kc + kap) + f0)
            avg += (T - abs(kap)) / T**2 * max(0.0, 1 - f / a0)
        ee = 1 / (T * delta)
        lb = a0 - (pi * pi / 6) * a0 * ee * ee - (1 / (3 * a0 * Q1 * Q1)) * (1 + (pi * pi / 4) * ee * ee)
        worst = min(worst, avg - lb); n += 1
        assert avg >= lb - 1e-12, (a0, Q1, T, delta, beta, avg, lb)
    print('F : %d cases with the hypothesis, min (E_T Lambda - lower bound) = %.5f' % (n, worst))
    # ---- L ----
    wsum = 0.0
    for _ in range(40):
        a0 = rng.uniform(0.02, 0.2); lam = rng.uniform(-50, 50); J = 100000
        tot = 0.0
        for j in range(-J, J + 1):
            xarg = a0 * (j - lam)
            tot += a0 * (1.0 if abs(xarg) < 1e-12 else (sin(pi * xarg) / (pi * xarg))**2)
        wsum = max(wsum, abs(tot - 1))
        assert abs(tot - 1) < 2.2 / (pi * pi * a0 * (J - 51)) + 1e-9
    print('L : sum_j a0 sinc^2(a0 (j - lambda)) = 1 within %.1e (40 cases, |j| <= 1e5; the truncated tail is <= 2/(pi^2 a0 J))' % wsum)

if __name__ == '__main__':
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 1)
