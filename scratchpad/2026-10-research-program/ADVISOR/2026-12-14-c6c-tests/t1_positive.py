# Test of the advisor's turn-1 positive claim: placement (8),(12)-(14),(18); predicted limits
# D/b 0.752889, square 0.4, cube 0.574875, |S&C|/b 0.221986, cov(S,C) -0.007964.
# Formulas copied from the answer; scoring by exact big integers (c6lib).
import sys, time, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from c6lib import digits, nlen
def iroot5(x):
    lo,hi=0,1
    while hi**5<=x: hi*=2
    while hi-lo>1:
        m=(lo+hi)//2
        if m**5<=x: lo=m
        else: hi=m
    return lo
def make_root(k,dh=4,dd=4,Uchoice=None):
    b=1<<k; p=b-1; L=(b+3)//5; E=L-3
    h=(7*p+29)//30+dh; d=p//10-dd
    i2,i3,i4,i8,i9=(pow(x,-1,p) for x in (2,3,4,8,9))
    A=(-3*h*h*i2+3*h*i2-i8)%p
    B=(-3*d*d*i2-3*d*i2-i8)%p
    C=(6*h*d+3*h*E+E*(E-1)//2+(E-3*h+3*d+1)**2*i4)%p
    J=((C+B-2*A-2)*i9)%p
    T=((B-A-1)*i3-J)%p
    if Uchoice is None:
        U=iroot5(b) if k%4==1 else iroot5(b*b)
    else: U=Uchoice
    H=h+p*J+p*p*U; t=d+p*T
    bE=1<<(k*E); n=H*bE+(bE-1)//p+t
    return n
def score(k,dh,dd):
    b=1<<k; n=make_root(k,dh,dd)
    sq=n*n; cu=sq*n
    ds=digits(sq,k); dc=digits(cu,k)
    ok=len(ds)+len(dc)==b
    S=set(ds); C=set(dc)
    return ok,len(S|C)/b,len(S)/b,len(C)/b,len(S&C)/b,len(ds),len(dc)
k=int(sys.argv[1]); R=int(sys.argv[2]) if len(sys.argv)>2 else 8
t0=time.time(); rows=[]
for dh in range(2,2+R):
    for dd in range(2,2+R):
        rows.append(score(k,dh,dd))
okrows=[r for r in rows if r[0]]
print("k",k,"members",len(rows),"in I_b",len(okrows),"lens",sorted(set((r[5],r[6]) for r in rows)))
if okrows:
    for i,name in enumerate(("D/b","square/b","cube/b","SnC/b"),1):
        v=[r[i] for r in okrows]; print(name,"mean %.5f min %.5f max %.5f"%(sum(v)/len(v),min(v),max(v)))
    cov=[r[4]-r[2]*r[3] for r in okrows]; print("cov mean %.5f"%(sum(cov)/len(cov)))
    # cube positions = len(dc); internal loss fraction
    loss=[1-r[3]*(1<<k)/r[6] for r in okrows]; print("cube loss frac mean %.5f"%(sum(loss)/len(loss)))
    print("count >=0.75:",sum(r[1]>=0.75 for r in okrows))
print("secs %.1f"%(time.time()-t0))
