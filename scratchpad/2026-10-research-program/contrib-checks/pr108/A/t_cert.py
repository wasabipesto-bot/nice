import subprocess, sys
sys.path.insert(0, ".")
import ref
def ip(n): return n>1 and all(n%d for d in range(2,int(n**.5)+1))
bad=0; hits=0; nones=0; nones_true_long=0; tot=0
for P in [p for p in range(101,420) if ip(p)]:
    m=8*P
    for E in (-(-2997*P//5000), -(-P//4), -(-P//10)):
        out=subprocess.run(["./o8a","cert",str(P),str(E)],capture_output=True,text=True).stdout.split("\n")
        ends={}
        for line in out:
            if not line.startswith("C "): continue
            _,P_,Q,t,x,high,res,p,j=line.split()
            x=int(x); high=int(high)
            if x not in ends: ends[x]=ref.ends(m,x)
            e=ends[x][high]; tot+=1
            if res=="hit":
                hits+=1
                if e>=E: bad+=1; print("BAD",P,E,x,high,e,p,j)
            else:
                nones+=1
                if e>=E: nones_true_long+=1
print("tests",tot,"hits",hits,"bad",bad,"none",nones,"none_with_end>=E",nones_true_long)
