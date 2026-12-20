from math import gcd
Six=[(3,1,9),(4,1,8),(4,2,16),(4,1,16),(7,1,49),(8,1,64)]
def isprime(n):
    if n<2: return False
    i=2
    while i*i<=n:
        if n%i==0: return False
        i+=1
    return True
def gp(g,m): return m%g==0 and isprime(m//g)
def pow2(m): return m>0 and m&(m-1)==0
def gpow2(g,m): return m%g==0 and pow2(m//g)
def exc(g,Q,T,m):
    c=(g,Q,T)
    return (c==(3,1,9) and (gp(3,m) or gpow2(3,m))) or (c in [(4,1,8),(4,2,16)] and (gp(4,m) or gp(8,m) or pow2(m) or gpow2(3,m))) or (c==(4,1,16) and gp(4,m)) or (c==(7,1,49) and gpow2(7,m))
found={c:[] for c in Six}
seenm={c:set() for c in Six}
for m in range(2001,9000):
    if m%5==0 or m%4==2: continue
    if all(len(v)>=5 for v in found.values()): break
    for x in range(1,m):
        g=gcd(m,x*x)
        if g not in (3,4,7,8): continue
        for (gg,Q,T) in Six:
            if gg!=g or len(found[(gg,Q,T)])>=5 or m in seenm[(gg,Q,T)]: continue
            X=Q*x**3
            if X==T: continue
            if (X-T)%(g*m)==0 or (X+T)%(g*m)==0:
                if not exc(gg,Q,T,m):
                    found[(gg,Q,T)].append((m,x)); seenm[(gg,Q,T)].add(m)
def lab(m,X,k):
    raw=(m+1)*X*(m*m*k*(k-1)+2*m*k+2)
    return (raw//(2*m**3))%(m+1)
def win(m,X,a):
    L=[lab(m,X,k) for k in range(a,a+(49*m-1)//500+1)]
    return len(set(L))<len(L)
for c,v in found.items():
    print(c,v,[all(win(m,x**3,a) for a in (-50,0,1,17,m//2,m)) for m,x in v])
