import random, math, cmath
random.seed(11)
def Fc(t):
    t=abs(t); return (2-t+math.sin(math.pi*t)/math.pi)/4 if t<2 else 0.0
bad=0;cases=0;massbad=0;mc=0;worst=0
for _ in range(400):
    m=random.choice([random.randint(10,3000), 2**random.randint(2,8)*3**random.randint(0,3)*random.choice([1,5,7,25])])
    x=random.randint(1,m-1); X=x**3; d=math.gcd(X,m); md=m//d
    divs=[D for D in range(1,md+1) if md%D==0]
    D=random.choice(divs); k=d*D; n=m//k
    for h in range(1,2*m):
        g=math.gcd(h,m); l=m//g; r=l//math.gcd(l,X)
        if (D%r==0)!=(h%n==0): bad+=1
    cases+=1
    # mass bound for the a-sequence (AP with step s), random T, when m small
    if m<=1500:
        s=(x*x)%m; gg=math.gcd(s,m); b=m+1
        T=random.randint(2,max(2,min(m//gg,60))); n2=(T+1)//2
        l0=random.randrange(m); a=[(l0+i*s)%m for i in range(T)]
        I=random.sample(range(T),n2)
        tot=0
        for h in range(-2*b+1,2*b):
            if h%n: continue
            Fh=Fc(h/b)
            if Fh==0: continue
            P=sum(cmath.exp(-2j*math.pi*h*a[i]/b) for i in I)/n2
            tot+=Fh*abs(P)**2
        Nk=1+((T-1)*gg)//k; cg=3 if gg==1 else 1
        bound=min((b/n)*cg*Nk/n2, b/n2)
        mc+=1; worst=max(worst,tot/bound)
        if tot>bound+1e-9: massbad+=1
print("L9 identity cases",cases,"bad",bad,"| mass cases",mc,"bad",massbad,"max ratio",worst)
