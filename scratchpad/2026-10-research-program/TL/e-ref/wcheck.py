# Referee's own witness check (written from the definition in P2, not from the author's checker).
# A tail-nice residue for a prime b: r mod b^K, K = (b-1)/2, such that the K lowest base-b digits of r^2 and the
# K lowest base-b digits of r^3 are b - 1 pairwise distinct values.
# Input: lines "W b nodes seconds d0,d1,...,d_{K-1}" (digits of r, least significant first).
import sys

def is_prime(n):
    if n < 2:
        return False
    i = 2
    while i * i <= n:
        if n % i == 0:
            return False
        i += 1
    return True

def low_digits(n, b, K):
    out = []
    for _ in range(K):
        n, q = divmod(n, b)
        out.append(q)
    return out

seen = {}
bad = []
for line in open(sys.argv[1]):
    f = line.split()
    if not f:
        continue
    b = int(f[1])
    digs = [int(t) for t in f[4].split(",")]
    K = (b - 1) // 2
    r = 0
    for t in reversed(digs):
        assert 0 <= t < b
        r = r * b + t
    ok = is_prime(b) and len(digs) == K and r < b ** K
    M = b ** K
    sq, cu = r * r, r * r * r            # full integers, reduced below only by digit extraction
    D = low_digits(sq, b, K) + low_digits(cu, b, K)
    ok = ok and len(set(D)) == b - 1 and all(0 <= t < b for t in D)
    # the residue-level statement: same digits from r^2 mod b^K, r^3 mod b^K
    ok = ok and D == low_digits(sq % M, b, K) + low_digits(cu % M, b, K)
    # missing digit (exactly one value of [0,b) is absent) and whether r^2 >= b^(K-1) (no leading-zero padding needed)
    missing = sorted(set(range(b)) - set(D))
    seen[b] = (ok, missing[0] if len(missing) == 1 else None, sq >= b ** (K - 1))
    if not ok:
        bad.append(b)

primes = [p for p in range(5, 614) if is_prime(p)]
missing_primes = [p for p in primes if p not in seen]
extra = [b for b in seen if b not in primes]
print("primes 5..613:", len(primes), "lines:", len(seen), "missing:", missing_primes, "extra:", extra)
print("verified", sum(1 for b in seen if seen[b][0]), "failed", bad)
print("witnesses whose r^2 < b^(K-1) (low digits padded with zeros):", [b for b in seen if not seen[b][2]])
