# adversarial second batch: delta = ||d x / m|| (= t0/m) close to 1/3, 1/2, 2/5, 3/10, 1/5, 1/4, 1/6 and the
# smallest allowed scales; m a product of two primes so that d has 4 square roots; scans up to m = 2.5e8.
import random, math, sys
random.seed(1302)
def is_prime(n):
    if n < 2: return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n % p == 0: return n == p
    d, s = n-1, 0
    while d % 2 == 0: d//=2; s+=1
    for a in (2,3,5,7,11,13,17,19,23,29,31,37):
        x = pow(a,d,n)
        if x in (1,n-1): continue
        for _ in range(s-1):
            x = x*x % n
            if x == n-1: break
        else: return False
    return True
def sqrtp(a,p):  # Tonelli-Shanks
    a%=p
    if a==0: return 0
    if pow(a,(p-1)//2,p)!=1: return None
    q,s=p-1,0
    while q%2==0: q//=2; s+=1
    z=2
    while pow(z,(p-1)//2,p)!=p-1: z+=1
    mm,c,t,r=s,pow(z,q,p),pow(a,q,p),pow(a,(q+1)//2,p)
    while t!=1:
        i,tt=0,t
        while tt!=1: tt=tt*tt%p; i+=1
        bb=pow(c,1<<(mm-i-1),p); mm,c,t,r=i,bb*bb%p,t*bb*bb%p,r*bb%p
    return r
targets=[1/3,1/2,2/5,3/10,1/5,1/4,1/6,1/7]
best={}
for trial in range(60000):
    lo = random.choice([16_000_000, 30_000_000, 55_000_000, 150_000_000, 240_000_000])
    p = random.randrange(1000, 20000)
    while not is_prime(p): p+=1
    q = lo//p + random.randrange(0, 1000)
    while not is_prime(q) or q==p: q+=1
    m=p*q
    if not (16_000_000 <= m <= 250_000_000): continue
    if m > 60_000_000 and lo < 150_000_000: continue
    d=random.choice([1,-1,1,-1,2,-2,3,-3,5,-5,6,7,-7,10,-10,4,9])
    rp,rq=sqrtp(d,p),sqrtp(d,q)
    if rp is None or rq is None or rp==0 or rq==0: continue
    for sp in (1,-1):
        for sq in (1,-1):
            x=(sp*rp*q*pow(q,-1,p)+sq*rq*p*pow(p,-1,q))%m
            if math.gcd(x,m)!=1 or (x*x-d)%m: continue
            r=pow(x,3,m); t0=min(r,m-r)
            if t0<20: continue
            delta=t0/m
            for tg in targets:
                key=(tg, m>60_000_000)
                score=abs(delta-tg)
                if key not in best or score<best[key][0]: best[key]=(score,m,x,d,t0)
for key in sorted(best):
    s,m,x,d,t0=best[key]
    print(m,x,d,1,'adv delta~%.4f'%key[0],t0)
