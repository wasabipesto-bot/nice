from fractions import Fraction as Fr
import math
def table(n):
    T = 2*(n+1); N = T-1
    e = 4*(Fr(3,2)**T - 1)*T
    d = 4 + 6*n*n + 2*n + 1
    K = (2*e + d)*Fr(4,3)**N          # 8((3/2)^T-1)T = 2e
    def least(f):
        a = 0
        while not f(Fr(1,10**a)) < Fr(1,10): a += 1
        return a
    au = least(lambda x: K*x)
    ap = least(lambda x: e*x + (1+e*x)*Fr(4,3)**N*d*x)
    lg = lambda q: math.log10(q.numerator) - math.log10(q.denominator)
    print(n, 'T',T,'N',N,'uniform a',au,'precise a',ap,'log10 K',round(lg(K),3),'log10 C4.54 coeff 4((3/2)^T-1)',round(lg(4*(Fr(3,2)**T-1)),3),
          'log10 (4/3)^N',round(lg(Fr(4,3)**N),3), 'log10 e', round(lg(e),3))
for n in (1,3,800,1129): table(n)
