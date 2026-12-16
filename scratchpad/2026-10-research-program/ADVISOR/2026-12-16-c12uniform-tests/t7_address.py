"""t7: turn-2 Lemma 2 (square-address): if floor(z'+t)=0 then the cube digit D(k) equals the square digit at
address i = R*j mod M (M = m/g).  Exact rationals.  Square digits from the closed forms of the question:
high (eps=+1): position p>=1, N=[B+(p-1)s]_m, y=N+[N+s>=m]   -> address i=p-1
low  (eps=-1): position p>=2, N=[(p+1)s-B-1]_m, y=N+[N>=s]   -> address i=p+1  (y = (p+1)s - B mod m up to wrap)"""
import random
from fractions import Fraction as Fr
from math import gcd, floor
random.seed(11)
stat={'tested':0,'match':0,'mismatch':0,'w':{}}
mis=[]
def cube_digit(X,m,k):
    b=m+1; F=X*(k*(k-1)//2)+Fr(X*k,m)+Fr(X,m*m); z=F/m-floor(F/m); return floor(b*z),F,z
for _ in range(3000):
    m=random.choice([random.randint(10**3,10**5)*4, random.randint(10**3,10**5)*2+1])
    x=random.randint(1,m-1); g=gcd(x*x,m)
    if g>9: continue
    s=(x*x)%m; B=(x*x)//m; M=m//g
    if M==1: continue
    R=pow(s//g,-1,M) if M>1 else 0
    X=x**3
    for eps in (1,-1):
        for _r in range(5):
            k=random.randint(1,M) if eps==1 else -random.randint(1,M)
            D,F,z=cube_digit(X,m,k)
            G=F-eps*Fr(x*x,m)            # = t + g j
            j=round(G/g); t=G-g*j          # |t|<=g/2
            zp=(z+eps*Fr(s,m)); w=floor(zp); zp-=w
            if floor(zp+t)!=0: continue
            i=(R*j)%M
            if eps==1:
                p=i+1
                N=(B+(p-1)*s)%m; y=N+(1 if N+s>=m else 0)
            else:
                p=i-1
                while p<2: p+=M
                N=((p+1)*s-B-1)%m; y=N+(1 if N>=s else 0)
            stat['tested']+=1; stat['w'][w]=stat['w'].get(w,0)+1
            if y==D: stat['match']+=1
            else:
                stat['mismatch']+=1
                if len(mis)<10: mis.append((m,x,eps,k,D,y,float(zp),float(t),w))
print(stat); print(mis)
