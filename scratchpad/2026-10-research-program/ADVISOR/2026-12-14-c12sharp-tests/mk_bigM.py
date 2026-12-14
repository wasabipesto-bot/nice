"""Primes in [1e8, 7e8] for the certificate: (i) 8 primes M = 2 mod 3 spread over the range; (ii) primes with a small
cube root of 3: M = |r^3 - 3| or |r^3 - 3|/k (k <= 30), r <= 2000, giving roots of size about M^(1/3)."""
import random
def isprime(n):
    if n < 2: return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n % p == 0: return n == p
    d, s = n - 1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2,3,5,7,11,13,17,19,23):
        x = pow(a, d, n)
        if x in (1, n-1): continue
        for _ in range(s-1):
            x = x*x % n
            if x == n-1: break
        else: return False
    return True
rnd = random.Random(14)
out = []
while len(out) < 8:
    M = rnd.randrange(10**8, 7*10**8)
    if M % 3 == 2 and isprime(M):
        out.append((M, pow(3, (2*M-1)//3, M)))
small = []
for r in range(400, 2000):
    for sgn in (1, -1):
        N0 = r**3 - 3 if sgn == 1 else r**3 + 3     # M | r^3 - 3 (sgn 1) or M | (-r)^3 - 3
        for k in range(1, 31):
            if N0 % k: continue
            M = N0 // k
            if 10**8 <= M <= 7*10**8 and isprime(M):
                rr = (sgn * r) % M
                assert pow(rr, 3, M) == 3
                small.append((M, rr))
small = sorted(set(small))
step = max(1, len(small) // 12)
out += small[::step][:12]
for M, r in out: print(M, r)
