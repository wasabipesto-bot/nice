# Accounting check for conjecture 4 (half/half split + s cube digits at position L) against a deep overlap join.
from math import lgamma, log, log10, floor, exp
def lfall(b, m):  # log10 P(m uniform digits of base b are distinct)
    return (lgamma(b+1) - lgamma(b-m+1) - m*log(b)) / log(10)
def Rb(b):
    t = (b*(b-1)//2) % (b-1)
    return sum(1 for n in range(b-1) if (n*n*(n+1)) % (b-1) == t)
for b in (64, 80, 100, 120):
    L = (b+3)//5
    s = L//2
    # size of I_b: n with len(n^2)+len(n^3)=b ; approximate by the exact real interval
    # n^2 has 2L or 2L-1 digits, n^3 3L-2..3L ; find k2+k3=b
    best = None
    for k2 in range(2*L-1, 2*L+1):
        k3 = b-k2
        lo = max((k2-1)/2, (k3-1)/3); hi = min(k2/2, k3/3)
        if hi > lo:
            best = (lo, hi, k2, k3)
    lo, hi, k2, k3 = best
    logI = hi*log10(b) + log10(1 - b**(lo-hi))
    R = Rb(b)
    logA = logI + log10(R/(b-1))
    lam = logA + log10(b-1) + lfall(b, b)   # crude expected count (no edge factors)
    M = (L/2)*log10(b)
    Z4 = logA + lfall(b, 5*s)               # pairs passing conjecture 4's test (at most 5s forced digits)
    print(f"b={b} L={L} s={s} R={R} log10|A|={logA:.1f} log10 M={M:.1f} log10 lambda={lam:.2f} "
          f"log10 Z(conj4)={Z4:.1f}  per expected solution={Z4-lam:.1f}  80% ceiling per solution={lfall(b,4*L)-log10(b-1)-lfall(b,b):.1f}")
    # ideal deep overlap join: lists of (L-t)-digit ends built by pruned tree, survivors certified on 4(L-t) digits
    for t in range(1, L//2+1):
        k = L-t
        lists = k*log10(b) + lfall(b, 2*k) + log10(2)
        surv = logA + lfall(b, 4*k)
        print(f"    t={t}: lists={lists:.1f} survivors={surv:.1f}  max={max(lists,surv):.1f}")
