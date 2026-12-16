"""t3: advisor's family z=70n+25, P=(z^2+z+1)/7 prime, m=4P, a=2z, c=m-2. List bases (m <= limit) with checks."""
import sys
from math import gcd
def isprime(n):
    if n<2: return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n%p==0: return n==p
    d=n-1;s=0
    while d%2==0: d//=2;s+=1
    for a in (2,3,5,7,11,13,17,19,23,29,31,37):
        x=pow(a,d,n)
        if x in (1,n-1): continue
        for _ in range(s-1):
            x=x*x%n
            if x==n-1: break
        else: return False
    return True
lim=int(sys.argv[1])
for n in range(0,100000):
    z=70*n+25; P=700*n*n+510*n+93
    assert 7*P==z*z+z+1
    m=4*P
    if m>lim: break
    if not isprime(P): continue
    a=2*z; c=m-2
    ok=(a**3-8)%(4*m)==0 and (c**3+8)%(4*m)==0 and gcd(a*a,m)==4
    print(n, m+1, a, c, 14*(z-1), ok, 'b mod 5 =',(m+1)%5)
