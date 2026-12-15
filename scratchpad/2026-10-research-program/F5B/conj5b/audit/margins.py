"""Auditor's exact recomputation of the numerical steps of F5B (IC chain, ratio-2 step, (2.2)^6 < 216).
Exact rationals only. Run: python3 -I margins.py"""
from fractions import Fraction as F

def N1(b): return 5 * (b - 1) // 4
def sig(b): return F(3, 20) / (N1(b) + F(1, 4))
def Dexact(b):  # zz b - 3/20 = (b-1) sig + eps0 (4^(b-1) - 1), eps0 = sig / 4^(b+2)
    s = sig(b)
    return (b - 1) * s + s * (4 ** (b - 1) - 1) / F(4) ** (b + 2)

print("== fixed steps of ic_of_216 / des_ic_D216 at b = 216 and their b-dependence")
b = 216
print("hinv1 107/108*y <= 1/b  <=> 107 b <= 108 (b-2) <=> b >= 216; at 216:", 107 * 216, "<=", 108 * 214)
print("heta  6/(b-1) <= 6/215  <=> b >= 216")
print("sigma(216) =", sig(216), "=", float(sig(216)), " 1/1700 =", 1 / 1700, " from (5b-7)sig<=3/5:", F(3, 5) / 1073, float(F(3, 5) / 1073))
for bb in (216, 217, 300, 1000, 4095):
    print(f"  D({bb}) exact = {float(Dexact(bb)):.7f}   in [0.1198,0.1203]: {F(1198,10000) <= Dexact(bb) <= F(1203,10000)}")
# chain bounds for D used in the proof: (b-1)sig <= D <= (b-1)sig + sig/64, sig from des_sig_bounds
bad = [bb for bb in range(216, 4096) if not (F(1198, 10000) <= (bb - 1) * sig(bb) and (bb - 1) * sig(bb) + sig(bb) / 64 <= F(1203, 10000))]
print("b in [216,4095] where the D-bracket [(b-1)sig, (b-1)sig+sig/64] leaves [0.1198,0.1203]:", bad[:10], len(bad))
lo = min(((bb - 1) * sig(bb), bb) for bb in range(216, 4096)); hi = max(((bb - 1) * sig(bb) + sig(bb) / 64, bb) for bb in range(216, 4096))
print("  min lower end", float(lo[0]), "at b =", lo[1], "; max upper end", float(hi[0]), "at b =", hi[1])
# with only the bounds the proof derives (sigma <= 1/1700 and des_sig_bounds), the bracket at worst:
s = F(1, 1700)
print("  from sigma<=1/1700 only: D >= 3/25 - s/5 =", float(F(3, 25) - s / 5), "; D <= 3/25 + s(2/5+1/64) =", float(F(3, 25) + s * (F(2, 5) + F(1, 64))))

y = F(1)  # work in units of y = 1/(b-2)
Qlo = 2 * F(107, 108) - 3 * F(6, 215); Qhi = 2 + 3 * F(6, 215)
print("Q/y in [", float(Qlo), ",", float(Qhi), "]  (claimed [1.89, 2.09]):", Qlo >= F(189, 100), Qhi <= F(209, 100))
A0 = F(189, 100) * F(10, 17)
print("c = 0: A*_0/y >= 1.89*10/17 =", float(A0), " vs 1/2; ratio", float(A0 / F(1, 2)))
Dlo, Dhi = F(1198, 10000), F(1203, 10000)
Ap0 = F(189, 100) * (F(7, 17) / Dhi + F(10, 17))
print("c = 0: A'_0/y >= Q(7/(17D)+10/17) >=", float(Ap0), " (claimed >= 1); A_l >= ", float(Ap0 - F(1, 20) * F(67, 64)), " vs 1/2")
Abar = F(107, 108) - F(3, 2) * F(6, 215)
Apc = (Abar - (1 - Dlo)) / Dlo
print("c != 0: Abar_c/y >=", float(Abar), "; A'_c/y >= (Abar-(1-D))/D at D=0.1198 =", float(Apc), " (claimed >= 0.555):", Apc >= F(111, 200))
fixed = F(111, 200) - F(1, 20) * F(67, 64)
print("c != 0: A_l/y >= 0.555 - (1/20)(67/64) =", fixed, "=", float(fixed), ">= 1/2:", fixed >= F(1, 2))
print("        best from the same chain at 216:", float(Apc - F(1, 20) * F(67, 64)), "ratio to 1/2:", float((Apc - F(1, 20) * F(67, 64)) / F(1, 2)))

print("\n== the same chain with constants re-chosen for each b (not claimed; for the 'true limit' question)")
def chain_ok(b):
    if b < 20: return False
    yb = F(1, b - 2)
    a = F(b - 2, b)            # 1/b = a y exactly
    e = F(6, b - 1)            # |u - 1/b| <= e y exactly (uu_close)
    s_hi = F(3, 5) / (5 * b - 7); s_lo = F(3, 5) / (5 * b - 4)
    D_lo = (b - 1) * sig(b); D_hi = (b - 1) * sig(b) + sig(b) / 64
    Q_lo = 2 * a - 3 * e; Q_hi = 2 + 3 * e
    A0_lo = Q_lo * F(10, 17); A0_hi = Q_hi * F(10, 17) * yb  # A*_0 in absolute units
    if A0_lo < F(1, 2) or A0_hi > F(1, 2): return False
    w = F(67, 64) * F(b - 2, b - 1)  # wt <= 67/(64(b-1)) in units of y
    Ap0 = Q_lo * (F(7, 17) / D_hi + F(10, 17)) if Q_lo > 0 else F(-1)
    if Ap0 - F(1, 20) * w < F(1, 2): return False
    Ab = a - F(3, 2) * e
    Apc = (Ab - (1 - D_lo)) / D_lo
    return Apc - F(1, 20) * w >= F(1, 2)
oks = [bb for bb in range(20, 4096) if chain_ok(bb)]
first = oks[0]
print("smallest b where the chain closes with per-b constants:", first, "; closes for every b in [first, 4095]:", oks == list(range(first, 4096)))

print("\n== ratio-2 step")
print("(2.2)^6 =", F(22, 10) ** 6, "=", float(F(22, 10) ** 6), "; < 216:", F(22, 10) ** 6 < 216, "; smallest integer b with (2.2)^6 < b:", next(bb for bb in range(1, 300) if F(22, 10) ** 6 < bb))
print("six_double: 22^6 =", 22 ** 6, " 10^6*216 =", 10 ** 6 * 216, "; 113379904*S <= 10^6*S*b needs b >= 114, holds at 216")
print("t0: 8 <= b; t3: 8 b^2 <= (b-1)^3 smallest b:", next(bb for bb in range(2, 300) if 8 * bb * bb <= (bb - 1) ** 3))
print("gaps (knice) needs b >= 64; (3.3)^6 =", float(F(33, 10) ** 6), "for the audited triples")
print("ratio 2 with u = 2X, y = X-1: 20X <= 22(X-1) iff X >= 11 (X1 >= 4b from gaps)")

print("\n== worst corner of the input bounds (keeping A*_c = (1 - A*_0) y), as the formaliser's NOTES report")
def worst_ratio(b):
    yb = F(1, b - 2); e = F(6, (b - 1) * (b - 2))
    Q = F(2, b) - 3 * e                      # smallest Q -> smallest A*_0 -> largest A*_c
    A0 = Q * F(10, 17)
    Astc = (1 - A0) * yb
    D = (b - 1) * sig(b)                      # smallest D allowed by des_D_bounds
    Ab = F(1, b) - F(3, 2) * e
    Ap = (Ab - (1 - D) * Astc) / D
    Al = Ap - F(1, 20) * F(67, 64 * (b - 1))
    return Al / (yb / 2)
rs = {bb: worst_ratio(bb) for bb in range(200, 4096)}
m = min(rs, key=rs.get)
print("ratio at 200:", float(rs[200]), " at 216:", float(rs[216]), " min over [200,4095]:", float(rs[m]), "at b =", m,
      "; min over [216,4095]:", float(min(rs[bb] for bb in range(216, 4096))))
print("  (A_l)_c/threshold >= 1 from b =", next(bb for bb in range(20, 4096) if worst_ratio(bb) >= 1 and all(worst_ratio(c) >= 1 for c in range(bb, min(bb + 400, 4096)))))
