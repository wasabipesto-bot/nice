# PR 130 referee B: real pairs (m, x, d) with m | x^2 - d, 1 <= |d| <= 10, gcd(x, m) = 1, t0 >= 20,
# 16,000,000 <= m <= 1e9.  Output: "m x d scan category t0" per line.
import random, math, sys
random.seed(130)
MLO, MHI, SCANMAX = 16_000_000, 1_000_000_000, 60_000_000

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
def rho(n):
    if n % 2 == 0: return 2
    while True:
        c = random.randrange(1,n); f = lambda v: (v*v+c) % n
        x = y = random.randrange(2,n); g = 1
        while g == 1:
            x = f(x); y = f(f(y)); g = math.gcd(abs(x-y), n)
        if g != n: return g
def factor(n, out):
    if n == 1: return
    if is_prime(n): out[n] = out.get(n,0)+1; return
    for p in range(2, 1000):
        if n % p == 0:
            while n % p == 0: out[p] = out.get(p,0)+1; n//=p
            factor(n,out); return
    f = rho(n); factor(f,out); factor(n//f,out)
def divisors(fac):
    ds=[1]
    for p,e in fac.items(): ds=[d*p**k for d in ds for k in range(e+1)]
    return ds
def t0(m,x):
    r = pow(x,3,m); return min(r, m-r)
seen=set(); rows=[]
def add(m,x,d,cat):
    x %= m
    if not (MLO <= m <= MHI and 1 <= x < m and math.gcd(x,m)==1 and (x*x-d) % m == 0): return False
    t = t0(m,x)
    if t < 20 or (m,x) in seen: return False
    seen.add((m,x)); rows.append((m,x,d,1 if m <= SCANMAX else 0,cat,t)); return True

# (a) the only pairs with small t0: d = 9, x = +-3 (t0 = 27)
for m in [16000001,16000003,16000004,16000006+1,17000002,20000003,33554432+1,50000002,99999998,123456791,500000003,999999998]:
    if m % 3: add(m,3,9,'x=3'); add(m,m-3,9,'x=m-3')
# (b) small x: m = (x^2 - d)/j, t0 = |d|x (reduced)
for d in [e*s for e in range(1,11) for s in (1,-1)]:
    for j in (1,2,3,5):
        for target in (MLO, 10**8, 9*10**8):
            x = math.isqrt(j*target)
            got = 0
            while got < 1 and x < math.isqrt(j*target)+10**6:
                x += 1
                if (x*x-d) % j == 0:
                    m = (x*x-d)//j
                    if add(m,x,d,'smallx j=%d'%j): got += 1
# (c) random: divisors of x^2 - d, x random
cnt=0
while cnt < 120:
    d = random.choice([e*s for e in range(1,11) for s in (1,-1)])
    x = random.randrange(10**8, 10**11)
    N = x*x-d
    if N <= 0: continue
    fac = {}; factor(N, fac)
    ds = [q for q in divisors(fac) if MLO <= q <= MHI]
    if not ds: continue
    random.shuffle(ds)
    lowds = [q for q in ds if q <= SCANMAX]
    pick = (lowds[:1] if cnt % 2 == 0 else []) + ds[:1]
    for q in pick:
        if add(q, x, d, 'random'): cnt += 1
# (d) d = 1, -1 and 4, 9 with x a nontrivial root: m = p*q, x by CRT
def nprime(n):
    while not is_prime(n): n += 1
    return n
def sqrtmod(a,p):
    for r in range(1,p):
        if (r*r-a) % p == 0: return r
    return None
k=0
for (lo,hi) in [(4001,4003),(3001,5401),(7001,2401),(40009,409),(100003,163)]:
    p = nprime(lo); q = nprime(hi)
    while p*q < MLO: q = nprime(q+1)
    for d in (1,-1,4,9,2,-2,5,-7,10):
        rp, rq = sqrtmod(d % p, p), sqrtmod(d % q, q)
        if rp is None or rq is None: continue
        m = p*q
        for sp in (1,-1):
            # x = sp*rp mod p, rq mod q
            x = (sp*rp*q*pow(q,-1,p) + rq*p*pow(p,-1,q)) % m
            add(m, x, d, 'crt')
rows.sort()
for r in rows: print(*r)
print(len(rows), 'pairs', file=sys.stderr)
