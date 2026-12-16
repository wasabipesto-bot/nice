import sys, subprocess, random; sys.path.insert(0,'.')
from rbz import Zfun
random.seed(3); bad=0
for _ in range(30):
    m=random.randint(50,5000); xs=[random.randint(1,m-1) for _ in range(4)]
    lo,hi=-2*m,2*m
    out=subprocess.run(['./zwin',str(m),str(lo),str(hi),'d'],input='\n'.join(map(str,xs)),capture_output=True,text=True).stdout.split('\n')
    i=0
    for x in xs:
        Z=Zfun(m,x); hdr=out[i]; i+=1
        vals=list(map(int,out[i:i+hi-lo+1])); i+=hi-lo+1
        bad+=sum(vals[k-lo]!=Z(k) for k in range(lo,hi+1,7))
    # window check
    out2=subprocess.run(['./zwin',str(m),str(lo),str(hi)],input='\n'.join(map(str,xs)),capture_output=True,text=True).stdout.split('\n')
    for x,line in zip(xs,out2):
        Z=Zfun(m,x); a=list(map(int,line.split()))
        vals=[Z(k) for k in range(lo,hi+1)]
        best=0; s=0; last={}
        for j,v in enumerate(vals):
            if last.get(v,-1)>=s: s=last[v]+1
            last[v]=j; best=max(best,j-s+1)
        rl=0; seen=set()
        for k in range(-1,lo-1,-1):
            if Z(k) in seen: break
            seen.add(Z(k)); rl+=1
        bad+= (a[1]!=best) + (a[3]!=rl)
print("zwin vs python bad", bad)
