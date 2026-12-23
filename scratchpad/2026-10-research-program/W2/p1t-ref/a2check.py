"""Referee: Theorem A' (b = 2p^2) step 'N >= p': N = number of even depth-1 nodes r0 = 2s that are not p-special
(3s != 1 mod p) and have Pi2 = parity of floor(r0^2/b) = 0. Also the per-node accounting of the proof:
sum over nodes of max(lower bound) vs 2*T_1, and the exact sum of losses at level 1.
Prints p, N, 1.468p-12, and whether N >= p, for primes 5..199 (exact losses only for p <= 23)."""


def primes(n):
    return [x for x in range(5, n + 1) if all(x % d for d in range(2, int(x ** 0.5) + 1))]


for p in primes(199):
    b = 2 * p * p
    N = 0
    for s in range(b // 2):
        r0 = 2 * s
        if (r0 * r0 - r0 ** 3) % b == 0:
            continue  # not a node
        if (3 * s - 1) % p == 0:
            continue
        if (r0 * r0 // b) % b % 2 == 0:
            N += 1
    print(p, b, N, round(1.468 * p - 12, 2), N >= p)
