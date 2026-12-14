import re, collections, sys
cnt=collections.Counter(); ex=[]
for ln in open(sys.argv[1]):
    if not ln.startswith('P '): continue
    t=ln.split(); b,a,c=int(t[1]),int(t[2]),int(t[3]); m=b-1
    def cl(x):
        import math
        g=math.gcd(x*x,m)
        for q in range(1,13):
            tau=(q*pow(x,3,m))%m
            if tau>m//2: tau-=m
            if abs(tau)<=1000: return (g,q,tau)
        return (g,None,None)
    ka,kc=cl(a),cl(c)
    if ka[0]==4 and kc[0]==4: cnt[('g4',ka[2],kc[2])]+=1; continue
    cnt[(ka,kc)]+=1
    if ka[0]==9: ex.append((b,a,c,ka,kc,m%27, (m//9)))
tot=collections.Counter()
for k,v in cnt.items():
    key=k[0] if k[0]=='g4' else (k[0][0],k[0][1],abs(k[0][2]) if k[0][2] else None,k[1][0],k[1][1],abs(k[1][2]) if k[1][2] else None)
    tot[key]+=v
for k,v in sorted(tot.items(),key=lambda x:-x[1]): print(v,k)
print(len(ex)); print(ex[:5])
