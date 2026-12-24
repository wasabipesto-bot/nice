#!/usr/bin/env python3
"""Round 11 audit, phase 1: the constant chains recomputed independently from the frozen statements.
Exact (Fraction/int) where integer; float for analytic terms at P = 2,000,000 unless said.
Run: python3 -I aud_chains.py"""
import math
from fractions import Fraction as Fr
pi = math.pi
def cdiv(p, q): return -((-p) // q)
def E8(P): return cdiv(5994 * P, 10000)
def T8(P): return (E8(P) - 5) // 2
def W(t):
    t = abs(t); return (2 - t + math.sin(pi * t) / pi) / 4 if t <= 2 else 0.0
def DT(T, z):
    s = math.sin(pi * z)
    return 1.0 if s == 0 else (math.sin(pi * T * z) / (T * s)) ** 2
out = []
def pr(*a): out.append(" ".join(str(x) for x in a))
wt = [999, 988, 960, 910, 835, 738, 624, 501, 377, 263, 166, 91, 41, 13, 2]
w = [x / 1000 for x in wt]
# --- S0 integer conditions over all integers P in [2e6, 2e6+300000) and sparse to 1e10
mins = {}
def s0(P):
    b = 8 * P + 1; E = E8(P); T = T8(P); L = cdiv(b, 5)
    Bmin = cdiv(L, 2); T2 = (Bmin - 3) // 2
    vals = {
        'T>.29968P (100000T-29968P)': 100000 * T - 29968 * P,
        'T<.3P (3P-10T)': 3 * P - 10 * T,
        'b/T<26.7 (267T-10b)': 267 * T - 10 * b,
        '(E-6)-(2T-1)': (E - 6) - (2 * T - 1),
        'F1: L-(P+1029)-E8': L - (P + 1029) - E,
        'M3: T2-.3999P (x10000)': 10000 * T2 - 3999 * P,
        '5ceil(L/2)-4P': 5 * Bmin - 4 * P,
        '5L-(8P+1)': 5 * L - (8 * P + 1),
    }
    for k, v in vals.items():
        if k not in mins or v < mins[k][0]: mins[k] = (v, P)
for P in range(2000000, 2300000): s0(P)
P = 2300000
while P < 10**10: s0(P); P = P * 1001 // 1000 + 7
pr("S0 integer conditions, min over P in [2e6, 2.3e6) all integers + sparse to 1e10:")
for k, (v, P) in mins.items(): pr("  ", k, "min", v, "at P", P, "OK" if v >= 0 else "FAIL")
# --- W1
pr("W1: w_j - 2W(jP/b):")
for P in (2000000, 10**7, 10**12):
    b = 8 * P + 1
    m = min((w[j-1] - 2 * W(j * P / b), j) for j in range(1, 16))
    pr("   P", P, "min margin %.6f at j=%d" % m)
pr("   sum w =", sum(Fr(x, 1000) for x in wt))
# --- analytic at P = 2e6
P = 2000000; m = 8 * P; b = m + 1; T = T8(P)
pr("P0", P, "E8", E8(P), "T8", T, "b/T %.5f" % (b / T))
O1 = 2 * b * math.sqrt(m) / T**2 + 8 / b**3
pr("O1 median cost 2b sqrt(m)/T^2 + 8/b^3 = %.6f (< .357)" % O1)
pr("O1 .357 + 7.508*.019 =", Fr(357, 1000) + Fr(7508, 1000) * Fr(19, 1000))
pr("O1 actual cost + 7.508*.019 = %.6f" % (O1 + 7.508 * .019))
th = 8**0.75 / (2 * T * math.sqrt(.019)); pr("O1 theta <= %.3e ; m*theta <= %.2f (< 300) [text chain 26.7*8^.75/(3.14 sqrt .019) = %.2f]" % (th, m * 8**0.75 / (3.14 * T * math.sqrt(.019)), 26.7 * 8**.75 / (3.14 * math.sqrt(.019))))
pr("O1 inactive theta >= (.5-15*300/m)/15 = %.4f (> .03)" % ((.5 - 15 * 300 / m) / 15))
par = (1 + 1 / math.sqrt(2)) / 2
base = m**1.5 / T**2
for L, nm in ((1.14, 'sin^2 r10 o2_hL'), (1.17, 'sin^2 text'), (1.282, 'sin text'), (1.29, 'sin r10 o3_hL')):
    pr("smooth cost par*L*m^1.5/T^2 + 8/b^3 with L=%s (%s): %.6f" % (L, nm, par * L * base + 8 / b**3))
# O2 rows
rows = [(1, 1, 69, 6, 99), (1, 71, 175, 4, 34), (3, 1, 107, 4, 52), (3, 109, 173, 4, 21), (5, 1, 147, 4, 29), (7, 1, 157, 4, 20)]
cr = {2: .708, 4: .501, 8: .354}
def C(q, t):
    s = 0
    for j in range(1, 16):
        if j % q or j == 8: continue
        r = 8 // math.gcd(8, j)
        s += w[j-1] * cr[r] * min(1, (68.1 * q / (j * t))**2)
    return s
pr("O2: 8m/(3.14T) = %.3f (< 68.1)" % (8 * m / (3.14 * T)))
worst = 0
for q, t0, t1, J, V1 in rows:
    size = q * q * V1**3 + J**3 * t1**2
    Cm = max(C(q, t) for t in range(t0, t1 + 1, 2))
    F = 1.17 * (8.52 / V1)**2 + .36 * ((J - 1)**-3 + 1 / (2 * (J - 1)**2))
    tot = .179 + Cm * F + .000002
    worst = max(worst, tot)
    pr("  row q=%d t=%d-%d J=%d V1=%d: size %d (margin %d)  Cmax %.4f  C(q,t1+2) %.4f  total %.5f (< .245)" % (q, t0, t1, J, V1, size, 2000000 - size, Cm, C(q, t1 + 2), tot))
pr("  q>=9: C(q,1) =", ["%.4f" % C(q, 1) for q in (9, 11, 13, 15)])
pr("  V(0) >= (1 - D_T(s/m))/2 at s=100: %.4f" % ((1 - DT(T, 100 / m)) / 2))
# O3
pr("O3 |tau|>=17: .357+.501(26.7/(3.14*17))^2+.000001 = %.5f; actual b/T: %.5f" % (.357 + .501 * (26.7 / (3.14 * 17))**2 + 1e-6, O1 + .501 * DT(T, 17 * 8 / m) + 1e-6))
pr("O3 sizes 180^3+35^3*15^2 =", 180**3 + 35**3 * 225, "< m =", m)
for Lsum in (1.282, 1.29):
    near = Lsum * (b / T / (3.14 * 180))**2
    tail = .32 * (35**-2 + 1 / 35)
    V0 = 2 / pi - near - tail - 2 * pi / b
    Vm = 2 / (3 * pi) + near + tail + 2 * pi / b
    cost = par * Lsum * base + 8 / b**3
    pr("O3 with L=%s: near %.5f tail %.5f V0>=%.5f |Vm|<=%.5f cost %.5f ; cost+.501|Vm|+1e-6 = %.5f vs V0/2 = %.5f (margin %.5f); with text .623/.227: %.5f vs .3115" % (Lsum, near, tail, V0, Vm, cost, cost + .501 * Vm + 1e-6, V0 / 2, V0 / 2 - cost - .501 * Vm - 1e-6, cost + .501 * .227 + 1e-6))
pr("O3 ends: ceil(2 sqrt m)+4 < .01m:", math.ceil(2 * math.sqrt(m)) + 4 < .01 * m, "; .051m < .5994P-6:", .051 * m < .5994 * P - 6)
# E1, E2, M3
E1 = 2 * b * math.sqrt(P) / T**2 + 8 / b**3
pr("E1 end error %.6f (< .127)" % E1)
z = 1 / (3.14 * T * math.sqrt(.049)); pr("E2 8Pz <= %.3f (< 40); (.5-.127)/7.508 = %.5f (>= .049?)" % (8 * P * z, .373 / 7.508))
pr("E2 |t|>=18: %.5f" % (.127 + 1.65 * (8.52 / 18)**2 + 1e-6), " sum i^-2 to 15 = %.4f" % sum(i**-2 for i in range(1, 16)))
pr("E2 8P/(3.14 T i|t|): constant 8/(3.14*.29968) = %.4f (<= 8.52)" % (8 / (3.14 * .29968)))
for Q in (2, 4, 6):
    s = .127 + w[Q - 1] * .265 + sum(w[Q * i - 1] * (8.52 / (16 * i))**2 for i in range(2, 16 // Q + 1) if Q * i <= 15) + 1e-6
    act = .127 + sum(w[Q * i - 1] * DT(T, Q * i * 16 / (8 * Q * P)) for i in range(1, 16) if Q * i <= 15)
    pr("E2 |t|=16, Q=%d: text chain %.5f, actual D_T %.5f" % (Q, s, act))
pr("E2 sin(2piT/P)= %.4f (<.96); (.96/(2*3.14*.29968))^2 = %.4f (< .265); actual D_T(2/P) = %.4f" % (math.sin(2 * pi * T / P), (.96 / (2 * 3.14 * .29968))**2, DT(T, 2 / P)))
pr("E2 Q=8,|t|=8: (.81/(3.14*.29968))^2 = %.5f, .127+.501*that = %.5f; actual .127+2W(P/b..)*D_T(1/P) uses 2W(8P/b)=%.5f D_T(1/P)=%.5f -> %.5f" % ((.81 / (3.14 * .29968))**2, .127 + .501 * (.81 / (3.14 * .29968))**2, 2 * W(8 * P / b), DT(T, 1 / P), .127 + 2 * W(8 * P / b) * DT(T, 1 / P)))
pr("E2 Q>=10 at .127: %.3f ; Q=9 at .095: %.3f ; Q=9 at .127: %.3f" % (.127 + w[9], .095 + w[8], .127 + w[8]))
L = cdiv(b, 5); Bmin = cdiv(L, 2); T2 = (Bmin - 3) // 2
M3 = math.sqrt(P) / T * 2 * b / T2 + 8 / b**3
pr("M3 T2 = %d, middle error %.6f (< .095)" % (T2, M3))
# A1
pr("A1 345^2 + 9*21^2*49 =", 345**2 + 9 * 441 * 49, "; 345^2*7 + 3*21*345*49 =", 345**2 * 7 + 3 * 21 * 345 * 49)
pr("E6 6|tau|qd^2 max =", 6 * (8 * 14) * 6 * 64, "; P+4qd+5 max = P +", 4 * 6 * 8 + 5)
# C1m
pr("C1m majorant 3/2 + C(16,8)/4^8 =", float(Fr(3, 2) + Fr(math.comb(16, 8), 4**8)), "(< 1.698)")
# C4 rows over Ec in [E8, Etop) at several P
def c4(P, row, Ec):
    N = 2 * P; d = min(Ec, Fr(8 * P, 10)) / P
    S = math.floor((Fr(7998, 10000) - d / 2) * P)
    if row == 22:
        H = (math.floor(Fr(375, 10000) * P) // 4) * 4; R = math.floor((d / 2 - Fr(1501, 10000)) * P); J = V = 700; ka, kp = 7 / 8, .849; v0 = 2; q = 2
    else:
        H = (math.floor(Fr(4, 100) * P) // 4) * 4; R = math.floor(Fr(41, 100) * P); J = V = 55; ka, kp = 1, 1; v0 = 6; q = 2
    LB = S**2 * R**2 / N - R * N**2 / (3.14**2 * V**2) - S * N**2 / (3.14**2 * J**2)
    ratio = ka * (H**2 / N) * LB / (kp * math.sqrt(P) * H * S * R)
    dd = float(d); D = v0 * H / P
    d0 = max(0, (4 - dd * v0) / (2 * q) + D + 7 * v0 / (2 * q * P)) + v0 / P
    span = max(2 * D, d0 + D)
    room = (N - N * span - 8) - (2 * R - 2)
    sq = None
    return ratio, room, S, R, H
for row in (22, 26):
    for P in (2000000, 2000029, 5000000, 10**8):
        E = E8(P); hi = P + 1030
        best = None
        for Ec in list(range(E, E + 50)) + list(range(E, hi, max(1, (hi - E) // 3000))) + [int(.8 * P) - 1, int(.8 * P), int(.8 * P) + 1, hi - 1]:
            r = c4(P, row, Ec)
            if best is None or r[0] < best[0][0]: best = (r, Ec)
        rr = min(c4(P, row, Ec)[1] for Ec in range(E, hi, max(1, (hi - E) // 3000)))
        pr("C4 row (2,%d) P=%d: min ratio %.5f at Ec=%d (S=%d R=%d H=%d); min arc room %.1f residues" % (2 if row == 22 else 6, P, best[0][0], best[1], best[0][2], best[0][3], best[0][4], rr))
pr("C4 text (2,2): .03749(.0747/2-.0001)1414/2 = %.5f vs .849/.875 = %.5f" % (.03749 * (.0747 / 2 - .0001) * 1414 / 2, .849 / .875))
pr("C4 separations: 10*55^3 =", 10 * 55**3, "; 3*700^2 =", 3 * 700**2)
pr("C5: 32 sqrt(P)+58 = %.0f < .023P = %.0f; (6+4sqrtP)/P = %.5f" % (32 * math.sqrt(P) + 58, .023 * P, (6 + 4 * math.sqrt(P)) / P))
print("\n".join(out))
