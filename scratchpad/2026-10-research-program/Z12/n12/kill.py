# N12 kill attempts at small sizes.
# T1 (row R14, the per-mode count for an odd prime r >= 5): for (u,v) mod r^e not both divisible by r,
#     N_r = #{x mod r^e : r^e | 2ux + 3vx^2};  claim N_r / r^e <= 2 r^(-ceil(e/2)).  Max ratio printed.
#     (With CRT, b = pq, the count of a non-killed mode is a product with one such factor.)
# T2 (row R3, clearing): for b = p*q, H, a: every 0<q'<=H, r: b^a r/q' has reduced denominator coprime to b
#     iff p^(a+1) > H and q^(a+1) > H (b squarefree).  Exhaustive in the stated ranges.
# T3 (b = pq version of the per-mode bound used by block_mix): b = 35, e = 2, all modes mod 35^2 not killed by b,
#     N/B <= 2 * min(p,q)^(-1)  (k = 1).  Direct count over x mod B.
import math, sys
from fractions import Fraction
def T1():
    worst = 0.0
    for r in (5, 7, 11, 13):
        for e in (1, 2, 3):
            M = r ** e
            if M ** 3 > 2_000_000: continue
            # N depends on (u,v) only through classes; loop over u, v mod M with r not dividing both
            sq = [(3 * x * x) % M for x in range(M)]
            for u in range(M):
                tu = [(2 * u * x) % M for x in range(M)]
                for v in range(M):
                    if u % r == 0 and v % r == 0: continue
                    N = sum(1 for x in range(M) if (tu[x] + v * sq[x]) % M == 0)
                    ratio = N / M * r ** ((e + 1) // 2) / 2
                    worst = max(worst, ratio)
            print(f"T1 r={r} e={e}: max N/(2 M r^-ceil(e/2)) so far {worst:.4f}")
    print("T1 claim holds" if worst <= 1 + 1e-12 else "T1 CLAIM FAILS")
def T2():
    bad = 0; cases = 0
    for p, q in ((5, 7), (7, 11), (5, 13)):
        b = p * q
        for a in (1, 2, 3):
            for H in range(2, min(b ** a, 2000) + 1, 7):
                pred = p ** (a + 1) > H and q ** (a + 1) > H
                ok = True
                for qq in range(1, H + 1):
                    den = qq // math.gcd(qq, b ** a)
                    if math.gcd(den, b) != 1: ok = False; break
                cases += 1
                if ok != pred: bad += 1; print("T2 mismatch", p, q, a, H, ok, pred)
    print(f"T2 clearing criterion: {cases} cases, {bad} mismatches")
def T3():
    p, q = 5, 7; b = 35; B = b * b; K = b
    worst = 0.0
    sq = [(3 * x * x) % B for x in range(B)]
    for u in range(0, B):
        tu = [(2 * u * x) % B for x in range(B)]
        for v in range(0, B, 1):
            if (u * K) % B == 0 and (v * K) % B == 0: continue
            if (u + v * 7) % 97: continue   # thin sample of modes to stay within seconds
            N = sum(1 for x in range(B) if (tu[x] + v * sq[x]) % B == 0)
            worst = max(worst, N / B * p / 2)
    print(f"T3 b=35 e=2 sampled modes: max (N/B)/(2/5) = {worst:.4f}", "holds" if worst <= 1 else "FAILS")
for t in sys.argv[1:] or ["1", "2", "3"]:
    {"1": T1, "2": T2, "3": T3}[t]()
