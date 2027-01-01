"""pr330 referee A: which (polynomial, n) leave the x=1-window mutant equal to 4*int f (exact)."""
from fractions import Fraction as Q
exec(compile(open('exact_checks.py').read().split('# ---------------------------------------------------------------- 1. window')[0], 'h', 'exec'))
def peval(p, t): return sum(c * t**k for k, c in enumerate(p))
def integral(p, a, b):
    P = [Q(0)] + [c / (k + 1) for k, c in enumerate(p)]
    return peval(P, b) - peval(P, a)
polys = [[Q(1)], [Q(0), Q(1)], [Q(3, 7), Q(-2), Q(5, 3)], [Q(1), Q(-11, 2), Q(0), Q(9, 4), Q(-1, 5)],
         [Q(k * k - 7, k + 2) for k in range(9)]]
for pi_, p in enumerate(polys):
    rhs = 4 * integral(p, Q(1, 2), Q(3, 4))
    for n in range(1, 13):
        c = Q(4 * n)
        s1 = sum(c * integral(p, Q(2*n-1+j)/c, Q(2*n+j)/c) for j in range(n)) / n
        s2 = sum(c * integral(p, Q(2*n+j)/c, Q(2*n+j+1)/c) for j in range(n+1)) / (n+1)
        if s1 == rhs: print("x=1-window equal: poly", pi_, "n", n)
        if s2 == rhs: print("n+1-points equal: poly", pi_, "n", n)
