"""Referee A, pull request 366: exact arithmetic for the constants of FAWeight, FAArc, FAMargin, FAPair.
Standard library only. Every quantity is a Fraction; no floating point in any decision."""
from fractions import Fraction as Q

def d(a): return Q(3, 10) * (1 + 1 / a) + Q(1, 100)      # Lumen.Moving.depth
def p(a): return Q(2, 5) + Q(19, 50) * a                 # Lumen.Moving.rate
def left(a): return 1 - a * d(a)
def right(a): return 1 - a * (1 - d(a))

out = []
def say(*s): out.append(" ".join(str(x) for x in s))

# 1. formulas, arc length, arc bounds (FAArc) on a fine exact grid of a in [2/3, 1] and eps in [0, 1/100]
bad = 0; n = 0
for i in range(0, 601):
    a = Q(2, 3) + Q(i, 1800)
    assert left(a) == Q(7, 10) - Q(31, 100) * a and right(a) == Q(13, 10) - Q(69, 100) * a
    for e in (Q(0), Q(1, 10**6), Q(16, 10**4), Q(1, 200), Q(1, 100)):
        lo, hi = left(a) - 2 * e, right(a) + 2 * e
        n += 1
        if not (0 <= lo < hi <= 1): bad += 1
        assert 1 - (hi - lo) == p(a) - 4 * e
say("arc: formulas and 1-(hi-lo) = p_a - 4eps exact at", n, "points; arc_bounds failures:", bad)
# the smallest lo and largest hi over the range (where arc_bounds is tightest)
say("arc: min lo at a=1, eps=1/100:", left(Q(1)) - Q(2, 100), "; max hi at a=2/3, eps=1/100:", right(Q(2, 3)) + Q(2, 100))

# 2. cancellation (FAMargin): p(U-D) - (p/a) D at U = b d(a) - 2, D = 3b/10 equals p b/100 - 2p, identically in b
for i in range(0, 301):
    a = Q(2, 3) + Q(i, 900)
    for b in (Q(1), Q(10**6), Q(12345, 7)):
        lhs = p(a) * (b * d(a) - 2 - Q(3, 10) * b) - p(a) / a * (Q(3, 10) * b)
        assert lhs == p(a) * b / 100 - 2 * p(a)
say("cancellation identity: exact at 903 points")

# 3. the surplus bound as a function of a, b, T: g = p b/100 - 2p - 24 b/T - 64 - 128/5 - 6b/1000
def g(a, b, T): return p(a) * b / 100 - 2 * p(a) - Q(24) * b / T - 64 - Q(128, 5) - Q(6, 1000) * b
# p is increasing in a, and the b-coefficient of p b/100 - 2p is positive for b > 200: worst a = 2/3
say("p(2/3) =", p(Q(2, 3)), "= 49/75:", p(Q(2, 3)) == Q(49, 75), "; p(1) =", p(Q(1)))
coef = p(Q(2, 3)) / 100 - Q(24, 60000) - Q(6, 1000)
say("b-coefficient of the margin at a=2/3, T=60000:", coef, "=", float(coef))
const = -2 * p(Q(2, 3)) - 64 - Q(128, 5)
bstar = -const / coef
say("margin >= 0 at a=2/3, T=60000 iff b >=", bstar, "=", float(bstar))
# the Lean proof uses p <= 1 for the -2p term: then b >= 7500*(2+64+128/5) = 687000
say("with -2p bounded by -2 (as in the Lean proof): b >=", (2 + 64 + Q(128, 5)) / coef)
say("Lean proof's floor b >= 10^6: (32*1^4)^5 =", 32**5, ">= 10^6:", 32**5 >= 10**6)
# critical T: margin coefficient positive iff 49/7500 - 24/T > 6/1000 iff T > 45000
Tc = Q(24) / (p(Q(2, 3)) / 100 - Q(6, 1000))
say("b-coefficient vanishes at T =", Tc)
# the largest constant c in c*b (for b -> infinity) at T = 60000
say("asymptotic constant at a=2/3, T=60000:", p(Q(2, 3)) / 100 - Q(24, 60000), "=", float(p(Q(2, 3)) / 100 - Q(24, 60000)))

# 4. the 909 margins of check.py's control, recomputed with my own formulas (same grid a = i/300, same U, D)
T = 60000; b = (32 * T**4)**5
cnt = 0; worst = None
for i in range(200, 301):
    a = Q(i, 300)
    Umin = b * d(a) - 2
    import math
    U0 = -((-b * d(a).numerator) // d(a).denominator)   # ceil(b d(a))
    for U in (U0 - 2, U0, b):
        for D in (0, 1, 3 * b // 10):
            fast = p(a) * (U - D) - Q(12 * b, T) - 64
            slow = p(a) / a * D + Q(12 * b, T) + Q(128, 5)
            m = fast - slow - Q(6, 1000) * b
            assert m >= 0
            cnt += 1
            if worst is None or m < worst[0]: worst = (m, a, U - U0, D)
say("control margins:", cnt, "all >= 0.006b; smallest margin/b =", float(worst[0] / b), "at a =", worst[1], "U = ceil(b d)+", worst[2], "D = 3b//10" if worst[3] == 3 * b // 10 else worst[3])
say("b = (32*60000^4)^5 has", len(str(b)), "digits; b =", f"{b:.6e}" if False else str(b)[:6] + "...e" + str(len(str(b)) - 1))
crude = p(Q(2, 3)) * (d(Q(2, 3)) - Q(3, 10)) - Q(3, 10)
say("full slow charge at a=2/3, v-u=bd, #D=3b/10: (p(d-3/10)-3/10) b =", crude, "b; equals 1/1875:", crude == Q(1, 1875))

# 5. mutants (changes that must fail), for b -> infinity and at the threshold
# (i) T >= 45000 instead of 60000: coefficient exactly 0, margin negative for every b
say("mutant T=45000: b-coefficient", p(Q(2, 3)) / 100 - Q(24, 45000) - Q(6, 1000), "-> margin = const < 0: FAILS (every b)")
say("mutant T=45001: b-coefficient", p(Q(2, 3)) / 100 - Q(24, 45001) - Q(6, 1000), "> 0: holds for b large (room)")
# (ii) #D <= (3/10 + delta) b: the b-coefficient drops by delta*p(1+1/a); at a = 2/3 that is delta*49/30
dl = (p(Q(2, 3)) / 100 - Q(24, 60000) - Q(6, 1000)) / (p(Q(2, 3)) * (1 + Q(3, 2)))
say("mutant #D <= (3/10+delta)b: holds for large b iff delta <", dl, "; at delta = 1/100 the coefficient is",
    p(Q(2, 3)) / 100 - Q(24, 60000) - Q(6, 1000) - Q(1, 100) * p(Q(2, 3)) * Q(5, 2), ": FAILS")
# (iii) 0.006 -> 0.0062
say("mutant 0.0062: b-coefficient", p(Q(2, 3)) / 100 - Q(24, 60000) - Q(62, 10000), ": FAILS at a=2/3 for every b")
# (iv) v-u >= b d(a) - 2 weakened to b d(a) - b/1000: coefficient drops by p/1000 = 49/75000
say("mutant v-u >= b d(a) - c b: coefficient 1/7500 - c p(2/3) > 0 iff c <", coef / p(Q(2, 3)),
    "; at c = 1/4000 the coefficient is", coef - p(Q(2, 3)) / 4000, "(FAILS), at c = 1/5000:", coef - p(Q(2, 3)) / 5000, "(room)")
# (v) drift eps = 16/B: 4 eps * weight <= 64 uses weight <= b <= B; with weight = b = B exactly it is an equality
say("drift cost 4*(16/B)*b at b = B:", 4 * Q(16) , "(equality; the 64 is sharp for the proof's bound)")

print("\n".join(out))
