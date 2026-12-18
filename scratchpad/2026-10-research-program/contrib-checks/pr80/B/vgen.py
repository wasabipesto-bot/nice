import sys,random; sys.path.insert(0,'.')
from digits import *
random.seed(5)
exp=[]
with open('vjobs','w') as f:
    for m in [16000003*4+4-4, 1073741823-6, 999999937, 123456789*4+0, 17]:
        if m%5==0 or m%4==2: m+=1
        for _ in range(3):
            x=random.randrange(1,m); k0=random.randrange(-3*m*m,3*m*m)
            N,D,S=state(m,x,k0); f.write(f"V {m} {k0} 50 {N} {D} {S}\n")
            exp += [zlabel(m,x,k0+i) for i in range(50)]
open('vexp','w').write("\n".join(map(str,exp))+"\n")
