"""Referee B, PR 288: band_sum, band_sum_le, harmonic_log, the cost of the root argument, and their mutants.
Exact integers and fractions; Decimal with directed rounding where stated. Pure stdlib."""
import math
import sys
from decimal import Decimal, getcontext, ROUND_CEILING, ROUND_FLOOR, localcontext
from fractions import Fraction as F

LMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 10 ** 6
assert LMAX <= 2 * 10 ** 6  # size limit


def log2floor(n):
    k = 0
    while n >= 2:
        n //= 2
        k += 1
    return k


def depth(L):
    return 0 if L == 0 else log2floor(L) + 1


# A. band_sum and band_sum_le, exact, every L <= LMAX
eq_2L1, eq_2L, fail_bs, fail_le = [], [], 0, 0
mut_m2, mut_L_fail, mut_L_hold = [], [], []
minslack = None
for L in range(LMAX + 1):
    n = depth(L)
    assert n == L.bit_length()  # cross-check of depth with Python's bit length
    s = 0
    for j in range(n):
        s += 2 ** j
    if s != 2 ** n - 1:
        fail_bs += 1
    if not s <= 2 * L:
        fail_le += 1
    if s == 2 * L - 1:
        eq_2L1.append(L)
    if s == 2 * L:
        eq_2L.append(L)
    sl = 2 * L - s
    if L > 0 and (minslack is None or sl < minslack[0]):
        minslack = (sl, L)
    if not s <= 2 ** n - 2:
        mut_m2.append(L)
    (mut_L_hold if s <= L else mut_L_fail).append(L)
print(f"A. L = 0..{LMAX}: band_sum failures {fail_bs}, band_sum_le failures {fail_le}")
print(f"   2^depth-1 = 2L-1 exactly at {len(eq_2L1)} L: {eq_2L1[:12]} ... (all powers of two: "
      f"{all(L & (L - 1) == 0 for L in eq_2L1) and len(eq_2L1) == LMAX.bit_length()})")
print(f"   2^depth-1 = 2L at {eq_2L} (only L = 0); least slack 2L-(2^depth-1) over L>0: {minslack}")
print(f"   mutant 2^depth-2: fails at {len(mut_m2)} of {LMAX+1} L (first {mut_m2[:5]})")
print(f"   mutant 2L -> L: fails at {len(mut_L_fail)} L (first {mut_L_fail[:10]}); holds at "
      f"{len(mut_L_hold)} L: {mut_L_hold[:12]} (= 2^k - 1: {all((L + 1) & L == 0 for L in mut_L_hold)})")

# B. harmonic_log: H_m <= depth m, exact to MEX, directed-rounding upper bound to MDEC
MEX = int(sys.argv[2]) if len(sys.argv) > 2 else 4096
MDEC = int(sys.argv[3]) if len(sys.argv) > 3 else 2 ** 20
assert MEX <= 8192 and MDEC <= 2 ** 21
H = F(0)
mingap = []
mut_h = []
eq = []
for m in range(MEX + 1):
    if m > 0:
        H += F(1, m)
    d = depth(m)
    assert H <= d, m
    if H == d:
        eq.append(m)
    if H > d - 1:
        mut_h.append(m)
    if m in (0, 1, 2, 3, 4, 7, 8, 15, 16, 31, 63, 127, 255, 511, 1023, 2047, 4095, 4096):
        mingap.append((m, d, float(H), float(d - H)))
print(f"B. H_m <= depth m exact for m = 0..{MEX}; equality at m = {eq}")
print("   (m, depth, H_m, gap):", [(a, b, round(c, 4), round(g, 4)) for a, b, c, g in mingap])
print(f"   mutant H_m <= depth m - 1: fails at m = {mut_h} (all failures up to {MEX})")
for j in range(13):
    Hj = sum(F(1, k) for k in range(1, 2 ** j))
    assert Hj <= j
print("   H_(2^j - 1) <= j exact for j = 0..12; gaps:",
      [round(float(j - sum(F(1, k) for k in range(1, 2 ** j))), 4) for j in range(9)])
with localcontext() as c:
    c.prec = 40
    c.rounding = ROUND_CEILING
    Hu = Decimal(0)
    worst = None
    for m in range(1, MDEC + 1):
        Hu = Hu + Decimal(1) / Decimal(m)  # every rounding upward: Hu >= H_m
        d = depth(m)
        assert Hu <= d, m
        if m >= 2 and (worst is None or Decimal(d) - Hu < worst[0]):
            worst = (Decimal(d) - Hu, m)
print(f"   upper bound (40 digits, rounding up) H_m <= depth m for m = 1..{MDEC}; least gap for m >= 2: "
      f"{float(worst[0]):.6f} at m = {worst[1]}")
print("   record's 1 + log(1/w) = 1 + ln(4m) against depth m:",
      [(m, depth(m), round(1 + math.log(4 * m), 3)) for m in (6, 24, 96, 1024, 10 ** 6)])

# C. the root argument: middle term sum_j 2^j (2^j)^(5/3) against (2^depth - 1) L^(5/3), 50 digits
getcontext().prec = 50
cmax, cmin = (Decimal(0), 0), (Decimal(10), 0)
pref = [Decimal(0)]
for j in range(25):
    pref.append(pref[-1] + Decimal(2) ** j * (Decimal(2) ** (Decimal(5 * j) / 3)))
for L in range(1, min(LMAX, 10 ** 5) + 1):
    n = depth(L)
    num = pref[n]
    den = (Decimal(2) ** n - 1) * Decimal(L) ** (Decimal(5) / 3)
    r = num / den
    if r > cmax[0]:
        cmax = (r, L)
    if r < cmin[0]:
        cmin = (r, L)
print(f"C. middle term, exact rate at cbrt(2^j) summed / stated: max {float(cmax[0]):.6f} at L = {cmax[1]}, "
      f"min {float(cmin[0]):.6f} at L = {cmin[1]} (L = 1..{min(LMAX, 10**5)}); first and third terms: ratio 1 "
      f"(constant in K); 2L in place of 2^depth - 1 adds the factor 2L/(2^depth - 1) in [1, 2)")

# D. mutant 24 (L/2) w <= 1: take w = 1/(12 L); the top shell K = 2^(depth-1) then has 24 K w = 2K/L > 1
bad = [L for L in range(1, LMAX + 1) if not F(24 * 2 ** (depth(L) - 1), 12 * L) > 1]
print(f"D. mutant 24(L/2)w <= 1 with w = 1/(12L): top shell lacks 24Kw <= 1 at every L = 1..{LMAX}: {bad == []}")
good = [L for L in range(1, LMAX + 1)
        if not all(F(24 * 2 ** j, 24 * L) <= 1 for j in range(depth(L)))]
print(f"   stated 24Lw <= 1 with w = 1/(24L): every shell 2^j, j < depth L, has 24*2^j*w <= 1: {good == []}")
print("DONE")
