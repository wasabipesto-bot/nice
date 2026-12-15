# Lemmas 2,4,5,6,8 chain on real low and high ends, small m; digits from long division / b-adic only.
import random, math, cmath, sys
random.seed(int(sys.argv[1])); M0,M1=int(sys.argv[2]),int(sys.argv[3]); NT=int(sys.argv[4])
def badic(a,q,b,n):
    qi=pow(q,-1,b); out=[]
    for _ in range(n):
        d=(a*qi)%b; out.append(d); a=(a-d*q)//b
    return out
def frac(a,q,b,n):
    out=[]; a%=q
    for _ in range(n):
        a*=b; out.append(a//q); a%=q
    return out
def Fc(t):
    t=abs(t); return (2-t+math.sin(math.pi*t)/math.pi)/4 if t<2 else 0.0
def e(z): return cmath.exp(2j*math.pi*z)
stats=dict(ends=0,full_pos=0,mass_bad=0,cert_bad=0,l8bad=0,minratio=1e18)
tries=0
while stats["ends"]<NT and tries<200000:
    tries+=1
    m=random.randint(M0,M1); b=m+1; x=random.randint(1,m-1); X=x**3; m3=m**3
    X2=x*x; q2,s=divmod(X2,m)
    side=random.choice("LH")
    if side=="L":
        sq=badic(X2,m*m,b,m); cu=badic(-X,m3,b,m)
        seen=set(); J=0
        for v in range(m//5):
            if sq[v] in seen: break
            seen.add(sq[v])
            if cu[v] in seen: break
            seen.add(cu[v]); J=v+1
        E=J
        if E<11: continue
        T=(E-5)//2
        P=list(range(2,2*T+1)); kc=T+1; l0=(-q2-1)%m
        ypos={p:sq[p] for p in P}
        cubek=[-j-1 for j in range(2*T-1)]; k0=-T
        cdig={k:cu[-k-1] for k in cubek}
    else:
        sq=frac(X2,m*m,b,m); cu=frac(X,m3,b,m)   # sq[j-1] = digit j
        z2=0
        while sq[z2]==0: z2+=1
        z3=0
        while cu[z3]==0: z3+=1
        seen=set(); K=0
        for u in range(5,m//5):
            ok=True
            for dg in ([sq[u-4]] if u-3>=z2+1 else [])+([cu[u-5]] if u-4>=z3+1 else []):
                if dg in seen: ok=False;break
                seen.add(dg)
            if not ok: break
            K=u
        E=K
        if E<11: continue
        T=(E-5)//2
        P=list(range(z2+1,z2+2*T)); kc=z2+T; l0=q2
        ypos={p:sq[p-1] for p in P}
        cubek=[j-1 for j in range(z3+1,z3+2*T)]; k0=z3+T-1
        cdig={k:cu[k] for k in cubek}
    stats["ends"]+=1
    a=[(l0+(kc+i)*s)%m for i in range(T)]; bj=[(j*s)%m for j in range(T)]
    n2=(T+1)//2
    sa=sorted(range(T),key=lambda i:a[i]); sb=sorted(range(T),key=lambda j:bj[j])
    if a[sa[T-n2]]>=bj[sb[n2-1]]: I=sa[T-n2:]; Jx=sb[:n2]
    else: I=sa[:n2]; Jx=sb[T-n2:]
    vp={}
    for i in I:
        for j in Jx:
            p=kc+i-j; vp[p]=vp.get(p,0)+1/(n2*n2)
    w={k:(T-abs(k-k0))/T**2 for k in cubek}
    def phase(k):  # F(k)/m mod 1 as numerator over m^3
        return (X*((k*(k-1)//2)*m*m + k*m + 1))%m3
    ph={k:phase(k) for k in cubek}
    tot=0; massV=0; maxU=0; hbest=None
    Us={}
    for h in range(-2*b+1,2*b):
        Fh=Fc(h/b)
        if Fh==0: continue
        V=sum(vv*e(-h*ypos[p]/b) for p,vv in vp.items())
        U=sum(w[k]*e(h*ph[k]/m3) for k in cubek)
        tot+=Fh*e(-h/(2*b))*V*U
        massV+=Fh*abs(V)
        if 1<=h<=2*m-1:
            Us[h]=U
            if abs(U)>maxU: maxU=abs(U); hbest=h
    if tot.real>1e-9: stats["full_pos"]+=1
    if massV>b/n2+1e-9: stats["mass_bad"]+=1
    epsb=2*Fc(2-2/b)+2*Fc(2-1/b)
    dT=(0.5-epsb)/(b/n2-0.5)
    if maxU<dT: stats["cert_bad"]+=1
    stats["minratio"]=min(stats["minratio"],maxU/dT)
    # Lemma 8 bounds on every h
    for h,U in Us.items():
        g=math.gcd(h,m); p_,l=h//g,m//g; e0=math.gcd(l,X); r=l//e0
        eta=0 if r%2 else 0.5
        th=abs(((p_*X/(e0*m)+eta)+0.5)%1-0.5)
        N=(T-1)//r; A=math.sqrt(r)*(T*(2*N+1)-r*N*(N+1))/T**2
        if abs(U)>A+1e-9: stats["l8bad"]+=1
        if th>0 and abs(U)>r**1.5/(T*T*math.sin(math.pi*th)**2)+1e-9: stats["l8bad"]+=1
print(stats,"tries",tries)
