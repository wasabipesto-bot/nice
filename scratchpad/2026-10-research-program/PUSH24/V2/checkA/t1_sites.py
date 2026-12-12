# Experiment 1: Lemma 1.1 (cut formula, every position) and Lemma 1.2 (count formula, length) against real digits.
import sys, time, random
sys.path.insert(0, '.')
from ra import *
random.seed(20261212)
t0=time.time()
tot=0; posn=0
stats={}
def run_case(b, D, P, w, sites, tag):
    global tot, posn
    C = Calc(b, D, P, w)
    bad = C.check(sites)
    assert not bad, (tag, bad)
    U = value(sites, b, D)
    assert U > 0
    dl = digits_list(U, b)
    N, L = C.count(sites)
    real = [0]*b
    for x in dl: real[x]+=1
    assert L == len(dl), (tag, 'length', L, len(dl))
    assert N == real, (tag, 'count', N, real)
    assert digit_counts(U, b) == real
    # cut formula at every position
    r=len(sites); F=[0]*r; acc=0
    for k in range(r-1,-1,-1):
        F[k]=acc % D; acc+=sites[k][1]
    k=0
    for i in range(len(dl)+3):
        while k+1<r and sites[k+1][0] <= i: k+=1
        dd = C.digit_at(sites, F, i, k)
        real_d = dl[i] if i < len(dl) else 0
        assert dd == real_d, (tag, 'pos', i, dd, real_d)
        posn+=1
    tot+=1
    stats[tag]=stats.get(tag,0)+1

def rand_coeff(b, D, w, mode):
    lim = (b**w - 1)//2      # need 2|a| < b^w
    if mode == 'small': a = random.randint(1, 3*D)
    elif mode == 'big': a = lim - random.randint(0, 5)
    elif mode == 'int': a = D*random.randint(1, max(1, min(lim//D, b**3)))
    elif mode == 'intpow': 
        i = random.randint(0, w-1)
        a = D * b**i * random.randint(1, b)
        if a > lim: a = D
    elif mode == 'one': a = 1
    else: a = random.randint(1, lim)
    if a > lim: a = lim
    return a

configs = []
for b in (2,3,5,6,7,8,10,12,20):
    for D in set([1, (b-1), (b-1)**2, (b-1)**3, 7, 9, 11, 13, 2*(b-1), (2*(b-1))**2]):
        if D > 4000 or gcd(D,b)!=1: continue
        configs.append((b,D))
modes = ['small','big','int','intpow','one','rand']
for b, D in configs:
    o = mult_order(b, D)
    for rep in range(14):
        P = o * random.choice([1,1,2,3])
        w = P * random.randint(1, max(1, 24//P)) if P<=24 else P
        if w > 400: continue
        # ensure b^w > 2*D (need room for integer top coefficient): a_r = D*t requires 2*D*t < b^w
        if b**w <= 2*D*2: 
            w = P * ((( (2*D*2).bit_length() // max(1,(b.bit_length()-1))) // P) + 2)
        if b**w <= 4*D or w > 600: continue
        r = random.randint(1, 9)
        sites=[]; e=0
        for k in range(r):
            if k: e += w + P*random.choice([0,0,0,1,1,2,5,random.randint(0,8)])
            mode = random.choice(modes)
            a = rand_coeff(b, D, w, mode) * random.choice([1,-1])
            sites.append([e,a])
        # fix S3/S4
        lim = (b**w - 1)//2
        sites[-1][1] = D*random.randint(1, max(1, min(lim//D, b**4)))
        if r>=2:
            s = sum(a for _,a in sites) - sites[-2][1]
            mode = random.choice(modes)
            a = rand_coeff(b, D, w, mode)
            a2 = a - ((a + s) % D)            # a2 = -s mod D
            while a2 <= 0: a2 += D
            if a2 > lim: a2 -= D * ((a2-lim)//D + 1)
            if a2 <= 0: continue
            sites[-2][1] = a2
        if any(a==0 for _,a in sites): continue
        sites=[tuple(x) for x in sites]
        run_case(b, D, P, w, sites, 'rand b=%d'%b)

# adversarial hand-made families
def adv(b, D):
    o = mult_order(b, D); P=o; w=P
    while b**w <= 8*D*b: w+=P
    lim=(b**w-1)//2
    # (i) all-integer coefficients, alternating signs, exact spacing w, F=0 zones with negative sign (digits b-1)
    for r in (2,3,5):
        sites=[]; e=0
        for k in range(r):
            sgn = -1 if (k%2==0 and k<r-2) else 1
            sites.append((e, sgn*D*(1+k))); e += w + (P if k%2 else 0)
        run_case(b,D,P,w,sites,'adv-int')
    # (ii) negative site followed by a long zero-fraction gap, then integer sites divisible by powers of b (X_i integer, sigma=-)
    for i in range(0, w, max(1,w//5)):
        a = D*b**i
        if a>lim: break
        sites=[(0,-D*3),(w+3*P, a),(2*w+5*P, D*2),(3*w+6*P, D)]
        run_case(b,D,P,w,sites,'adv-borrow')
        sites=[(0,-1),(w, 1),(2*w+2*P, -D*5),(3*w+2*P, a),(4*w+3*P, D)]
        if (sum(x for _,x in sites))%D==0:
            run_case(b,D,P,w,sites,'adv-borrow2')
    # (iii) fractional coefficient with X_i integer: a + b^w f = 0 mod D b^i
    if D>1:
        for f in (1, D-1, D//2 or 1):
            # sites: k0 negative; k1 with coefficient a = -b^w*f mod (D*b^i) style; upper sum fraction f
            for i in (0,1,2):
                mod = D*b**i
                a = (-(b**w)*f) % mod
                if a==0 or a>lim: continue
                # upper fraction above site1 must be f/D: put a top-1 site with numerator f' so that sum above = f mod D
                top = D
                mid = f % D
                if mid==0: continue
                # sum of all must be 0 mod D: a0 + a + mid + top = 0 mod D
                a0 = -((a+mid) % D) 
                if a0==0: a0=-D
                sites=[(0,a0),(w+P,a),(2*w+2*P,mid),(3*w+2*P,top)]
                if sum(x for _,x in sites)%D: continue
                run_case(b,D,P,w,sites,'adv-fracint')
    # (iv) extremes of S2
    sites=[(0,-lim+((lim)%D if D>1 else 0)),(w, lim - (lim%D) if lim>=D else D),(2*w, D)]
    if sites[0][1]!=0 and (sum(x for _,x in sites))%D==0 and sites[1][1]>0:
        run_case(b,D,P,w,sites,'adv-extreme')
for b,D in configs:
    adv(b,D)
print('cases', tot, 'positions checked', posn, 'time %.1fs'%(time.time()-t0))
print({k:v for k,v in sorted(stats.items())})
