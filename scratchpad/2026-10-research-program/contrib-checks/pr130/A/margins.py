# Referee A, PR 130: exact arithmetic of the two sides that meet at 59/10000.
# Python standard library only; Fractions throughout; square roots bounded by integer isqrt.
from fractions import Fraction as F
from math import isqrt
TARGET = F(59, 10000)
M0 = 16_000_000

def L_of(m): return m // 40 - 2          # width
def T_of(m): return m // 20 - 3          # span

def sqrt_up(q):   # rational upper bound for sqrt(q), q a Fraction >= 0, precision 1e-12 relative
    S = 10**12
    n = q.numerator * S * S // q.denominator + 1
    r = isqrt(n)
    if r * r < n: r += 1
    return F(r, S)
def sqrt_lo(q):
    S = 10**12
    n = q.numerator * S * S // q.denominator
    return F(isqrt(n), S)

print("== lower side (multiples of m)")
# L/m is minimised, over m >= M0, at m = 40k+39 with the smallest k (L/m = (k-2)/(40k+39) increases with k)
cands = [(F(L_of(m), m), m) for m in range(M0, M0 + 400)]
lm, marg = min(cands)
print("min L/m over m>=16e6 attained at m =", marg, "L/m =", lm, "=", float(lm))
# monotonicity check of (k-2)/(40k+39) in k: derivative sign = 40k+39 - 40(k-2) = 119 > 0
low_proof = F(239, 1000) * lm
print("proof's constant 0.239*L/m >=", low_proof, "=", float(low_proof))
print("lower margin (proof constant) = 0.239*L/m - 59/10000 >=", low_proof - TARGET, "=", float(low_proof - TARGET))
# The true mean constant of the pairing step: min over the three cases of (1-h/T)(||h beta|| - 1/m)
def mean_cases(m):
    T = T_of(m); inv = F(1, m)
    c1 = (1 - F(1, T)) * (F(3, 10) - inv)
    c2 = (1 - F(2, T)) * (F(2, 5) - inv)
    # case 3: delta in [20/m, 1/5): h = ceil((2/5)/delta) <= (2/5)/delta + 1 <= m/50 + 1 ; ||h beta|| >= 2/5
    hmax = F(m, 50) + 1
    c3 = (1 - hmax / T) * (F(2, 5) - inv)
    return c1, c2, c3, hmax / T
for m in (M0, M0 + 19, M0 + 39, 10**8, 10**12):
    c1, c2, c3, ht = mean_cases(m)
    lo = min(c1, c2, c3)
    print(f"m={m}: case means h=1 {float(c1):.9f}, h=2 {float(c2):.9f}, h=ceil {float(c3):.9f} (h/T<={float(ht):.9f});"
          f" min {float(lo):.9f} >= 239/1000: {lo >= F(239,1000)}; mean*L/m = {float(lo*F(L_of(m),m)):.10f}")
# case 3 bound (1 - (m/50+1)/T)(2/5 - 1/m) with T >= (m-99)/20 ... increases with m: check on a grid of block ends
worst = min(min(mean_cases(m)[:3]) * F(L_of(m), m) for m in range(M0, M0 + 2000))
print("min over m in [16e6, 16e6+2000) of (true mean)*L/m =", float(worst), " margin over 59/10000:", float(worst - TARGET))

print("== upper side (other frequencies)")
up_proof = F(5001, 1000000) + F(61, 17 * 4000)
print("proof's bound 0.005001 + 61/(17*4000) =", up_proof, "=", float(up_proof))
print("upper margin = 59/10000 - bound =", TARGET - up_proof, "=", float(TARGET - up_proof))
# the two case constants that 0.005001 must dominate, maximised over m >= M0
# case r >= T: sqrt(r)/T <= sqrt(m)/T ; over m = 20k+19 blocks sqrt(20k+19)/(k-3) decreases in k (checked on a grid)
vals = []
for m in range(M0, M0 + 400):
    T = T_of(m)
    vals.append((sqrt_up(F(m)) / T, m))
v1, mv1 = max(vals)
print("max sqrt(m)/T for m in [16e6,16e6+400): <=", float(v1), "at m =", mv1, "; <= 5001/1e6:", v1 <= F(5001, 10**6))
for m in (10**8, 10**12):
    print("  m =", m, "sqrt(m)/T <=", float(sqrt_up(F(m)) / T_of(m)))
T0 = T_of(M0)
c2 = F(18, 4000) + 1 / (4 * sqrt_lo(F(T0)))
print("T at m=16e6:", T0, "(Lean uses T >= 799996); sqrt(799996) >=", float(sqrt_lo(F(799996))))
print("case r<T constant 18/4000 + 1/(4 sqrt T) <=", float(c2), "; with 894:", float(F(18, 4000) + F(1, 4 * 894)),
      "<= 5001/1e6:", F(18, 4000) + F(1, 4 * 894) <= F(5001, 10**6))
best_const = max(v1, c2)
up_sharp = best_const + F(61, 17 * 4000)
print("sharper upper (max of the two case constants + 61/68000) =", float(up_sharp), " margin:", float(TARGET - up_sharp))
# telescoping: sum_{j>=0} 61/(18+j)^2 vs 61/17
s = sum(F(61, (18 + j) ** 2) for j in range(2000))
print("partial sum_{j<2000} 61/(18+j)^2 =", float(s), " (< 61/17 =", float(F(61, 17)), ")")
import math
print("exact infinite sum 61*(pi^2/6 - H2_17) =", 61 * (math.pi ** 2 / 6 - sum(1 / k ** 2 for k in range(1, 18))))

print("== the translation estimate constants")
for m in (M0, M0 + 39):
    L = L_of(m)
    print(f"m={m}: L={L}, 41L-m={41*L-m} (>=0 needed), 40L+120-m={40*L+120-m} (>=0), m-40L={m-40*L}, 20T+80-m={20*T_of(m)+80-m}")
print("j/L + 2|d|j/m <= 61 j/m needs m <= 41 L: holds from m >= 4879 (41(m-119)/40 >= m)")
print("== section 1 sizes")
for m in (M0, M0 + 39):
    E = -(-m // 10); L = L_of(m); T = T_of(m)
    print(f"m={m}: E={E}, 4L={4*L} <= E-4={E-4}: {4*L <= E-4}; 2T={2*T} <= E-5={E-5}: {2*T <= E-5}; 2L*10 <= m/2: {20*L <= F(m,2)}")
