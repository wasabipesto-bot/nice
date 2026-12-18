import sys, math
sys.argv=[sys.argv[0]]
sys.path.insert(0, "/home/claude/projects/nice/scratchpad/2026-10-research-program/contrib-checks/pr82/B")
from certify import Dig
cases=[(33,17179869186,0),(36,68719476734,0),(36,481036337150,1),(36,481036337150,0),(40,1099511627778,1),(40,6597069766654,0),(43,35184372088830,1)]
for i,x,hi in cases:
    m=7<<i; d=Dig(m,x); g=math.gcd(d.s,m); E=-(-9*m//100)
    ks=range(2,12000) if hi else range(-1,-12000,-1)
    Y=d.X*pow(d.b,ks[0],d.M3)%d.M3; st=d.b if hi else pow(d.b,-1,d.M3)
    ok=0; res={}
    for k in ks:
        v=d.b*Y//d.M3
        for N in (v,v-1):
            rhs=(N-d.q2) if hi else (N-(m-1-d.q2))
            if 0<=N<m and rhs%g==0: ok+=1
        res[v%g]=res.get(v%g,0)+1
        Y=Y*st%d.M3
    print(i,x,"hi" if hi else "lo","g",g,"x3 mod m",d.X%m,"q2 mod g",d.q2%g,"label residues",res,"solvable",ok)
