# Referee B, PR 100 item (4): at (g,d)=(4,8), Q odd, t=2Q: R = 1 mod 2^(a0-2), hence (1-R)/F even for F | m/8.
import sys, math
n=0; bad=0; seen=set()
for l in open(sys.argv[1]):
    f=l.split(); m=int(f[1])-1; x=int(f[2])
    if (m,x) in seen: continue
    seen.add((m,x))
    g=math.gcd(m,x*x); d=math.gcd(m,x**3)
    if (g,d)!=(4,8): continue
    U=x**3//4; r=U%m; u=r if r<=m//2 else r-m
    Q=1
    if abs(u)!=2: continue
    a0=(m & -m).bit_length()-1
    R=pow(x*x//4,-1,m//4)
    v=((1-R)%(m//4))
    ok = v % (1<<(a0-2))==0 and (m//8)%(1<<(a0-3))==0
    n+=1
    if not ok: bad+=1; print('FAIL',m,x,a0)
print('(4,8) digits with Q=1,t=2:',n,'failures',bad)
