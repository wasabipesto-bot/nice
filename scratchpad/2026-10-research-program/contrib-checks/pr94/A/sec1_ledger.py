"""PR 94 §1 (small squares): the final inequality in exact rational arithmetic, with rigorous
bounds for pi, sin and square roots. Referee A's own code."""
from fractions import Fraction as Fr
from math import isqrt

w = Fr(24, 1000); a = Fr(499, 1000)
PI_LO, PI_HI = Fr(314159265, 10**8), Fr(314159266, 10**8)

def sqrt_lo(q):  # rational lower bound for sqrt(q)
    s = 10**12
    return Fr(isqrt(q.numerator * s * s // q.denominator), s)
def sqrt_hi(q):
    return sqrt_lo(q) + Fr(1, 10**12)

# geometry checks, every d with 1 <= |d| <= 5
for d in range(1, 6):
    assert a + d * w < 1                      # G(0,0) = 1
    assert 1 / w + d / a < 53                 # 1 - 53 s lower bound
# tail constant: (2/3) Sum_{|n|>=B} W <= 53/(4B)  and 1 - 1/pi > 2/3
assert 1 - 1 / PI_LO > Fr(2, 3)
assert Fr(53, 4) * Fr(3, 2) <= 20

# H(1) = sin^2(pi a)/(pi^2 a);  sin(pi a) = cos(.001 pi) >= 1 - (.001 pi)^2/2
cos_lo = 1 - (Fr(1, 1000) * PI_HI) ** 2 / 2
H1_lo = cos_lo ** 2 / (PI_HI ** 2 * a)
print("H(1) >=", float(H1_lo), " (> .20:", H1_lo > Fr(1, 5), ")")
# Sum_xi H(xi) = 1 exactly (Poisson / periodic tent at 0, a < 1): used as equality.

def margin(m, t0=21, verbose=False):
    E = -(-m // 10); T = (E - 5) // 2
    assert 2 * T - 1 <= E - 6
    # n != 0 : r >= T  -> sqrt(r)/T <= sqrt(m)/T
    S = sqrt_hi(Fr(m)) / T
    c4 = 1 / (4 * sqrt_lo(Fr(T)))
    assert c4 <= S
    # largest B0 with sqrt(B0/m) + c4 <= S  (then |n| <= B0 costs at most S)
    B0 = 0
    while sqrt_hi(Fr(B0 + 1, m)) + c4 <= S:
        B0 += 1
    # |n| > B0: cost <= S + sqrt(|n|/m); Sum_{|n|>B0} W sqrt|n| <= sqrt(B0)*20/(B0+1) + 20/sqrt(B0)
    tail = (sqrt_hi(Fr(B0)) * Fr(20, B0 + 1) + 20 / sqrt_lo(Fr(B0))) / sqrt_lo(Fr(m))
    cost_n = S + tail           # Sum_{n != 0} W <= 1
    # n = 0, xi = +-1: Fejer bound (m/(2 t0 T))^2
    Dmax = (Fr(m) / (2 * t0 * T)) ** 2
    if Dmax > 1: Dmax = Fr(1)
    cost_0 = w * (1 - a - 2 * (1 - Dmax) * H1_lo)
    main = w * a
    if verbose:
        print(f"m={m} T={T} S={float(S):.8f} B0={B0} tail={float(tail):.3e} cost_n={float(cost_n):.7f}"
              f" Dmax={float(Dmax):.5f} cost0={float(cost_0):.7f} main={float(main):.6f}"
              f" margin={float(main - cost_0 - cost_n):.7f}")
    return main - cost_0 - cost_n

mg = margin(16_000_000, verbose=True)
print("margin at M (exact rational lower bound):", mg, float(mg), "positive:", mg > 0)
# the text's figures
S_text = Fr(4000, 799997)
print("text: sqrt(324/M)+1/(4 sqrt 799997) <= S :", Fr(18, 4000) + 1 / (4 * sqrt_lo(Fr(799997))) <= S_text)
print("text: S + [18*20/324 + 20/18]/4000 =", float(S_text + (Fr(360, 324) + Fr(20, 18)) / 4000), "< .00556:",
      S_text + (Fr(360, 324) + Fr(20, 18)) / 4000 < Fr(556, 100000))
print("text: (M/(42*799997))^2 =", float((Fr(16_000_000, 42 * 799997)) ** 2))
print("text: w(2a-1+.308) =", float(w * (2 * a - 1 + Fr(308, 1000))))
# smallest t0 that still works at M
for t0 in range(1, 22):
    if margin(16_000_000, t0) > 0:
        print("smallest t0 with positive margin at M:", t0); break
# smallest m at which the ledger (t0 = 21) still holds: bisection on a monotone-looking function, then confirm
lo, hi = 10**5, 16_000_000
while hi - lo > 1000:
    mid = (lo + hi) // 2
    if margin(mid) > 0: hi = mid
    else: lo = mid
print("ledger (t0=21) first fails near m =", lo, "-", hi, [float(margin(v)) for v in (lo, hi)])
for m in (16_000_000, 10**8, 10**9 - 1):
    margin(m, verbose=True)
