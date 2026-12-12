"""T0: do the two ends' forced digits (low 2v digits of n^2,n^3; forced leading digits of n^2,n^3) collide
for every CAND word? Reports, per word, the number of cross-end repeats and whether ends alone kill it."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import J_seq
def high_forced(b, a, u):
    m=b-1; m2=m*m; m3=m2*m; r2=a*a; r3=a**3; sq=[]; cu=[]
    for _ in range(u+2):
        t=r2*b; sq.append(t//m2); r2=t%m2
        t=r3*b; cu.append(t//m3); r3=t%m3
    z2=0
    while z2<2 and sq[z2]==0: z2+=1
    z3=0
    while z3<3 and cu[z3]==0: z3+=1
    return sq[z2:u-3], cu[z3:u-4]
if __name__=="__main__":
    lo,hi=(int(sys.argv[1]),int(sys.argv[2])) if __name__=="__main__" else (0,0)
    tot=killed=0; minrep=None
    for line in open(sys.argv[3]):
        _,b,a,c,u,v=line.split(); b,a,c,u,v=map(int,(b,a,c,u,v))
        if not(lo<=b<=hi): continue
        if u<8: continue
        S,C=J_seq(b,c,v+1); S=S[:v]; C=C[:v]
        S[0]=S[0]  # +1 at k=0 is already in the carry recurrence
        low=set(S)|set(C); hs,hc=high_forced(b,a,u)
        hi_set=hs+hc
        assert len(set(hi_set))==len(hi_set), (b,a,c,u,v)
        assert len(low)==2*v
        rep=len(low & set(hi_set))
        tot+=1; killed+= rep>0
        minrep = rep if minrep is None else min(minrep, rep)
        if rep<=int(sys.argv[4]): print("few", b,a,c,u,v,"cross repeats",rep)
    print("words",tot,"killed by cross-end",killed,"min cross repeats",minrep)
    