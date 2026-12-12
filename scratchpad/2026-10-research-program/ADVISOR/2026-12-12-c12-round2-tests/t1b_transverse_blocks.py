"""T1b: the mechanism of round-2 Lemma 1 directly.  Same bases/digits as t1.  Along the transverse walls S_i = S_0 + iH
(i over a full period 2M/H... we take i in [-4D, 4D]) flag whether the pair (k_i, k_i + d) has equal cube digits.
The second-difference argument implies: a block of B consecutive non-colliding i has n = floor((B-1)/2) with
n^2/D <= 2*lambda(d) (lambda(d) = d(4M+1)/(2M^2)).  Report the worst ratio (n^2/D)/(2*lambda) (claim: <= 1)."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from t1_transverse import spf, Dk
from math import gcd
lo, hi = int(sys.argv[1]), int(sys.argv[2])
worst = (0, None); nb = nd = 0; collide_rate = [0, 0]
for b in range(lo, hi+1):
    m = b-1
    if m % 4: continue
    M = m//4
    if M % 2: continue
    o = M
    while o % 2 == 0: o //= 2
    if o == 1: continue
    D = spf(o)
    if D < 23: continue
    H = M//D
    if H % 2 or H < 32 or gcd(D, H) != 1: continue
    nb += 1
    for r in range(1, 2*M, 2):
        t3 = pow(r, 3, 2*M)
        if t3 not in (1, 2*M-1): continue
        t = 1 if t3 == 1 else -1; p = (r**3 - t)//(2*M); X = (2*r)**3; nd += 1
        S0 = (1 - t*p) % H; d = D if S0 % 2 == 1 else 2*D
        lam = d*(4*M+1)/(2*M*M)
        flags = []
        for i in range(-4*D, 4*D+1):
            k = (S0 + i*H - d)//2
            flags.append(Dk(b, X, k) == Dk(b, X, k+d))
        collide_rate[0] += sum(flags); collide_rate[1] += len(flags)
        B = cur = 0
        for f in flags:
            cur = 0 if f else cur+1; B = max(B, cur)
        n = max(0, (B-1)//2)
        ratio = (n*n/D)/(2*lam)
        if ratio > worst[0]: worst = (ratio, (b, M, D, H, 2*r, t, B))
print(f"bases {nb} digits {nd}; transverse pairs colliding {collide_rate[0]}/{collide_rate[1]}; worst (n^2/D)/(2 lambda) = {worst[0]:.4f} at {worst[1]} (claim <= 1)")
