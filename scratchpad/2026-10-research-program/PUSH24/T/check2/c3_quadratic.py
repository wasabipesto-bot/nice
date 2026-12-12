#!/usr/bin/env python3
"""Theorem A'_2 (blueprint §1.4): planted quadratic Weyl sums, phases reduced exactly with integers.
For each sum: delta := |S|/M (times 1 - 1e-12).  Tests (each could fail):
 T1  conclusion of InvTop 2 3 2 13 4: some Q <= 8 delta^-2 has ||Q g2|| <= 2^13 delta^-4 M^-2      (all M)
 T2  main case (M >= 2^8 delta^-3) with the main-case constant: some Q <= 8 delta^-2, ||Q g2|| <= 2^5 delta^-4 M^-2
     and the joint bound Q ||Q g2|| <= 2^6 delta^-4 M^-2
 T3  main case, for EVERY coprime (z, q), q <= 4M, |q beta - z| <= 1/(4M+1) (beta = 2 g2) -- i.e. whichever q
     Dirichlet returns: (iii) q <= 4 delta^-2 and q^2 |xi| <= 32 delta^-4 M^-2
 T4  main case: (ii) delta^2 M^2 / 2 <= 2 sum_{q | h} w_h, w_h = min(M, 1/(2||beta h||)), h <= M-1 (for every such q)
 T5  (i) for every such q: sum_{q !| h} w_h <= (4/3)(M + q)(1 + ln 2M)
Run: nice -n 19 timeout 300 python3 -I c3_quadratic.py"""
import math, cmath, random
from fractions import Fraction as Fr

random.seed(77)
TWO_PI = 2 * math.pi


def weyl(g2, g1, M):
    den = g2.denominator * g1.denominator // math.gcd(g2.denominator, g1.denominator)
    A = g2.numerator * (den // g2.denominator)
    B = g1.numerator * (den // g1.denominator)
    s = 0j
    for m in range(M):
        r = (A * m * m + B * m) % den
        s += cmath.exp(1j * TWO_PI * r / den)
    return abs(s)


def dist(x):
    f = x - (x.numerator // x.denominator)
    return min(f, 1 - f)


stats = dict(n=0, main=0, T1=0, T2=0, T3=0, T4=0, T5=0)
worst = dict(T1=0.0, T2a=0.0, T2b=0.0, T3a=0.0, T3b=0.0, T4=0.0, T5=0.0)
fails = []
Ms = (60, 150, 300, 700, 1500, 2500)
cases = []
for M in Ms:
    for v in range(1, 9):
        for u in range(0, v):
            if math.gcd(u, v) != 1:
                continue
            for t in (0, 1, 3, 10, 30, 100, -7):
                xi = Fr(t, 4 * M * M)
                for w in range(0, 2 * v, max(1, v // 2)):
                    for off in (0, 1):
                        g2 = Fr(u, v) + xi
                        g1 = Fr(w, 2 * v) + Fr(off, 3 * M)
                        cases.append((M, g2, g1))
random.shuffle(cases)
cases = cases[:1500] + [(M, Fr(random.randint(0, 10 ** 5), 10 ** 5), Fr(random.randint(0, 999), 1000))
                        for M in (100, 400, 1200) for _ in range(40)]
for (M, g2, g1) in cases:
    S = weyl(g2, g1, M)
    delta = S / M * (1 - 1e-12)
    if delta <= 1e-9:
        continue
    delta = min(delta, 1.0)
    stats["n"] += 1
    if 2 ** 13 * delta ** -4 / M ** 2 >= 0.5:      # conclusion trivially true (||x|| <= 1/2); not a test
        stats["trivial"] = stats.get("trivial", 0) + 1
        continue
    Qmax = math.floor(8 * delta ** -2)
    nn, dd = g2.numerator, g2.denominator
    dq = []
    for Q in range(1, Qmax + 1):
        r = (Q * nn) % dd
        dq.append((Q, min(r, dd - r) / dd))
    best = min(x for _, x in dq)
    b1 = 2 ** 13 * delta ** -4 / M ** 2
    worst["T1"] = max(worst["T1"], best / b1)
    if best > b1:
        fails.append(("T1", M, str(g2), str(g1), delta))
    else:
        stats["T1"] += 1
    if M < 256 * delta ** -3:
        continue
    stats["main"] += 1
    b2 = 2 ** 5 * delta ** -4 / M ** 2
    joint = min(Q * x for Q, x in dq)
    b2j = 2 ** 6 * delta ** -4 / M ** 2
    worst["T2a"] = max(worst["T2a"], best / b2)
    worst["T2b"] = max(worst["T2b"], joint / b2j)
    if best > b2 or joint > b2j:
        fails.append(("T2", M, str(g2), str(g1), delta, best / b2, joint / b2j))
    else:
        stats["T2"] += 1
    beta = 2 * g2
    lim = Fr(1, 4 * M + 1)
    bn, bd = beta.numerator, beta.denominator
    for q in range(1, 4 * M + 1):
        z = (q * bn + bd // 2) // bd  # nearest integer
        if abs(q * bn - z * bd) * (4 * M + 1) > bd or math.gcd(z, q) != 1:
            continue
        xi = beta - Fr(z, q)
        r3a = q / (4 * delta ** -2)
        r3b = float(q * q * abs(xi)) / (32 * delta ** -4 / M ** 2)
        worst["T3a"] = max(worst["T3a"], r3a)
        worst["T3b"] = max(worst["T3b"], r3b)
        if r3a > 1 or r3b > 1:
            fails.append(("T3", M, str(g2), str(g1), delta, q, r3a, r3b))
        else:
            stats["T3"] += 1
        on = off_ = 0.0
        for h in range(1, M):
            rr = (h * bn) % bd
            dh = min(rr, bd - rr) / bd
            wv = M if dh == 0 else min(M, 1 / (2 * dh))
            if h % q == 0:
                on += wv
            else:
                off_ += wv
        r4 = (delta ** 2 * M * M / 2) / (2 * on) if on > 0 else float("inf")
        r5 = off_ / ((4 / 3) * (M + q) * (1 + math.log(2 * M)))
        worst["T4"] = max(worst["T4"], r4)
        worst["T5"] = max(worst["T5"], r5)
        if r4 > 1:
            fails.append(("T4", M, str(g2), str(g1), delta, q, r4))
        else:
            stats["T4"] += 1
        if r5 > 1:
            fails.append(("T5", M, str(g2), str(g1), delta, q, r5))
        else:
            stats["T5"] += 1
print("sums:", stats["n"], " main-case sums:", stats["main"])
print("passes:", stats)
print("worst ratios (must be <= 1):", {k: round(v, 4) for k, v in worst.items()})
print("failures:", len(fails))
for f_ in fails[:20]:
    print("  ", f_)
