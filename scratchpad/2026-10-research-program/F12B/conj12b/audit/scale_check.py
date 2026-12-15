# Auditor's independent check of the scale facts of F12B.Scale (stdlib only; never evaluates 10^(10^9)).
from fractions import Fraction as F

E = 10**9            # the exponent of the numeral
K = 8 * 10**6        # Tsc^(2*10^6) = LL^(8*10^6)
out = []
def say(s): out.append(s); print(s)

# 1. log2(10) bounds, rigorous, from integer comparisons 2^p < 10^q < 2^(p+1)
q = 10**4
p = (10**q).bit_length() - 1          # 2^p <= 10^q < 2^(p+1)
assert 2**p <= 10**q < 2**(p + 1)
lo, hi = F(p, q), F(p + 1, q)          # lo <= log2 10 < hi
say(f"log2(10) in [{float(lo):.6f}, {float(hi):.6f})  (2^{p} <= 10^{q} < 2^{p+1})")
# m = b - 1 >= 10^E  =>  log2 m >= E*log2(10) >= E*lo ; LL(m) = floor(log2 m)+1
LLmin = (E * lo.numerator) // lo.denominator + 1
say(f"b-1 >= 10^(10^9)  =>  LL(b-1) >= {LLmin}  (package claims >= 3*10^9 = {3*10**9}; via 8^e <= 10^e: >= 3e)")
assert LLmin >= 3 * 10**9
assert 8 <= 10   # LL_large_gen: 2^(3e) = 8^e <= 10^e

# 2. dyadic_aux: (j+1)*8e6 < 2^j for j >= 31, base and ratio
assert (31 + 1) * K < 2**31
for j in range(31, 200):
    assert (j + 1) * K < 2**j
say(f"dyadic_aux base j=31: {(32)*K} < {2**31}; holds for 31<=j<200 (and (j+2)/(j+1) <= 2 for the step)")
# dyadic_pow: x >= 3e9 => Nat.log 2 x >= 31
assert 2**31 <= 3 * 10**9
say(f"Nat.log 2 (3*10^9) = {(3*10**9).bit_length()-1} >= 31")

# 3. dyadic_pow at the minimal LL: L^(8e6) <= 2^(L-1) for L = 3e9, in logs (exact integer form):
#    need 8e6 * log2(L) <= L - 1 ; log2(3e9) < 32
L = 3 * 10**9
assert L < 2**32
say(f"8e6 * log2(3e9) < 8e6*32 = {K*32} <= L-1 = {L-1}: {K*32 <= L-1}")
assert K * 32 <= L - 1

# 4. Big.T_large: 10^36 <= (3e9)^4 ; 400000*LL^3 <= LL^4 iff LL >= 4e5
assert 10**36 <= (3 * 10**9)**4
assert 400000 <= 3 * 10**9
say(f"(3e9)^4 = {(3*10**9)**4} >= 10^36; 400000 <= 3e9")

# 5. Big.large: 10^36 <= T <= T^(2e6) <= b-1 (T >= 1);  Big.pow_le: T^k <= T^(2e6) for k <= 2e6, T >= 1.
say("Big.large / Big.pow_le: monotonicity only (T >= 10^36 >= 1)")

# 6. the threshold for which Big holds: Big b <=> LL(b-1) >= 3e9 <=> b-1 >= 2^(3e9-1)
#    compare with 10^(10^9) in log10: (3e9-1)*log10(2)
l10_2_hi = 1 / lo      # log10(2) = 1/log2(10) <= 1/lo
l10_2_lo = 1 / hi
say(f"Big b iff b-1 >= 2^(3e9-1) ~ 10^({float((3*10**9-1)*l10_2_lo):.6e} .. {float((3*10**9-1)*l10_2_hi):.6e}), below 10^(1e9)")
assert (3 * 10**9 - 1) * l10_2_hi < E

# 7. the largest power of T used: H^401 with H = T^4630 (referee: T^1,856,630) <= T^(2e6)
assert 4630 * 401 <= 2 * 10**6
say(f"4630*401 = {4630*401} <= 2,000,000")

# 8. the exceptional root: base 10 vs threshold, and 69 in base 10
assert 10 < 10**1 + 1
n = 69
d2 = [int(x) for x in str(n**2)]; d3 = [int(x) for x in str(n**3)]
say(f"69^2={n**2}, 69^3={n**3}, digits {sorted(d2+d3)} == range(10): {sorted(d2+d3)==list(range(10))}")
# 69 = [6][9] in base 10: digits little-endian [9,6] = replicate 1 9 ++ replicate 1 6
assert [n % 10, n // 10] == [9, 6]
say("Nat.digits 10 69 = [9, 6] = replicate 1 9 ++ replicate 1 6 (u=1 copy of a=6 on top of v=1 copy of c=9)")

open(__file__.replace('.py', '.out'), 'w').write('\n'.join(out) + '\n')
