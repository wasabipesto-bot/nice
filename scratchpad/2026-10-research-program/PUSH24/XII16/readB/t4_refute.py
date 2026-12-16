import sys; sys.path.insert(0,'.')
from rbz import Zfun, digits_frac, low_digits_neg
for (b,x,q,tau,D,c) in [(70,7,2,-4,1,3),(130,124,2,8,1,-18),(209,18,1,8,2,-3)]:
    m=b-1; X=x**3; assert (q*X-tau)%m==0; zeta=(q*X-tau)//m; N=m//D
    assert m%D==0 and (tau*(2*c-1)+2*zeta)%N==0, "not a wall"
    hi=digits_frac(X, m**3, b, 60); lo=low_digits_neg(X, m**3, b, 60)
    def lit(k): return hi[k] if k>=0 else lo[-k-1]   # literal digit = Z(k)
    Z=Zfun(m,x)
    assert all(lit(k)==Z(k) for k in range(-50,50))
    qD=q*D
    print(b,x,q,tau,D,c,"L=",-(-b//5),"6|t|qD^2<=m:",6*abs(tau)*q*D*D<=m,
      "pair c-+qD:",lit(c-qD),lit(c+qD),"pair c-+2qD:",lit(c-2*qD),lit(c+2*qD),
      "pair c-+3qD:",lit(c-3*qD),lit(c+3*qD))
