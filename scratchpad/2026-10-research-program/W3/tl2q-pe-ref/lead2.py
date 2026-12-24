"""Referee check of lead 2 of TL-2Q-PE: G(U; kappa) (brief's definition) = g_{M+n}(U; kappa)."""
import random, itertools
from fractions import Fraction as Fr
def digits(X, b, L): return [(X // b ** i) % b for i in range(L)]
def g(U, b, L, c2, c3):
    q = b // 2; cnt = 0
    for X in range(c2 % 2 ** L, b ** L, 2 ** L):
        dx = digits(X, b, L)
        if len(set(dx)) < L or set(dx) & U: continue
        for Y in range(c3 % 2 ** L, b ** L, 2 ** L):
            dy = digits(Y, b, L)
            if len(set(dx + dy)) == 2 * L and not (set(dy) & U): cnt += 1
    return Fr(cnt, q ** (2 * L))
random.seed(3); bad = tot = 0
for b, M, n in ((10, 1, 1), (10, 1, 2), (14, 1, 1), (14, 2, 1), (10, 2, 1)):
    q = b // 2
    for _ in range(3):
        U = set(random.sample(range(b), 2))
        for k2, k3 in itertools.product(range(2 ** (M + n)), repeat=2):
            k02, k03 = k2 % 2 ** M, k3 % 2 ** M
            G = Fr(0)
            for w2 in range(q ** M):
                for w3 in range(q ** M):
                    V2, V3 = k02 + 2 ** M * w2, k03 + 2 ** M * w3
                    d = digits(V2, b, M) + digits(V3, b, M)
                    if len(set(d)) < 2 * M or set(d) & U: continue
                    qi = pow(q ** M, -1, 2 ** n)
                    c2 = qi * ((k2 >> M) - w2) % 2 ** n; c3 = qi * ((k3 >> M) - w3) % 2 ** n
                    G += g(U | set(d), b, n, c2, c3)
            G /= q ** (2 * M)
            tot += 1; bad += (G != g(U, b, M + n, k2, k3))
print("lead 2 checks:", tot, "failures:", bad)
