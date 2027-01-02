"""Referee A, pull request 374: exact checks of the split trim (own code, standard library only).

Every decision is made in exact rational arithmetic (fractions.Fraction, integer floors and ceilings).
Slopes: q = 3/2 at x/B: (3/2)(x/B)^(1/2), compared by squaring; q = 2/3 at x/B: (2/3)(x/B)^(-1/3), by cubing.
"""
from fractions import Fraction as Fr
import math
import sys

S = Fr(2, 3)
L = (S - Fr(1, 1000)) ** 2          # leftEdge
R = (S + Fr(1, 1000)) ** 3          # rightEdge
MS = Fr(1997, 2000)                 # square-side cutoff slope
MC = Fr(2000, 2003)                 # cube-side cutoff slope
fails = []


def floor(x):
    return math.floor(x)


def ceil(x):
    return math.ceil(x)


def sq_slope_le(xB, m):            # (3/2)*sqrt(xB) <= m, xB >= 0, m > 0
    return Fr(9, 4) * xB <= m * m


def cb_slope_le(xB, m):            # (2/3)*xB^(-1/3) <= m, xB > 0, m > 0
    return Fr(8, 27) <= m ** 3 * xB


def strip_count(x, y):             # #Icc floor(x) floor(y), x >= 0
    return max(0, floor(y) - floor(x) + 1)


def check(name, cond):
    if not cond:
        fails.append(name)
        print("FAIL", name)


out = []
P = out.append

# 1. constants
P("1. constants")
P(f"L = {L} , R = {R}")
check("sqrtL", (S - Fr(1, 1000)) ** 2 == L and Fr(3, 2) * (S - Fr(1, 1000)) == MS)
check("cbrtR", Fr(2, 3) / (S + Fr(1, 1000)) == MC)
P(f"(3/2)sqrt(L) = {Fr(3,2)*(S-Fr(1,1000))} ; 2/(3 R^(1/3)) = {Fr(2,3)/(S+Fr(1,1000))}")
P(f"1997/2000 < 2000/2003: {MS < MC} (difference {MC-MS})")
check("L,R in domain [1/8,1]", Fr(1, 8) <= L <= 1 and Fr(1, 8) <= R <= 1)
Bstar = Fr(16000 * 2003, 997)
P(f"gap1000 from guard_slope: 1000(2000/2003 + 16/B) <= 999 iff B >= 16000*2003/997 = {Bstar} = {float(Bstar):.4f}")
for B in (32144, 32145, 100000):
    P(f"  B = {B}: 1000*(2000/2003+16/B) = {float(1000*(MC+Fr(16,B))):.6f} <= 999: {1000*(MC+Fr(16,B)) <= 999}")
check("gap1000 at 100000", 1000 * (MC + Fr(16, 100000)) <= 999)
P(f"  room at B = 100000: 999 - 1000(2000/2003 + 16/100000) = {999-1000*(MC+Fr(16,100000))} ~ {float(999-1000*(MC+Fr(16,100000))):.6f}")
csum = (Fr(4, 9) - L) + (R - Fr(8, 27))
P(f"strip widths: 4/9 - L = {Fr(4,9)-L}, R - 8/27 = {R-Fr(8,27)}, sum c = {csum} ~ {float(csum):.9f}")
Bmin = Fr(9) / (Fr(1, 200) - csum)
P(f"width+2 budget c*B + 9 <= B/200 iff B >= {Bmin} ~ {float(Bmin):.3f}")
P(f"count_seeds constant: 15/1000 - 1/200 = {Fr(15,1000)-Fr(1,200)}")
thr = (700 * (10000 ** 2) ** 4) ** 2
P(f"threshold (700*(10000^2)^4)^2 = {thr:.3e} exact {thr == 49 * 10**68}")
T = 60000
P(f"branching's least b (32*60000^4)^5 = {float((32*T**4)**5):.6e}")

# 2. strips: exact counts against width + 2 and the budget, at integral and non-integral B and ends
P("")
P("2. strips (nearSquare, nearCube, bottom): count, width+2 bound, total vs B/200")
scales = [Fr(10000), Fr(10001), Fr(10003), Fr(20001, 2), Fr(1234567, 100), Fr(100000), Fr(108000),
          Fr(9 * 10**6), Fr(27 * 10**9), Fr(54 * 10**9), Fr(27 * 10**9 + 1), Fr(10**6), Fr(thr), Fr(thr + 3)]
for B in scales:
    strips = [(B * L - 1, B * S**2), (B * S**3 - 1, B * R), (B / 8 - 1, B / 8)]
    cnt = [strip_count(x, y) for x, y in strips]
    for k, ((x, y), c) in enumerate(zip(strips, cnt)):
        check(f"strip{k} B={B}", c <= y - x + 2 and x >= 0)
    tot = sum(cnt)
    check(f"budget B={B}", 200 * tot <= B)
    ints = [(B * L).denominator == 1, (B * R).denominator == 1, (B / 8).denominator == 1]
    P(f"  B = {str(B) if B < 10**12 else f'{float(B):.4e}'}: counts {cnt}, total {tot}, B/200 = {float(B/200):.4g},"
      f" ratio {float(tot/B):.7f}; BL, BR, B/8 integral: {ints}")
# mutant: budget B/400
B = Fr(10**6)
tot = sum(strip_count(x, y) for x, y in [(B*L-1, B*S**2), (B*S**3-1, B*R), (B/8-1, B/8)])
P(f"  mutant budget B/400 at B = 10^6: strip total {tot} > B/400 = {B/400}: {tot > B/400}")

# 3. full scans of fast unit starts: trim rule, slope bounds at the worst end, removed units inside the strips
P("")
P("3. scans of all unit starts of the two bands")
def band(B, left):
    return (ceil(B / 4), floor(B * S**2)) if left else (ceil(B * S**3), floor(B * Fr(199, 200)**3))

tot_checked = tot_removed = 0
scan_scales = [Fr(10000), Fr(10003), Fr(100000), Fr(108000), Fr(108005), Fr(216000)]
extra = [Fr(20001, 2), Fr(9 * 10**6 // 10 ** 3)]  # a non-integral scale and 9000
for B in scan_scales + extra:
    per = []
    for left in (True, False):
        lo, hi = band(B, left)
        checked = removed = capfail_removed = 0
        worst = Fr(0)
        for p in range(lo, hi):
            keep = (p + 1 <= B * L) if left else (B * R <= p)
            checked += 1
            if keep:
                if left:
                    ok = sq_slope_le(Fr(p + 1, 1) / B, MS)      # sharper 1997/2000 at the right end
                    worst = max(worst, Fr(9, 4) * (p + 1) / B)
                else:
                    ok = cb_slope_le(Fr(p) / B, MC)             # 2000/2003 at the left end
                check(f"slope keep B={B} p={p} left={left}", ok)
                # in range for the fast label
                check(f"range B={B} p={p}", B / 8 <= p and p + 1 <= B)
            else:
                removed += 1
                if left:
                    check(f"in nearSquare B={B} p={p}", floor(B*L-1) <= p <= floor(B*S**2))
                    capfail_removed += not sq_slope_le(Fr(p + 1) / B, MC)
                else:
                    check(f"in nearCube B={B} p={p}", floor(B*S**3-1) <= p <= floor(B*R))
                    capfail_removed += not cb_slope_le(Fr(p) / B, MC)
        per.append((left, lo, hi, checked, removed, capfail_removed))
        if B in scan_scales:
            tot_checked += checked
            tot_removed += removed
    P(f"  B = {B}: " + "; ".join(f"{'square' if l else 'cube'} [{lo},{hi}) units {c}, removed {r},"
                                 f" of which fail the 2000/2003 cap {cf}" for l, lo, hi, c, r, cf in per))
P(f"  six scales of the notes: {tot_checked} unit starts, {tot_removed} removed (notes: 487,540 and 1,475)")

# 4. the untrimmed controls (unit touching the split) at scales divisible by 27
P("")
P("4. untrimmed controls: unit [hi-1, hi] (square) and [lo, lo+1] (cube) against 2000/2003")
ctrl = 0
for B in [Fr(108000), Fr(216000), Fr(2700000), Fr(27 * 10**9)]:
    lo, hi = band(B, True)
    a = sq_slope_le(Fr(hi) / B, MC)
    lo2, hi2 = band(B, False)
    c = cb_slope_le(Fr(lo2) / B, MC)
    P(f"  B = {B}: square unit end {hi}, slope^2 = {float(Fr(9,4)*hi/B):.9f}, cap holds: {a}; "
      f"cube unit start {lo2}, cap holds: {c}")
    ctrl += (not a) + (not c)
P(f"  controls failing the cap: {ctrl} of 8 (notes: eight)")

# 5. child updates: InRange, side test, normalized containment, slope on the child unit
P("")
P("5. child updates (i, s < b) at extreme parent labels; and controls i = b, s = b")
nchild = 0
ctrl_fail = {"i=b": 0, "s=b": 0}
for B in [Fr(10000), Fr(10003), Fr(20001, 2), Fr(100000), Fr(9 * 10**6), Fr(27 * 10**9)]:
    for left in (True, False):
        lo, hi = band(B, left)
        if left:
            start, stop = lo, floor(B * L)        # kept p: p + 1 <= B L
        else:
            start, stop = ceil(B * R), hi         # kept p: B R <= p
        Qs = [ceil(B / 8), floor(B) - 1]
        for p in {start, stop - 1}:
            assert ((p + 1 <= B * L) if left else (B * R <= p)) and B / 8 <= p and p + 1 <= B
            for Q in Qs:
                assert B / 8 <= Q and Q + 1 <= B
                for b in (2, 3, 7, 32, 10000):
                    bB = b * B
                    for i in sorted({0, 1, b // 2, b - 1}):
                        for s in sorted({0, 1, b // 2, b - 1}):
                            u, v = b * p + i, b * Q + s
                            ok = (bB / 8 <= u and u + 1 <= bB and bB / 8 <= v and v + 1 <= bB)
                            ok = ok and ((u + 1 <= bB * L) if left else (bB * R <= u))
                            ok = ok and Fr(u, 1) / bB >= Fr(p) / B and Fr(u + 1) / bB <= Fr(p + 1) / B
                            ok = ok and (sq_slope_le(Fr(u + 1) / bB, MC) if left else cb_slope_le(Fr(u) / bB, MC))
                            check(f"child B={B} p={p} Q={Q} b={b} i={i} s={s}", ok)
                            nchild += 1
                    # controls with a digit outside the radix
                    u = b * p + b
                    bad = not ((u + 1 <= bB) and ((u + 1 <= bB * L) if left else (bB * R <= u)))
                    ctrl_fail["i=b"] += bad
                    v = b * Q + b
                    ctrl_fail["s=b"] += not (v + 1 <= bB)
P(f"  child label checks: {nchild}, failures {sum(1 for f in fails if f.startswith('child'))}")
P(f"  controls (instances where the guard fails): digit i = b: {ctrl_fail['i=b']}, slow label s = b: {ctrl_fail['s=b']}")

# 6. mutants
P("")
P("6. mutants")
# M1: square side P <= B L (the +1 dropped): guard_slope's 2000/2003 on the closed unit
for B in [Fr(10000), Fr(100000), Fr(10**6)]:
    p = floor(B * L)
    P(f"  M1 B = {B}: p = floor(BL) = {p}, slope at p+1 <= 2000/2003: {sq_slope_le(Fr(p+1)/B, MC)},"
      f" slope^2 = {float(Fr(9,4)*(p+1)/B):.9f} vs {float(MC*MC):.9f}; gap1000 at lo = p: "
      f"{Fr(9,4)*Fr(p)/B <= (Fr(999,1000) - Fr(16)/B)**2}")
Bm1 = 1 / (Fr(4, 9) * MC * MC - L)
P(f"  M1 bound for all p <= BL holds iff 1/B <= (4/9)(2000/2003)^2 - L, i.e. B >= {float(Bm1):.3f}")
# M2: trim 1/2000 in place of 1/1000
L2 = (S - Fr(1, 2000)) ** 2
R2 = (S + Fr(1, 2000)) ** 3
P(f"  M2 trim 1/2000: cutoff slopes {Fr(3,2)*(S-Fr(1,2000))} and {Fr(2,3)/(S+Fr(1,2000))}, both > 999/1000: "
  f"{Fr(3,2)*(S-Fr(1,2000)) > Fr(999,1000) and Fr(2,3)/(S+Fr(1,2000)) > Fr(999,1000)}")
B = Fr(27 * 10**9)   # B R2 integral? report and test the cube unit starting at ceil(B R2)
p = ceil(B * R2)
a_lo = Fr(p) / B
ok = Fr(8, 27) <= (Fr(999, 1000) - Fr(16) / B) ** 3 * a_lo    # slope at lo <= 999/1000 - 16/B ?
P(f"  M2 at B = 27e9, cube unit p = ceil(B R') = {p}: 1000(a + 16/B) <= 999 at lo = p: {ok}")
# M3 is in section 2. M4 (digit = b) in section 5.
P("")
P(f"FAILURES: {len(fails)}")
for f in fails[:20]:
    P("  " + f)
print("\n".join(out))
