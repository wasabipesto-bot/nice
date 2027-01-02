"""Referee B, PR 374: the notes' control counts, recomputed from the notes' own description with integer
arithmetic (not from check.py's code), plus the strip budget at the count threshold. Well under a second."""
from fractions import Fraction as F

LN, LD = 1997**2, 3000**2          # leftEdge  = LN/LD
RN, RD = 2003**3, 3000**3          # rightEdge = RN/RD
def fl(n, d):  # floor(n/d), d > 0
    return n // d
def ce(n, d):
    return -((-n) // d)

scales = [10000, 10003, 100000, 108000, 108005, 216000, 2700000, LD, RD, (700 * 10000**8)**2]
units = removed = ties = untrimmed = updates = 0
lines = []
for B in scales:
    # three strips of 374's `cost`, each Icc(floor x, floor y), counted exactly
    # direct: floor(y) - floor(x) + 1 with x = BL - 1, y = B(4/9)
    n1 = fl(4 * B, 9) - (fl(B * LN, LD) - 1) + 1
    n2 = fl(B * RN, RD) - (fl(8 * B, 27) - 1) + 1
    n3 = fl(B, 8) - (fl(B, 8) - 1) + 1          # floor(B/8) - floor(B/8 - 1) + 1 = 2
    budget_ok = 200 * (n1 + n2 + n3) <= B
    lines.append(f"B = {B}: strips {n1} + {n2} + {n3} = {n1 + n2 + n3}; 200*total <= B: {budget_ok}; total/B = {float(F(n1 + n2 + n3, B)):.7f}")
    for side in ("sq", "cb"):
        if side == "sq":
            lo, hi = ce(B, 4), fl(4 * B, 9)
            keep = lambda p: LD * (p + 1) <= LN * B
            tie = (B * LN) % LD == 0
        else:
            lo, hi = ce(8 * B, 27), fl(B * 199**3, 200**3)
            keep = lambda p: RD * p >= RN * B
            tie = (B * RN) % RD == 0
        ties += tie
        # untrimmed control: the unit touching the split has slope exactly 1 at its end when 27 | B (9 | B for the
        # square end 4B/9, 27 | B for the cube start 8B/27): slope above the cap 2000/2003
        if B % 27 == 0:
            p = hi - 1 if side == "sq" else lo
            end = F(p + 1, B) if side == "sq" else F(p, B)
            over = (F(9, 4) * end > F(2000, 2003)**2) if side == "sq" else (F(8, 27) / end > F(2000, 2003)**3)
            untrimmed += over
        if B <= 216000:
            for p in range(lo, hi):
                units += 1
                removed += not keep(p)
        # extreme child updates: retained extreme fast labels, slow labels ceil(B/8) and B-1, radix 7, 32, B
        if side == "sq":
            ps = {lo, fl(LN * B, LD) - 1}
        else:
            ps = {ce(RN * B, RD), hi - 1}
        for p in ps:
            for Q in {ce(B, 8), B - 1}:
                for b in (7, 32, B):
                    for i in {0, b // 2, b - 1}:
                        for s in {0, b // 2, b - 1}:
                            u, v = b * p + i, b * Q + s
                            BB = b * B
                            ok = 8 * min(u, v) >= BB and max(u, v) + 1 <= BB and (
                                LD * (u + 1) <= LN * BB if side == "sq" else RD * u >= RN * BB)
                            assert ok, (B, side, p, Q, b, i, s)
                            updates += 1
lines.append(f"whole fast units at the six scales <= 216000: {units}; removed by the trim: {removed}")
lines.append(f"integral cutoffs (ties) among the ten scales and two sides: {ties}")
lines.append(f"untrimmed units at the split with slope above 2000/2003 (27 | B): {untrimmed}")
lines.append(f"extreme child label updates, all guarded: {updates}")
out = "\n".join(lines)
print(out)
open(__file__.rsplit("/", 1)[0] + "/controls.out", "w").write(out + "\n")
