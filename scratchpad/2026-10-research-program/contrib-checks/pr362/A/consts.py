"""Referee A, PR 362: every constant of the six modules in exact rationals, the
length lemma decided exactly (squaring twice), and the changes that must fail."""
from fractions import Fraction as Q

LO, HI = Q(1, 2), Q(199, 200)


def ok(name, cond):
    print(f"{'PASS' if cond else 'FAIL'}  {name}")


def sqrt_gap_gt(X0, X1, B, c):
    """Decide sqrt(X1/B) - sqrt(X0/B) > c exactly (X0 <= X1, c > 0, all rational)."""
    a, d = X0 / B, X1 / B
    # R > L + c  <=>  d > a + 2cL + c^2  <=> (d - a - c^2) > 2c sqrt(a)
    lhs = d - a - c * c
    if lhs <= 0:
        return False
    return lhs * lhs > 4 * c * c * a


def main():
    thr = (700 * (10000 ** 2) ** 4) ** 2
    ok("threshold (700*(10^4)^8)^2 = 49*10^68 = 4.9e69", thr == 49 * 10 ** 68)
    ok("threshold >= 10000 (FCClean.large)", thr >= 10000)
    v = Q(15, 1000) * Q(1, 4)          # clean_count * (1/(4b)) * b
    ok("volume_lower: (15/1000) b * 1/(4b) = 3/800", v == Q(3, 800))
    vI = HI - LO
    ok("vol(I) = 99/200", vI == Q(99, 200))
    ok("first_fraction: (3/800)/(99/200) = 1/132", Q(3, 800) / vI == Q(1, 132))
    ok("grid: 8b/N <= 1/400 iff N >= 3200 b", Q(8, 3200) == Q(1, 400))
    m = Q(1, 132) - Q(1, 400) - Q(1, 200)
    ok(f"grid margin 1/132 - 1/400 - 1/200 = {m} (= 4/52800) > 0", m == Q(4, 52800) and m > 0)
    ok("N >= 3200 b >= 5 at b >= 1 (proportions needs N >= 5)", 3200 >= 5)
    best = Q(1, 132) - Q(1, 400)
    print(f"      best grid constant the chain gives: {best} = 1/{1/best} ~ 1/{float(1/best):.3f}")
    # omissions: 7b <= 10#Z and Z subset range b  =>  10 #(range b \ Z) <= 3b
    ok("omissions: #Z>=7b/10, Z in range b => #omitted <= 3b/10 (all b<=200, all sizes)",
       all(10 * (b - z) <= 3 * b for b in range(1, 201) for z in range(0, b + 1) if 7 * b <= 10 * z))
    # sharp constant of the length lemma
    sharp = Q(1, 2) / (2 * HI)
    print(f"      sharp length constant: (1/2)/(2*199/200) = {sharp} -> 1/({1/sharp} B)")
    # length lemma on exact boundary data, several B
    allok = True
    n = 0
    for B in (Q(10000), Q(10007), Q(49 * 10 ** 68)):
        top = B * HI ** 2
        bot = B * LO ** 2
        for X0 in (bot, bot + Q(1, 3), (bot + top) / 2, top - Q(1, 2) - Q(1, 10 ** 9), top - Q(1, 2)):
            for eps in (Q(0), Q(1, 10 ** 12), Q(1, 7), Q(1, 2)):
                X1 = min(X0 + Q(1, 2) + eps, top)
                if X1 - X0 < Q(1, 2):
                    continue
                n += 1
                allok &= sqrt_gap_gt(X0, X1, B, Q(1, 4) / B)
    ok(f"length lemma sqrt gap > 1/(4B) on {n} boundary cases (X1-X0 >= 1/2, closed ends)", allok)
    # ---- changes that must fail ----
    B = Q(10000)
    top = B * HI ** 2
    X0, X1 = top - Q(1, 2) - Q(1, 10 ** 12), top
    ok("MUTANT length 1/(3.97B): fails exactly at X1=B(199/200)^2, X1-X0=1/2+1e-12 (expect FAIL)",
       sqrt_gap_gt(X0, X1, B, Q(100, 397) / B))
    ok("MUTANT length 1/(3.99B): holds at that worst case (room)", sqrt_gap_gt(X0, X1, B, Q(100, 399) / B))
    # closed right end: span [16/5, 4] satisfies Fits (lo>=0, lo+1/2<hi, hi<=floor(lo)+1)
    lo, hi = Q(16, 5), Q(4)
    fits = lo >= 0 and lo + Q(1, 2) < hi and hi <= (lo.numerator // lo.denominator) + 1
    ok("MUTANT closed right end: span [16/5,4] is Fits, floor at hi = 4 != digit 3 (expect FAIL)",
       not fits or (hi.numerator // hi.denominator) == lo.numerator // lo.denominator)
    # N >= 3000 b instead of 3200 b: chain no longer closes
    ok("MUTANT N >= 3000b: 1/132 - 8/3000 >= 1/200 (expect FAIL: proof does not close; statement not decided)",
       Q(1, 132) - Q(8, 3000) >= Q(1, 200))
    ok("MUTANT constant 1/197 in grid_fraction: chain gives >= 1/197? (expect FAIL; not decided)",
       best >= Q(1, 197))
    # letters outside range: Z = {b,...,b+ceil(7b/10)-1} meets 10#Z >= 7b, E empty
    b = 10
    Z = set(range(b, b + 7))
    ok("MUTANT alphabet without Z in range b: 10#Z >= 7b holds but E is empty (expect FAIL of 'vol>=3/800')",
       not (10 * len(Z) >= 7 * b))
    # omission bound dropped: Z empty, vol(E) = 0 < 3/800
    ok("MUTANT omission hypothesis dropped: Z = {} gives vol(E)=0 >= 3/800? (expect FAIL)", Q(0) >= Q(3, 800))
    # letter convention at t = 1 (outside I): floor(10*1) - 10*floor(1) = 0 but floor(10) = 10
    ok("letter at t=1 is 0, plain floor 10: the integer part matters outside I (expect PASS)",
       (10 - 10 * 1) == 0 and 10 != 0)
    # inside I the integer part is 0: t^2,t^3 in [1/8, (199/200)^2) subset [0,1)
    ok("on I: 0 <= t^3 <= t^2 < 1", LO ** 3 >= 0 and HI ** 2 < 1)


if __name__ == '__main__':
    main()
