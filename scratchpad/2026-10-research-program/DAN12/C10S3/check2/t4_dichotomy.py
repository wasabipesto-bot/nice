# Test 4: Lemma 6.3 (dichotomy uniform in J), exhaustive for small (b,K), sampled for larger.
import math, random
random.seed(4)
def is_pow2(n): return n>0 and n&(n-1)==0
def check(b,K,rs,L=40):
    bad=[]; nd=0; dy=0; fail_K1=0; fail_tau_up=0; windows=0
    for (a,q) in rs:
        dyJ=[]
        for J in range(b-1):
            den=q*(b-1); num0=(a*(b-1)-J*q)
            g=math.gcd(num0,den); rd=den//g
            dyad=is_pow2(rd)
            if dyad: dyJ.append(J)
            num=(pow(b,K+1,den)*(num0%den))%den   # i=K+1
            seq=[]
            for i in range(K+1,K+1+L+K+2):
                seq.append(min(num,den-num)); num=(num*b)%den
            if dyad:
                dy+=1
                if any(v!=0 for v in seq): bad.append(('b',a,q,J))
            else:
                nd+=1
                if any(v*b**(K+1)<den for v in seq): bad.append(('c1',a,q,J))
                for st in range(L):
                    windows+=1
                    win=seq[st:st+K+2]
                    if not any(v*(b+1)>=den for v in win): bad.append(('c2',a,q,J,st))
                    if not any(v*(b+1)>=den for v in seq[st:st+K+1]): fail_K1+=1
                    # tau a bit above 1/(b+1): 1/(b+1)*(1+1e-6)
                    if not any(v*(b+1)*10**6>=den*(10**6+1) for v in win): fail_tau_up+=1
        if len(dyJ)>1: bad.append(('d-many',a,q,dyJ))
        if (len(dyJ)==1) != is_pow2(q//math.gcd(a*(b-1),q)): bad.append(('d-iff',a,q,dyJ))
    return bad,nd,dy,windows,fail_K1,fail_tau_up
def all_r(b,K):
    Q=b**K
    return [(a,q) for q in range(1,Q+1) for a in range(q) if math.gcd(a,q)==1]
def sample_r(b,K,n):
    Q=b**K; out=[]
    # include adversarial denominators: q = b+1, divisors of b^2-1, q=(b-1)*2^j/..., near Q
    special=[b+1, b-1, (b*b-1)//3 if (b*b-1)%3==0 else b+1, 3, 2**(K*int(math.log2(b)))]
    for q in special:
        if 1<=q<=Q:
            for a in range(min(q,30)):
                if math.gcd(a,q)==1: out.append((a,q))
    while len(out)<n:
        q=random.randint(1,Q); a=random.randrange(q)
        if math.gcd(a,q)==1: out.append((a,q))
    return out
for (b,K,mode,n) in [(8,1,'all',0),(8,2,'all',0),(16,1,'all',0),(16,2,'all',0),(4,2,'all',0),(4,3,'all',0),(64,1,'all',0),(256,1,'sample',400),(1024,1,'sample',60),(64,2,'sample',150)]:
    rs=all_r(b,K) if mode=='all' else sample_r(b,K,n)
    bad,nd,dy,win,fk1,ftu=check(b,K,rs)
    print(f"(b,K)=({b},{K}) {mode} r={len(rs)}: (r,J) pairs dyadic {dy}, non-dyadic {nd}; violations {len(bad)} {bad[:3]}; "
          f"windows {win}: of length K+1 lacking tau=1/(b+1): {fk1}; length K+2 lacking tau*(1+1e-6): {ftu}")
