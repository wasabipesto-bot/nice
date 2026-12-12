# H1: least 2^n for stage 3 (g'' = 6, 24, 92) over k. Floats locate (n, least k); the Lean route is then
# checked in exact integers: ln(2^n)+4 <= q (q = ceil((n*0.6931471808+4)*10^j)/10^j, Real.log_two_lt_d9),
# q^(k g) <= 2^(n (k-1)), and monotonicity k g <= (k-1)(n*0.6931471803+4) (Real.log_two_gt_d9).
from fractions import Fraction as F
import math
L2U=F(6931471808,10**10); L2L=F(6931471803,10**10)
G={2:6,3:24,4:92}; SEP={2:26,3:96,4:382}
def exact(n,k,g):
    for j in range(0,6):
        q=F(math.ceil((n*L2U+4)*10**j),10**j)
        if q.numerator**(k*g) <= 2**(n*(k-1))*q.denominator**(k*g) and k*g <= (k-1)*(n*L2L+4):
            return q
    return None
for d,g in G.items():
    x=50.0
    for _ in range(500): x=g*math.log(x+4)
    ninf=x/math.log(2)
    print('d=%d g=%d: k->inf infimum ln b = %.4f = 2^%.4f; separate condition from 2^%d'%(d,g,x,ninf,SEP[d]))
    def nk(k):  # least n (float test) for this k
        n=SEP[d]
        while k*g*math.log(n*math.log(2)+4) > (k-1)*n*math.log(2): n+=1
        return n
    nbest=math.ceil(ninf); nbest=max(nbest,SEP[d])
    # least k achieving nbest (float), then exact
    k=2
    while nk(k)>nbest: k+=1
    while exact(nbest,k,g) is None: k+=1
    q=exact(nbest,k,g)
    print('   least n = %d (= ceil of the infimum), least k = %d; q = %s; integer check %s^%d <= 2^%d * %s^%d: True'
          %(nbest,k,q,q.numerator,k*g,nbest*(k-1),q.denominator,k*g))
    print('   n-1 = %d impossible for every k (below the infimum %.4f): %s'%(nbest-1,ninf,nbest-1<ninf))
