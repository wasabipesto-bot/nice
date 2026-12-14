"""Sample primes M for the c12sharp measurements (deterministic). K3: m = 3M <= 1.6e7; E8: m = 8M <= 1.6e7."""
import math, random
def isprime(n):
    if n < 2: return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n % p == 0: return n == p
    d, s = n - 1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2,3,5,7,11,13,17):
        x = pow(a, d, n)
        if x in (1, n-1): continue
        for _ in range(s-1):
            x = x*x % n
            if x == n-1: break
        else: return False
    return True
def nextprime(n):
    while not isprime(n): n += 1
    return n
rnd = random.Random(1214)
def sample(lo_log, hi_log, mid, hi, n_log, n_uni):
    out = set()
    for i in range(n_log):
        out.add(nextprime(int(10 ** (lo_log + (math.log10(mid) - lo_log) * i / n_log))))
    for i in range(n_uni):
        out.add(nextprime(rnd.randrange(mid, hi)))
    return sorted(p for p in out if p <= hi)
k3 = sample(math.log10(3400), None, 333_334, 5_333_333, 100, 260)
e8 = sample(math.log10(1250), None, 125_000, 2_000_000, 100, 260)
open('M_K3.txt', 'w').write('\n'.join(map(str, k3)) + '\n')
open('M_E8.txt', 'w').write('\n'.join(map(str, e8)) + '\n')
print(len(k3), k3[0], k3[-1], len(e8), e8[0], e8[-1])
