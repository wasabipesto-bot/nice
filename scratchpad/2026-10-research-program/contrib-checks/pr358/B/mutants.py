"""Referee B, PR 358: changes that must fail, each with an exact instance (rationals; heights at 60 digits,
error < 1e-50), or reported as room / not decided."""
from fractions import Fraction as Fr
from decimal import Decimal as D, getcontext
from math import floor, ceil
getcontext().prec = 60
TWO3 = D(2) / D(3)
def dec(f): f = Fr(f); return D(f.numerator) / D(f.denominator)
def height(q, b, x):
    t = dec(Fr(x) / Fr(b))
    return dec(b) * t * t.sqrt() if q == Fr(3, 2) else dec(b) * t ** TWO3
def slope(q, t):
    t = dec(t)
    return D(3) / 2 * t.sqrt() if q == Fr(3, 2) else TWO3 / t ** (D(1) / 3)
def slope_fr_ok(q, t):  # exact decision of 2/3 <= q t^(q-1) <= 1 for rational t
    if q == Fr(3, 2):  # (3/2) sqrt t in [2/3,1]  <=>  t in [16/81, 4/9]
        return Fr(16, 81) <= t <= Fr(4, 9)
    return Fr(8, 27) <= t <= 1  # (2/3) t^(-1/3) in [2/3,1] <=> t in [8/27, 1]
def band(q, u, v):
    return Fr(1, 8) <= u and v <= 1 and v - u >= Fr(1, 10) and slope_fr_ok(q, u) and slope_fr_ok(q, v)
def inward(b, u, v):
    A = ceil(b * u); B = floor(b * v); n = max(B - A, 0)  # natural subtraction as in Lean
    return A, n, (b * u <= A and A + n <= b * v and A < b * u + 1 and b * v < A + n + 1 and n >= 0)
Q1, Q2 = Fr(3, 2), Fr(2, 3)
B1 = (Q1, Fr(1, 4), Fr(4, 9), Fr(1, 8), Fr(8, 27)); B2 = (Q2, Fr(8, 27), Fr(199, 200) ** 3, Fr(4, 9), Fr(199, 200) ** 2)

print("M1 `increment` without +16/b: G(x+1)-G(x) <= slope(x/b).")
b, x = Fr(20), Fr(5)
e = height(Q1, b, x + 1) - height(Q1, b, x) - slope(Q1, x / b)
print(f"   q=3/2, b=20, x=5: excess {e:.3e} > 0 -> FAILS exactly (strict convexity; fails at every x).")
e2 = height(Q2, b, Fr(6) + 1) - height(Q2, b, Fr(6)) - slope(Q2, Fr(6) / b)
print(f"   q=2/3, b=20, x=6: excess {e2:.3e} < 0 -> holds (concave): room on piece 2.")

print("M2 `telescope` with 0 in place of 16 (band 1, b=1000):")
b = Fr(1000); A, n, _ = inward(b, B1[1], B1[2])
s = sum(slope(Q1, Fr(A + i) / b) for i in range(n))
print(f"   G(A+n)-G(A)-sum = {height(Q1,b,A+n)-height(Q1,b,A)-s:.6e} > 0 -> FAILS; constant 1/4 holds here (my bound G'(B)-G'(A) <= 1/4).")

print("M3 `ends` with 2 replaced by 7/5: search b = N/1000, 20 <= b <= 2000, band 1 and band 2.")
found = None; sup = D(0)
for N in range(20000, 2000001, 7):
    b = Fr(N, 1000)
    for (q, u, v, uq, vq) in (B1, B2):
        A, n, _ = inward(b, u, v)
        w = Fr(2, 5) * (v - u) + Fr(19, 50) * (vq - uq)
        loss = dec(b * w) - (D(2) / 5 * n + D(19) / 50 * (height(q, b, A + n) - height(q, b, A)))
        sup = max(sup, loss)
        if found is None and loss > D(7) / 5: found = (b, q, loss)
print(f"   instance: {found[0]} (q={found[1]}): loss {found[2]:.9f} > 7/5 -> FAILS. Largest loss seen {sup:.9f}; my supremum 2/5*2+19/50*(3/4+1) = {Fr(2,5)*2+Fr(19,50)*Fr(7,4)} (< 2: room 0.535).")

print("M4 `Band` without `gap`: rounded (Inward) must fail.")
u = v = Fr(1, 2) * Fr(8, 9)  # q = 3/2, slope (3/2)sqrt(4/9) = 1
b = Fr(41, 2); A, n, ok = inward(b, u, v)
print(f"   q=3/2, u=v=4/9, b=41/2: A=ceil(bu)={A}, floor(bv)={floor(b*v)}, Inward={ok} -> FAILS (A+n<=bv false with natural subtraction n=0).")

print("M5 `rounded` with 20 <= b weakened to 9 <= b (gap exactly 1/10 allowed):")
b = Fr(9); u = Fr(305, 900); v = u + Fr(1, 10)
print(f"   q=3/2, u={u}, v={v}: Band={band(Q1,u,v)}; bu={b*u}, bv={b*v}; Inward={inward(b,u,v)[2]} -> FAILS.")
ok10 = all(inward(Fr(N, 100), Fr(a, 1000), Fr(a, 1000) + Fr(1, 10))[2] for N in range(1000, 2001, 3) for a in range(198, 345, 7))
print(f"   with 10 <= b (grid N/100, u = a/1000): all Inward = {ok10}: 20 has room (width b/10 >= 1 suffices).")

print("M6 bands across the split: Band(3/2, 1/4, 1/2) and Band(2/3, 1/4, 199^3/200^3):")
print(f"   Band(3/2,1/4,1/2) = {band(Q1,Fr(1,4),Fr(1,2))} (slope at 1/2 = {float(slope(Q1,Fr(1,2))):.5f} > 1) -> FAILS `last`;")
print(f"   Band(2/3,1/4,v2)  = {band(Q2,Fr(1,4),B2[2])} (slope at 1/4 = {float(slope(Q2,Fr(1,4))):.5f} > 1) -> FAILS `first`.")
print(f"   Band(2/3, 8/27, 1) = {band(Q2,Fr(8,27),Fr(1))}: piece 2 could run to t = 1 (slope 2/3 there): room.")

print("M7 outward rounding A=floor(bu), B=ceil(bv): Inward.low/high must fail (b=1000, band 1):")
b = Fr(1000); A = floor(b * B1[1] - Fr(1, 10**9)); Bv = ceil(b * B1[2])
print(f"   bv = {b*B1[2]}, ceil = {Bv} > bv -> `high` FAILS; (at b=1000, bu = 250 integral: floor = ceil, no failure at that end).")

print("M8 `lo` and `hi` of Band dropped: cannot fail (implied by `first`/`last`):")
print("   q=3/2: slope(u) >= 2/3 => u >= 16/81 > 1/8; slope(v) <= 1 => v <= 4/9 <= 1.")
print("   q=2/3: slope(u) <= 1 => u >= 8/27 > 1/8; slope(v) >= 2/3 => v <= 1.  ROOM (redundant hypotheses).")

print("M9 `before_exclusions` with 616/1000: the proof's margin")
c = Fr(337879303, 540000000)
print(f"   c - 1/100 = {c - Fr(1,100)} = {float(c-Fr(1,100)):.7f} < 0.616: NOT derivable from first_mass at K=10000 (statement itself not decided).")
print(f"   0.615: (c - 1/100 - 615/1000) * 4.9e69 = {float((c-Fr(1,100)-Fr(615,1000))*Fr(49,10)*10**69):.3e} >= 146 -> holds; minimal b for the last step: {float(146/(c-Fr(1,100)-Fr(615,1000))):.1f}")
print(f"   the record's coarser 19/50*(dF+dS) = {float(Fr(243215181,400000000)):.6f}: minus 1/100 gives {float(Fr(243215181,400000000)-Fr(1,100)):.6f} < 0.615 (the 2/5*F' term is needed).")
