"""PR 196, referee A: number of v mod m with v^2 = 1 (mod m), for every m | b^k <= 2*10^5, b = 2..60:
claim <= 2 * 2^omega(m) <= 2 * 2^omega(b) <= 2b.  Also sigma(T)/T <= prod_{p|b} p/(p-1) <= 2^omega(b) for T | b^k."""
from fractions import Fraction
def fac(n):
    f, p = {}, 2
    while p * p <= n:
        while n % p == 0:
            f[p] = f.get(p, 0) + 1; n //= p
        p += 1
    if n > 1: f[n] = f.get(n, 0) + 1
    return f
bad = cnt = 0; worst = 0
for b in range(2, 61):
    fb = fac(b); om = len(fb)
    ms = {1}
    while True:
        new = {m * p for m in ms for p in fb if m * p <= 200000} - ms
        if not new: break
        ms |= new
    for m in ms:
        r = sum(1 for v in range(m) if (v * v - 1) % m == 0)
        cnt += 1
        if r > 2 * 2 ** len(fac(m)) or r > 2 * 2 ** om or 2 * 2 ** om > 2 * b: bad += 1
        sig = sum(Fraction(1, a) for a in range(1, m + 1) if m % a == 0)
        prod = 1
        for p in fb: prod *= Fraction(p, p - 1)
        if sig > prod or prod > 2 ** om: bad += 1
print(f"moduli tested: {cnt}; violations: {bad}")
