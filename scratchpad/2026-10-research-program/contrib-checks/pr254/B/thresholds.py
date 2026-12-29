# Referee B, PR 254: (i) from which p on is 2Q (199/200)^floor(p/1000) < 1 (and < 1/2) at Q = p^6, p^23
# (Q read as the real size p^t; p | Q is excluded in the setting, so this is the size question only);
# (ii) the changed grid threshold N = B/((b-1) p^(2s) Q^(2 delta)) >= b^(0.7606 s), delta least with
# Q^delta p^(3 delta) >= b p^(2s), in exact integers where feasible and by 80-digit logarithms otherwise.
import sys
from fractions import Fraction
from decimal import Decimal, getcontext
getcontext().prec = 80

def holds_union(p, t, target=Fraction(1), r=Fraction(199, 200), J=1000, two=2):
    n = p // J
    # two * p^t * r^n < target  <=>  two * p^t * num^n < target * den^n
    return two * p ** t * r.numerator ** n * target.denominator < target.numerator * r.denominator ** n

def least_p_from(t, target=Fraction(1), r=Fraction(199, 200), J=1000, two=2, start=1000):
    # least p such that the bound holds for EVERY integer p' >= p. Inside block n (floor(p/J) = n) the
    # quantity grows with p, so the block holds entirely iff its last element J n + J - 1 does; beyond the
    # peak of p^t r^n the block ends hold monotonically. Answer = J * n0, n0 the first block whose end holds
    # (the end of block n0 - 1 fails). Binary search on n in the monotone region, exact integers.
    import math
    lo = start // J
    hi = max(lo + 1, 1)
    while not holds_union(J * hi + J - 1, t, target, r, J, two):
        hi *= 2
    # ensure lo fails (else answer is the start)
    if holds_union(J * lo + J - 1, t, target, r, J, two):
        return J * lo
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if holds_union(J * mid + J - 1, t, target, r, J, two):
            hi = mid
        else:
            lo = mid
    return J * hi

def least_delta(p, Q, s):
    b = p * Q
    lhs_target = b * p ** (2 * s)
    # exact integer search (numbers of size ~ 2 s log p bits)
    import math
    d = max(0, int((2 * s * math.log(p) + math.log(b)) / (math.log(Q) + 3 * math.log(p))) - 2)
    while Q ** d * p ** (3 * d) < lhs_target:
        d += 1
    while d > 0 and Q ** (d - 1) * p ** (3 * (d - 1)) >= lhs_target:
        d -= 1
    return d

def grid_margin(p, Q, s, num=7606, den=10000, delta=None):
    # log of  b^((den-num) s) / ((b-1) p^(2s) Q^(2 delta))^den ; >= 0 iff N >= b^(num/den s)
    b = p * Q
    if delta is None:
        delta = least_delta(p, Q, s)
    L = lambda x: Decimal(x).ln()
    return (den - num) * s * L(b) - den * (L(b - 1) + 2 * s * L(p) + 2 * delta * L(Q)), delta

def least_Q_coprime(p, t):
    Q = p ** t
    Q += (-Q) % 10
    while Q % p == 0:
        Q += 10
    return Q

if __name__ == '__main__':
    print("== union bound 2Q r^floor(p/1000) with Q = p^t ==")
    for t in (6, 23):
        for target in (Fraction(1), Fraction(1, 2)):
            print(f"t={t} target<{target}: least p from which it always holds = {least_p_from(t, target)}")
        # mutants
        print(f"  t={t} mutant floor(p/100):  {least_p_from(t, J=100, start=100)}")
        print(f"  t={t} mutant 99/100:        {least_p_from(t, r=Fraction(99, 100))}")
        print(f"  t={t} mutant without 2:     {least_p_from(t, two=1)}")
    sys.stdout.flush()
    print("== grid: N >= b^(0.7606 s), s free ==")
    for p in (7, 11, 13):
        for t in (22, 23, 24):
            Q = least_Q_coprime(p, t)
            for s in (699, 700, 5000):
                mg, dl = grid_margin(p, Q, s)
                mg77, _ = grid_margin(p, Q, s, num=7700, delta=dl)
                mgL, _ = grid_margin(p, Q, s, delta=dl + 1)
                print(f"p={p} Q~p^{t} s={s} delta={dl} margin={float(mg):.6g} holds={mg >= 0} "
                      f"| 0.77: {mg77 >= 0} | delta+1: {mgL >= 0}")
            sys.stdout.flush()
