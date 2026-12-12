# TH: where does the sufficient condition (R) for "every w >= b" hold?
# (R1) 4e6 * D1^2 * (2 + 0.44 ln b) <= b,  (R2) 4 W1 <= b, at A = 1, kappa0 = 1, a' = 0, lam_b = 1 (b = 2^n)
import math
EXP = {  # (a,e,c,f) per stage, d=2,3,4
 'S1': {2:(6,2,16,6),3:(31,10,74,26),4:(129,42,403,134)},
 'S2': {2:(3,2,13,4),3:(25,10,39,14),4:(117,42,141,50)},
 'S3': {2:(3,2,13,4),3:(25,10,39,14),4:(117,42,141,50)}}
def params(stage,e,f,k,n,ap=0,k0=1,A=1,lam=1.0):
    L=n; k2=(k+1)//L+1
    m = ap+k0+2*A+3+k2 if stage!='S3' else 2*(ap+k0+2*A+2*k2+7)
    K1=e*k*m+ap+1; K2=f*k*m+k0+1
    Y=(k-1)*m+ap+k0+2*A+4 if stage!='S3' else 2*(k-1)*m+ap+k0+2*A+4
    D=math.ceil(lam*K1)+2*K1+K2+A+Y+2
    W=2*D+17*(K1+2)*Y*(L+1)
    return D,W
def g(stage,a,e,c,f): return 2*e+f if stage!='S3' else e+f
def hK(k,gg,n):  # (ln b + 4)^(k g) <= b^(k-1)
    x=n*math.log(2); return k*gg*math.log(x+4) <= (k-1)*x
def sep(stage,a,c,n):
    return (2*a+c+4 <= n) if stage!='S3' else (math.log2(5)+2*a+c+4 <= n)
for st in ['S1','S2','S3']:
  for d in [2,3,4]:
    a,e,c,f=EXP[st][d]; gg=g(st,a,e,c,f)
    for k in [2,3,4,8,16]:
      nK=next(n for n in range(2,100000) if hK(k,gg,n) and sep(st,a,c,n))
      nR=None
      for n in range(nK,nK+400):
        D,W=params(st,e,f,k,n)
        if 4e6*D*D*(2+0.44*n*math.log(2))<=(2.0**n if n<1000 else 1e300) and 4*W<=2**n: nR=n;break
      D,W=params(st,e,f,k,nR)
      print(st,'d=%d k=%2d g=%3d  least 2^n with hK: n=%d   least n with (R) too: n=%d (D1=%d, W1=%d)'%(d,k,gg,nK,nR,D,W))
