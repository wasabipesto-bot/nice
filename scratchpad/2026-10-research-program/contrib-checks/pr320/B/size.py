#!/usr/bin/env python3
"""PR 320 referee B: the size of 4^i * C0 * b^(-gamma i/2) under the record's hypotheses (80-digit Decimal).

Range (as printed in `redraw`/`paired`): b >= 2, c, gamma > 0, 100 gamma < min(c, 1 - 4c),
ceil(100/gamma) <= i <= d <= floor(b/10), N >= b^((1-c+6 gamma) d).
min(c, 1-4c) <= 1/5 (at c = 1/5), so gamma < 1/500 strictly; ceil(100/gamma) >= 50001; b >= 500010.
"""
from decimal import Decimal as Dm, getcontext
getcontext().prec = 80

def pi_dec():
    # Machin: pi = 16 atan(1/5) - 4 atan(1/239)
    def atan_inv(x):
        x = Dm(x); term = 1 / x; s = term; x2 = x * x; k = 1; sign = -1
        while True:
            term /= x2
            t = term / (2 * k + 1)
            if t < Dm(10) ** (-85):
                break
            s += sign * t; sign = -sign; k += 1
        return s
    return 16 * atan_inv(5) - 4 * atan_inv(239)

PI = pi_dec()
C0 = Dm(96) + 40 * PI + 72 * PI * PI + (16 * PI * PI + 1024 * PI + 837).sqrt()
L10 = lambda x: Dm(x).ln() / Dm(10).ln()
print("pi =", str(PI)[:50])
print("C0 = 96 + 40pi + 72pi^2 + sqrt(16pi^2 + 1024pi + 837) =", str(C0)[:40])
print("  check: (64+36pi^2) + (32+40pi+36pi^2) + sqrt(...) =",
      str((64 + 36 * PI * PI) + (32 + 40 * PI + 36 * PI * PI) + (16 * PI * PI + 1024 * PI + 837).sqrt())[:40])
print("log10 C0 =", str(L10(C0))[:30])

def log10_bound(b, i, g):
    return L10(C0) + i * L10(4) - (g * i / 2) * L10(b)

# smallest admissible point
b, i = 500010, 50001
gmin = Dm(100) / Dm(50001)          # ceil(100/g) <= 50001  <=>  g >= 100/50001
gsup = Dm(1) / Dm(500)
print("\nsmallest admissible point b = 500010, i = d = 50001; gamma in [100/50001, 1/500), c near 1/5")
print("  admissible c at gamma = 100/50001: (", str(100 * gmin)[:22], ",", str((1 - 100 * gmin) / 4)[:22], ")")
for name, g in (("gamma = 100/50001", gmin), ("gamma -> 1/500 (limit)", gsup)):
    lb = log10_bound(b, i, g)
    l318 = L10(C0) - (g * i / 2) * L10(b)
    print("  %s: log10(4^i C0 b^(-gamma i/2)) = %s ; the bound of 318 alone, log10(C0 b^(-gamma i/2)) = %s"
          % (name, str(lb)[:16], str(l318)[:16]))

# crossings
print("\ncrossing: C0 (4 b^(-gamma/2))^i < T")
print("  necessary for every i: b^(gamma/2) > 4, i.e. b > 4^(2/gamma) > 4^1000; log10 4^1000 =", str(1000 * L10(4))[:20])
for T in (2, 1):
    for g, gname in ((gsup, "1/500 (limit)"), (Dm(1) / 1000, "1/1000"), (Dm(1) / 5000, "1/5000")):
        i0 = int((100 / g).to_integral_value(rounding="ROUND_CEILING"))
        if g == gsup:
            i0 = 50001     # for gamma just below 1/500
        # uniform in admissible i (worst i = i0): b > (4 (C0/T)^(1/i0))^(2/g)
        lb = (2 / g) * (L10(4) + L10(C0 / T) / i0)
        print("  T=%d gamma=%s: worst admissible i=%d: need log10 b > %s (b > %s * 4^(2/gamma))"
              % (T, gname, i0, str(lb)[:20], str(Dm(10) ** ((2 / g) * L10(C0 / T) / i0))[:10]))
print("  for large admissible i (i <= b/10 ~ 1e601) the factor (C0/T)^(2/(gamma i)) tends to 1: infimum over the")
print("  whole range of the b where the bound is < T is 4^1000 = 10^%s (not attained, gamma < 1/500 strictly)" % str(1000 * L10(4))[:12])

# below the crossing
print("\nbelow the crossing: at b = 10^600, gamma -> 1/500, i = 50001: log10 bound =", str(log10_bound(Dm(10) ** 600, 50001, gsup))[:14])
print("  and it grows with i there (4 b^(-gamma/2) > 1): log10 of 4 b^(-gamma/2) at b=10^600 =", str(L10(4) - gsup / 2 * 600)[:14])

# record's own cost after division by p_i >= 4^(-i): 16^i b^(-gamma i/2) summable iff b^(gamma/2) > 16
print("\nrecord's recursion: 16^i b^(-gamma i/2) decays iff b > 16^(2/gamma) > 16^1000 = 10^%s" % str(1000 * L10(16))[:12])
print("DONE")
