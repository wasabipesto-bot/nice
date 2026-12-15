# Reading B: tally of the exceptional set E on [25,000, 10^6] (own sieve).
import math
N = 10 ** 6
spf = list(range(N + 1))
for i in range(2, int(N ** 0.5) + 1):
    if spf[i] == i:
        for j in range(i * i, N + 1, i):
            if spf[j] == j:
                spf[j] = i
tot = twoP = e1two = 0
by = {}
for M in range(25000, N + 1):
    e = 0
    Q = M
    while Q % 2 == 0:
        Q //= 2
        e += 1
    if e % 2 == 0:
        continue
    lim = math.sqrt(M) / 8
    if e >= 3 and 2 ** e <= lim:
        continue
    ps = []
    q = Q
    ok = True
    while q > 1:
        s = spf[q]
        q //= s
        if q % s == 0 or s <= lim:
            ok = False
            break
        ps.append(s)
    if not ok or not any(s % 3 == 1 for s in ps):
        continue
    tot += 1
    if e == 1 and len(ps) == 1:
        twoP += 1
    by[(e, len(ps))] = by.get((e, len(ps)), 0) + 1
    if e >= 3 and len(ps) >= 2:
        assert M < 8 ** 6
print("E on [25000, 1e6]:", tot, "of", N - 25000 + 1, "; M = 2P:", twoP)
print("by (v2, #primes of Q):", sorted(by.items()))
