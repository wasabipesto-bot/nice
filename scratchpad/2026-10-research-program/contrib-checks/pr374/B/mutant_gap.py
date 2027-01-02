"""Referee B, PR 374: mutants of gap1000 on an explicit guarded Portion (cube side, exact tie P = B*R).
B real: B = n / rightEdge, so P = n = B*R exactly and the slope at lo = P is exactly 2000/2003.
Exact rationals for every decision except the height test `top` (60 digits, margin printed)."""
from fractions import Fraction as F
from decimal import Decimal as Dm, getcontext
getcontext().prec = 60
R = (F(2, 3) + F(1, 1000))**3
CAP = F(2000, 2003)
def dm(x):
    return Dm(x.numerator) / Dm(x.denominator)
def height_cb(B, x):  # B (x/B)^(2/3)
    y = dm(x) / dm(B)
    return dm(B) * (y * y) ** (Dm(1) / Dm(3))
a = CAP                                     # slope(2/3, R) = (2/3)/(2/3 + 1/1000) exactly
d = F(3, 10) * (1 + 1 / a) + F(1, 100)      # depth a
out = []
found = []
for n in range(9525, 9567):
    B = F(n) / R
    P = n
    Hlo = height_cb(B, F(P))
    Q = int(Hlo)                            # floor (positive)
    Hhi = height_cb(B, F(P) + d)
    portion = (P <= P and F(P) + d <= P + 1 and Dm(Q) <= Hlo and Hhi <= Dm(Q + 1) and d >= 0
               and F(2, 3) <= CAP)  # slope decreasing on the cube side: max at lo = 2000/2003 <= 1, min at hi >= 2/3
    # slope at hi >= 2/3: (2/3)(B/(P+d))^(1/3) >= 2/3 iff B >= P + d
    portion = portion and B >= P + d
    guard = B / 8 <= P and P + 1 <= B and B / 8 <= Q and Q + 1 <= B and B * R <= P
    if portion and guard:
        found.append((n, B, Q, float(Dm(Q + 1) - Hhi)))
out.append(f"explicit guarded Portions with lo = P = B*R (slope exactly 2000/2003), B in [32000, 32145): {len(found)}")
n, B, Q, room = found[0]
out.append(f"first: n = P = {n}, B = n/R = {float(B):.6f}, Q = {Q}, top margin {room:.4f}")
for K, thr_name in ((1000, "gap1000 at this B"),):
    lhs = K * (a + F(16) / B)
    out.append(f"MUTANT gap1000 with B >= 32000 in place of 100000: 1000(a + 16/B) = {float(lhs):.6f} <= 999: {lhs <= 999}  (fails exactly)")
out.append(f"exact threshold of gap1000 over all slopes <= 2000/2003: B >= {float(F(16000) / (999 - 1000 * CAP)):.4f}; B >= 32145 holds with room")
# K = 667 instead of 1000 at the actual pool seed of the B = 27e9 run (slope exactly 2000/2003, P = BR exactly)
Bt = F(27 * 10**9)
for K in (667, 668):
    ok = K * (CAP + F(16) / Bt) <= K - 1
    out.append(f"K-condition K(a + 16/B) <= K - 1 at the tie seed (B = 27e9, a = 2000/2003): K = {K}: {ok}")
out.append(f"least K that any cap-2000/2003 portion allows as B grows: K >= 2003/3 = {float(F(2003, 3)):.4f}")
print("\n".join(out))
open(__file__.rsplit("/", 1)[0] + "/mutant_gap.out", "w").write("\n".join(out) + "\n")
