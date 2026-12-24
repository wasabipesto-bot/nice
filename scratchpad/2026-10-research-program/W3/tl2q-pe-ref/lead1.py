"""Referee check of lead 1 / formula (1.1) of TL-2Q-PE: random roots, b = 2q, squares and cubes."""
import random
random.seed(7); bad = 0; cnt = 0
for _ in range(20000):
    q = random.choice([5, 7, 11, 13, 17]); b = 2 * q
    j = random.randint(2, 9); M = random.randint(1, j - 1); n = random.randint(1, 6)
    N = random.randrange(b ** (j + n + 2))
    for e in (2, 3):
        P = N ** e
        Z = P // b ** (j - M); V = Z % b ** M; c = P // b ** j
        kap = Z % 2 ** (M + n); k0 = kap % 2 ** M
        w = (V - k0) // 2 ** M
        ok = (V - k0) % 2 ** M == 0 and 0 <= w < q ** M
        qi = pow(q ** M, -1, 2 ** n)
        ok &= (c - qi * ((kap >> M) - w)) % 2 ** n == 0
        low = P % b ** j
        ok &= (c - pow(q ** j, -1, 2 ** n) * ((P - low) // 2 ** j)) % 2 ** n == 0
        # kappa depends only on x = N mod b^(j-M) and zhat mod 2^(M+n)
        x = N % b ** (j - M); zh = N // b ** (j - M)
        N2 = x + b ** (j - M) * (zh % 2 ** (M + n) + 2 ** (M + n) * random.randrange(1000))
        ok &= (N2 ** e // b ** (j - M)) % 2 ** (M + n) == kap
        cnt += 1; bad += (not ok)
print("lead 1 / (1.1) checks:", cnt, "failures:", bad)
