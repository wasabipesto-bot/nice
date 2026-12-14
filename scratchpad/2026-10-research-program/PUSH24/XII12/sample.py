"""XII-12 kill-test samples (deterministic, fixed before any run).
kill_mid.txt : 330 primes M in [370,000, 5,000,000]: 110 log-spaced + 220 uniform (seed 1214).
kill_big.txt : primes near 1e8 and near 6.6e8-7e8 (first primes >= fixed anchors, plus the liaison's small-root primes).
val_small.txt: lines "b x" for every class digit of 40 primes M in [50, 20,000] (validation of ends.c against bridge.c)."""
import math, random, sys
def isprime(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0: return n == p
    d, s = n - 1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else: return False
    return True
def nextprime(n):
    n = max(n, 5)
    while not isprime(n): n += 1
    return n
rnd = random.Random(1214)
mid = set()
for i in range(110):
    mid.add(nextprime(int(10 ** (math.log10(370_000) + (math.log10(5_000_000) - math.log10(370_000)) * i / 109))))
while len(mid) < 330:
    mid.add(nextprime(rnd.randrange(370_000, 5_000_000)))
mid = sorted(p for p in mid if p <= 5_000_000)
big = [nextprime(10 ** 8), nextprime(10 ** 8 + 10 ** 6), 100869311, 171879613,   # 100869311 (r=931), 171879613 (r=556)
       nextprime(655_000_000), nextprime(660_000_000), nextprime(690_000_000), nextprime(699_000_000)]
small = []
for i in range(40):
    M = nextprime(int(10 ** (math.log10(50) + (math.log10(20_000) - math.log10(50)) * i / 39)))
    if M not in small: small.append(M)
if __name__ == '__main__':
    open('kill_mid.txt', 'w').write('\n'.join(map(str, mid)) + '\n')
    open('kill_big.txt', 'w').write('\n'.join(map(str, big)) + '\n')
    lines = []
    for M in small:
        m = 3 * M; b = m + 1
        for xp in range(1, M):
            v = 3 * xp ** 3 % M
            if v in (1, M - 1): lines.append(f"{b} {3 * xp}")
    open('val_small.txt', 'w').write('\n'.join(lines) + '\n')
    print(len(mid), len(big), len(small), len(lines), mid[0], mid[-1], big)
