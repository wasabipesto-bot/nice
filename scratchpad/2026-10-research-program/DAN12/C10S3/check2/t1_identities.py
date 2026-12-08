# Test 1: model identity F_J(n^3) closed form, Fourier expansions of chi and chi_J, exact inversion (Lemma 2.2).
import cmath, math, random
random.seed(1)
def e(x): return cmath.exp(2j*math.pi*x)
def phi1(t, b): return sum(e(-d*t) for d in range(b))/b
def mu(y, b): return sum(e(y*d) for d in range(b))/b
def digits(N, b, w): return [(N//b**i) % b for i in range(w)]
def U(L, b):
    # exact law of sum of L uniform digits, as list of ints (counts)
    c=[1]
    for _ in range(L):
        new=[0]*(len(c)+b-1)
        pref=[0]
        for v in c: pref.append(pref[-1]+v)
        for x in range(len(new)):
            lo=max(0,x-b+1); hi=min(len(c)-1,x)
            new[x]=pref[hi+1]-pref[lo] if hi>=lo else 0
        c=new
    tot=b**L
    return lambda x: (c[x]/tot if 0<=x<len(c) else 0.0)
def run(b, w, D, do_fourier, thetas):
    I=[n for n in range(1, int(round(b**(w/3)))+3) if b**(w-1) <= n**3 < b**w]
    M=len(I); Mp=w-2*D
    edge=list(range(D))+list(range(w-D,w)); mid=list(range(D,w-D))
    xs=[J/(b-1) for J in range(b-1)]
    worst_model=0; worst_four=0
    for th in thetas:
        for J in range(b-1):
            muJ=mu(th-xs[J], b)
            for n in I:
                d=digits(n**3,b,w)
                lhs=1
                for i in edge: lhs*=e(th*d[i])
                for i in mid: lhs*=muJ*e(xs[J]*d[i])
                se=sum(d[i] for i in edge)
                rhs=muJ**Mp*e((th-xs[J])*se)*e(J*n**3/(b-1))
                worst_model=max(worst_model,abs(lhs-rhs))
        if do_fourier:
            Z=[sum(e(h*n**3/b**w) for n in I)/M for h in range(b**w)]
            chi=sum(e(th*sum(digits(n**3,b,w))) for n in I)/M
            # true expansion
            S=0
            for h in range(b**w):
                al=h/b**w; P=1
                for i in range(w): P*=phi1(b**i*al-th, b) if False else 1
                S+=0
            # use factorized phi1 tables per position for speed
            ph=[[phi1((a + 0.0)/b, b) for a in range(b)]]
            def Fhat(h, cen):  # cen: list of centres per position
                al=h/b**w; P=1
                for i in range(w):
                    P*=phi1(b**i*al - cen[i], b)
                return P
            cen_true=[th]*w
            S=sum(Fhat(h,cen_true)*Z[h] for h in range(b**w))
            worst_four=max(worst_four,abs(S-chi))
            for J in range(b-1):
                muJ=mu(th-xs[J],b)
                cen=[th if i in edge else xs[J] for i in range(w)]
                SJ=sum(Fhat(h,cen)*Z[h] for h in range(b**w))*muJ**Mp
                direct=muJ**Mp*sum(e((th-xs[J])*sum(digits(n**3,b,w)[i] for i in edge))*e(J*n**3/(b-1)) for n in I)/M
                worst_four=max(worst_four,abs(SJ-direct))
    # inversion identity, every s in a range
    UM=U(Mp,b)
    P=2*w*(b-1)+40
    nd=[(n, digits(n**3,b,w)) for n in I]
    se_list=[(n, sum(d[i] for i in edge)) for n,d in nd]
    # chi_mod at grid points
    grid=[(p+0.37)/P for p in range(P)]   # offset grid; exact for trig polys with |freq|<P
    chim=[]
    for th in grid:
        tot=0
        for J in range(b-1):
            muJ=mu(th-xs[J],b)
            tot+=muJ**Mp*sum(e((th-xs[J])*se)*e(J*n**3/(b-1)) for n,se in se_list)/M
        chim.append(tot)
    worst_inv=0; worst_s=None
    for s in range(-5, w*(b-1)+6):
        lhs=sum(c*e(-th*s) for c,th in zip(chim,grid))/P
        rhs=(b-1)*sum((1 if (n**3-s)%(b-1)==0 else 0)*UM(s-se) for n,se in se_list)/M
        if abs(lhs-rhs)>worst_inv: worst_inv=abs(lhs-rhs); worst_s=s
    # (2.1) main term vs truth (sanity, not a bound check)
    print(f"b={b} w={w} D={D} M_w={M}: model identity max err {worst_model:.2e}; "
          f"Fourier expansions max err {worst_four:.2e}" + ("" if do_fourier else " (not run)") +
          f"; inversion max err over s in [-5,{w*(b-1)+5}] {worst_inv:.2e} at s={worst_s}")
thetas=[0.0, 0.123456, 1/14, 0.5, random.random()]
run(8,5,1,True,thetas[:3])
run(8,6,1,False,thetas)
run(8,6,2,False,thetas[:2])
run(16,4,1,False,thetas[:2])
