# Check of the twin recursion (TL-2Q.md §3.4 (iii)) on every unit node of depth 2..J at base b:
#   sum_{children w} (-1)^{Pi2(w)} Delta(w) == Delta_P (X_A - X_B) - 2 (-1)^pi X_A
import sys
b=int(sys.argv[1]); J=int(sys.argv[2]); q=b//2
def digit(x,i): return (x//b**i)%b
def nodes(j):
    out=[]
    def rec(R,i,U):
        if i==j: out.append((R,U)); return
        for t in range(b):
            Rn=R+t*b**i
            d2=digit(Rn*Rn,i); d3=digit(Rn**3,i)
            if d2!=d3 and d2 not in U and d3 not in U: rec(Rn,i+1,U|{d2,d3})
    for r0 in range(b):
        d2=r0*r0%b; d3=r0**3%b
        if d2!=d3: rec(r0,1,{d2,d3})
    return out
bad=0; tested=0
for j in range(2,J+1):
    for R,U in nodes(j):
        if R%2==0: continue
        f0=sum(1 for x in range(0,b,2) if x not in U); f1=sum(1 for x in range(1,b,2) if x not in U)
        DP=f0-f1
        c=digit(R*R,j); cp=digit(R**3,j); c1=digit(R*R,j+1); pi=c%2
        a=(c+2*c1)%4; s=(c+cp)%2; kappa=(a+2*s)%4
        lhs=0; XA=0; XB=0
        for t in range(b):
            Rn=R+t*b**j; d2=digit(Rn*Rn,j); d3=digit(Rn**3,j)
            if d2==d3 or d2 in U or d3 in U: continue
            Un=U|{d2,d3}
            g0=sum(1 for x in range(0,b,2) if x not in Un); g1=sum(1 for x in range(1,b,2) if x not in Un)
            P2=digit(Rn*Rn,j+1)%2
            lhs+=(-1)**P2*(g0-g1)
            chi=1 if d2%4==kappa else -1
            if d3%2==pi: XA+=chi
            else: XB+=chi
        rhs=DP*(XA-XB)-2*(-1)**pi*XA
        tested+=1
        if lhs!=rhs: bad+=1
print("b=%d depths 2..%d: unit nodes tested %d, violations %d"%(b,J,tested,bad))
