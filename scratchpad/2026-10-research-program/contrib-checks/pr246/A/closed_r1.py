# R = 1 closed form (my derivation): the continued draw is uniform sampling without replacement from S.
from fractions import Fraction as Fr
def ff(a, k):
    out = 1
    for i in range(k): out *= (a - i)
    return out
def case(p, n, h, f):
    s = p - 1 - h                        # unused nonzero letters
    u = 1 - Fr(h, p)                     # lambda at the start (h = 2(r+k) letters used)
    T = 2*(n+1); N = T - 1
    P = Fr(ff(s - f, 2*n), ff(s, 2*n)) / (s - 2*n)
    D = max(abs(Fr(s, p) - u), abs(Fr(ff(s, n), p**n) - u**n))
    E = 4*(Fr(3,2)**T - 1)*(D + Fr(T, p)); c = n*n + 5*n*f + 2*n + 1
    delta = Fr(1, p**n) + 3*D + Fr(c, p)
    K = (8*(Fr(3,2)**T - 1)*T + 4 + 6*n*n + 2*n + 1)*Fr(4,3)**N
    lhs = abs(p*u*P - 1)
    hyp = (Fr(3,4) <= u <= 1) and D <= Fr(1,10) and 20*T <= 3*p and f <= n
    print('p=%d n=%d h=%d f=%d hyp=%s D*p=%.4g lhs=%.4g with_rounding=%.4g precise=%.4g five=%.4g room=%.4g double=%.4g drop=1 b_not_bu=%.4g'
          % (p, n, h, f, hyp, float(D*p), float(lhs), float((2*E+delta)/u**N), float(E+(1+E)*delta/u**N),
             float(K*(D+Fr(1,p))), float(K*(D+Fr(1,p))/lhs), float(abs(2*p*u*P-1)), float(abs(p*P-1))))
for p in (27, 31): case(p, 1, 4 if p == 27 else 0, 1)
case(27, 1, 4, 2)
for p in (10**4+1, 10**6+3, 10**8+7): case(p, 1, 4, 1)
for p in (10**6+3, 10**8+7): case(p, 3, 4, 3)
print('u near 3/4:')
case(10001, 1, 2500, 1)
case(10**6+3, 1, 250000, 1)
case(10**6+3, 3, 250000, 3)
