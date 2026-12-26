# N6: exact counterexamples at b = 2l (l an odd prime) to statements of the prime-power proof.
# Exact integers and fractions only. Each check prints the instance and whether the statement holds.
from fractions import Fraction as F
from math import gcd

def is_prime(n):
    if n < 2: return False
    i = 2
    while i * i <= n:
        if n % i == 0: return False
        i += 1
    return True

def v(p, n):
    if n == 0: return 10**9
    n = abs(n); k = 0
    while n % p == 0: n //= p; k += 1
    return k

out = []
def rec(name, inst, holds):
    out.append(f"{name}\t{inst}\t{'holds' if holds else 'FALSE'}")

for l in [5, 7, 13, 101, 1009]:
    b = 2 * l
    # R1 clear_dyadic: q <= H <= b^a, r*b^a/q = theta + z with theta reduced, denominator coprime to b.
    a = 3; q = 2 ** (a + 1); H = b ** a; r = 1
    x = F(r * b ** a, q); frac = x - (x.numerator // x.denominator)
    rec("clear_dyadic", f"b={b} a={a} q=2^{a+1}={q}<=H=b^a r=1 frac={frac}", gcd(frac.denominator, b) == 1)
    # R2 spaced_sub with the enlarged spectrum (all reduced fractions): u=1/3, v=5/6 (3 does not divide b);
    # Spaced needs the denominator of u-v coprime to b; also x*b^s integer for every s>=1 (no escape).
    if l != 3:
        d = F(1, 3) - F(5, 6)
        rec("spaced_sub(enlarged spectrum)", f"b={b} u=1/3 v=5/6 u-v={d} d*b^1={d*b}",
            gcd(d.denominator, b) == 1 and (d * b).denominator != 1)
    # R3 active_count form (Cor 2.9'): X^2<=K, not(B|uK and B|vK) => X*#{x<B: B|2ux+3vx^2} <= 2B.
    kap, e = 2, 3; K = b ** kap; X = b; B = b ** e; u = vv = l ** e
    cond = not (((u * K) % B == 0) and ((vv * K) % B == 0))
    if l > 13: continue_ac = False
    else: continue_ac = True
    N = sum(1 for xx in range(B) if (2 * u * xx + 3 * vv * xx * xx) % B == 0) if continue_ac else -1
    if continue_ac: rec("active_count", f"b={b} K=b^2 X=b B=b^3 u=v=l^3 hyp={cond} N={N} X*N={X*N} 2B={2*B}", X * N <= 2 * B)
    # R3' the package's form of pp_active_count with b in place of p0: X = b^a, K = b^k, 2a+1 <= k.
    # a=1, k=3, e=4, B=b^4, u=v=l^4 (only b <= 26: B <= 456976).
    if l <= 13:
        aa_, kk_, ee_ = 1, 3, 4; K2 = b ** kk_; X2 = b ** aa_; B2 = b ** ee_; u2 = l ** ee_
        cond2 = (2 * aa_ + 1 <= kk_) and not (((u2 * K2) % B2 == 0) and ((u2 * K2) % B2 == 0))
        N2 = sum(1 for xx in range(B2) if (2 * u2 * xx + 3 * u2 * xx * xx) % B2 == 0)
        rec("pp_active_count(package form)", f"b={b} a=1 k=3 X=b K=b^3 B=b^4 u=v=l^4 hyp={cond2} N={N2} X*N={X2*N2} 2B={2*B2}", X2 * N2 <= 2 * B2)
    # R4 split (Lemma 2.8 b) with b-scales: b^(1+1) | xy => b|x or b|y.  x=4, y=l^2.
    xx, yy = 4, l * l
    rec("split(b-scales)", f"b={b} x=4 y=l^2 b^2|xy={(xx*yy)%(b*b)==0}", (xx % b == 0) or (yy % b == 0))
    # R5 dyadic_three with q=b: b!x, b!y, b^3|B, B|xyz => b|z.  x=8, y=l^3, z=1, B=b^3.
    xx, yy, zz = 8, l ** 3, 1
    rec("dyadic_three(q=b)", f"b={b} x=8 y=l^3 z=1 b^3|xyz={(xx*yy*zz)%b**3==0}", zz % b == 0)
    # R6 drop_shift: M,R b-scales, R!u, M|a*u => M|a*R.  M=b^2, R=b, u=32, a=l^2.
    M, R, uu, aa = b * b, b, 32, l * l
    pre = (uu % R != 0) and ((aa * uu) % M == 0)
    rec("drop_shift(b-scales)", f"b={b} M=b^2 R=b u=32 a=l^2 hyp={pre}", (aa * R) % M == 0)
    # R7 no_smallAC: W,T b-scales, A*T|W, A!a, 0<m<T => W!a*m.  W=b^2, T=b, A=b, a=l^2, m=4.
    W, T, A, aa, m = b * b, b, b, l * l, 4
    pre = (W % (A * T) == 0) and (aa % A != 0) and (0 < m < T)
    rec("no_smallAC(b-scales)", f"b={b} W=b^2 T=b A=b a=l^2 m=4 hyp={pre}", (aa * m) % W != 0)
    # R8 Retained.no_small: R b-scale>=4, R!m, R!d, R^15|G, 0<j,q<=R^2 => G!q*3j*m*d. R=b, m=2^15, d=l^15, G=b^15.
    R = b; mm, dd, G = 2 ** 15, l ** 15, b ** 15
    pre = (mm % R != 0) and (dd % R != 0)
    rec("Retained.no_small(R=b)", f"b={b} m=2^15 d=l^15 G=b^15 q=j=1 hyp={pre}", (1 * 3 * 1 * mm * dd) % G != 0)
    # R9 a divisor of a scale is a scale (Lemma 2.8 a): 2 | b, 2 is not a power of b.
    rec("divisor_of_scale(b-scales)", f"b={b} 2|b", False)

# R10 separateAG at R=b^g: smallest counterexample family exists only for l < 2^(701/9); witness at l=1009, g=1:
# need R^710 | C*X, 0<C<R^700, X=r+j*R^10*d, 0<|r|<=R, |j|<=R.  Construction: r=2^10*l^t with 2^10*l^t<=R,
# C = l^(710-t) * (2-part 0), X made divisible by 2^710 through d (j=1).  Check C < R^700 exactly.
for l in [1031, 2**13 - 1, 2**19 - 1]:
    if not is_prime(l): continue
    b = 2 * l; R = b
    t = 0  # r = 2^10 (needs 2^10 <= R)
    r = 2 ** 10
    C = l ** 730
    # Q = R^730 (the least Q allowed by R^730 | Q). r + R^10 d = 2^10 (1 + l^10 d), need 2^720 | 1 + l^10 d
    mod = 2 ** 720
    d = (-pow(l ** 10, -1, mod)) % mod
    X = r + R ** 10 * d
    ok_hyp = 0 < C < R ** 700 and 0 < abs(r) <= R and X != 0
    rec("separateAG(R=b)", f"b={b} r=2^10 j=1 C=l^730 Q=R^730 d=(chosen mod 2^720) hyp={ok_hyp} Q|C*X={(C*X)%(R**730)==0}",
        not (ok_hyp and (C * X) % (R ** 730) == 0))

# p = 2 root count: max over t <= 6 and u, v mod 2^t not both even of N*2^(t/2)/2^t (claimed <= 2).
best = 0.0
for t in range(1, 7):
    M = 2 ** t
    for u in range(M):
        for w in range(M):
            if u % 2 == 0 and w % 2 == 0: continue
            N = sum(1 for xx in range(M) if (2 * u * xx + 3 * w * xx * xx) % M == 0)
            best = max(best, N * 2 ** (t / 2) / M)
rec("p2_roots(t<=6)", f"max N*2^(t/2)/2^t = {best:.6f}", best <= 2 + 1e-12)
print("\n".join(out))
