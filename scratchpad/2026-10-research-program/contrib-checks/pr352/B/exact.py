"""Referee B, pull request 352: exact arithmetic for the constants, thresholds, control and mutants.
Integers and fractions only; square roots handled by comparing squares."""
from fractions import Fraction as Fr
from math import isqrt

def sq_le(x, y):  # sqrt(x) <= y for x >= 0, y rational
    return y >= 0 and x <= y * y

out = []
def p(*a):
    out.append(" ".join(str(x) for x in a))

p("== (a) second-derivative coefficient v(x) = |q(q-1)| x^(q-2) at the closed ends of [1/8, 1]")
# q = 3/2: v = (3/4) x^(-1/2); v^2 = (9/16)/x.  q = 2/3: v = (2/9) x^(-4/3); v^3 = (8/729)/x^4.
for x in (Fr(1, 8), Fr(1)):
    v2 = Fr(9, 16) / x
    p(f"q=3/2 x={x}: v^2={v2}  1/5<=v: {Fr(1,25) <= v2}  v<=16: {v2 <= 256}")
    v3 = Fr(8, 729) / x**4
    p(f"q=2/3 x={x}: v^3={v3} (v={Fr(2,9)/x**Fr(4,3) if x==1 else '32/9'})  1/5<=v: {Fr(1,125) <= v3}  v<=16: {v3 <= 4096}")
p("both v decreasing in x (exponents -1/2, -4/3 < 0): extremes at the ends; min 2/9 > 1/5, max 32/9 < 16")
# how far the window could go down with the same constants (q=2/3 binds): (2/9) x^(-4/3) <= 16 iff x^4 >= (2/144)^3
xs = Fr(2, 144) ** 3
p("q=2/3: v<=16 iff x^4 >= (1/72)^3, i.e. x >= 72^(-3/4) ~", float(xs) ** 0.25)
for x in (Fr(1, 16), Fr(1, 32)):
    p(f"  x={x}: q=3/2 v^2={Fr(9,16)/x} (<=256: {Fr(9,16)/x <= 256}); q=2/3 v^3={Fr(8,729)/x**4} (<=4096: {Fr(8,729)/x**4 <= 4096})")

p("== (a) mu = |h|/(5b), C = 80: C*mu = 16|h|/b; bend |h|/b * v in [mu, 80 mu] iff v in [1/5, 16]: as above")
p("== control: 4*80*b*sqrt(mu) + 9/sqrt(mu) <= 350 T sqrt(b) for 1 <= |h| <= T^2")
p("  b*sqrt(mu) = sqrt(b) sqrt(|h|/5) <= T sqrt(b)/sqrt(5); 9/sqrt(mu) = 9 sqrt(b) sqrt(5/|h|) <= 9 sqrt(5) sqrt(b)")
p("  sharp: 320/sqrt5 + 9 sqrt5 = 64 sqrt5 + 9 sqrt5 = 73 sqrt5; 73 sqrt5 <= 164:", sq_le(73*73*5, 164), " >= 163:", not sq_le(73*73*5, 163))
p("  notes' route: sqrt(b mu) <= T and >= 1/3 (|h|/5 >= 1/9: ", Fr(1, 5) >= Fr(1, 9), ") gives 320 T + 27 <= 347 T <= 350 T")
p("  per-mode true constant 73 sqrt5 ~ 163.24 T sqrt b; times 2T^2 modes: 146 sqrt5 ~ 326.5 T^3 sqrt b")
p("  so the mutant 350 T^3 sqrt b in combined/any_scale is TRUE (146 sqrt5 <= 350:", sq_le(146*146*5, 350), ") -> room, cannot fail")

p("== loss(D, rho) = 2 rho + 1/D + 8/(D rho) at D = T^2, rho = 1/T")
for T in (1, 2, 3, 10, 14, 100):
    L = 2*Fr(1, T) + Fr(1, T*T) + Fr(8, T*T) / Fr(1, T)
    p(f"  T={T}: loss={L} = 10/T+1/T^2: {L == Fr(10,T)+Fr(1,T*T)}; <=11/T: {L <= Fr(11,T)}; <=5/T (mutant): {L <= Fr(5,T)}")
p("  coordinator's rho = 2/T would give loss = 4/T + 1/T^2 + 4/T = 8/T + 1/T^2: not what FLCount uses (it passes 1/T)")

p("== (c) large_scale: (700T^4)^2 <= b  =>  2T^2 * 350 T sqrt b <= b/T")
p("  sqrt b >= 700 T^4 => b = sqrt b * sqrt b >= 700 T^4 sqrt b = T * (700 T^3 sqrt b); equality at the threshold:")
for T in (1, 2, 13, 14, 32, 100):
    r = 700 * T**4
    p(f"  T={T}: root={r}, b0=root^2={r*r}: 700T^3*root*T == b0: {700*T**3*r*T == r*r}")
p("  8 <= b: from b >= 700^2 = 490000")
p("  n <= b from the window: n-1 <= b - A <= 7b/8, so n <= 7b/8 + 1 <= b iff b >= 8")

p("== (c) from which T, b first_level (12b/T) beats the trivial bound n (uniform in l)")
# n <= 7b/8 + 1 (A >= b/8, A + n - 1 <= b); with b = integer and A = b/8, n_max = floor(7b/8) + 1
for T in range(12, 16):
    b0 = (700 * T**4) ** 2
    nmax = (7 * b0) // 8 + 1
    p(f"  T={T}: b0={b0} (~{b0:.3e}); 12b/T < n_max: {Fr(12*b0, T) < nmax}")
p("  against n*max(l,1-l) >= n/2 (the trivial bound at l = 1/2):")
for T in (27, 28):
    b0 = (700 * T**4) ** 2
    nmax = (7 * b0) // 8 + 1
    p(f"  T={T}: b0={b0} (~{b0:.3e}); 12b/T < n_max/2: {Fr(12*b0, T) < Fr(nmax, 2)}")

p("== (c) any_scale at its best T against n (longest window, n = floor(7b/8)+1): least integer b")
def beats(b, T):
    n = (7 * b) // 8 + 1
    # 11n/T + 700T^3 sqrt b < n  <=>  700 T^4 sqrt b < n (T - 11)
    R = n * (T - 11)
    return R > 0 and (700 * T**4) ** 2 * b < R * R
best = None
for T in range(12, 60):
    lo, hi = 1, 10**20
    if not beats(hi, T):
        continue
    while lo < hi:
        m = (lo + hi) // 2
        if beats(m, T):
            hi = m
        else:
            lo = m + 1
    # monotone in b? check the neighbour
    assert beats(lo, T) and not beats(lo - 1, T)
    if best is None or lo < best[1]:
        best = (T, lo)
    if T in (12, 13, 14, 15, 16, 20):
        p(f"  T={T}: least b = {lo} (~{lo:.4e})")
p(f"  best: T={best[0]}, b={best[1]} (~{best[1]:.4e})")

p("== (e) linear control q=1, T=32, b=(700T^4)^2, A=b/8, all indices through b")
T = 32
b = (700 * T**4) ** 2
A = b // 8
p(f"  b={b}, b%8={b%8}, A={A}, n = b - A + 1 = {b - A + 1}")
n = b - A + 1
p(f"  every phase b*((A+j)/b) = A+j is an integer; with f=1 at integers (the test [0,1/4)): error |n - n/4| = 3n/4 = {Fr(3*n,4)}")
p(f"  12b/T = {Fr(12*b,T)};  3n/4 > 12b/T: {Fr(3*n,4) > Fr(12*b,T)}")
p(f"  with f=0 at integers (Arc leaves it free): error n/4 = {Fr(n,4)} > 12b/T: {Fr(n,4) > Fr(12*b,T)}  <- the control then does NOT exceed")
p(f"  arc a=0, l=1, f=0 at integers: error n = {n} > 12b/T: {n > Fr(12*b,T)} (independent of convention)")
for T2 in (13, 14):
    b2 = (700 * T2**4) ** 2
    n2 = b2 - b2 // 8 + 1 if b2 % 8 == 0 else None
    A2 = Fr(b2, 8)
    n2 = int(b2 - A2) + 1
    p(f"  T={T2}: b={b2}, n={n2}: n > 12b/T: {n2 > Fr(12*b2,T2)}")

p("== mutants, exact parts")
p("  (700T^3)^2 <= b: at b = (700T^3)^2, 2T^2*350T*sqrt b = b, vs b/T:")
for T in (2, 14):
    bb = (700 * T**3) ** 2
    p(f"    T={T}: b={bb}: 700T^3 sqrt b = {700*T**3*700*T**3} <= b/T = {Fr(bb,T)}: {700*T**3*700*T**3 <= Fr(bb,T)}  -> large_scale fails")
p("  6b/T in first_level: route needs 11n/T + b/T <= 6b/T; at n = floor(7b/8)+1 and b=(700*14^4)^2, T=14:")
bb = (700 * 14**4) ** 2; nn = (7 * bb) // 8 + 1
p(f"    11n/T + b/T = {float(Fr(11*nn+bb,14)):.6e} vs 6b/T = {float(Fr(6*bb,14)):.6e}: route holds: {Fr(11*nn+bb,14) <= Fr(6*bb,14)}")
p("    (the route holds only for n <= 5b/11)")
p("  5n/T in place of 11n/T: loss(T^2,1/T) <= 5/T is false for every T >= 1 (see table above) -> loss_scale fails")

print("\n".join(out))
