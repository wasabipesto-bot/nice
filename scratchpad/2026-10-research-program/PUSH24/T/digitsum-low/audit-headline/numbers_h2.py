"""Supplement: (a) stage 3 with k free: least 2^n for which SOME k >= 2 gives hK (+ separate condition),
exact check at the found k; (b) (R) at stage 3, k = 4 for b = 2*p (lambda_b = log2 b), worst case."""
from fractions import Fraction as F
import math
N = 260
lo = sum(F(1, j * 2**j) for j in range(1, N + 1)); hi = lo + F(1, (N + 1) * 2**N)
lo = F(math.floor(lo * 10**78), 10**78); hi = F(math.ceil(hi * 10**78), 10**78)
LOW = {2: (3, 2, 13, 4), 3: (25, 10, 39, 14), 4: (117, 42, 141, 50)}
def exact(n, k, g):
    up = n * hi + 4
    return up.numerator**(k*g) <= 2**(n*(k-1)) * up.denominator**(k*g)
def exact_fail(n, k, g):
    dn = n * lo + 4
    return dn.numerator**(k*g) > 2**(n*(k-1)) * dn.denominator**(k*g)
for d in (2, 3, 4):
    a, e, c, f = LOW[d]; g = e + f; sep = 5 * 2**(2*a + c + 4)
    # k -> infinity condition: g ln(x+4) < x
    n = 1
    while not (g * math.log(n*math.log(2) + 4) < n*math.log(2) and sep <= 2**n): n += 1
    x = n * math.log(2)
    kmin = math.ceil(x / (x - g*math.log(x+4)))  # (k-1)/k >= g ln(x+4)/x
    while not exact(n, kmin, g): kmin += 1
    # n-1 fails for every k: g ln(x+4) >= x at n-1 (limit condition), check exactly with lo bound
    xm = (n-1) * lo + 4  # need g*ln(xm) >= (n-1) ln2 ; check (xm)^g >= 2^(n-1) exactly
    fails_all = xm.numerator**g >= 2**(n-1) * xm.denominator**g
    print(f"S3 d={d} g={g}: least 2^n with some k: n={n} (k={kmin} exact True); at n-1 every k fails: {fails_all}")
# (b) lambda worst-case b = 2p
def params(e, f, k, L, lam, a1=0, kap=1, A=1):
    k2 = (k + 1) // L + 1
    m = 2*(a1+kap+2*A+2*k2+7)
    K1 = e*k*m + a1 + 1; K2 = f*k*m + kap + 1
    Y = 2*(k-1)*m + a1 + kap + 2*A + 4
    D = math.ceil(lam*K1) + 2*K1 + K2 + A + Y + 2
    return D, 2*D + 17*(K1+2)*Y*(L+1)
for d in (2, 3, 4):
    a, e, c, f = LOW[d]
    for n in range(20, 4000):
        lam = n  # lambda_{2p} = ln(2p)/ln 2 ~ n
        D1, W1 = params(e, f, 4, n, lam)
        if 4e6 * D1**2 * (2 + 0.44*n*math.log(2)) <= 2**n and 4*W1 <= 2**n:
            print(f"S3 d={d} k=4, b=2p (lambda ~ log2 b): (R) from about 2^{n} (D1={D1})"); break
