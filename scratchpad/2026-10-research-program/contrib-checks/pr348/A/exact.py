"""Referee A, PR 348: exact integer/rational arithmetic only (no floating point).
Thresholds of nontriviality, the negative controls, the substitution L = D^2, the mutants that are decided
by arithmetic. Every inequality is decided with Fractions or integers."""
from fractions import Fraction as F


def floor78(B):
    # largest natural n with n <= 7B/8 (B rational)
    x = F(7, 8) * F(B)
    return x.numerator // x.denominator


print("== (c) substitution L = D^2: L*(8nL^4 + 56 K^2 B L^3) <= 64 B b^2, K = b // L^2, exhaustive small check")
bad = 0
cnt = 0
for D in range(1, 9):
    L = D * D
    for b in [D**5, D**5 + 1, 2 * D**5 + 3, D**6]:
        K = b // (L * L)
        for B in [b, b + 1, 3 * b]:
            for n in [0, 1, floor78(B)]:
                cnt += 1
                lhs = L * (8 * n * L**4 + 56 * K * K * B * L**3)
                if lhs > 64 * B * b * b:
                    bad += 1
print(f"  {cnt} cases, violations {bad} (the step uses only n <= B, L^5 <= b^2, K L^2 <= b)")

print("== (ii) from which size each bound is below the trivial one")
# trivial bounds: |dot| <= n; row sum <= L^2 n; block sum of squares <= n L^4 (block of L^2 terms);
# sum over parents of |interval sum|^2 <= n b^2; L * that <= L n b^2.
# Data: 32|h|L^2 <= B, |h| >= 1, B/8 <= A, A + n <= B  =>  n <= 7B/8.
# far: 5B/L < n  <=> L > 5B/n >= 40/7
Lfar = next(L for L in range(1, 100) if any(5 * F(B) / L < floor78(B) for B in [32 * L * L, 10**9]))
print(f"  far (5B/L < n): first L = {Lfar}, e.g. B = {32*Lfar**2}, n = {floor78(32*Lfar**2)}")
Lrow = next(L for L in range(1, 100) if 7 * 32 * L * L * L < floor78(32 * L * L) * L * L)
print(f"  row (7BL < L^2 n) and segment/whole (7BL^3 < n L^4): first L = {Lrow}, B = {32*Lrow**2}, "
      f"n = {floor78(32*Lrow**2)}, b >= L^2 = {Lrow**2}")
# saving: 64 B b^2 / L < n b^2 <=> n L > 64 B
Lsav = next(L for L in range(1, 200) if floor78(32 * L * L) * L > 64 * 32 * L * L)
Bs = 32 * Lsav**2
bs = 1
while bs * bs < Lsav**5:
    bs += 1
print(f"  saving (L*sum <= 64Bb^2 beats L*n*b^2): first L = {Lsav}, B >= {Bs}, n = {floor78(Bs)}, "
      f"b >= {bs} (L^5 <= b^2); work n*b = {floor78(Bs)*bs:.3e} digit terms per instance")


# weighted: 8nL^4 + 56 K^2 B L^3 < n b^2 with K = b // L^2; smallest n*b over L, B = 32L^2 (h = 1)
def weighted_first(L):
    B = 32 * L * L
    n = floor78(B)
    from math import isqrt
    H = L * L
    # within a block K (K H <= b < (K+1) H) the left side is constant and n b^2 increases: smallest b there
    for K in range(0, 20000):
        lhs = 8 * n * L**4 + 56 * K * K * B * L**3
        # least b with n b^2 > lhs
        b = isqrt(lhs // n)
        while n * b * b <= lhs:
            b += 1
        b = max(b, K * H)
        if b < (K + 1) * H:
            return b, n
    return None


best = None
for L in range(1, 400):
    r = weighted_first(L)
    if r is None:
        continue
    b, n = r
    if best is None or n * b < best[0]:
        best = (n * b, L, b, n)
print(f"  weighted (8nL^4 + 56K^2BL^3 < n b^2), B = 32L^2, h = 1, L in 1..399: least n*b = {best[0]:.3e} "
      f"at L = {best[1]}, b = {best[2]}, n = {best[3]}")
for L in (64, 65, 66, 100):
    print(f"    L = {L}: first b = {weighted_first(L)}")
# power_scale: D^2 n b^2 > 64 B b^2 needed for content: n > 64B/D^2; D >= 32|h| >= 32; b >= D^5
D = 32
B = D**5
print(f"  power_scale: D >= 32 forced (1 <= |h|, 32|h| <= D), b >= 32^5 = {32**5}; at D = 32 content iff "
      f"n > B/16; at b = B = 32^5, n = 7B/8 = {floor78(B)}: work n*b = {floor78(B)*B:.3e} terms; saving vs "
      f"the trivial n b^2 <= 7Bb^2/8: factor 7D^2/512 = {F(7*D*D,512)} at D = 32")

print("== (d) negative controls, b = B = D^5, A = B/8, n = floor(7B/8), h = 1")
for name, c in (("complex (P_j = b)", 1), ("binary quadrant (P_j^2 >= b^2/32)", 32)):
    first = None
    for D in range(1, 200):
        B = D**5
        n = floor78(B)
        # violation: D^2 * n * (b^2 / c) > 64 B b^2  <=>  D^2 n > 64 c B
        if D * D * n > 64 * c * B:
            first = D
            break
    print(f"  {name}: first D with violation = {first}; at D = 32: {32*32*floor78(32**5) > 64*c*32**5}; "
          f"at D = 64: {64*64*floor78(64**5) > 64*c*64**5}")
    # with n = B - ceil(B/8) (integer A, as in the contributed script)
    first2 = next(D for D in range(1, 200) if D * D * (D**5 - (-(-D**5 // 8))) > 64 * c * D**5)
    print(f"    same with integer A = ceil(B/8), n = B - A: first D = {first2}")
print("  admissibility: 32|h| <= D with |h| >= 1 forces D >= 32, so D = 9 (complex) is below the admissible range;")
print("  the binary control first violates at an admissible D (see the line above).")

print("== mutants decided exactly")
# q = 1: phase h*m*(X/m) = h*X with X = b(A+j)+r an integer when A is an integer; h = 1: e(X) = 1.
D = 32
b = B = D**5
A = B // 8
n = B - A
print(f"  q = 1, h = 1, A = B/8 = {A} integer, full mask: every term e(integer) = 1, P_j = b for all j; "
      f"D^2*n*b^2 > 64*B*b^2: {D*D*n > 64*B} (ratio D^2 n/(64B) = {F(D*D*n, 64*B)})")
# b > B: take B = 8, A = 1, n = 7 (A + n = B, B/8 = A), D = 32, b = 32^5, mask w_r = e(-phase_0(r)): P_0 = b.
B2, A2, n2 = 8, 1, 7
print(f"  b > B: B = {B2}, A = {A2}, n = {n2}, b = 32^5, D = 32, h = 1, mask conj of parent 0: P_0 = b exactly; "
      f"D^2*P_0^2 = 1024 b^2 > 64*B*b^2 = {64*B2} b^2: {1024 > 64*B2}")
print("  D^3 in place of D^2, D^4 <= b, 32|h| <= D dropped: the only exact large sum available with a fixed mask is")
print("  one parent (P = b); D^k b^2 > 64 B b^2 needs D^k > 64B >= 64 D^5 (k = 3: impossible); not decided.")
# 4nL^4 mutant at K = 0 (b < L^2): |S| <= b < L^2 so sum |S|^2 <= n b^2 < n L^4 <= 4nL^4: cannot fail
print("  4nL^4 in weighted: at K = 0 (b < L^2) sum <= n b^2 < n L^4: cannot fail; at K >= 1 not decided here")
