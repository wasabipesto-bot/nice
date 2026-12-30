"""Referee B, PR 286: at which R is K*rate below the trivial 12K^2 (best case w = 1/(24K), m = 6K)?
rate is decreasing in R and in w, H_m increasing in m, so m = 6K, w = 1/(24K) is the most favourable choice.
Bisection in Decimal at 40 digits on log R; pi to 40 digits; H_m exact as a Fraction."""
from decimal import Decimal as D, getcontext
from fractions import Fraction as F
getcontext().prec = 40
PI = D("3.141592653589793238462643383279502884197")
def rate(K, R):
    m = 6 * K; w = D(1) / (4 * m)
    H = sum(F(1, n) for n in range(1, m + 1)) if m <= 60000 else None
    Hd = D(H.numerator) / D(H.denominator) if H is not None else D(m).ln() + D("0.5772156649015328606065120900824024310422") + 1 / (2 * D(m))
    Dk = D(K) ** (D(1) / 3); Q = R ** (D(1) / 3)
    return (32448 + 194688 * Hd) / (w * w * R) + 6912 * Dk ** 5 / (w * R * R) + 61406100 * PI * PI / (w * Q * Q)
out = open("size.txt", "w")
for K in [1, 2, 8, 64, 1000, 10**5, 10**8]:
    lo, hi = D(1), D(10) ** 30
    for _ in range(200):
        mid = (lo * hi).sqrt()
        if K * rate(K, mid) < 12 * K * K: hi = mid
        else: lo = mid
    out.write(f"K={K}: K*rate < 12K^2 iff R > {hi:.6E} (w=1/(24K), m=6K); at R=1e6 ratio K*rate/12K^2 = {K*rate(K, D(10)**6)/(12*K*K):.4E}\n")
out.close()
