"""Lemma B inequality (10): left side / right side for the three boxes, |V| <= sqrt 7, as a function of P."""
import math
def lhs(P, lH, V=math.sqrt(7), lI=0.14, lK=0.288):
    f1 = lI / 2 - 1 / P; f2 = lK / 2 - 4 / (3 * math.sqrt(P)); f3 = lH / 2 - 4 * V / (3 * math.sqrt(P))
    return f1 * f2 * f3, (f1, f2, f3)
for P in (12500, 100000, 196000, 197000, 200000, 10**6, 10**7, 10**9, 10**12):
    rhs = 1 / (2 * math.sqrt(P))
    out = []
    for name, lH in (("H1", 0.28), ("H2", 0.29), ("L", 0.245)):
        v, f = lhs(P, lH); out.append("%s %.4f" % (name, v / rhs))
    print(P, "ratio lhs/rhs:", ", ".join(out))
# smallest P where (10) holds for box L
lo, hi = 1000, 10**6
while hi - lo > 1:
    mid = (lo + hi) // 2
    if lhs(mid, 0.245)[0] > 1 / (2 * math.sqrt(mid)): hi = mid
    else: lo = mid
print("(10) holds for box L from P =", hi, "; limit ratio grows like sqrt(P):", 0.07*0.144*0.1225*2, "* sqrt(P)")
# with |V| = sqrt 3 and 1 (other slopes)
for V in (1, math.sqrt(3)):
    lo, hi = 1000, 10**6
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if lhs(mid, 0.245, V)[0] > 1 / (2 * math.sqrt(mid)): hi = mid
        else: lo = mid
    print("|V| = %.3f: (10) for box L from P = %d" % (V, hi))
