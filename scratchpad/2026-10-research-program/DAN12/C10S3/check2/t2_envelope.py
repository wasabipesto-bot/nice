# Test 2: Lemma 3.1* envelope |phi1(t-c)| <= g_c(a) for t in cell a, any centre c; G_* formula and bounds.
import math, random
random.seed(2)
def phi1abs(u, b):
    s=math.sin(math.pi*u)
    if abs(s)<1e-300: return 1.0
    return abs(math.sin(math.pi*b*u))/(b*abs(s))
def gamma(j): return 1.0 if j<=1 else 1/(2*(j-1))
for b in (64, 256, 1024):
    eps=1e-12
    centres=[0.0, 0.5, 1/b, 5/b, (b//2)/b, 7/b - eps, 7/b + eps, 1 - eps, 3/(b-1), (b-2)/(b-1), 1/(2*(b-1))]
    centres+= [random.random() for _ in range(6)]
    us=[0.0, eps, 0.25, 0.5, 0.75, 1-1e-9, 1-eps] + [random.random() for _ in range(6)]
    worst=0; worst_at=None; tight=0
    for c in centres:
        ac=math.floor(b*(c%1.0))
        g=[gamma(min((a-ac)%b, b-((a-ac)%b))) for a in range(b)]
        Gs=sum(g)
        H=sum(1/i for i in range(1,b//2-1))
        Gf=3+H+1/(b-2)
        assert abs(Gs-Gf)<1e-9, (b,c,Gs,Gf)
        assert 1<=Gs<=math.log(b)+3.33<=math.log(2)*math.log2(b)+4
        for a in range(b):
            for u in us:
                t=(a+u)/b
                v=phi1abs(t-c,b)
                r=v/g[a]
                if r>worst: worst=r; worst_at=(c,a,u,(a-ac)%b)
    print(f"b={b}: G_*={Gf:.4f} (ln b+3.33={math.log(b)+3.33:.4f}); max |phi1(t-c)|/g_c(a) = {worst:.6f} at (c,a,u,j)={worst_at}")
# tightness among cells with m''>=2 (the nontrivial part of the envelope)
for b in (64,256,1024):
    worst=0;at=None
    for c in [7/b-1e-12, 7/b, 0.3, 1/(2*(b-1))]:
        ac=math.floor(b*(c%1.0))
        for a in range(b):
            j=(a-ac)%b; m=min(j,b-j)
            if m<2: continue
            for u in [0.0,1e-12,0.5,1-1e-12]:
                r=phi1abs((a+u)/b-c,b)/gamma(m)
                if r>worst: worst=r; at=(c,a,u,m)
    print(f"b={b}: nontrivial cells max ratio {worst:.6f} at {at}")
