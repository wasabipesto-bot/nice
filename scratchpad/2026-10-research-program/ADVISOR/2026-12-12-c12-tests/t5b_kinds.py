"""T5b: from t5_joint output, words whose three square-involving cross kinds (SS, SC, CS) are all zero: their CC counts,
digits' (g, tau) and u/m, v/m."""
import sys
from math import gcd
rows=[]
for f in sys.argv[1:]:
    for l in open(f):
        p=l.split(); b,a,c,u,v=map(int,p[:5]); k=eval(l.split('SS,SC,CS,CC=')[1].split('ga,gc=')[0])
        rows.append((b,a,c,u,v,k))
def tau(x,m):
    X=pow(x,3,m); return X-m if X>m//2 else X
z=[r for r in rows if r[5][0]==r[5][1]==r[5][2]==0]
print("words",len(rows),"with SS=SC=CS=0:",len(z),"distinct (b,a,c):",len({r[:3] for r in z}))
print("min CC among them:",min((r[5][3] for r in z),default=None))
seen=set()
for r in z:
    b,a,c,u,v,k=r; m=b-1
    if (b,a,c) in seen: continue
    seen.add((b,a,c))
    print(b,a,c,'u/m=%.3f v/m=%.3f'%(u/m,v/m),'CC=',k[3],'a: g,tau',gcd(a*a,m),tau(a,m),'c: g,tau',gcd(c*c,m),tau(c,m),'a=m-2' if a==m-2 else '','c=m-2' if c==m-2 else '')
