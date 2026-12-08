# Test 3: Lemma 5.1* (position-dependent envelopes) by brute force, random and adversarial envelopes.
import random, math
random.seed(3)
def arcs(b,w,Q,V):
    B=b**w; A=[]
    for h in range(B):
        for q in range(1,Q+1):
            a=(h*q*2+B)//(2*B)  # round(hq/B)
            ok=False
            for aa in (a-1,a,a+1):
                if abs(h*q-aa*B)<=V*q: ok=True;break
            if ok: A.append(h);break
    return A
def ceil_logb(x,b):
    p=0
    while b**p < x: p+=1
    return p
def digs(h,b,w):  # a_1..a_w, a_1 most significant
    return [(h//b**(w-j))%b for j in range(1,w+1)]
def total(Ad, gs, mask=None):
    S=0
    for d in Ad:
        P=1
        for j,a in enumerate(d):
            if mask is None or mask[j]: P*=gs[j][a]
        S+=P
    return S
def adversarial(Ad,b,w,G,mask,iters=6,starts=6):
    best=0
    for st in range(starts):
        gs=[[1.0 if a in random.sample(range(b),G) else 0.0 for a in range(b)] for _ in range(w)]
        for it in range(iters):
            for j in range(w):
                if mask is not None and not mask[j]: continue
                coef=[0.0]*b
                for d in Ad:
                    P=1
                    for jj,a in enumerate(d):
                        if jj!=j and (mask is None or mask[jj]): P*=gs[jj][a]
                    coef[d[j]]+=P
                top=sorted(range(b),key=lambda a:-coef[a])[:G]
                gs[j]=[1.0 if a in top else 0.0 for a in range(b)]
        best=max(best,total(Ad,gs,mask))
    return best
cases=[(4,6,2,0),(4,6,2,2),(4,6,3,1),(8,4,2,1),(8,4,3,0),(8,5,2,1),(8,5,3,3),(4,7,2,5),(16,3,2,1),(4,7,4,8),(4,8,5,10),(8,5,5,20),(4,4,4,8),(8,3,3,5),(4,8,3,40)]
worst=0
for (b,w,Q,V) in cases:
    A=arcs(b,w,Q,V); Ad=[digs(h,b,w) for h in A]
    p=ceil_logb(2*Q*Q,b); s=ceil_logb(2*V+1,b)
    out=[]
    # (b) random envelopes
    rb=0
    for _ in range(20):
        gs=[[random.random()**3 for a in range(b)] for _ in range(w)]
        G=max(1.0,max(sum(g) for g in gs))
        rb=max(rb,total(Ad,gs)/(4*G**(p+s)))
    out.append(f"(b) random {rb:.4f}")
    for G in (1,2,3):
        r=adversarial(Ad,b,w,G,None)/(4*G**(p+s)); rb=max(rb,r); out.append(f"(b) adv G={G} {r:.4f}")
    if p+s<=w:
        mask=[j<p or j>=w-s for j in range(w)]
        ra=0
        for _ in range(20):
            gs=[[random.random()**3 for a in range(b)] for _ in range(w)]
            G=max(1.0,max(sum(g) for g in gs))
            ra=max(ra,total(Ad,gs,mask)/(4*G**(p+s)))
        out.append(f"(a) random {ra:.4f}")
        for G in (1,2,3):
            r=adversarial(Ad,b,w,G,mask)/(4*G**(p+s)); ra=max(ra,r); out.append(f"(a) adv G={G} {r:.4f}")
        rb=max(rb,ra)
    worst=max(worst,rb)
    print(f"b={b} w={w} Q={Q} V={V} |A|={len(A)} p={p} s={s} p+s<=w:{p+s<=w}: "+"; ".join(out))
print(f"max ratio sum/(4G^(p+s)) over all = {worst:.4f} (>1 would falsify)")
# the counting claim directly: per prefix (a_1..a_p), number of distinct (a_1..a_{w-s}) strings
mx=0
for (b,w,Q,V) in cases+[(4,9,6,30),(8,6,7,40),(2,12,6,20)]:
    p=ceil_logb(2*Q*Q,b); s=ceil_logb(2*V+1,b)
    if p+s>w: continue
    A=arcs(b,w,Q,V); per={}
    for h in A:
        d=tuple(digs(h,b,w)); per.setdefault(d[:p],set()).add(d[:w-s])
    m=max(len(v) for v in per.values()); mx=max(mx,m)
    print(f"count b={b} w={w} Q={Q} V={V}: |A|={len(A)} max strings per prefix {m}")
print("max strings per prefix overall", mx, "(>4 would falsify)")
