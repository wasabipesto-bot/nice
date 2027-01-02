"""T4: exact integer / rational arithmetic for points (a)-(d) and question (ii); no floating point except
where marked (harmonic numbers, printed only as comparisons with a stated direction)."""
from fractions import Fraction as F
from math import isqrt


def first(pred, start=1, stop=10**6):
    for x in range(start, stop):
        if pred(x):
            return x
    return None


print("(a) block constant: my bound via `pair` for all off-diagonal pairs vs the contributed 7BL^3 (per B):")
print("    off(L) = (20/pi)(L^2 H_(L^2-1) - L^2 + 1) [per B, |h| = 1], diag <= n L^2 <= B L^2")
from math import pi, log
for L in (1, 2, 3, 4, 9, 10, 32, 1024):
    N = L * L
    Hn = sum(1.0 / d for d in range(1, N)) if N < 10**6 else log(N - 1) + 0.5772156649 + 1 / (2 * (N - 1))
    off = 20 / pi * (N * Hn - N + 1)
    print(f"    L={L}: off {off:.6g} + diag {N} = {off+N:.6g}  vs 7L^3 = {7*L**3}  ratio {7*L**3/(off+N):.3g}")
print("    contributed route: near band (<= 2L - 1 entries per row, each <= n <= B) + far (<= L^2 entries, each")
print("    <= 10B/(pi|h|L) <= 5B/L): row <= 2BL + 5BL = 7BL; times L^2 rows = 7BL^3.")

print("(b) weighted: |I| <= 2(H + sum_k |S_k|) => |I|^2 <= 8H^2 + 8 K sum_k |S_k|^2; sum_j => 8nL^4 + 8K^2 7BL^3 = 8nL^4 + 56K^2BL^3")

print("(c) power_scale: L = D^2: L*(8nL^4 + 56K^2BL^3) = 8nL^5 + 56 B (K L^2)^2 L^0 ... check exactly on a grid:")
bad = 0
for D in (32, 33, 40, 64):
    for b in (D**5, D**5 + 1, 2 * D**5, 3 * D**5 + 7):
        L = D * D
        K = b // (L * L)
        for B in (F(b), F(b) + F(1, 3), F(5 * b, 4)):
            n = int(B - B / 8)              # largest n with B/8 + n <= B when A = B/8
            lhs = L * (8 * n * L**4 + 56 * K * K * B * L**3)
            if not (lhs <= 64 * B * b * b):
                bad += 1
            assert 32 * D**4 <= B          # Data.small at |h| = 1, D = 32|h| at most D
print(f"    8nD^10 + 56K^2 B D^8 <= 64 B b^2 on {4*4*3} grid points: failures {bad}")

print("(d) parent-dependent masks, b = B = D^5, A = B/8, n = floor(7B/8), h = 1:")
cplx = first(lambda D: D * D * (7 * D**5 // 8) > 64 * D**5)
quad = first(lambda D: F(D * D * (7 * D**5 // 8), 32) > 64 * D**5)
print(f"    complex (P_j = b): first D with D^2 n b^2 > 64 B b^2: D = {cplx}")
print(f"    quadrant (P_j^2 >= b^2/32, a lower bound): first D with D^2 n b^2/32 > 64 B b^2: D = {quad}")
for D in (32, 64):
    B = D**5
    n = 7 * B // 8
    print(f"    D={D}: complex D^2 n/(64B) = {F(D*D*n, 64*B)} = {D*D*n/(64*B):.4f}; "
          f"quadrant D^2 n/(32*64B) = {D*D*n/(32*64*B):.4f}")
print("    (both D = 9 and D = 49 lie outside or inside the hypotheses: power_scale needs D >= 32|h| >= 32)")

print("(ii) from which size each statement says more than the trivial bound:")
# power_scale (i): sum P_j^2 <= n b^2 trivially; nontrivial iff 64B/D^2 < n
D = 32
b = D**5
print(f"    power_scale: D >= 32, b >= 32^5 = {b}; at D = 32, b = B = 2^25: nontrivial iff n > 64B/D^2 = B/16 = {b//16};"
      f" n <= 7B/8 = {7*b//8}; terms n*b >= {(b//16+1)*b:.3e}")
# clause (ii): nontrivial iff 64B/(D^2 eps^2) < n i.e. eps^2 > 64B/(D^2 n) >= 64*8/(7*D^2)
print(f"    clause (ii) at D = 32: nontrivial only for eps > sqrt(64*8/(7*1024)) = {(64*8/(7*1024))**0.5:.4f}")
# whole: 7BL^3 < n L^4 with n <= 7B/8 (n integer): L > 7B/n >= 8
Lw = first(lambda L: 7 * L**3 * 8 < 7 * L**4)
print(f"    whole/segment: nontrivial iff n L > 7B; with n <= 7B/8: L >= {Lw} (L = 9: needs n > 7B/9); "
      f"smallest: L = 9, B = 32*81 = 2592, n >= {7*2592//9+1}, b >= 81")
# weighted: 8nL^4 + 56K^2BL^3 < n b^2, n = 7B/8 best: 8L^4 + 64K^2L^3 < b^2 with b < (K+1)L^2
best = None
for L in range(1, 200):
    for K in range(1, 200):
        bmax = (K + 1) * L * L - 1
        if 8 * L**4 + 64 * K * K * L**3 < bmax * bmax:
            Bm = 32 * L * L
            cost = (7 * Bm // 8) * bmax
            bmin = first(lambda bb: 8 * L**4 + 64 * K * K * L**3 < bb * bb, K * L * L, bmax + 1)
            if best is None or L < best[0]:
                best = (L, K, bmin, Bm)
            break
    if best:
        break
L, K, bmin, Bm = best
print(f"    weighted: nontrivial from L = {L} (K = {K}, b >= {bmin}, B >= {Bm}, n ~ 7B/8 = {7*Bm//8}); "
      f"exhaustive cut search ~ n*b*log b = {7*Bm//8*bmin:.2e} terms")
Ls = first(lambda L: 7 * L > 8 * 64)    # L n > 64 B with n <= 7B/8
print(f"    saving/maximal: nontrivial iff L n > 64B: L >= {Ls}, L^5 <= b^2 => b >= {isqrt(Ls**5)+1}, "
      f"B >= 32 L^2 = {32*Ls*Ls}")

print("mutant q = 1 (h = 1, A integer, w = 1: every phase an integer, P_j = b exactly):")
D = 32
B = b = D**5
n = 7 * B // 8
print(f"    power_scale: D^2 n b^2 / (64 B b^2) = {F(D*D*n, 64*B)} > 1: FAILS at D = 32")
L = first(lambda L: L * (7 * (32 * L * L) // 8) > 64 * 32 * L * L)
Bq = 32 * L * L
print(f"    saving: first L with L n b^2 > 64 B b^2 at B = 32L^2, n = 7B/8: L = {L} (B = {Bq}, b >= {isqrt(L**5)+1})")
