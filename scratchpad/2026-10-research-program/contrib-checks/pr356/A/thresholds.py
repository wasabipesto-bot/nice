"""Referee A, PR 356: constants and thresholds of `count`, exact rationals."""
from fractions import Fraction as Q

# slope windows in x/b (slope q (x/b)^(q-1) in [2/3, 1]):
# q = 3/2: (3/2) s^(1/2) in [2/3,1]  <=> s in [16/81, 4/9];  q = 2/3: (2/3) s^(-1/3) in [2/3,1] <=> s in [8/27, 1]
win = {"3/2": (Q(16, 81), Q(4, 9)), "2/3": (Q(8, 27), Q(1))}
for q, (lo, hi) in win.items():
    L = hi - max(lo, Q(1, 8))
    # check the window ends exactly
    if q == "3/2":
        assert (Q(3, 2)) ** 2 * lo == Q(2, 3) ** 2 and Q(3, 2) ** 2 * hi == 1
    else:
        assert Q(8, 27) / lo == 1 and Q(8, 27) / hi == Q(2, 3) ** 3   # slope^3 = (8/27)/s
    Kn = next(K for K in range(1, 10 ** 6) if Q(50, K) < L)          # beats the bound n
    Kp = next(K for K in range(1, 10 ** 6) if Q(50, K) < Q(39, 50) * L)  # beats max(sum p, n - sum p) <= 0.78 n
    for K in (Kn, Kp):
        bmin = (700 * K ** 8) ** 2
        print(f"q={q}: n <= {L} b; 50b/K + 64 < n possible from K={K}, b >= (700 K^8)^2 = {bmin} "
              f"(~{float(bmin):.3e}); room at n = {L}b: {L - Q(50, K)} b - 64")
print("K=1 minimum b:", (700) ** 2, "; K=10000:", f"{float((700 * 10**32)**2):.3e}")
# variation constants: |a'(x)| = |q(q-1)| (x/b)^(q-2) / b on x/b in [1/8, 1]
print("max |a'| * b: q=3/2:", "3/4*sqrt(8) ~", 0.75 * 8 ** 0.5, "; q=2/3: 2/9*16 =", Q(2, 9) * 16,
      "(<= 16 as used; recorded 346 bound v <= 16)")
print("tangent error <= max|a'|/2 <=", Q(16, 9), "/ b; eps = 16/b")
print("|d(F)-d(a)| <= (3/10)|F-a|/(F a) <=", Q(3, 10) / (Q(2, 3) ** 2), "* eps")
# the additive term: 2 z n with z = 32/b
for q, (lo, hi) in win.items():
    print(f"2*(32/b)*n <= 64*{hi - lo} = {64 * (hi - lo)} (~{float(64 * (hi - lo)):.2f}) for q={q}; "
          f"with n <= 7b/8 only: {64 * Q(7, 8)}; Lean uses n <= b: 64")
# p range and disjointness on [2/3,1]
for a in (Q(2, 3), Q(1)):
    d = Q(31, 100) + Q(3, 10) / a
    print(f"a={a}: d={d}, left={1 - a * d}, right={1 - a * (1 - d)}, p={Q(2, 5) + Q(19, 50) * a}, "
          f"1+a-2ad={1 + a - 2 * a * d}")
