"""T1 (round-2 Lemma 1, transverse wall sweep): M = D*H, D odd prime >= 23, H even >= 32, gcd(D, H) = 1.
For every family digit x (x = 2r, r^3 = t mod 2M, t = +-1) checks
 (i) the identity: second difference of psi at step H/2 along k_i = (S_0 + iH - d)/2 is t*H/(2D) mod 1 (exact rationals);
 (ii) the claim: every window of ceil(0.29 M) consecutive positions k in [-2M, 2M] has two equal cube digits D(k);
 reports the longest distinct run found / M.  D(k) = floor(b*{F(k)/m}) computed exactly from F(k) = X C(k,2) + X k/m + X/m^2."""
import sys
from fractions import Fraction as Fr
from math import gcd
def spf(n):
    d = 2
    while d*d <= n:
        if n % d == 0: return d
        d += 1
    return n
def Dk(b, X, k):
    m = b-1; m3 = m**3
    num = (X*((k*(k-1)//2)*m*m + k*m + 1)) % m3   # F(k)/m = num/m^3 mod 1
    return b*num // m3
def psi(b, X, k):
    m = b-1; m3 = m**3
    num = (X*((k*(k-1)//2)*m*m + k*m + 1)) % m3
    return Fr((b*num) % m3, m3)
if __name__ == "__main__":
    lo, hi = int(sys.argv[1]), int(sys.argv[2]); cap = int(sys.argv[3]) if len(sys.argv) > 3 else 10**9
    bases = 0; worst = (0, None); idfail = 0; claimfail = 0; tested = 0
    for b in range(lo, hi+1):
        m = b-1
        if m % 4: continue
        M = m//4
        if M % 2: continue
        # find odd prime D >= 23 with D | M, H = M/D even >= 32, gcd(D,H) = 1
        o = M
        while o % 2 == 0: o //= 2
        if o == 1: continue
        D = spf(o)
        if D < 23: continue
        H = M//D
        if H % 2 or H < 32 or gcd(D, H) != 1: continue
        bases += 1
        if bases > cap: break
        for r in range(1, 2*M, 2):
            t3 = pow(r, 3, 2*M)
            if t3 not in (1, 2*M-1): continue
            t = 1 if t3 == 1 else -1; p = (r**3 - t)//(2*M); x = 2*r; X = x**3
            tested += 1
            # (i) identity
            S0 = (1 - t*p) % H
            d = D if S0 % 2 == 1 else 2*D
            ks = [(S0 + i*H - d)//2 for i in range(3)]
            dd = psi(b, X, ks[2]) - 2*psi(b, X, ks[1]) + psi(b, X, ks[0])
            if (dd - Fr(t*H, 2*D)) % 1 != 0: idfail += 1
            # (ii) longest distinct run over k in [-2M, 2M]
            seq = [Dk(b, X, k) for k in range(-2*M, 2*M)]
            last = {}; start = 0; best = 0
            for i, v in enumerate(seq):
                if v in last and last[v] >= start: start = last[v]+1
                last[v] = i; best = max(best, i-start+1)
            if best >= 0.29*M: claimfail += 1
            if best/M > worst[0]: worst = (best/M, (b, M, D, H, x, t))
    print(f"bases {bases} (range {lo}-{hi}), family digits {tested}, identity failures {idfail}, windows >= 0.29M with distinct digits: {claimfail}, longest distinct run/M {worst[0]:.4f} at {worst[1]}")
