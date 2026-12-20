#!/usr/bin/env python3
"""Round 5 probe (run on eventeo, not ivory): which table triples of C12.68 are excluded by the five GENERAL
wall lemmas already in the package (F12S.C43.excl_I, excl_H, excl_both, excl_IV_odd_gen, excl_IV_even_gen),
for which moduli m.  Integer arithmetic only.  It tests the HYPOTHESES of the Lean lemmas, literally:

  relation  Q x^3 = g m A + e g u,  e = +-1,  u = t >= 1,  m = g D N0  (resp. m = g D 4 N1)

  excl_I         1<=u, gcd(N0,2u)=1, 2(4u+3)^2 <= N0, 500(N0 + 6(4u+1)QD) < 49m
  excl_H         2<=u, QD odd, gcd(N0,u)=1, 2(2u+3)^2 <= N0, 500(N0 + 3(2u+1)QD + 1) < 49m
  excl_both      2<=u, QD odd, gcd(N0,2u)=1, 2(4u+3)^2 <= N0, 1000(6(4u+1)QD+1) + 500 N0 < 98m
  excl_IV_odd    u%4=2, A odd,  gcd(N1,u/2)=1, 2(4u+3)^2 <= 4N1, 500(N1 + 6(4u+1)QD + 1) < 49m
  excl_IV_even   u%4=2, A even, QD odd, gcd(N1,u/2)=1, 2(2u+3)^2 <= 4N1, 500(2N1 + 3(2u+1)QD + 1) < 49m

A triple is "covered at (m, parity of A)" when some divisor D makes one lemma apply.  Not covered does NOT mean
a long end exists: other engines (translations, short walls) are not tried here.
usage: wall_probe.py <mode> ...   modes: range LO N | family
"""
import sys
from math import gcd, isqrt
from collections import Counter, defaultdict

ROWS = {(3,3):(3,[24,15,9]), (4,4):(2,[28,22,16,10]), (4,8):(2,[30,24,18,10]),
        (7,7):(7,[28,21,21,14,14,7,7,7]), (8,8):(8,[24,24,16,16,16,8,8,8]),
        (9,9):(3,[27,24,21,18,18,15,12,9,9,6]), (9,27):(3,[42,36,33,30,27,24,21,15,12,9,6])}
ELEVEN = {(3,1,3),(4,1,2),(4,1,4),(4,2,4),(7,1,7),(8,1,8),(9,1,3),(9,1,6),(9,2,3),(9,2,6),(9,3,3)}
RESID = {(3,1,6),(4,1,6),(9,4,3)}

def table(g,d):
    s,bs = ROWS[(g,d)]
    out = [(Q,t) for Q in range(1,len(bs)+1) for t in range(s,bs[Q-1]+1,s)]
    if g == 4: out.append((6,12))
    return out

def factor(n):
    f = {}
    p = 2
    while p*p <= n:
        while n % p == 0:
            f[p] = f.get(p,0)+1; n //= p
        p += 1 if p == 2 else 2
    if n > 1: f[n] = f.get(n,0)+1
    return f

def divisors(f):
    ds = [1]
    for p,e in f.items():
        ds = [d*p**k for d in ds for k in range(e+1)]
    return ds

def rows_of(m, f):
    """the (g,d) rows compatible with the valuations of m (g = gcd(m,x^2), d = gcd(m,x^3))"""
    v2, v3, v7 = f.get(2,0), f.get(3,0), f.get(7,0)
    r = []
    if v3 == 1: r.append((3,3))
    if v2 == 2: r.append((4,4))
    if v2 >= 3: r.append((4,8))
    if v7 == 1: r.append((7,7))
    if v2 == 3: r.append((8,8))
    if v3 == 2: r.append((9,9))
    if v3 >= 3: r.append((9,27))
    return r

def covered(m, g, Q, u, Aodd, divs):
    """divs: divisors of m//g"""
    M = m//g
    for D in divs:
        N0 = M//D
        QD = Q*D
        if gcd(N0,2*u) == 1 and 2*(4*u+3)**2 <= N0 and 500*(N0+6*(4*u+1)*QD) < 49*m: return 'I'
        if u >= 2 and QD % 2 == 1:
            if gcd(N0,u) == 1 and 2*(2*u+3)**2 <= N0 and 500*(N0+3*(2*u+1)*QD+1) < 49*m: return 'H'
            if gcd(N0,2*u) == 1 and 2*(4*u+3)**2 <= N0 and 1000*(6*(4*u+1)*QD+1)+500*N0 < 98*m: return 'B'
        if u % 4 == 2 and N0 % 4 == 0:
            N1 = N0//4
            if Aodd and gcd(N1,u//2) == 1 and 2*(4*u+3)**2 <= 4*N1 and 500*(N1+6*(4*u+1)*QD+1) < 49*m: return 'IVo'
            if (not Aodd) and QD % 2 == 1 and gcd(N1,u//2) == 1 and 2*(2*u+3)**2 <= 4*N1 \
               and 500*(2*N1+3*(2*u+1)*QD+1) < 49*m: return 'IVe'
    return None

def shape(m, g):
    """a coarse name for the shape of m: 2^a 3^b times the 6-free part; primes above 2000 print as P"""
    f = factor(m)
    a, b = f.pop(2,0), f.pop(3,0)
    parts = []
    for p,e in sorted(f.items()):
        parts.append(('P' if p > 2000 else str(p)) + ('^%d'%e if e > 1 else ''))
    return '2^%d 3^%d %s' % (a,b,'*'.join(parts) if parts else '1')

def rowclosed(m):
    """m has a whole-base row among the fields: 2^a 3^b (every Adm smooth shape), G*P for G in 3,4,8,9, 7*2^i"""
    f = factor(m)
    a, b = f.pop(2,0), f.pop(3,0)
    if not f: return True
    if len(f) == 1:
        (p,e), = f.items()
        if e == 1 and (a,b) in ((0,1),(2,0),(3,0),(0,2)) and p > 1000000: return True
        if p == 7 and e == 1 and b == 0: return True
    return False

def run(ms, label):
    unc = defaultdict(Counter)          # (g,d,Q,t,parity) -> Counter of shapes
    tested = Counter(); cov = Counter(); how = Counter(); rowc = Counter()
    for m in ms:
        if m % 5 == 0 or m % 4 == 2: continue
        f = factor(m)
        for (g,d) in rows_of(m,f):
            fg = dict(f)
            for p,e in factor(g).items():
                fg[p] -= e
            divs = sorted(divisors(fg))
            for (Q,t) in table(g,d):
                if (g,Q,t) in ELEVEN or (g,Q,t) in RESID: continue
                for Aodd in ((True,) if Q % 2 == 0 else (True,False)):
                    tested[(g,d)] += 1
                    c = covered(m,g,Q,t,Aodd,divs)
                    if c: cov[(g,d)] += 1; how[c] += 1
                    elif rowclosed(m): rowc[(g,d)] += 1
                    else: unc[(g,d,Q,t,'Aodd' if Aodd else 'Aeven')][shape(m,g)] += 1
    print('==', label)
    for k in sorted(tested): print('row',k,'tested',tested[k],'covered by a wall lemma',cov[k],'not covered but m has a row',rowc[k],'LEFT',tested[k]-cov[k]-rowc[k])
    print('lemma used first:',dict(how))
    allshapes = Counter()
    for k in sorted(unc):
        allshapes.update(unc[k])
    print('LEFT shapes, all triples together (shape: count), top 60:')
    for s,c in allshapes.most_common(60): print('   ',s,c)
    print('per triple: number LEFT (m,parity) and its 6 commonest shapes')
    for k in sorted(unc):
        print('  ',k,sum(unc[k].values()),unc[k].most_common(6))
    sys.stdout.flush()

if __name__ == "__main__":
    mode = sys.argv[1]
    if mode == 'range':
        lo, n = int(sys.argv[2]), int(sys.argv[3])
        run(range(lo,lo+n), 'all m in [%d,%d)' % (lo,lo+n))
    elif mode == 'family':
        # structured moduli: G * P for many G and a few primes P of each size
        def isprime(n):
            if n < 2: return False
            p = 2
            while p*p <= n:
                if n % p == 0: return False
                p += 1
            return True
        primes = []
        for start in (2000003, 20000003, 200000033, 2000000011):
            p = start
            cnt = 0
            while cnt < 3:
                if isprime(p): primes.append(p); cnt += 1
                p += 2
        Gs = sorted(set(2**a*3**b*c for a in range(0,9) for b in range(0,5) for c in (1,7,11,13,49,77,91,121)
                        if 2**a*3**b*c <= 3000))
        ms = [G*P for G in Gs for P in primes if G*P >= 16000000]
        run(ms, 'G*P families, %d moduli' % len(ms))
        sm = sorted(set(2**a*3**b*c for a in range(0,45) for b in range(0,28) for c in (1,7,11,13,49,77,91,121,1001,2177)
                        if 16000000 <= 2**a*3**b*c < 10**13))
        run(sm, 'heavy smooth families 2^a 3^b c, %d moduli' % len(sm))
