"""Referee B, pull request 346: exact rational checks (standard library, a second or two).
1. curvature bounds on [1/8, 1]; 2. constants of the strip; 3. the control without shortness;
4. from which sizes `pair` beats the trivial bound n (real parameters; B = b^j with integer data).
"""
from fractions import Fraction as F
from math import isqrt

PI_LO, PI_HI = F(314159265358979, 10**14), F(314159265358980, 10**14)

print("1. curvature on [1/8,1]")
# q = 3/2: g'' = (3/4) x^(-1/2), decreasing; extreme values at x = 1 and x = 1/8
# max^2 = (9/16)*8 = 9/2; compare with 16^2 and with Lean's intermediate (3/4)*8 = 6
mx2 = F(9, 16) * 8
print(f"  x^(3/2): min g'' = 3/4 >= 1/5: {F(3,4) >= F(1,5)}; max g''^2 = {mx2} <= 16^2: {mx2 <= 256};"
      f" Lean route x^(-1/2) <= 8 gives 6 <= 16: {F(3,4)*8 <= 16}")
# q = 2/3, g = -x^(2/3): g'' = (2/9) x^(-4/3); at 1/8: (2/9)*8^(4/3) = (2/9)*16
print(f"  -x^(2/3): min g'' = 2/9 >= 1/5: {F(2,9) >= F(1,5)}; max g'' = {F(2,9)*16} <= 16: {F(2,9)*16 <= 16};"
      f" Lean route x^(-4/3) <= 64 gives {F(2,9)*64} <= 16: {F(2,9)*64 <= 16}")

print("2. the strip")
# the notes' route: differences in [z/5, 16z] inside [z/5, 1 - z/5] iff 16z <= 1 - z/5 iff z <= 5/81
print(f"  16z <= 1 - z/5 iff z <= {F(5,81)}; at z = 1/32: {16*F(1,32) <= 1 - F(1,32)/5}; at z = 1/16: "
      f"{16*F(1,16) <= 1 - F(1,16)/5} (16*(1/16) = 1 > 1 - 1/80)")
print(f"  so the smallest shortness constant the notes' constants allow is 81/5 = {float(F(81,5))}")
# true curvature: the differences lie in [c_min z, c_max z]; Kuzmin-Landau needs c_max z < 1
print(f"  true requirement c_max z < 1: q=2/3: z < 9/32 = {float(F(9,32)):.4f} (constant 32/9 = {float(F(32,9)):.4f});"
      f" q=3/2: z < sqrt(2)/3 ~ 0.4714 (constant 3/sqrt(2) ~ 2.1213)")
# the bound 2/(pi delta) with delta = (true min) z would be 9/(pi z) (q=2/3) and 8/(3 pi z) (q=3/2)

print("3. control without shortness: b = B = h = 100, A = 16, r = 0, s = 81, q = 3/2, n = 1")
b = B = h = 100; A, r, s = 16, 0, 81
x, y = F(b*A + r, b*B), F(b*A + s, b*B)
sx, sy = F(isqrt(x.numerator), isqrt(x.denominator)), F(isqrt(y.numerator), isqrt(y.denominator))
assert sx*sx == x and sy*sy == y
print(f"  sqrt x = {sx}, sqrt y = {sy}; derivative h b (3/2)(sqrt y - sqrt x) = {h*b*F(3,2)*(sy-sx)}")
print(f"  bound 10B/(pi h (s-r)) < 10B/(3 h (s-r)) = {F(10*B, 3*h*(s-r))} < 1 = |S_1|: fails; z = {F(h*(s-r), B)}")

print("4. from which sizes the bound beats the trivial bound n")
# real parameters: n <= B - A <= 7B/8 and |h|(s - r) <= B/32 give bound >= 320/pi > 101.85, so n >= 102,
# B >= 8*102/7; attained at B = 816/7, A = B/8, n = 102, |h|(s-r) = B/32.
Bm = F(816, 7)
print(f"  real: 320/pi in ({float(320/PI_HI):.5f}, {float(320/PI_LO):.5f}); smallest B = 816/7 = {float(Bm):.4f}"
      f" with n = 102 > 320/pi: {102 > 320/PI_LO}")
# integer data: B = b^j, integer h != 0, integers 0 <= r < s <= b, integer A >= B/8, n = B - A
for j in range(1, 8):
    for bb in range(2, 400):
        Bj = bb**j
        best = 0
        for hh in range(1, Bj // 32 + 1):
            d = min(bb, Bj // (32 * hh))
            if d >= 1:
                best = max(best, hh * d)
        if best == 0:
            continue
        A0 = -(-Bj // 8)
        n = Bj - A0
        if n * PI_LO * best > 10 * Bj:     # n > 10B/(pi h (s-r)) certified with pi > PI_LO
            print(f"  j = {j}: smallest b = {bb} (B = {Bj}, max |h|(s-r) = {best}, n = {n}, "
                  f"bound < {float(F(10*Bj, best)/PI_LO):.3f})")
            break
# ratio bound/n at the record's j = 1, h = 1, s - r = floor(b/32), n = b - ceil(b/8)
for bb in (128, 1024, 10**4, 10**6):
    d = bb // 32
    n = bb - (-(-bb // 8))
    print(f"  j = 1, b = {bb}: bound/n <= {float(F(10*bb, d)/PI_LO/n):.4f} (only for s - r <= b/32)")
