# Referee A, PR 106: G = 8 root total by the cubic-residue criterion for 3 (24 = 2^3 * 3), separate from exhaust.cpp
N = 125_000_000
s = bytearray([1]) * (N + 1); s[0] = s[1] = 0
for i in range(2, int(N ** 0.5) + 1):
    if s[i]: s[i*i::i] = bytes(len(range(i*i, N + 1, i)))
pr = r = 0
for P in range(2_000_001, 125_000_000):
    if s[P]:
        pr += 1
        if P % 3 == 2: r += 1
        elif pow(3, (P - 1) // 3, P) == 1: r += 3
print("G=8 primes", pr, "roots", r)
