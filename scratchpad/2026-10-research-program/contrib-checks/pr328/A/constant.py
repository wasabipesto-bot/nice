"""PR 328 referee A: the constant (512 pi + 1), exact rationals with rigorous rational bounds on pi.

(a) pi bounds from Machin's formula pi = 16 atan(1/5) - 4 atan(1/239), alternating series truncated
    (each partial sum brackets the value), so PI_LO < pi < PI_HI exactly.
(b) CTScale.absorb/combined at Scale instances (X, G, R, D, M) with R = X^3 G^36 (the smallest R allowed),
    N = R (the smallest N allowed by R <= N), H|beta| = 1/G: the three pieces and the total, exactly.
(c) The mutant H|beta| just above 1/G: the largest H|beta| for which combined's conclusion still holds.
(d) The smallest admissible point of time_mean: gamma = 100/50001, c = 1/5, i = d = 50001, b = 500010:
    the hypotheses checked exactly, the pieces as powers of b, and the size of the bound.
(e) Against C4.90's (1024 pi + 4) and the left-endpoint variant (1024 pi + 1).
Standard library only; size limit: exponents are handled symbolically, the only big integer is 500010^300.
"""
from fractions import Fraction as Q
from math import ceil, floor


def atan_inv(n, terms):  # partial sums of atan(1/n) = sum (-1)^k / ((2k+1) n^(2k+1))
    s = Q(0)
    out = []
    for k in range(terms):
        s += Q((-1) ** k, (2 * k + 1) * n ** (2 * k + 1))
        out.append(s)
    return out


def pi_bounds(terms=12):
    a5, a239 = atan_inv(5, terms), atan_inv(239, terms)
    # consecutive partial sums bracket the limit: lower = even-length-odd index, upper = the other
    lo5, hi5 = min(a5[-1], a5[-2]), max(a5[-1], a5[-2])
    lo239, hi239 = min(a239[-1], a239[-2]), max(a239[-1], a239[-2])
    return 16 * lo5 - 4 * hi239, 16 * hi5 - 4 * lo239


PI_LO, PI_HI = pi_bounds()


def scale_instance(X, G):
    R = X ** 3 * G ** 36
    D = ceil(X * G)
    M = ceil(X * G ** 3 / 4)
    w = Q(1, 4 * M)
    N = R
    hb = 1 / G
    cost_coef = 256 * D * hb * w                 # cost D H beta w = pi * cost_coef
    frozen = 4 / G ** 5
    counts = Q(16) / (N * w)
    return D, M, w, N, cost_coef, frozen, counts


def main():
    print(f"(a) {float(PI_LO):.15f} < pi < {float(PI_HI):.15f};  PI_HI - PI_LO = {float(PI_HI - PI_LO):.1e}")
    assert Q(333, 106) < PI_LO and PI_HI < Q(355, 113)

    print("(b) Scale instances, N = R = X^3 G^36, H|beta| = 1/G (exact):")
    for X, G in ((Q(1), Q(16)), (Q(3, 2), Q(16)), (Q(1), Q(17, 1)), (Q(7), Q(33, 2)), (Q(1000), Q(20))):
        D, M, w, N, cc, fr, cn = scale_instance(X, G)
        ok_count = M <= X * G ** 3                       # Scale.count
        ok_absorb = cn <= 1 / G ** 5 and 64 * M * G ** 5 <= N
        ok_cost = cc <= Q(512) / G ** 3                  # scaled_cost (pi cancels)
        ok_five = 5 / G ** 5 <= 1 / G ** 3
        lhs_hi = PI_HI * cc + fr + cn
        rhs_lo = (512 * PI_LO + 1) / G ** 3
        print(f"   X={X}, G={G}: D={D}, M={M}; count {ok_count}, 16/(Nw)<=G^-5 {ok_absorb}, "
              f"B(w)<=512pi G^-3 {ok_cost} (B(w)/(512pi G^-3) = {float(cc * G ** 3 / 512):.4f}), "
              f"5G^-5<=G^-3 {ok_five}, total <= (512pi+1)G^-3 {lhs_hi <= rhs_lo}")

    print("(c) MUTANT H|beta| = t/G with t > 1: largest t keeping combined's conclusion (X=1, G=16, exact):")
    X, G = Q(1), Q(16)
    D, M, w, N, cc, fr, cn = scale_instance(X, G)
    base = cc * G  # cost coefficient per unit of G*H|beta|
    t_lo = ((512 * PI_LO + 1) / G ** 3 - fr - cn) / (PI_HI * base)
    print(f"   largest H|beta| >= {float(t_lo):.6f} = {float(t_lo * G):.4f}/G: H|beta| up to about 2/G keeps the bound; 'just above 1/G' cannot fail (room)")

    print("(d) smallest admissible point of time_mean:")
    g, c, i, d, b = Q(100, 50001), Q(1, 5), 50001, 50001, 500010
    assert 100 * g < min(c, 1 - 4 * c) and ceil(Q(100) / g) <= i <= d <= b // 10 and b >= 2
    gi = g * i
    m = floor(c * i)
    print(f"   gamma i = {gi}, m = floor(ci) = {m}, X = b^{m}, G = b^{gi}, R = b^{i - m}")
    e_d, e_M = m + gi, m + 3 * gi                  # D = ceil(b^(m+gi)), M = ceil(b^(m+3gi)/4)
    assert e_d.denominator == 1 and e_M.denominator == 1 and b ** 2 % 4 == 0
    e_N = (1 - c + 6 * g) * d
    print(f"   D = b^{e_d} exactly, M = b^{e_M}/4 exactly, w = b^-{e_M}, N >= b^{e_N} (= b^{float(e_N)})")
    print(f"   pieces at H|beta| = b^-{gi}: B(w) = 256 pi b^{e_d - gi - e_M}; frozen 4 b^-{5 * gi}; "
          f"16/(Nw) <= 16 b^{float(e_M - e_N)}; Nw >= b^{float(e_N - e_M)} >= 2")
    assert e_d - gi - e_M == -3 * gi and e_M - e_N < -5 * gi
    big = b ** 300
    k = 1706
    below = (512 * PI_HI + 1) * 10 ** k < big       # bound < 10^-k
    above = (512 * PI_LO + 1) * 10 ** (k + 1) > big  # bound > 10^-(k+1)
    print(f"   bound (512pi+1) b^-300 at b = 500010: between 10^-{k + 1} and 10^-{k}: {below and above}")
    print(f"   (512pi+1) in ({float(512 * PI_LO + 1):.4f}, {float(512 * PI_HI + 1):.4f}); "
          f"B(w) alone is 256pi b^-300, half of the 512pi b^-300 allowed (D <= 2XG and w <= 1/(XG^3) are loose)")

    print("(e) constants:")
    print(f"   C4.90: (1024pi+4) in ({float(1024 * PI_LO + 4):.3f}, {float(1024 * PI_HI + 4):.3f}); "
          f"328: (512pi+1) in ({float(512 * PI_LO + 1):.3f}, {float(512 * PI_HI + 1):.3f}); "
          f"ratio < {float((512 * PI_HI + 1) / (1024 * PI_LO + 4)):.4f}")
    print("   C4.90 = 2B(w) [left-endpoint freeze at distance <= w, return to the sample at distance <= w] + 4Y^-5,")
    print("   with 4Y^-5 <= 4Y^-3; 328 = 2B(w/2) + 4Y^-5 + 16/(Nw) = B(w) + 5Y^-5 at most, 5Y^-5 <= Y^-3 (Y >= 16).")
    print("   left endpoints in 328's route: 2B(w) + 5Y^-5 <= (1024pi+1) Y^-3.")


if __name__ == "__main__":
    main()
