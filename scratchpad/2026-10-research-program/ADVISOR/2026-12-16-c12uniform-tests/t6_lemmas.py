"""t6: (i) resultant identity (5): m | r(lX+ngx) and qX=tau (mod m) => m | r((l tau)^3 + n^3 q^2 g^3 tau), random exact;
(ii) bound (9): |Fejer-avg e(a C(k,2)/r + beta k)| <= 1/sqrt r + 4 sqrt r / T, random a, r, beta, T."""
import random, cmath, math
from math import gcd
random.seed(7); bad=0; n_ok=0
for _ in range(20000):
    m=random.randint(10**3,10**6); x=random.randint(1,m-1); X=x**3
    g=gcd(x*x,m); q=random.randint(1,50); tau=(q*X)%m
    if tau==0: continue
    l=random.randint(-50,50); n=random.randint(-50,50)
    r=m//gcd(m,(l*X+n*g*x))   # smallest r with m | r(lX+ngx)
    lhs=r*((l*tau)**3+n**3*q*q*g**3*tau)
    n_ok+=1
    if lhs%m: bad+=1
print('(5): cases',n_ok,'failures',bad)
worst=0
for _ in range(400):
    r=random.randint(1,200); a=random.randint(1,r)
    while gcd(a,r)!=1: a=random.randint(1,r)
    T=random.randint(max(2,r),3000); beta=random.random()
    # Fejer weights w(k) = (T-|k|)/T^2, |k|<T
    s=0
    for k in range(-T+1,T):
        ph=a*(k*(k-1)//2)/r+beta*k
        s+=(T-abs(k))/T**2*cmath.exp(2j*math.pi*ph)
    ratio=abs(s)/(1/math.sqrt(r)+4*math.sqrt(r)/T); worst=max(worst,ratio)
print('(9): max |avg| / bound over 400 cases = %.4f'%worst)
