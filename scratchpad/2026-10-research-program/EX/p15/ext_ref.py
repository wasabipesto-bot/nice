# Independent reference for ext.c (written separately; plain Python integers).
import sys
def digs(x,b):
    r=[]
    while x: r.append(x%b); x//=b
    return r
def run(b):
    L=(b+3)//5; rb=(b-2)//5+1; t=(b*(b-1)//2)%(b-1)
    cI=[0,0,0]; cA=[0,0,0]; nI=nA=0; S0=S1=S2=0; Qr=[0,0,0,0,0]
    for n in range(1,b**rb):
        s=digs(n*n,b); c=digs(n**3,b)
        if len(s)+len(c)!=b: continue
        nI+=1; inA=(n*n+n**3-t)%(b-1)==0; nA+=inA
        ext=s+[c[i] for i in range(len(c)) if i<L or i>=2*L]
        mult={x:ext.count(x) for x in range(b)}
        dbl=sorted(x for x in range(b) if mult[x]==2)
        r=-1 if any(v>2 for v in mult.values()) or len(dbl)>2 else len(dbl)
        if r>=0:
            cI[r]+=1
            if inA: cA[r]+=1
        if not inA or b%2: continue
        m=b//2; absent=lambda x: mult[x]==0
        if r==2:
            x,y=dbl
            if x%2!=y%2 and x//2!=y//2:
                e,o=(x,y) if x%2==0 else (y,x)
                if absent(e+1) and absent(o-1): S2+=1
        if r==1:
            x=dbl[0]
            if absent(x^1): S1+=sum(1 for i in range(m) if i!=x//2 and absent(2*i+x%2))
        if r==0:
            S0+=sum(1 for a in range(m) for cc in range(m) if a!=cc and absent(2*a+1) and absent(2*cc))
        w=s+c; cw=[w.count(x) for x in range(b)]
        if all(cw[2*i]+cw[2*i+1]==2 for i in range(m)):
            ev=sum(cw[2*i]==2 for i in range(m)); od=sum(cw[2*i+1]==2 for i in range(m))
            if ev==1 and od==1: Qr[sum(1 for x in range(b) if mult[x]==2)]+=1
    out=f"b={b} L={L} nI={nI} X0..2_I={cI[0]} {cI[1]} {cI[2]} nA={nA} X0..2_A={cA[0]} {cA[1]} {cA[2]}"
    if b%2==0: out+=f" S0={S0} S1={S1} S2={S2} Q1byr={Qr[0]} {Qr[1]} {Qr[2]}"
    print(out)
for b in map(int,sys.argv[1:]): run(b)
