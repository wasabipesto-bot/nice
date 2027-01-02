"""Referee B, PR 374: exact rational arithmetic for the constants, strips, propagation and mutants.
Own code; standard library only; a few seconds."""
from fractions import Fraction as F
from math import floor, ceil
import itertools

S = F(2, 3)
L = (S - F(1, 1000))**2          # leftEdge
R = (S + F(1, 1000))**3          # rightEdge
out = []
def say(*a):
    out.append(" ".join(str(x) for x in a))

# 1. slope caps, exactly. square side: slope(3/2, x) = (3/2) sqrt(x); at x = L it is (3/2)(1997/3000).
sq_cap = F(3, 2) * (S - F(1, 1000))
cb_cap = F(2, 3) / (S + F(1, 1000))
say("square-side cap (3/2)sqrt(L) =", sq_cap, "; check (sq_cap)^2 == (9/4)L:", sq_cap**2 == F(9, 4) * L)
say("cube-side cap (2/3)R^(-1/3) =", cb_cap, "; check cb_cap^3 == (8/27)/R:", cb_cap**3 == F(8, 27) / R)
say("1997/2000 < 2000/2003:", sq_cap < cb_cap, " 2000*2000 - 1997*2003 =", 2000*2000 - 1997*2003)

# 2. gap1000: 1000(a + 16/B) <= 999 with a = cap.
for name, cap in (("square", sq_cap), ("cube", cb_cap)):
    thr = F(16000) / (999 - 1000 * cap)
    say(f"gap1000 {name}: holds for all slopes <= cap iff B >=", thr, "=", float(thr))
say("gap1000 at B=100000, a=2000/2003: 1000(a+16/B) =", 1000 * (cb_cap + F(16, 100000)), "=",
    float(1000 * (cb_cap + F(16, 100000))), "<= 999:", 1000 * (cb_cap + F(16, 100000)) <= 999)

# 3. cost arithmetic: three strips, each real width + 2.
w_sq = F(4, 9) * 1 - L + 1
w_cb = R - F(8, 27) + 0  # times B, plus 1
c = (F(4, 9) - L) + (R - F(8, 27))
say("4/9 - L =", F(4, 9) - L, "; R - 8/27 =", R - F(8, 27), "; sum c =", c, "=", float(c))
say("bound #discarded <= c*B + 9 (three strips, widths +1 each, +2 each)")
thr = F(9) / (F(1, 200) - c)
say("c*B + 9 <= B/200 iff B >=", thr, "=", float(thr))
say("room at B = 10000: B/200 - (cB+9) =", F(10000, 200) - (c * 10000 + 9), "=", float(F(10000, 200) - (c * 10000 + 9)))
say("C4.114 0.015B minus B/200 = B/100:", F(15, 1000) - F(1, 200) == F(1, 100))
say("share of the first-level count paid by the trim bound at large B: c/0.015 =", float(c / F(15, 1000)),
    "; stated budget (1/200)/(15/1000) =", F(1, 200) / F(15, 1000))

# 4. strip_bound: #Icc(floor x, floor y) <= y - x + 2 for 0 <= x <= y, on a rational grid.
def card(x, y):
    return floor(y) - floor(x) + 1
worst = F(-10)
tested = 0
fail_plus1 = None
grid = sorted({F(n, d) for d in range(1, 13) for n in range(0, 5 * d + 1)})
for x in grid:
    for y in grid:
        if x > y:
            continue
        tested += 1
        k = card(x, y)
        assert k <= y - x + 2, (x, y)
        worst = max(worst, k - (y - x))
        if fail_plus1 is None and k > y - x + 1:
            fail_plus1 = (x, y, k)
say("strip_bound on", tested, "rational pairs in [0,5] with denominators <= 12: no failure; sup of card-(y-x) seen =", worst)
say("MUTANT strip_bound with +1 in place of +2: fails at x, y, card =", fail_plus1)

# 5. propagate: arithmetic of the child update, extremes, exact (ties included).
def in_range(Bs, P):
    return F(Bs, 1) / 8 <= P and P + 1 <= Bs
def guard(q, Bs, P, Q):
    side = (q == "sq" and P + 1 <= Bs * L) or (q == "cb" and Bs * R <= P)
    return in_range(Bs, P) and in_range(Bs, Q) and side
checked = 0
fails = {"i=b": None, "s=b": None}
scales = [F(10000), F(10004), F(100000), L.denominator, R.denominator, F(20001, 2)]
for Bs in scales:
    for q in ("sq", "cb"):
        # extreme fast labels allowed by the guard, and extreme slow labels
        if q == "sq":
            Ps = [ceil(Bs / 8), floor(Bs * L) - 1]
        else:
            Ps = [ceil(Bs * R), floor(Bs) - 1]
        Qs = [ceil(Bs / 8), floor(Bs) - 1]
        for P, Q in itertools.product(Ps, Qs):
            if not guard(q, Bs, P, Q):
                continue
            for b in (2, 3, 7, 10000, 10007):
                for i in sorted({0, 1, b // 2, b - 1}):
                    for s in sorted({0, 1, b // 2, b - 1}):
                        assert guard(q, b * Bs, b * P + i, b * Q + s), (q, Bs, P, Q, b, i, s)
                        checked += 1
                # mutants: digit b (outside the half-open radix range)
                if not guard(q, b * Bs, b * P + b, b * Q) and fails["i=b"] is None:
                    fails["i=b"] = (q, Bs, P, Q, b)
                if not guard(q, b * Bs, b * P, b * Q + b) and fails["s=b"] is None:
                    fails["s=b"] = (q, Bs, P, Q, b)
say("propagate arithmetic:", checked, "child updates at guard-extreme labels, 6 scales (3 with integral cutoffs/ties, one non-integral), no failure")
say("MUTANT child fast digit i = b: guard fails at (q, B, P, Q, b) =", fails["i=b"])
say("MUTANT child slow digit s = b: guard fails at (q, B, P, Q, b) =", fails["s=b"])
# tie case: B*L integral and P + 1 = B*L exactly
Bt = L.denominator
P = Bt * L - 1
say("tie: B = L.denominator =", Bt, ", B*L =", Bt * L, "; P = B*L - 1 guarded:", guard("sq", Bt, P, ceil(Bt / 8)),
    "; child (b=7, i=6) guarded:", guard("sq", 7 * Bt, 7 * P + 6, 7 * ceil(Bt / 8)))
Bt = R.denominator
P = Bt * R
say("tie: B = R.denominator =", Bt, ", B*R =", Bt * R, "; P = B*R guarded:", guard("cb", Bt, P, ceil(Bt / 8)),
    "; child (b=7, i=0) guarded:", guard("cb", 7 * Bt, 7 * P, 7 * ceil(Bt / 8)))

# 6. MUTANT: square side with P <= B*L (instead of P + 1 <= B*L): is slope at P+1 still <= 2000/2003 ?
# slope(3/2, (P+1)/B) <= cb_cap  iff  (9/4)(P+1)/B <= cb_cap^2.
Lp = F(4, 9) * cb_cap**2
say("square side: slope <= 2000/2003 iff x/B <= L' = (4/9)(2000/2003)^2 =", float(Lp), "; L =", float(L), "; L'-L =", float(Lp - L))
found = None
for Bs in range(10000, 400000):
    P = floor(Bs * L)      # largest P with P <= B L
    if (P + 1) > Bs * Lp:
        found = (Bs, P, float(F(3, 2) * ((F(P + 1, Bs)) ** 0.5 if False else 0)))
        found = (Bs, P)
        break
say("MUTANT side P <= B*L: first integral B >= 10000 where the slope at P+1 exceeds 2000/2003: (B, P) =", found)
if found:
    Bs, P = found
    say("   check (9/4)(P+1)/B > (2000/2003)^2:", F(9, 4) * F(P + 1, Bs) > cb_cap**2)

# 7. MUTANT guard_slope with 1997/2000 on the cube side: slope at P = ceil(B R) vs 1997/2000
# slope(2/3, P/B) = (2/3)(B/P)^(1/3) > 1997/2000  iff (8/27)(B/P) > (1997/2000)^3
found = None
for Bs in range(100000, 101000):
    P = ceil(Bs * R)
    if F(8, 27) * F(Bs, P) > sq_cap**3:
        found = (Bs, P)
        break
say("MUTANT 1997/2000 on the cube side: first B >= 100000 with slope at P = ceil(BR) above 1997/2000: (B, P) =", found)

open_path = __file__.rsplit("/", 1)[0] + "/arith.out"
with open(open_path, "w") as f:
    f.write("\n".join(out) + "\n")
print("\n".join(out))
