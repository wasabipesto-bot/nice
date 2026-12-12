"""T2 (advisor Lemma 1, eq. (14)): with triangular weights on k = k0 + i - j (0 <= i,j < T),
|E_k e(h z_k)| <= ceil(T/q) sqrt(q) / T, z_k = X C(k,2)/m + X k/m^2 + gamma, q = m / gcd(hX, m).
Exhaustive over h in 1..m-1 (and a few h up to 4m) for random (m, X, T, k0, gamma); prints the worst ratio."""
import math, cmath, random, sys
from math import gcd, comb
random.seed(int(sys.argv[1])); trials=int(sys.argv[2])
worst=(0,None)
for _ in range(trials):
    m=2*random.randint(5,200); X=random.choice([random.randint(1,m-1), (m-2)**3%m, random.randint(1,m-1)*gcd(m,8)%m or 1])
    T=random.randint(2,m); k0=random.randint(-3*m,3*m); gam=random.random()
    # triangular weights: weight of k0+d is (T-|d|)/T^2
    pts=[(k0+d,(T-abs(d))/T**2) for d in range(-(T-1),T)]
    for h in list(range(1,m))+[random.randint(m,4*m) for _ in range(5)]:
        s=sum(w*cmath.exp(2j*math.pi*h*(X*comb(k,2) if k>=0 else X*(k*(k-1)//2))/m)*cmath.exp(2j*math.pi*(h*X*k/m**2)) for k,w in pts)
        q=m//gcd(h*X,m)
        bound=math.ceil(T/q)*math.sqrt(q)/T
        r=abs(s)/bound
        if r>worst[0]: worst=(r,(m,X,T,k0,h,q,abs(s),bound))
print("worst |sum|/bound",worst)
