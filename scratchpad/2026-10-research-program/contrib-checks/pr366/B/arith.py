"""Referee B, pull request 366: exact rational checks of the arc algebra, the numerical comparison
`surplus`, the thresholds, and the arithmetic mutants. Standard library only, exact Fractions throughout."""
from fractions import Fraction as Q
from math import floor

def depth(a): return Q(3, 10) * (1 + 1 / a) + Q(1, 100)
def rate(a): return Q(2, 5) + Q(19, 50) * a
def left(a): return 1 - a * depth(a)
def right(a): return 1 - a * (1 - depth(a))
def fract(x): return x - floor(x)

out = []
def say(*s): out.append(" ".join(str(x) for x in s))

A_GRID = sorted(set([Q(i, 600) for i in range(400, 601)] + [Q(2, 3), Q(1), Q(7, 10), Q(3, 4), Q(9, 10)]))

# 1. identities of the record and of 354's definitions, exactly, on the grid of a
bad = 0
for a in A_GRID:
    d, p = depth(a), rate(a)
    bad += (d != Q(31, 100) + Q(3, 10) / a) + (p != 1 + a - 2 * a * d)
    bad += (left(a) != Q(7, 10) - Q(31, 100) * a) + (right(a) != Q(13, 10) - Q(69, 100) * a)
    bad += not (Q(1, 2) < a * d <= d < 1) + (not p > Q(13, 20))
    bad += not (2 * d > 1 / a)          # slow-side intervals disjoint (record section 2.1)
say("identities on", len(A_GRID), "values of a: failures", bad)

# 2. arc algebra: lo = left - 2e, hi = right + 2e; 1-(hi-lo) = rate - 4e; 0 <= lo < hi <= 1
bad = 0; n = 0
E_GRID = [Q(0), Q(1, 1000), Q(1, 200), Q(1, 100)]
for a in A_GRID:
    for e in E_GRID:
        lo, hi = left(a) - 2 * e, right(a) + 2 * e
        bad += (1 - (hi - lo) != rate(a) - 4 * e) + (not (0 <= lo < hi <= 1)); n += 1
say("arc_length/arc_bounds:", n, "cases, failures", bad)
# largest e for which arc_bounds holds for all a in [2/3, 1]: lo>=0 needs e <= (7/10-31a/100)/2 (min at a=1),
# hi<=1 needs e <= (69a/100-3/10)/2 (min at a=2/3)
emax = min((Q(7, 10) - Q(31, 100)) / 2, (Q(69, 100) * Q(2, 3) - Q(3, 10)) / 2)
say("arc_bounds holds for all a exactly up to e =", emax, "; the statement asks e <= 1/100 (room)")
a, e = Q(2, 3), emax + Q(1, 1000)
say("MUTANT M5 (arc_bounds with e <= 1/10): at a=2/3, e =", e, ": hi =", right(a) + 2 * e, "> 1: FAILS")

# 3. accept_eq: 1 - miss(lo,hi,z) = accept(-2e, a, z), at the ties and around them, exact
def miss(x, y, z):
    f = fract(z - x); return 1 if (0 < f and f < y - x) else 0
def accept(s, a, y):
    return 1 if (fract(y) <= left(a) + s or right(a) - s <= fract(y)) else 0
bad = 0; n = 0
for a in A_GRID[::10]:
    for e in E_GRID:
        lo, hi = left(a) - 2 * e, right(a) + 2 * e
        for base in (0, 7, -3):
            for f in (Q(0), lo, hi, lo - Q(1, 10**9), lo + Q(1, 10**9), hi - Q(1, 10**9), hi + Q(1, 10**9),
                      (lo + hi) / 2, Q(999999, 10**6)):
                z = base + f
                bad += (1 - miss(lo, hi, z) != accept(-2 * e, a, z)); n += 1
say("accept_eq incl. both ties fract = lo, fract = hi (accepted):", n, "cases, failures", bad)

# 4. the drift cost in `lower`: 4*(16/B)*W <= 64 when W <= b <= B; equality at W = b = B
for B in (1600, 10**4, 10**6):
    say("drift cost at W=b=B=%d:" % B, 4 * Q(16, B) * B)
say("MUTANT (64 -> 63 in the step h' of `lower`): at W=b=B the step gives 64 > 63: the STEP FAILS; the end"
    " statement with 63 is NOT DECIDED (its real curvature loss is smaller)")

# 5. `cancellation`: p(x d - 2 - 3x/10) - (p/a)(3x/10) = p x/100 - 2p, exactly
bad = 0
for a in A_GRID:
    for x in (Q(0), Q(1), Q(10**6), Q(12345, 7)):
        p = rate(a)
        bad += (p * (x * depth(a) - 2 - Q(3, 10) * x) - p / a * (Q(3, 10) * x) != p * x / 100 - 2 * p)
say("cancellation:", len(A_GRID) * 4, "cases, failures", bad)

# 6. surplus: worst case of f - s - 6b/1000 under the hypotheses, as a function of a, b, T
def worst(a, b, T, c=Q(6, 1000), Dfrac=Q(3, 10), slackU=2):
    U = b * depth(a) - slackU            # f's lower bound increases in U
    D = Dfrac * b                        # coefficient of D is -p(1+1/a) < 0
    f = rate(a) * (U - D) - Q(12 * b, T) - 64
    s = rate(a) / a * D + Q(12 * b, T) + Q(128, 5)
    return f - s - c * b
T0 = 60000
bth = (32 * T0**4)**5
say("(32*60000^4)^5 has", len(str(bth)), "digits, leading", str(bth)[:6], "; = 2^25 * 6^20 * 10^80:",
    bth == 2**25 * 6**20 * 10**80)
vals = [(worst(a, bth, T0), a) for a in A_GRID]
m, am = min(vals)
say("surplus at b=(32*60000^4)^5, T=60000: min over", len(A_GRID), "a of f-s-0.006b =", float(m), "at a =", am)
say("  coefficient of b at a=2/3:", rate(Q(2, 3)) / 100 - Q(24, T0) - Q(6, 1000),
    "(= 1/7500); constant:", -(2 * rate(Q(2, 3)) + 64 + Q(128, 5)))
# the smallest b for which the conclusion follows from the other hypotheses at T = 60000 (a = 2/3 worst)
bmin = Q(2 * rate(Q(2, 3)) + 64 + Q(128, 5)) / (rate(Q(2, 3)) / 100 - Q(24, T0) - Q(6, 1000))
say("  smallest b with f-s >= 0.006b from hu,hd,hf,hs alone at T=60000:", bmin, "; Lean uses b >= 10^6 (room)")
say("  check at b = 681800:", worst(Q(2, 3), 681800, T0), "; at b = 681799:", worst(Q(2, 3), 681799, T0))
# is a = 2/3 the worst a for every b above bmin? derivative of the a-part: (19/50)(b/100 - 2) > 0
say("  worst a is 2/3 for b > 200 (the a-dependence is rate(a)*(b/100-2))")
# mutants
say("MUTANT M1 (0.006 -> 46/7500 = 0.0061333...):", "value at a=2/3, b=(32*60000^4)^5:",
    float(worst(Q(2, 3), bth, T0, c=Q(46, 7500))), "< 0: FAILS exactly")
say("  0.006 -> 0.006133: value", float(worst(Q(2, 3), bth, T0, c=Q(6133, 10**6))), "(holds: room up to 46/7500)")
T1 = 45000; b1 = (32 * T1**4)**5
say("MUTANT M2 (T >= 60000 -> T >= 45000): at T=45000, b=(32*45000^4)^5, a=2/3:",
    float(worst(Q(2, 3), b1, T1)), "< 0: FAILS exactly")
T2 = 45001; b2 = (32 * T2**4)**5
say("  T = 45001, b=(32*45001^4)^5: min over a", float(min(worst(a, b2, T2) for a in A_GRID)),
    "> 0: holds (surplus is true from T = 45001 at its own threshold)")
say("MUTANT M3 (#D <= 3b/10 -> #D <= 0.3001 b):", float(worst(Q(2, 3), bth, T0, Dfrac=Q(3001, 10000))),
    "< 0: FAILS exactly; room in #D is below b/12250:",
    float(worst(Q(2, 3), bth, T0, Dfrac=Q(3, 10) + Q(1, 12251))), "(3/10+1/12251 holds)")
say("MUTANT M9 (v-u >= b d(a) - 2 -> v-u >= b(d(a) - 1/4000)):",
    float(worst(Q(2, 3), bth, T0, slackU=Q(bth, 4000))), "< 0: FAILS exactly (room below b/4900)")
say("MUTANT M10 (a >= 2/3 -> a >= 3/5 in surplus):", float(worst(Q(3, 5), bth, T0)), "< 0: FAILS exactly")
crude = rate(Q(2, 3)) * (depth(Q(2, 3)) - Q(3, 10)) - Q(3, 10)
say("MUTANT M6 (each forbidden slow digit charged in full, errors ignored): p(d-3/10)-3/10 at a=2/3 =", crude,
    "< 6/1000: FAILS")

# 7. exceptional counts
say("exceptional: 4T^2#E<=B and 4T^2#F<=B give 2T^2(#E+#F)<=B (sum of the two); MUTANT 3T^2(#E+#F)<=B:"
    " with T=1, B=8, #E=#F=2 (allowed by the imported bounds) 12 > 8: not derivable; truth NOT DECIDED")

# 8. content thresholds
say("allowed_lower has content (p(v-u-#D) - 12b/T - 64 > 0 possible) only if 39/50 > 12/T, i.e. T >= 16:",
    Q(39, 50) > Q(12, 15), Q(39, 50) > Q(12, 16))
for T in (13, 16):
    say("  (32*%d^4)^5 =" % T, "%.4e" % (32 * T**4)**5)
b16 = (32 * 16**4)**5
say("  at T=16, b=2^105, a=1, v-u=b, D empty: bound =", float(rate(Q(1)) * b16 - Q(12 * b16, 16) - 64),
    "= %.4f b" % float((rate(Q(1)) - Q(12, 16))))
say("  at T=60000 the bound is p(v-u-#D) - b/5000 - 64")

open("arith.out", "w").write("\n".join(out) + "\n")
print("\n".join(out))
