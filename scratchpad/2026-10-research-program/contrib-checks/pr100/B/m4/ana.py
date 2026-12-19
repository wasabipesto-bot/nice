import sys
from collections import defaultdict
G=sys.argv[1]; E=sys.argv[2]
info={}
for l in open(G):
    f=l.split(); info[(int(f[0]),int(f[1]))]=(int(f[2]),int(f[3]),int(f[4]),int(f[5]),f[6])
n=0; longs=[]; best=defaultdict(float); bestx={}
tri=set()
for l in open(E):
    f=l.split()
    if len(f)!=4: print("BAD",l); continue
    m,x,J,K=map(int,f); n+=1
    g,d,Q,u,tag=info[(m,x)]; tri.add((g,d,Q,abs(u)))
    r=max(J,K)/m; key=tag.split("-h")[0].replace("-smooth","")
    if r>best[key]: best[key]=r; bestx[key]=(m,x,g,d,Q,u,J,K,tag)
    if max(J,K)>=-(-m//10): longs.append((m,x,g,d,Q,u,J,K,tag))
print("digits",n,"quadruples",len(tri),"long ends",len(longs))
for k in best: print(" longest by group",k,round(best[k],6),bestx[k])
for z in longs[:60]: print(" LONG",z)
