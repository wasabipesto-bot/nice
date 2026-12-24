# onestep.py (tl2q-jc): exact test of the one-step law of section 1 of W3/TL-2Q-JC.md on the full tree of
# b = 2q to depth J. For every node w (depth i >= 1, representative R, r0 = R mod b):
#  A = floor(R^2/b^i), B = floor(R^3/b^i); children t in [0,b): x = (A + 2 r0 t) mod b, y = (B + 3 r0^2 t) mod b.
#  (1) c(w) direct  vs  formula: unit: sum_{pi'} [q - u_{p2} - u_{pi'} + r_{p2,pi'}(gamma)] - diag;
#      even: 2[q - u_{p2} - u_{p3} + r_{p2,p3}(gamma) - diag], alpha = 3 r0/2 mod q, gamma = B - alpha*A mod q,
#      r_{p,p'}(g) = #{xi in U_p : alpha*xi + g in U_p'} (residues mod q of used letters of parity p, p').
#  (2) next forced parities, for i >= 2: Pi2(child) = bit1(A + 2 r0 t - x), Pi3(child) = bit1(B + 3 r0^2 t - y)
#      (t as an integer in [0,b)), against the actual digits i+1 of N^2, N^3.
#  (3) for nodes w at depth i-1 >= 1 (i >= 2): the multiset of gamma_i(w + t' b^(i-1)) mod q over all t' in [0,b):
#      record how many values are hit and the largest multiplicity.
import sys, time
from collections import Counter
q=int(sys.argv[1]); J=int(sys.argv[2]); b=2*q
t0=time.time()
st=Counter(); gam=Counter()
def letters(R,i):
    return [(R*R//b**k)%b for k in range(i)]+[(R**3//b**k)%b for k in range(i)]
def ok_node(R,i):
    L=letters(R,i); return len(set(L))==2*i
def gamma_of(R,i):
    r0=R%b; A=R*R//b**i; B=R**3//b**i; al=(3*r0*pow(2,-1,q))%q
    return (B-al*A)%q
def visit(R,i):
    r0=R%b; A=R*R//b**i; B=R**3//b**i
    U=set(letters(R,i))
    ch=[]
    for t in range(b):
        x=(A+2*r0*t)%b; y=(B+3*r0*r0*t)%b
        if x in U or y in U or x==y: continue
        ch.append(t)
    c=len(ch)
    al=(3*r0*pow(2,-1,q))%q; g=(B-al*A)%q
    Up={p:{u%q for u in U if u%2==p} for p in (0,1)}
    p2=A%2
    def r(p,pp): return sum(1 for xi in Up[p] if (al*xi+g)%q in Up[pp])
    if r0%2==1:
        f=0
        for pp in (0,1):
            f+=q-len(Up[p2])-len(Up[pp])+r(p2,pp)
            # diagonal: x == y as letters: same parity pp==p2 and alpha*xi+g == xi with xi free
            if pp==p2:
                f-=sum(1 for xi in range(q) if xi not in Up[p2] and (al*xi+g)%q==xi and (al*xi+g)%q not in Up[pp])
    else:
        p3=B%2
        diag=sum(1 for xi in range(q) if xi not in Up[p2] and (al*xi+g)%q==xi) if p3==p2 else 0
        f=2*(q-len(Up[p2])-len(Up[p3])+r(p2,p3)-diag)
    st['c_ok' if f==c else 'c_bad']+=1
    if i>=2:
        for t in ch:
            N=R+t*b**i; x=(A+2*r0*t)%b; y=(B+3*r0*r0*t)%b
            P2=((N*N//b**(i+1))%b)%2; P3=((N**3//b**(i+1))%b)%2
            e2=((A+2*r0*t-x)//2)%2; e3=((B+3*r0*r0*t-y)//2)%2
            st['pi_ok' if (P2,P3)==(e2,e3) else 'pi_bad']+=1
    if i>=1 and i<J:
        gs=Counter(gamma_of(R+tp*b**i,i+1) for tp in range(b))
        gam[('one',i+1,len(gs),max(gs.values()))]+=1
    if i>=1 and i+1<J:
        gs=Counter(gamma_of(R+tp*b**i+tpp*b**(i+1),i+2) for tp in range(b) for tpp in range(b))
        gam[('two',i+2,len(gs),max(gs.values()))]+=1
    if i<J:
        for t in ch: visit(R+t*b**i,i+1)
for r in range(b):
    if ok_node(r,1): visit(r,1)
print(f"q={q} J={J}: {dict(st)}; {time.time()-t0:.1f} s")
agg={}
for (kind,i,nv,mx),n in gam.items():
    k=(kind,i); a=agg.setdefault(k,[0,10**9,0,0]); a[0]+=n; a[1]=min(a[1],nv); a[2]=max(a[2],mx); a[3]+=n*nv
for k in sorted(agg):
    n,mn,mx,sv=agg[k]
    print(f"  gamma_{k[1]} over {'one' if k[0]=='one' else 'two'} free digit(s): {n} nodes; values hit min {mn}, mean {sv/n:.2f} of q={q}; max multiplicity {mx} (uniform: {2 if k[0]=='one' else 4*q})")
