"""Referee A, PR 58: the necessary list at exponent i by testing every 0 < x < m directly against the
conditions (5) and (6) (no cube roots); compares with check58.gen by count and hash.  usage: python3 brute_list.py i"""
import sys

i = int(sys.argv[1])
m = 3 << i
half = m // 2


def c(v):
    v %= m
    return v if v <= half else m - v


N1 = (1, 2, 4, 5)
N8 = sorted({j // (3 if j % 3 == 0 else 1) for j in range(1, 48)})
out = []
for x in range(1, m):
    r6 = x % 6
    if r6 in (1, 5):                       # odd, prime to 3: d = 1, Z = x^3
        Z = x * x % m * x % m
        if any(c(N * Z) <= 83 for N in N1):
            out.append(x)
    elif r6 in (2, 4) and x % 4 == 2:      # x = 2y, y odd prime to 3: d = 8, Z = y^3
        y = x >> 1
        Z = y * y % m * y % m
        if any(c(N * Z) <= 83 for N in N8):
            out.append(x)
    elif r6 == 3:                          # x = 3y, y odd: d = 3, Z = 9 y^3
        y = x // 3
        Z = 9 * (y * y % m * y % m) % m
        if any(c(N * Z) <= 31 for N in (1, 2, 3, 4, 5)) or (i <= 24 and c(2 * Z) < 444000):
            out.append(x)
print(f"i={i} brute listed={len(out)} hash={sum(x * 2654435761 for x in out) % 2**64}", flush=True)
