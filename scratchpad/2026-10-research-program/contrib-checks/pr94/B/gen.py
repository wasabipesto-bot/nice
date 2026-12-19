# Referee B, PR 94: generate (m, x, tag) cases. Python stdlib only.
import random, sys
from math import gcd, isqrt
random.seed(9494)
def is_prime(n):
    if n<2: return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n%p==0: return n==p
    d=n-1; s=0
    while d%2==0: d//=2; s+=1
    for a in (2,3,5,7,11,13,17,19,23,29,31,37):
        x=pow(a,d,n)
        if x in (1,n-1): continue
        for _ in range(s-1):
            x=x*x%n
            if x==n-1: break
        else: return False
    return True
def nextprime(n):
    while not is_prime(n): n+=1
    return n
def factor(n):
    f={}; p=2
    while p*p<=n:
        while n%p==0: f[p]=f.get(p,0)+1; n//=p
        p+=1 if p==2 else 2
    if n>1: f[n]=f.get(n,0)+1
    return f
M=16_000_000
P1=nextprime(M); P2=nextprime(-(-M//4096)); P3=nextprime(-(-M//3)); P4=nextprime(-(-M//9)); P5=nextprime(-(-M//27))
mods = {
 'A_hc720720x23':720720*23, 'A_prime':P1, 'A_2^12P':4096*P2, 'A_sq4001':4001**2, 'A_3P':3*P3, 'A_9P':9*P4, 'A_27P':27*P5,
 'A_odd3to23':3*7*11*13*17*19*23, 'A_2^24':2**24, 'A_16e6':16_000_000, 'A_M+1':M+1,
 'B_hc720720x139':720720*139, 'B_prime':nextprime(123_456_789), 'B_3^17':3**17, 'B_primorial23':2*3*5*7*11*13*17*19*23,
 'B_2^20P':(2**20)*nextprime(100), 'B_5x7x11x13xP':5*7*11*13*nextprime(10**8//5005),
 'C_hc720720x1387':720720*1387, 'C_prime':999_999_937, 'C_7x2^27':7*2**27, 'C_9P':9*nextprime(111_111_000),
 'C_sq31607':31607**2, 'C_8x3to23':8*3*5*7*11*13*17*19*23, 'C_1e9-1':10**9-1, 'A_X9x7x13x19x31x37':9*7*13*19*31*37, 'B_X4x3x7x13x19x31x37':4*3*7*13*19*31*37, 'C_X9x7x13x19x31x37x43':9*7*13*19*31*37*43,
}
for k,m in mods.items(): assert M<=m<10**9, (k,m)
def caps(Z,h,Xcong):
    o = 100 if abs(Z)==1 else 64; r = 231 if abs(Z)==1 else 159
    if h<=o: return 'in'
    if h<=r and Xcong: return 'inX'
    if Xcong and h<=r+30: return 'beyondX'
    if not Xcong and h<=o+20: return 'beyond'
    return 'other'
def t0(m,x):
    X=pow(x,3,m); return min(X,m-X)
def sqrt_mod_pe(d,p,e):
    if p<=200000:
        S=[r for r in range(p) if (r*r-d)%p==0]
    else:
        dd=d%p
        if dd==0: return []
        if pow(dd,(p-1)//2,p)!=1: return []
        # Tonelli-Shanks
        q=p-1; s=0
        while q%2==0: q//=2; s+=1
        z=2
        while pow(z,(p-1)//2,p)!=p-1: z+=1
        mm=s; c=pow(z,q,p); t=pow(dd,q,p); r=pow(dd,(q+1)//2,p)
        while t!=1:
            i=0; tt=t
            while tt!=1: tt=tt*tt%p; i+=1
            bb=pow(c,1<<(mm-i-1),p); mm=i; c=bb*bb%p; t=t*c%p; r=r*bb%p
        S=[r,p-r]
    pk=p
    for k in range(1,e):
        S2=set()
        for r in S:
            for j in range(p):
                y=r+j*pk
                if (y*y-d)%(pk*p)==0: S2.add(y)
        S=sorted(S2); pk*=p
        if len(S)>4000: S=random.sample(S,4000)
    return S
def crt_roots(d,m,limit=400):
    roots=[(0,1)]
    for p,e in factor(m).items():
        pe=p**e; S=sqrt_mod_pe(d,p,e)
        if not S: return []
        new=[]
        for (r,mod) in roots:
            for s in S:
                # combine r mod 'mod' and s mod pe
                t=((s-r)*pow(mod,-1,pe))%pe
                new.append((r+mod*t, mod*pe))
        if len(new)>limit: new=random.sample(new,limit)
        roots=new
    return [r for r,_ in roots]
out=[]
for name,m in mods.items():
    divs=[h for h in range(1,261) if m%h==0]
    for Z in (1,-1,2,-2):
        for h in divs:
            N=m//h
            for a in range(0,h):
                if h>1 and (a==0 or gcd(a,h)!=1): continue
                x=(Z+a*N)%m
                if not (1<=x<m) or gcd(x,m)!=1: continue
                if m//gcd(m,(x-Z)%m)!=h: continue
                Xc = pow(x,3,m)==(Z**3)%m
                out.append((m,x,f"R,{name},{Z},{h},{a},{caps(Z,h,Xc)},{int(Xc)},{t0(m,x)}"))
    for d in (1,-1,2,-2,3,-3,4,-4,5,-5):
        for x in crt_roots(d,m):
            if 1<=x<m and gcd(x,m)==1:
                out.append((m,x,f"S,{name},{d},{t0(m,x)}"))
    cnt=0
    while cnt<300:
        x=random.randrange(1,m)
        if gcd(x,m)==1:
            out.append((m,x,f"U,{name},{t0(m,x)}")); cnt+=1
# constructed small squares, m=(x^2-d)/k, random k
cnt=0
while cnt<600:
    d=random.choice((1,-1,2,-2,3,-3,4,-4,5,-5))
    k=random.choice([1,2,3,5,7,10,24,97,1000,12345, random.randint(1,20000)])
    rs=[r for r in range(k) if (r*r-d)%k==0]
    if not rs: continue
    lo=isqrt(k*M)+1; hi=isqrt(k*(10**9-1))
    x=random.randrange(lo,hi); x=x-(x%k)+random.choice(rs)
    if (x*x-d)%k: continue
    m=(x*x-d)//k
    if not (M<=m<10**9) or not (1<=x<m) or gcd(x,m)!=1: continue
    out.append((m,x,f"S,k{k},{d},{t0(m,x)}")); cnt+=1
random.shuffle(out)
for i in range(2):
    with open(f"cases{i}.txt","w") as f:
        for (m,x,tag) in out[i::2]: f.write(f"{m} {x} {tag}\n")
print("cases",len(out))
from collections import Counter
print(Counter(t.split(',')[0]+('/'+t.split(',')[5] if t[0]=='R' else '') for _,_,t in out))
for k,m in mods.items(): print(k,m,factor(m))
