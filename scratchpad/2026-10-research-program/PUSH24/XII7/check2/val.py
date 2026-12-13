"""(1) closed-form digits of myprobe vs definitional digits; (2) probe soundness vs brute J, K; small primes, all x."""
import sys, os
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from myprobe import brute_low, brute_high, J_brute, K_brute, probe

def isprime(n):
    if n < 2: return False
    i = 2
    while i * i <= n:
        if n % i == 0: return False
        i += 1
    return True

nd = nbad = 0
for m in [p for p in range(11, 260) if isprime(p)]:
    b = m + 1; m3 = m ** 3; n = 2 * m + 5
    for x in range(1, m):
        q, s = divmod(x * x, m); X = x ** 3
        S, C = brute_low(b, x, n)
        a0 = (-q - 1) % m
        for k in range(2, n):
            A = (a0 + (k + 1) * s) % m; y = A + (A >= s)
            nd += 1; nbad += (y != S[k])
        binv = pow(b, -1, m3); R = X * binv % m3
        for k in range(n):
            nd += 1; nbad += (b * R // m3 != C[k]); R = R * binv % m3
        S, C = brute_high(b, x, n)
        R = X % m3
        for j in range(1, n):
            A = (q + (j - 1) * s) % m; y = A + (A + s >= m)
            nd += 1; nbad += (y != S[j - 1])
            nd += 1; nbad += (b * R // m3 != C[j - 1]); R = R * b % m3
print('digit formulas: %d values, %d mismatches' % (nd, nbad))

# soundness: every prime 11..1500, every x, cuts m/10 and m/4 (window capped at L-1)
nfalse = ndec = ntot = 0
for m in [p for p in range(41, 1500) if isprime(p)]:
    b = m + 1; L = -(-b // 5)
    for E0 in sorted({-(-m // 10), max(9, m // 4)}):
        if E0 > L - 1: continue
        for x in range(1, m):
            lo, hi, st, w = probe(b, x, E0)
            ntot += 1
            if not lo:
                ndec += 1
                if J_brute(b, x, L) >= E0: nfalse += 1; print('FALSE low', b, x, E0)
            if not hi:
                ndec += 1
                if K_brute(b, x, L) >= E0: nfalse += 1; print('FALSE high', b, x, E0)
print('soundness: %d (digit,cut) cases, %d end-decisions, %d false' % (ntot, ndec, nfalse))
