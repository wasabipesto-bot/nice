"""Sample lists for the cluster-run check (own code).  python3 -I families.py OUTDIR"""
import sys, os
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
LO, HI = 1_000_000, 16_000_000
ok = lambda b: LO < b <= HI and b % 5 != 1
out = sys.argv[1]
power = {}
for e in range(20, 24): power['2^%d' % e] = 2**e + 1
for e in range(1, 16): power['3^%d' % e] = 3**e + 1
for j in range(0, 14): power['4*3^%d' % j] = 4 * 3**j + 1
for i in range(0, 21): power['9*2^%d' % i] = 9 * 2**i + 1
for i in range(0, 23): power['3*2^%d' % i] = 3 * 2**i + 1
with open(os.path.join(out, 'power_members.txt'), 'w') as f:
    for k, b in power.items():
        st = 'in-run' if ok(b) else ('b=1 mod 5' if b % 5 == 1 and LO < b <= HI else ('<=1e6' if b <= LO else '>1.6e7'))
        f.write('%s %d %s\n' % (k, b, st))
