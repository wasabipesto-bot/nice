import math, sys
def isprime(n):
    if n < 2: return False
    i = 2
    while i * i <= n:
        if n % i == 0: return False
        i += 1
    return True
lines = []
for M0 in (1_000_000, 2_000_000, 5_000_000, 10_000_000):
    M = M0 + 1
    while True:
        if isprime(M):
            # cube roots of 3 mod M: r = 3 x'^2 with 3x'^3 = +-1; find any r with r^3 = 3 by brute force over r
            roots = [r for r in range(1, M) if pow(r, 3, M) == 3]
            if roots: break
        M += 1
    for r in roots[:2]:
        for t in (1,):
            a1 = math.ceil(0.44 * M ** 0.75); a2 = math.floor(8 / 9 * M ** 0.75); N = math.ceil(M / 6)
            lines.append(f"{M} {a1} {N} {r} {t}")
            lines.append(f"{M} {a2} {N} {r} {t}")
            lines.append(f"{M} {math.floor(0.085 * M / 18)} {math.ceil(0.195 * M)} {r} {t}")
print("\n".join(lines))
