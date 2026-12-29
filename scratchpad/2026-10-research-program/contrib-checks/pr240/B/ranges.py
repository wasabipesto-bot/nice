# exact/rigorous range arithmetic for point (e); runs in well under a second
from math import log10
def least_p(h):
    ok=[p for p in range(3, 20*h+100) if 3*(p//2+2*h) <= 2*p]
    # smallest p from which every larger p works
    allfrom = next(p for p in range(3, 20*h+100) if all(3*(q//2+2*h) <= 2*q for q in range(p, p+4)))
    return ok[0], allfrom
for n in (0, 1, 800, 1129):
    print('n', n, 'h', n+1, 'least p, all p from', least_p(n+1),
          'log10(2*9^h)', round(log10(2)+(n+1)*log10(9), 3), 'log10(2*3^h) (joint<1)', round(log10(2)+(n+1)*log10(3), 3))
# C4.49 explicit size condition 100^(2000N) <= p^3, N = A+1; C4.44/C4.50 growing block length
for A in range(1, 60):
    k=A+1; t=(A+1)*k+A+2; n=(A+1)*t+A+10; h=n+1
    lhs = log10(2)+h*log10(9); rhs = 4000*(A+1)/3
    if A in (7,8,9,10,20,30) or lhs >= rhs:
        print('A', A, 'n', n, 'log10(2*9^h)', round(lhs,1), 'log10 p_min (C4.49 size cond.)', round(rhs,1), 'single bound<1 guaranteed' if lhs < rhs else 'NOT guaranteed by size cond.')
        if lhs >= rhs: break
