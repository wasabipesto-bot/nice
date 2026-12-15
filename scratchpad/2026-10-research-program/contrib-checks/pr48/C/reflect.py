# Referee C, PR 48: exact checks of the section-2 identities for m = 3^e (random data, Fractions),
# and an end-to-end check of the first test's collision on synthetic labels.
import random
from fractions import Fraction as Fr
from math import floor, comb
rnd = random.Random(7)

def F(k, d, Z, W, eta, const, m):
    return d * Z * (k * (k - 1) // 2) + d * W * k + Fr(eta * d * Z * k, m) + const

bad = 0; n = 0; coll_fail = 0; coll_n = 0; second_bad = 0
for _ in range(6000):
    e = rnd.randrange(8, 14); m = 3**e; b = m + 1; B0 = Fr(b, m)
    d = rnd.choice([1, 27]); D = 27 if d == 1 else 1
    q = rnd.randrange(1, 200)
    tt = rnd.choice([1, -1]) * rnd.randrange(1, 300)
    if q % 3 == 0 or tt % 3 == 0: continue
    Z = (tt * pow(q, -1, m)) % m + m * rnd.randrange(0, 5)
    W = rnd.randrange(-m, m); eta = rnd.choice([1, -1]); const = Fr(rnd.randrange(0, m * m), m * m)
    if (q * Z) % 3 == 0: continue
    H, t = divmod(q * Z, m)
    if t > m // 2: H += 1; t -= m
    tau = d * t; zeta = d * (eta * H + q * W)
    # solve (3): tau(2c0-1) + 2 zeta = 0 mod m/D  <=> t(2c0-1) + 2(eta H + qW) = 0 mod m/27
    M = m // 27
    c0 = ((t - 2 * (eta * H + q * W)) * pow(2 * t, -1, M)) % M
    c0 += 27 * rnd.randrange(0, 50) * M // 27 * 0 + M * rnd.randrange(-3, 4)
    assert (tau * (2 * c0 - 1) + 2 * zeta) % (m // D) == 0
    for i in (1, 2):
        lhs = F(c0 + i * q * D, d, Z, W, eta, const, m) - F(c0 - i * q * D, d, Z, W, eta, const, m)
        r = lhs - Fr(2 * eta * i * D * tau, m)
        n += 1
        if r.denominator != 1 or r.numerator % m: bad += 1
    # difference formula mod 1/2
    diff = B0 * (F(c0 - q * D, d, Z, W, eta, const, m) - F(c0 - 2 * q * D, d, Z, W, eta, const, m))
    rem = -Fr(D * tau, m) * (Fr(3 * q * D, 2) - eta * B0)
    x = (diff - rem) * 2
    n += 1
    if x.denominator != 1: bad += 1
    # translation by m/27 (d = 27): F(k + m/27) - F(k) = eta Z mod m
    if d == 27:
        k = rnd.randrange(-m, m)
        y = F(k + m // 27, d, Z, W, eta, const, m) - F(k, d, Z, W, eta, const, m) - eta * Z
        if y.denominator != 1 or y.numerator % m: second_bad += 1
    # first test conclusion on labels when hypotheses hold
    if q * D >= 4 and 71 * abs(tau) * q * D * D <= 10 * m and t != 0:
        coll_n += 1
        lab = lambda k: floor(b * (F(k, d, Z, W, eta, const, m) / m - floor(F(k, d, Z, W, eta, const, m) / m)))
        if not (lab(c0 - q * D) == lab(c0 + q * D) or lab(c0 - 2 * q * D) == lab(c0 + 2 * q * D)):
            coll_fail += 1
print(f"identity checks {n}, failures {bad}; translation failures {second_bad}; "
      f"first-test instances {coll_n}, neither pair a collision: {coll_fail}")
