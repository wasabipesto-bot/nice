"""Referee A, PR 30: recompute every decimal constant of PROOF.md §5 with 60-digit decimal arithmetic
(Python decimal: ln and exp correctly rounded), plus the block-length fact of §2 and the uncovered-position count
of §3, exactly, for all b in a range."""
from decimal import Decimal as D, getcontext
getcontext().prec = 60
ln = lambda x: D(x).ln()
e = D(1).exp()
F = lambda p, q: D(p) / D(q)

def J(u):  # int_0^{2/5} log(u-x) dx
    c = F(2, 5)
    return u * ln(u) - (u - c) * ln(u - c) - c

r1 = -J(F(4, 5)) - F(1, 5) * ln(F(1, 5)) - F(2, 5) * ln(F(4, 5))
print("first-result cost  ", r1, "< 0.624:", r1 < D("0.624"))
dext = F(2, 5) + F(2, 5) * (1 - (-F(1, 2)).exp())
print("D_ext target       ", dext, "> 0.5573:", dext > D("0.5573"))
mid = (1 - 1 / e) / 5
print("D target           ", dext + mid, "> 0.6838:", dext + mid > D("0.6838"))
theta = 1 - F(3, 5) / e
print("1-3/(5e)           ", theta, " > 3/4:", theta > D("0.75"))
lim2 = F(2, 5) - F(4, 5) * ln(F(2, 5)) - F(1, 5) * ln(F(1, 5))
print("second cost limit  ", lim2, "< 1.455:", lim2 < D("1.455"))
lim3 = F(2, 5) - F(2, 5) * ln(F(2, 5)) - F(3, 5) * ln(F(3, 5))
print("common-alpha limit ", lim3, "< 1.074:", lim3 < D("1.074"))
# limit of -J(2/5+d) as d->0 is -(2/5)ln(2/5)+2/5 (d ln d -> 0); check numerically along d -> 0
for k in (3, 6, 9, 12):
    d = D(10) ** (-k)
    v2 = -J(F(2, 5) + d) - F(1, 5) * ln(F(1, 5)) - F(2, 5) * ln(F(2, 5) - d)
    cov = F(2, 5) + F(1, 5) * (1 - 1 / e) + (F(2, 5) - d) * (1 - (-(F(2, 5)) / (F(2, 5) - d)).exp())
    print(f"delta=1e-{k}: cost {v2:.12f}  coverage {cov:.12f}")
# coverage formula as a function of delta is increasing to the limit? print monotone check at a few deltas
print("coverage at delta=0.01:", F(2,5)+F(1,5)*(1-1/e)+(F(2,5)-D('0.01'))*(1-(-(F(2,5))/(F(2,5)-D('0.01'))).exp()))
# PR 28 constant for comparison: 1-(3/5)exp(-3/5)
print("PR28 theta bound 1-(3/5)e^{-3/5}:", 1 - F(3, 5) * (-F(3, 5)).exp())
print("random root 1-1/e:", 1 - 1 / e)

# §2 block-length fact and §3 uncovered count, exact
def length(x, b):
    n = 0
    while x:
        x //= b; n += 1
    return n
bad = []
for b in range(7, 160):
    if b % 5 == 1:
        continue
    L = (b + 3) // 5; m = L - 1
    r = b - (5 * m + 2)
    if r not in (0, 1, 2, 3):
        bad.append(("r", b, r)); continue
    # combined length as a function of H for n in [H b^m, (H+1) b^m): constant on the block iff endpoints agree
    P = b ** m
    good_H = next((H for H in range(1, b) if length((H * P) ** 2, b) + length((H * P) ** 3, b) == b
              and length(((H + 1) * P - 1) ** 2, b) + length(((H + 1) * P - 1) ** 3, b) == b), None)
    if good_H is None:
        bad.append(("noH", b))
    # every root of I_b has exactly L digits: check lengths l = L-1 and L+1 cannot give b
    for l in (L - 1, L + 1):
        lo, hi = 5 * l - 3, 5 * l
        if lo <= b <= hi:
            bad.append(("len", b, l))
    # §3: tested positions 3m-2T, low 2s, uncovered = b-5m+4T <= 4T+5 for any T
    if not (2 <= b - 5 * m <= 5):
        bad.append(("unc", b))
print("block/length/uncovered failures for 7<=b<160, b%5!=1:", bad[:20], len(bad))
