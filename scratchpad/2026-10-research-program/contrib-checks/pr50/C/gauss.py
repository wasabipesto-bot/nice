# Referee C: Lemma 7 of XII5 for r = 2, 4 and r = 4*3^e (|c_t| = r^{-1/2} for every t, with the half shift)
import cmath
def e(x): return cmath.exp(2j*cmath.pi*x)
worst = 0
for r in (2, 4, 8, 12, 36, 108, 324):
    eta = 0.5 if r % 2 == 0 else 0
    for a in range(1, r):
        from math import gcd
        if gcd(a, r) != 1: continue
        for t in range(r):
            c = sum(e(a*k*(k-1)/2/r - (t+eta)*k/r) for k in range(r))/r
            worst = max(worst, abs(abs(c) - r**-0.5))
print('max | |c_t| - r^-1/2 | over r in {2,4,8,12,36,108,324}:', worst)
