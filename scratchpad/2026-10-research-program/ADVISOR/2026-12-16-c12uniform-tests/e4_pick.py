"""e4_pick: choose bases b=m+1, m in [lo,hi], 5 not | m, m not = 2 mod 4, with largest prime factor < m^(1/2) (smooth) ; seed fixed."""
import random,sys
lo,hi,n,seed=map(int,sys.argv[1:5])
def lpf(n):
    p=2;L=1
    while p*p<=n:
        while n%p==0: L=p;n//=p
        p+=1
    return max(L,n) if n>1 else L
random.seed(seed); out=[]
while len(out)<n:
    m=random.randint(lo,hi)
    if m%5==0 or m%4==2: continue
    if lpf(m)**2<m: out.append(m+1)
print(' '.join(map(str,sorted(out))))
