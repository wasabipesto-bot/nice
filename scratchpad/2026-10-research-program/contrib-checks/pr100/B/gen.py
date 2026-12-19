# Referee B, PR 100: build digits x of bases m >= 16,000,000 with Q*x^3/g = m*A + u, gcd(A,Q)=1,
# g = gcd(m,x^2), d = gcd(m,x^3), for chosen (g,d,Q,u); m = h*P (P prime) or smooth m.
# Usage: python3 -I gen.py SEED NPER > digits.txt   (lines: "m x g d Q u tag")
import sys, random, math

TABLE = {(3,3):(3,[24,15,9]), (4,4):(2,[28,22,16,10]), (4,8):(2,[30,24,18,10]),
         (7,7):(7,[28,21,21,14,14,7,7,7]), (8,8):(8,[24,24,16,16,16,8,8,8]),
         (9,9):(3,[27,24,21,18,18,15,12,9,9,6]), (9,27):(3,[42,36,33,30,27,24,21,15,12,9,6])}
CLASSES = {(3,1,3),(4,1,2),(4,1,4),(4,2,4),(7,1,7),(8,1,8),(9,1,3),(9,1,6),(9,2,3),(9,2,6),(9,3,3)}
def in_table(g,d,Q,t):
    if g==4 and Q==6 and t==12: return True
    if (g,d) not in TABLE: return False
    st,bl = TABLE[(g,d)]
    return t%st==0 and Q<=len(bl) and t<=bl[Q-1]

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

def factor_small(n):
    f={}
    for p in (2,3,5,7,11,13):
        while n%p==0: f[p]=f.get(p,0)+1; n//=p
    return f,n

def cuberoots_prime(a,p):
    a%=p
    if a==0: return [0]
    if p%3==2: return [pow(a,(2*p-1)//3,p)]
    if pow(a,(p-1)//3,p)!=1: return []
    s=0; t=p-1
    while t%3==0: t//=3; s+=1
    if 3**s>10**6: return None
    z=2
    while pow(z,(p-1)//3,p)==1: z+=1
    c=pow(z,t,p)  # order 3^s
    e=pow(3,-1,t) if t>1 else 0
    x=pow(a,e,p) if t>1 else 1
    bb=pow(a,(3*e-1)%(p-1),p) if t>1 else a  # x^3 = a*bb  (t=1: x=1, x^3=1=a*a^{-1})
    if t==1: bb=pow(a,p-2,p)
    # find y in <c> with y^3 = bb^{-1}
    target=pow(bb,p-2,p)
    y=1; found=None
    for k in range(3**s):
        if pow(y,3,p)==target: found=y; break
        y=y*c%p
    if found is None: return []
    r=x*found%p
    assert pow(r,3,p)==a
    w=pow(c,3**(s-1),p)
    return sorted({r, r*w%p, r*w*w%p})

def roots_pp(Q,gu,p,k):
    # all x mod p^k with Q x^3 = gu mod p^k
    S=[x for x in range(p) if (Q*x**3-gu)%p==0]
    for j in range(2,k+1):
        pj=p**j; pj1=p**(j-1)
        S=[s+i*pj1 for s in S for i in range(p) if (Q*(s+i*pj1)**3-gu)%pj==0]
        if len(S)>4000: S=random.sample(S,4000)
    return S, p**k

def crt(rs):
    x,M=0,1
    for r,mm in rs:
        x=x+M*((r-x)*pow(M,-1,mm)%mm); M*=mm
    return x%M,M

def digits_for(m,g,d,Q,u,maxd=40):
    gm=g*m
    f,rest=factor_small(gm)
    lists=[]
    for p,k in f.items():
        S,pk=roots_pp(Q,g*u,p,k)
        if not S: return []
        lists.append((S,pk))
    if rest>1:
        if not is_prime(rest): return []
        S=cuberoots_prime(g*u*pow(Q,-1,rest),rest)
        if not S: return []
        lists.append((S,rest))
    out=set()
    tries=0
    import itertools
    tot=1
    for S,_ in lists: tot*=len(S)
    combos = itertools.product(*[S for S,_ in lists]) if tot<=4*maxd else (tuple(random.choice(S) for S,_ in lists) for _ in range(4*maxd))
    for c in combos:
        x,_=crt(list(zip(c,[pk for _,pk in lists])))
        x%=m
        if x==0: continue
        if math.gcd(m,x*x)!=g or math.gcd(m,x**3)!=d: continue
        N=Q*x**3-g*u
        if N%(g*m): continue
        A=N//(g*m)
        if math.gcd(A,Q)!=1: continue
        out.add(x)
        if len(out)>=maxd: break
    return sorted(out)

HS={(3,3):[3,12,21,24,48],(4,4):[4,12,28,36,44],(4,8):[8,16,32,24,56,72],(7,7):[7,28,21,56,63],
    (8,8):[8,24,56,72,88],(9,9):[9,36,63,72,99],(9,27):[27,81,108,189,243]}

def pick_m(h,lo,hi):
    for _ in range(2000):
        P=random.randrange(lo//h+1,hi//h)
        if P>64 and is_prime(P):
            m=h*P
            if m%5 and m%4!=2: return m
    return None

def smooth_ms(g,d):
    out=[]
    for a in range(0,30):
        for b in range(0,19):
            for c in range(0,3):
                m=2**a*3**b*7**c
                if 16_000_000<=m<1_000_000_000 and m%4!=2: out.append(m)
    return out

def targets_outside():
    T=[]
    for (g,d),(st,bl) in TABLE.items():
        for Q,B in enumerate(bl,1):
            T.append((g,d,Q,B+st,'out-next')); T.append((g,d,Q,B+2*st,'out-next2'))
            if st>1: T.append((g,d,Q,st-1 if st-1>0 else 1,'out-nonmult'))
        n=len(bl)
        for Q in (n+1,n+2,16,32,64):
            if Q<=64: T.append((g,d,Q,st,'out-Qbeyond'))
        T.append((g,d,Q,1,'out-t1'))
    return [t for t in T if not in_table(*t[:4])]

def targets_inside():
    T=[]
    for (g,d),(st,bl) in TABLE.items():
        for Q,B in enumerate(bl,1):
            for t in range(st,B+1,st):
                if (g,Q,t) not in CLASSES: T.append((g,d,Q,t,'in-nonclass'))
    T.append((4,4,6,12,'in-extra')); T.append((4,8,6,12,'in-extra'))
    return T

if __name__=='__main__':
    seed=int(sys.argv[1]); nper=int(sys.argv[2]); which=sys.argv[3]
    random.seed(seed)
    if which=='out': T=targets_outside()
    elif which=='class': T=[(g,d,Q,t,'class') for (g,d),(st,bl) in TABLE.items() for Q in range(1,len(bl)+1) for t in range(st,bl[Q-1]+1,st) if (g,Q,t) in CLASSES]
    elif which=='zero':
        T=[]
        for (g,d),(st,bl) in TABLE.items():
            for L in range(1,9):
                for N in range(1,9):
                    if math.gcd(L,N)!=1: continue
                    for Q in range(1,65):
                        for t in range(st,301,st):
                            if L**3*t*t==g*N**3*Q*Q and not (Q%5==0 and t%5==0):
                                T.append((g,d,Q,t,'zero-%s-L%dN%d'%('in' if in_table(g,d,Q,t) else 'out',L,N)))
        T=[x for x in T if not ((x[0],x[2],x[3]) in CLASSES)]
    elif which=='focus':
        T=[(4,4,1,6,'focus'),(4,8,1,6,'focus'),(3,3,1,6,'focus'),(9,9,4,3,'focus'),(9,27,4,3,'focus'),(8,8,2,8,'focus'),(4,4,1,8,'focus'),(7,7,2,7,'focus'),(9,9,2,9,'focus'),(9,27,2,9,'focus')]
    else: T=targets_inside()
    if which=='in' and len(sys.argv)>4:
        k=int(sys.argv[4]); T=random.sample(T,min(k,len(T)))
    for (g,d,Q,t,tag) in T:
        for sgn in (1,-1):
            u=sgn*t
            for h in HS[(g,d)]:
                for i in range(nper):
                    r=random.random()
                    lo,hi=(16_000_000,40_000_000) if r<.7 else ((40_000_000,200_000_000) if r<.9 else (200_000_000,1_000_000_000))
                    m=pick_m(h,max(lo,h*65),hi)
                    if m is None: continue
                    for x in digits_for(m,g,d,Q,u,maxd=12):
                        print(m,x,g,d,Q,u,tag+'-h%d'%h)
            sm=smooth_ms(g,d)
            for m in random.sample(sm,min(len(sm),nper)):
                if m%(g if g!=4 else 4): continue
                for x in digits_for(m,g,d,Q,u,maxd=12):
                    print(m,x,g,d,Q,u,tag+'-smooth')
        sys.stdout.flush()
