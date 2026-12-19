import sys
from collections import defaultdict
best=defaultdict(lambda:(0,None)); cnt=defaultdict(int)
for nm in sys.argv[1:]:
    info={}
    for l in open("g_%s.txt"%nm):
        f=l.split(); info[(int(f[0]),int(f[1]))]=(int(f[2]),int(f[3]),int(f[4]),int(f[5]))
    for l in open("e_%s.txt"%nm):
        m,x,J,K=map(int,l.split()); g,d,Q,u=info[(m,x)]
        k=(g,Q,abs(u)); cnt[k]+=1
        r=max(J,K)/m
        if r>best[k][0]: best[k]=(r,(m,x,d,u,J,K))
S=sorted(best.items(),key=lambda z:-z[1][0])
print("triples",len(S))
for k,(r,w) in S[:25]: print(k,cnt[k],round(r,5),w)
