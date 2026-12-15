# Referee A, PR 50: exact random tests of the section 2 identities for F(k) = X C(k,2) + dWk + eta X k/m + c0.
import random
from fractions import Fraction as Fr
from math import comb
random.seed(7)
def modm(x, m):  # x mod m for a Fraction, into [0,m)
    return x - m * ((x / m).numerator // (x / m).denominator)
cnt = 0
for _ in range(3000):
    j = random.randint(6, 14); m = 4 * 3**j; B = Fr(m + 1, m)
    d, D = random.choice([(1, 36), (4, 9), (27, 4)])
    M = m // (d * D); assert M % 2 == 1 and 3**(len(bin(M))) and m == d * D * M
    while True:
        Z = random.randint(1, 10 * m)
        if Z % 3 and (d != 4 or True) and (d != 27 or Z % 2): break
    X = d * Z; eta = random.choice([1, -1]); W = random.randint(-10**6, 10**6); c0 = Fr(random.randint(0, 10**9), m * m)
    q = random.randint(1, 50); t0 = q * Z
    H = (t0 + m // 2) // m; t = t0 - m * H
    if t % 3 == 0: continue
    F = lambda k: X * (k * (k - 1) // 2) + d * W * k + Fr(eta * X * k, m) + c0
    # centre from (2): t(2z-1) + 2(eta H + q W) = 0 mod M
    inv = pow(2 * t, -1, M)
    z = ((t - 2 * (eta * H + q * W)) * inv) % M + 10 * M
    assert (t * (2 * z - 1) + 2 * (eta * H + q * W)) % M == 0
    tau = d * t
    for i in (1, 2):
        lhs = modm(F(z + i * q * D) - F(z - i * q * D), m); rhs = modm(Fr(2 * eta * i * D * tau, m), m)
        assert lhs == rhs
    h = (t * (2 * z - 1) + 2 * (eta * H + q * W)) // M
    diff = F(z - q * D) - F(z - 2 * q * D)
    assert diff == Fr(m * (d * H * D * (2 * z - 3 * q * D - 1) + h), 2) - Fr(3 * tau * q * D * D, 2) + Fr(eta * D * tau, m)
    k = z - q * D
    if d in (1, 4):
        assert modm(D * (F(k + M) - F(k)), m) == modm(Fr(eta * Z), m)
    else:
        assert modm(F(k + 2 * m // 27) - F(k), m) == modm(Fr(2 * eta * Z), m)
    cnt += 1
print("section 2 identities: all asserts passed on", cnt, "random cases")
