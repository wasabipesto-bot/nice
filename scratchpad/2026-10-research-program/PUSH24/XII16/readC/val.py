# Validate ends.c against big-integer digits from the definitions of [C12].
import sys, random
def digits_high(num, den, b, n):  # digits 1..n after the point of num/den
    out=[]; r=num%den
    for _ in range(n):
        r*=b; out.append(r//den); r%=den
    return out
def digits_low(num, den, b, n):   # low n b-adic digits of num/den (den unit mod b)
    mod=b**n; v=num*pow(den,-1,mod)%mod
    out=[]
    for _ in range(n): out.append(v%b); v//=b
    return out
def JK(m,x):
    b=m+1; L=-(-b//5)
    sqL=digits_low(x*x,m*m,b,L); cuL=digits_low(-x**3,m**3,b,L)
    J=0
    for v in range(1,L):
        S=sqL[:v]+cuL[:v]
        if len(set(S))==2*v: J=v
        else: break
    sqH=digits_high(x*x,m*m,b,L+5); cuH=digits_high(x**3,m**3,b,L+5)
    z2=0
    while sqH[z2]==0: z2+=1
    z3=0
    while cuH[z3]==0: z3+=1
    K=0
    for u in range(1,L):
        S=[sqH[j-1] for j in range(z2+1,u-2)]+[cuH[j-1] for j in range(z3+1,u-3)]
        if len(S)==len(set(S)): K=u
        else: break
    K=min(K,L-1); K=max(K,7)
    # cube runs
    def run(seq):
        seen=set()
        for i,z in enumerate(seq):
            if z in seen: return i
            seen.add(z)
        return -1
    n=L+10
    cuL2=digits_low(-x**3,m**3,b,n); cuH2=digits_high(x**3,m**3,b,n+3)
    rl=run(cuL2); rh=run(cuH2[z3:z3+n])
    return J,K,rl,rh,z2,z3,L
if __name__=='__main__':
    mode=sys.argv[1]
    if mode=='gen':
        random.seed(1); out=[]
        for m in list(range(10,140))+[random.randrange(140,700) for _ in range(30)]:
            xs=range(1,m) if m<140 else random.sample(range(1,m),40)
            for x in xs: out.append(f"{m} {x} 0")
        open('val.in','w').write("\n".join(out)+"\n")
    else:
        bad=0;n=0
        for line in open('val.out'):
            m,x,J,K,rl,rh,z2,z3,L=map(int,line.split())
            r=JK(m,x); n+=1
            if (J,K,rl,rh,z2,z3,L)!=r:
                bad+=1
                if bad<10: print("MISMATCH",m,x,(J,K,rl,rh,z2,z3,L),r)
        print("checked",n,"mismatches",bad)
