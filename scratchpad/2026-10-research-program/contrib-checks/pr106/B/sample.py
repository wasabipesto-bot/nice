# Choose sample primes P per family G: the smallest and largest P with 16e6 < G*P < 1e9,
# and for each of N log-spaced targets the next prime = 1 (mod 3) and the next prime = 2 (mod 3).
import sys, math
def isprime(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0: return n == p
    d, s = n - 1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17):
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else: return False
    return True
N = int(sys.argv[1])
for G in (3, 4, 8, 9):
    lo = 16_000_000 // G + 1
    while not (G * lo > 16_000_000 and isprime(lo)): lo += 1
    hi = (10**9 - 1) // G
    while not (G * hi < 10**9 and isprime(hi)): hi -= 1
    ps = {lo, hi}
    # extremes of both residues
    for r in (1, 2):
        p = lo
        while not (isprime(p) and p % 3 == r): p += 1
        ps.add(p)
        p = hi
        while not (isprime(p) and p % 3 == r): p -= 1
        ps.add(p)
    for i in range(N):
        t = int(lo * (hi / lo) ** ((i + 0.5) / N))
        for r in (1, 2):
            p = t
            while not (isprime(p) and p % 3 == r and G * p < 10**9): p += 1
            ps.add(p)
    print(G, *sorted(ps))
