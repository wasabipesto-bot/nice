#!/usr/bin/env python3
"""Referee B, PR 322: size of 4^i*C0*b^(-gamma*i/2) against the trivial bound and the main term p_i.
Decimal at 60 digits for C0 and all logarithms of the bound; p_i by an fsum of 2i log1p terms (double precision,
relative error of the sum below 1e-9, far below what the comparison needs)."""
from decimal import Decimal as D, getcontext
import math
getcontext().prec = 60

def pi_dec():
    getcontext().prec += 10
    def arctan_inv(x):
        x = D(x); s = D(0); t = 1 / x; k = 0; x2 = x * x
        while True:
            term = t / (2 * k + 1)
            if term == 0 or abs(term) < D(10) ** (-(getcontext().prec)): break
            s += term if k % 2 == 0 else -term
            t /= x2; k += 1
        return s
    p = 16 * arctan_inv(5) - 4 * arctan_inv(239)
    getcontext().prec -= 10
    return +p

PI = pi_dec()
C0 = 96 + 40 * PI + 72 * PI ** 2 + (16 * PI ** 2 + 1024 * PI + 837).sqrt()
L10 = lambda x: D(x).ln() / D(10).ln()
print("pi =", PI)
print("C0 = 96+40pi+72pi^2+sqrt(16pi^2+1024pi+837) =", C0)
print("check: (64+36pi^2)+(32+40pi+36pi^2) =", (64 + 36 * PI ** 2) + (32 + 40 * PI + 36 * PI ** 2), "= 96+40pi+72pi^2 =", 96 + 40 * PI + 72 * PI ** 2)

# range: 100*gamma < min(c,1-4c) <= 1/5  =>  gamma < 1/500; i >= ceil(100/gamma) >= 50001; b >= 10*d >= 10*i
print("max over c of min(c,1-4c) = 1/5 at c = 1/5; gamma < 1/500 strictly; smallest i = 50001 (100/gamma in (50000,50001]); smallest b = 500010")

def log10_bound(b_log10, i, gi):  # log10 of 4^i*C0*b^(-gamma*i/2), gi = gamma*i
    return i * L10(4) + L10(C0) - gi / 2 * b_log10

# crossing: bound < T  <=>  log10 b > (2/gamma)*(log10 4 + (log10 C0 - log10 T)/i)
for T in (1, 2):
    for (gam, i) in [(D(100) / D(50001), 50001), (D(1) / 501, 50100), (D(1) / 1000, 100000), (D(1) / 10000, 1000000)]:
        lb = (2 / gam) * (L10(4) + (L10(C0) - L10(T)) / i)
        print(f"crossing for trivial bound {T}: gamma={float(gam):.9g}, i={i}: bound < {T} iff log10 b > {lb:.6f}"
              f"  (16^(1/gamma) alone: {float(L10(16) / gam):.6f})")
print("infimum over the whole range (gamma -> 1/500, i -> infinity): log10 b > 1000*log10 4 =", 1000 * L10(4))

def log10_p(b, z, i):
    if z < 2 * i: return None
    s = math.fsum(math.log1p(-k / b) if k < z else float('-inf') for k in range(0, 2 * i))
    s += math.fsum(math.log(z / b) for _ in range(0)) if False else 0
    # p_i = prod_{k<2i} (z-k)/b = prod (z/b)(1 - k/z)
    s = 2 * i * math.log(z / b) + math.fsum(math.log1p(-k / z) for k in range(2 * i))
    return s / math.log(10)

# smallest admissible point
b, i = 500010, 50001
gi = D(100)  # gamma*i >= 100 at the smallest point; gamma*i in [100, 100.002)
lbd = log10_bound(L10(b), i, gi)
print(f"\nsmallest admissible point b={b}, i={i}, gamma*i=100 (the largest admissible gamma*i there is < 100.002):")
print(f"  log10(4^i*C0*b^(-gamma i/2)) = {lbd:.4f}")
for z in (b, math.ceil(3 * b / 4)):
    lp = log10_p(b, z, i)
    print(f"  z={z}: log10 p_i = {lp:.4f};  log10(bound/p_i) = {float(lbd) - lp:.4f}")
print(f"  record's p_i >= 4^(-i): log10 4^(-i) = {-i * math.log10(4):.4f}")

# a point above the crossing
gam = D(1) / 501; i = 50100; gi = gam * i
for bl in (D("603.4"), D("700"), D("1300")):
    lbd = log10_bound(bl, i, gi)
    print(f"\npoint above crossing: gamma=1/501 (c=1/5 admissible: 100/501 < 1/5), i={i} (gamma*i={gi}), b=10^{bl}:")
    print(f"  log10 bound = {lbd:.4f}")
    # p_i for z=b and z=ceil(3b/4) with b=10^bl: use the expansion log p = 2i log(z/b) + sum log1p(-k/z), k/z <= 2i/b tiny
    for frac, name in ((1, "z=b"), (0.75, "z=3b/4")):
        lz_over_b = math.log10(frac)
        # sum_{k<2i} log1p(-k/z) ~ -(2i)^2/(2z): negligible at b = 10^bl
        lcorr = float(-(D(2 * i) ** 2) / (2 * D(frac) * D(10) ** bl) / D(10).ln())
        lp = 2 * i * lz_over_b + lcorr
        print(f"  {name}: log10 p_i = {lp:.4f}; log10(bound/p_i) = {float(lbd) - lp:.4f}")

# where the error is below the main term, relative: bound/p_i < 1
print("\nrelative to the main term, worst admissible z = 3b/4 and 2i <= b/5: p_i/p_(i-1) >= ((3b/4 - 2i)/b)^2 >= (0.55)^2;")
print("  with p_i >= 4^(-i) (record) the relative error is <= 16^i*C0*b^(-gamma i/2): < 1 iff log10 b > (2/gamma)(log10 16 + log10 C0 / i)")
for (gam, i) in [(D(100) / D(50001), 50001), (D(1) / 501, 50100)]:
    print(f"  gamma={float(gam):.9g}, i={i}: log10 b > {(2 / gam) * (L10(16) + L10(C0) / i):.4f}")
print("  summable over T<i<=d with small total needs 16*b^(-gamma/2) < 1 at least: log10 b > 2*log10(16)/gamma > ", 1000 * L10(16))
