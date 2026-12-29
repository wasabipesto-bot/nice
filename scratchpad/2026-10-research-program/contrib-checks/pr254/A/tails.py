# Referee A, PR 254: exact hypergeometric tails against (199/200)^floor(p/1000), and mutants.
# X = |D_J ∩ W|, W a uniform k-subset of C (|C| = N), |D_J| = n. Exact integers: tail * 200^t vs C(N,k) * 199^t.
import math, sys
from fractions import Fraction

def tail_lo(N, n, k, thr_num, thr_den, p):
    # sum over x with thr_den*x < thr_num*p  (X < thr*p)
    xmax = (thr_num * p - 1) // thr_den
    return sum(math.comb(n, x) * math.comb(N - n, k - x) for x in range(0, min(xmax, n, k) + 1) if k - x <= N - n)

def tail_hi(N, n, k, thr_num, thr_den, p):
    # X > thr*p  = total - (X <= thr*p)
    xmax = (thr_num * p) // thr_den
    low = sum(math.comb(n, x) * math.comb(N - n, k - x) for x in range(0, min(xmax, n, k) + 1) if k - x <= N - n)
    return math.comb(N, k) - low

def lg(x):  # log10 of positive big int
    bl = x.bit_length()
    if bl <= 900: return math.log10(x)
    return math.log10(x >> (bl - 900)) + (bl - 900) * math.log10(2)

print("p  N/p  n  k  | lower: log10 P[X<.03p]  log10 bound  ok | upper: log10 P[X>.056p] ok | mutant .05: log10 P[X<.05p] ok?")
for p, Nmuls in ((1000,(8,40)), (2000,(8,40)), (5000,(8,)), (10000,(8,))):
    t = p // 1000
    for Nmul in Nmuls:
        N = Nmul * p
        nlo = -(-798 * p // 1000); nhi = 802 * p // 1000
        klo = -(-50 * N // 1000); khi = 64 * N // 1000
        tot_lo = math.comb(N, klo); tot_hi = math.comb(N, khi)
        Llo = tail_lo(N, nlo, klo, 30, 1000, p)
        Uhi = tail_hi(N, nhi, khi, 56, 1000, p)
        M05 = tail_lo(N, nlo, klo, 50, 1000, p)
        ok_lo = Llo * 200**t <= tot_lo * 199**t
        ok_hi = Uhi * 200**t <= tot_hi * 199**t
        ok_m = M05 * 200**t <= tot_lo * 199**t
        # other mutants (must they fail as inequalities?)
        t100 = p // 100
        m_p100 = (Llo * 200**t100 <= tot_lo * 199**t100) and (Uhi * 200**t100 <= tot_hi * 199**t100)
        m_99 = (Llo * 100**t <= tot_lo * 99**t) and (Uhi * 100**t <= tot_hi * 99**t)
        bnd = t * math.log10(199/200)
        print(f"{p} {Nmul} {nlo}/{nhi} {klo}/{khi} | {lg(Llo)-lg(tot_lo) if Llo else float('-inf'):.2f} {bnd:.4f} {ok_lo} | "
              f"{lg(Uhi)-lg(tot_hi) if Uhi else float('-inf'):.2f} {ok_hi} | {lg(M05)-lg(tot_lo):.4f} {ok_m} | "
              f"mutant floor(p/100) holds: {m_p100}; mutant 99/100 holds: {m_99}", flush=True)
