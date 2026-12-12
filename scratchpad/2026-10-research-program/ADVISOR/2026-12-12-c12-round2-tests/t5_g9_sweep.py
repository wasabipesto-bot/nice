"""T5 (round-2 Section 7, Test D): g = 9 family, 9 | m, x = 3r with x^3 = p m + 27t (t = +-1), gcd(x^2, m) = 9.
h = gcd(p, 27, m), N = m/h, a = 27t/h, s = p/h.  For odd divisors D of N with m >= 2700 D^2 and gcd(a, N/D) = 1:
every wall S = 2w + 1 with a w + s = 0 (mod N/D), S in a window; pairs ((S-d)/2, (S+d)/2) for d = D and d = 17D.
Checks: (i) q equality mod N for both pairs (the wall rule); (ii) claim: at least one of the two pairs has equal digits D(k).
Also reports the distribution of h and the longest distinct cube run (positions -2m/h .. 2m/h) against N/D + 17D + 1 (D = 1)."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from t1_transverse import Dk
from math import gcd
from collections import Counter
lo, hi = int(sys.argv[1]), int(sys.argv[2])
hs = Counter(); walls = qfail = nocoll = 0; runchk = [0, 0]; worst = 0
for b in range(lo, hi+1):
    m = b-1
    if m % 9: continue
    for x in range(3, m, 3):
        X = x**3; p = (X - 27) // m if (X - 27) % m == 0 else None
        if p is not None: t = 1
        elif (X + 27) % m == 0: t = -1; p = (X + 27)//m
        else: continue
        if gcd(x*x, m) != 9: continue
        h = gcd(gcd(p, 27), m); N = m//h; a = 27*t//h; s = p//h; hs[h] += 1
        def q(k): return a*(k*(k-1)//2) + s*k
        for D in [d for d in range(1, N+1, 2) if N % d == 0 and m >= 2700*d*d]:
            if gcd(a, N//D) != 1: continue
            mod = N//D; w0 = (-s * pow(a, -1, mod)) % mod
            for i in range(0, 6):
                w = w0 + i*mod; S = 2*w + 1; walls += 1; coll = False
                for d in (D, 17*D):
                    k1, k2 = (S+d)//2, (S-d)//2
                    if (q(k1) - q(k2)) % N: qfail += 1
                    if Dk(b, X, k1) == Dk(b, X, k2): coll = True
                if not coll: nocoll += 1
        # run bound with D = 1
        seq = [Dk(b, X, k) for k in range(-2*N, 2*N)]
        last = {}; st = 0; best = 0
        for i_, v_ in enumerate(seq):
            if v_ in last and last[v_] >= st: st = last[v_]+1
            last[v_] = i_; best = max(best, i_-st+1)
        runchk[1] += 1
        if gcd(a, N) == 1 and best > N + 17 + 1: runchk[0] += 1
        worst = max(worst, best/m)
print(f"bases {lo}-{hi}: g=9 family digits by h: {dict(hs)}; walls tested {walls}; wall-rule q failures {qfail}; walls with neither pair colliding {nocoll}; runs over bound N+18: {runchk[0]}/{runchk[1]}; longest run/m {worst:.4f}")
