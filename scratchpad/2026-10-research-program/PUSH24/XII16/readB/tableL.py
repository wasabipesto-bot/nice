# Theorem L's table (my own reading) against the long ends of elines (5 not | m, b <= 1e6)
import sys, collections; sys.path.insert(0,'.')
from bprime import classes_of
from rbz import is_prime
from math import gcd
def v(p,n):
    k=0
    while n%p==0: n//=p; k+=1
    return k,n
def inP(m,G): return m%G==0 and is_prime(m//G)
def in_table(m,cls,A):
    g,Q,t=cls; e,r=v(2,m); f,H=v(3,r)
    if cls==(3,1,9): return inP(m,3) or m==3*2**e
    if cls==(4,1,8): return inP(m,4) or inP(m,8) or (m==2**e and A%2==0)
    if cls==(4,1,16): return inP(m,4)
    if cls==(4,2,16): return inP(m,4) or inP(m,8) or (e>=4 and (m>>e)<=21510)
    if cls==(7,1,49): return m==7*2**e
    if cls==(8,1,64): return False
    W=m//3**f
    if cls in ((9,1,27),(9,3,27)): return m==9*2**e or (f>=3 and W<=2688)
    if cls==(9,1,54): return (W%4==0 and W<=10560) or (W%2==1 and f>=3 and W<=15973)
    if cls==(9,2,27): return inP(m,9) or (f>=2 and (e,f)!=(0,2) and H<=16046)
    if cls==(9,2,54): return inP(m,9) or (W%4==0 and W<=10560) or (W%2==1 and f>=3 and W<=31886)
    return None
out=collections.Counter(); outm=[]; n=0; bad_cong=0
for l in open(sys.argv[1]):
    p=l.split(); b=int(p[1]); x=int(p[2]); m=b-1
    if m%4==2: bad_cong+=1; continue
    for (g,Q,t,A) in classes_of(m,x):
        n+=1
        it=in_table(m,(g,Q,abs(t)),A)
        if not it:
            out[(g,Q,abs(t))]+=1; outm.append((m,(g,Q,abs(t)),p[3],int(p[4])))
print('records(class-relations)',n,'skipped m=2mod4',bad_cong,'outside table',len(outm))
print(out)
print('largest m outside:',sorted(outm)[-10:])
