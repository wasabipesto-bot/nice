import random, math, cmath, sys
random.seed(int(sys.argv[1]) if len(sys.argv)>1 else 1)
part=sys.argv[2] if len(sys.argv)>2 else "all"
def badic(a,q,b,n):
    # digits of the b-adic a/q, gcd(q,b)=1
    qi=pow(q,-1,b); out=[]
    for _ in range(n):
        d=(a*qi)%b; out.append(d); a=(a-d*q)//b
    return out
def frac(a,q,b,n):
    out=[]; a%=q
    for _ in range(n):
        a*=b; out.append(a//q); a%=q
    return out
def e(z): return cmath.exp(2j*math.pi*z)
bad=0
if part in("all","L1"):
    cnt=0
    for _ in range(300):
        m=random.randint(3,6000); b=m+1; x=random.randint(1,m-1)
        if random.random()<0.2: # force b | x^2 cases
            cands=[y for y in range(1,m) if (y*y)%b==0]
            if cands: x=random.choice(cands)
        X2=x*x; q2,s=divmod(X2,m)
        lo=badic(X2,m*m,b,40); hi=frac(X2,m*m,b,40)
        for k in range(2,40):
            l=(k*s-q2-1)%m
            if (lo[k]-(s+1+l))%b: bad+=1
        if X2%b: 
            l=(s-q2-1)%m
            if (lo[1]-(s+1+l))%b: bad+=1
        if lo[0]!=X2%b: bad+=1
        for j in range(1,40):
            l=(q2+j*s)%m
            if (hi[j-1]-(-s+l))%b: bad+=1
        # cube digits vs Lemma N
        X=x**3
        cl=badic(-X,m**3,b,30); ch=frac(X,m**3,b,30)
        F=lambda k: (X*(k*(k-1)//2)*m*m + X*k*m + X)  # F(k)*m^2 ; F(k)/m = this/m^3
        for j in range(30):
            k=-j-1; v=F(k)%(m**3)
            if (b*v)//(m**3)!=cl[j]: bad+=1
        for j in range(1,30):
            v=F(j-1)%(m**3)
            if (b*v)//(m**3)!=ch[j-1]: bad+=1
        cnt+=1
    print("L1/N cases",cnt,"bad",bad)
if part in("all","L3"):
    # F closed form vs numerical transform of f (Simpson on [-Z,Z])
    def f(z):
        if abs(z)<1e-12: return 1.0
        if abs(abs(z)-0.5)<1e-12: return 0.0
        s=math.sin(2*math.pi*z)/(2*math.pi*z); return s*s/(1-4*z*z)
    def Fc(t):
        t=abs(t); return (2-t+math.sin(math.pi*t)/math.pi)/4 if t<=2 else 0.0
    Z=200.0; N=400000; h=2*Z/N
    worst=0
    for t in (0,0.3,0.5,1,1.37,1.9,2.0,2.5):
        acc=0
        for i in range(N+1):
            z=-Z+i*h; w=1 if i in(0,N) else (4 if i%2 else 2)
            acc+=w*f(z)*math.cos(2*math.pi*t*z)
        acc*=h/3
        worst=max(worst,abs(acc-Fc(t)))
    print("L3 transform max err",worst,"(tail of f beyond 200 ~1e-8)")
    for bb in (3,4,10,1000):
        eb=2*Fc(2-2/bb)+2*Fc(2-1/bb); print("eps_b",bb,eb,8/bb**3,eb<8/bb**3)
if part in("all","L7"):
    worst=0
    for r in range(1,41):
        for a in range(1,r+1 if r>1 else 2):
            if math.gcd(a,r)!=1: continue
            eta=0 if r%2 else 0.5
            ct=[sum(e(a*(k*(k-1)//2)/r-(t+eta)*k/r) for k in range(r))/r for t in range(r)]
            for c in ct: worst=max(worst,abs(abs(c)-r**-0.5))
            for k in range(-2*r,2*r):
                rec=sum(ct[t]*e((t+eta)*k/r) for t in range(r))
                worst=max(worst,abs(rec-e(a*(k*(k-1)//2)/r)))
    print("L7 worst",worst)
if part in("all","L8"):
    bad=0
    for T in range(1,60):
        for r in range(1,80):
            N=(T-1)//r
            s=sum(T-abs(k) for k in range(-T+1,T) if k%r==0)
            if s!=T*(2*N+1)-r*N*(N+1): bad+=1
            if s/(T*T)*math.sqrt(r) > (1+r*r/(4*T*T))/math.sqrt(r)+1e-12: bad+=1
            if r>=T and abs(s/(T*T)*math.sqrt(r)-math.sqrt(r)/T)>1e-12: bad+=1
    print("L8(i) identity bad",bad)
