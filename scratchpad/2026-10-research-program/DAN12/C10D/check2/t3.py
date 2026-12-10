# exact identities for general P at toy size
import cmath, math
from fractions import Fraction as Fr
def e(x): return cmath.exp(2j*math.pi*x)
def digits(N,b,w):
    out=[]
    for _ in range(w): out.append(N%b); N//=b
    assert N==0
    return out
def phi1(t,b): return sum(e(-d*t) for d in range(b))/b
def mu(y,b): return sum(e(y*d) for d in range(b))/b
def UN(N,b):
    dist=[1]
    for _ in range(N):
        nd=[0]*(len(dist)+b-1)
        for i,x in enumerate(dist):
            for d in range(b): nd[i+d]+=x
        dist=nd
    tot=b**N
    return [Fr(x,tot) for x in dist]
def run(b,P,m,D,label):
    vals=[P(n) for n in range(m)]
    w=len(digits(max(vals),b,50)) if False else 1
    while b**w<=max(vals): w+=1
    I=list(range(m)); M=len(I)
    assert all(0<=v<b**w for v in vals) and 2*D<=w
    E=list(range(D))+list(range(w-D,w)); Mid=list(range(D,w-D)); Mp=len(Mid)
    edge=[sum(digits(v,b,w)[i] for i in E) for v in vals]
    sP=[sum(digits(v,b,w)) for v in vals]
    # Z(h)
    Z=[sum(e(h*v/b**w) for v in vals)/M for h in range(b**w)]
    errs=0
    for theta in [0.1234,0.377,1/(2*(b-1)),0.0]:
        chi=sum(e(theta*s) for s in sP)/M
        # Fhat
        tot=0
        for h in range(b**w):
            a=h/b**w; pr=1
            for i in range(w): pr*=phi1(b**i*a-theta,b)
            tot+=pr*Z[h]
        errs=max(errs,abs(tot-chi))
        for J in range(b-1):
            xJ=J/(b-1); muJ=mu(theta-xJ,b)
            lhs=muJ**Mp*sum(e((theta-xJ)*ed)*e(J*v/(b-1)) for ed,v in zip(edge,vals))/M
            tot=0
            for h in range(b**w):
                a=h/b**w; pr=1
                for i in E: pr*=phi1(b**i*a-theta,b)
                for i in Mid: pr*=muJ*phi1(b**i*a-xJ,b)
                tot+=pr*Z[h]
            errs=max(errs,abs(tot-lhs))
    # Lemma 2.2 via grid integration: frequencies span <= (b-1)*Mp + 2D(b-1) + smax
    U=UN(Mp,b)
    K=4*(b-1)*w+8
    err22=0
    for s in range(0,w*(b-1)+1):
        integ=0
        for k in range(K):
            th=k/K
            cm=0
            for J in range(b-1):
                xJ=J/(b-1); muJ=mu(th-xJ,b)
                cm+=muJ**Mp*sum(e((th-xJ)*ed)*e(J*v/(b-1)) for ed,v in zip(edge,vals))/M
            integ+=cm*e(-th*s)
        integ/=K
        rhs=(b-1)*sum((U[s-ed] if 0<=s-ed<len(U) else 0) for ed,v in zip(edge,vals) if (v-s)%(b-1)==0)/M
        err22=max(err22,abs(integ-float(rhs)))
    # residue law Lemma 2.0^P
    ok=all((s-v)%(b-1)==0 for s,v in zip(sP,vals))
    print(label,'b',b,'w',w,'m',m,'D',D,'padded',sum(1 for v in vals if v<b**(w-1)),'max err chi/chiJ',errs,'Lemma2.2 err',err22,'res law',ok)
run(5,lambda n:2*n**3-n+3,9,1,'2n^3-n+3')
run(5,lambda n:4*n*n+1,13,1,'(b-1)n^2+1')
run(7,lambda n:7*n**2,9,1,'b n^2')
run(4,lambda n:n**4-n**2+7*n,6,2,'n^4-n^2+7n')
run(3,lambda n:n*n-5*n+7,14,2,'n^2-5n+7 nonmono')
