# Referee B, PR 188, §3 rank-gap claim: for X in [B, bB), |X| = m, every 1 <= k < m has some i with
# k <= x_(i+k) - x_i <= k*bB/(m-k). Exact (integers). Mutant: upper bound k*(bB-B)/m (must fail somewhere).
import random
random.seed(188)
tests=fail=mfail=0
for b,s in ((3,2),(4,2),(5,2),(6,2),(3,3)):
    B=b**s; lo,hi=B,b*B
    sets=[]
    for _ in range(300):
        m=random.randint(2,min(60,hi-lo)); sets.append(sorted(random.sample(range(lo,hi),m)))
    for m in range(2,min(40,hi-lo)):          # adversarial: evenly spread (extremal for the sum argument)
        step=(hi-1-lo)//(m-1); sets.append([lo+i*step for i in range(m)])
    for X in sets:
        m=len(X)
        for k in range(1,m):
            tests+=1
            mn=min(X[i+k]-X[i] for i in range(m-k))
            if not (k<=mn and mn*(m-k)<=k*b*B): fail+=1
            if mn*m>k*(b*B-B): mfail+=1
print("rank-gap tests",tests,"failures",fail,"| mutant k(bB-B)/m failures",mfail)
