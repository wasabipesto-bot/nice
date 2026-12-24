"""Round 12 design, the consumer check's script: every chain of constants of nine-dyadic sections 1-6, recomputed
from the frozen statements of F12S/sketch/round12 alone (their hypotheses and conclusions), at m0 = 9*2^58, the
least modulus of the field; each line says why it then holds for every larger m = 9*2^i.

Assumes (and nothing else): the definitions of R12Defs (E39, T39, Dint, Kgrid, H0c, Scn, Rcn, kcnt, lamc, lstr,
Tab, NonCube) as mirrored below; the frozen statements as cited in the comment of each line.  Irrational
quantities (square roots, 3/4 powers) are evaluated in double precision; the margin of each such line is printed
and is far above 1e-12 relative.
"""
from fractions import Fraction as F
from math import sqrt, isqrt, gcd
import json, sys

m0 = 9 * 2 ** 58
def E39(m): return (111 * m + 1249) // 1250
def T39(m): return (E39(m) - 5) // 2
def Dint(d): return 2 if d == 9 else 9
res = []
def line(name, ok, margin, why):
    res.append(ok)
    print('%-4s %-58s margin %-12s %s' % ('PASS' if ok else 'FAIL', name, margin, why))

m = m0; b = m + 1; E = E39(m); T = T39(m)
# --- T and (3)   [consumers C4, C4b, C5, C6]
line('T39 m >= .04439 m', F(T, m) >= F(4439, 100000), '%.3e' % float(F(T, m) - F(4439, 100000)),
     'T >= (.0888m - 6)/2 = .0444m - 3; needs .00001m >= 3')
line('2b/T < 45.1  (C1 gives 2b/T; text 45.1)', F(2 * b, T) < F(451, 10), '%.4f' % float(F(451, 10) - F(2 * b, T)),
     '2/.04439 = 45.055; decreasing in m')
line('2T + 5 <= E and 2T - 2 <= E - 7 (C1 inside a Tested)', 2 * T + 5 <= E, '-', 'T = (E-5)/2')
# --- even r [C4 from C0 and R1]
v = (1 + 1 / 400) / sqrt(600000)
line('(1 + 1/400)/sqrt(600000) < .0013  (C0 (i), 6e5 <= r <= T/10)', v < 0.0013, '%.2e' % (0.0013 - v), 'r <= T/10 gives r^2/(4T^2) <= 1/400')
v = 1.25 / sqrt(T / 10)
line('1.25/sqrt(T/10) < .0013  (C0 (i), T/10 < r <= T)', v < 0.0013, '%.2e' % (0.0013 - v), 'decreasing in m')
v = sqrt(m) / T
line('sqrt(m)/T < .0013  (C0 (i\'), r >= T, r <= m)', v < 0.0013, '%.2e' % (0.0013 - v), 'decreasing in m')
r = 599999
th = r ** 0.75 / (2 * 0.04439 * m * sqrt(0.0013))
line('theta <= r^(3/4)/(2T sqrt(.0013)) < .001 (r < 6e5)', th < 0.001, '%.2e' % (0.001 - th), 'decreasing in m')
v = r ** 0.75 / (3.14 * 0.04439 * sqrt(0.0013))
line('m*theta <= r^(3/4)/(3.14*.04439*sqrt(.0013)) < 4400000', v < 4400000, '%.0f' % (4400000 - v), 'independent of m; |t| = 2 m theta < 8800000')
for d in (1, 8, 9):
    D = Dint(d); q = 4 * d * 600000; t = 8800000
    line('R1 size, even r, d=%d: 71 d |t| q D^2 <= 10 m' % d, 71 * d * t * q * D * D <= 10 * m,
         'ratio %.3f' % (71 * d * t * q * D * D / (10 * m)), 'q = 2N < 4d*600000, |t| < 8800000; left side independent of m')
    line('R1 room, even r, d=%d: m/(4dD) + 4qD + 6 <= E' % d, m // (4 * d * D) + 4 * q * D + 6 <= E,
         '%.3e' % (E - (m // (4 * d * D) + 4 * q * D + 6)), 'm/(4dD) <= m/36 = .0278m against .0888m')
# --- odd r [C5]
v = 143 * F(3, 1000) + F(13, 10000) * F(451, 10) + F(8, b ** 3)
line('143*.003 + .0013*45.1 + 8/b^3 < 1/2  (C4b, C5)', v < F(1, 2), '%.5f' % float(F(1, 2) - v), '2K - 1 <= 143 grid indices, each weight 2f <= 1')
v = 9 ** 0.75 / (3.14 * 0.04439 * sqrt(0.003))
line('9^(3/4)/(3.14*.04439*sqrt(.003)) < 700  (C5: |t\'| < 700)', v < 700, '%.2f' % (700 - v), 'independent of m')
# --- (5) [C6]
v = 143 * F(648 + 27 * 143 ** 2, T * T) + F(13, 10000) * F(451, 10) + F(8, b ** 3)
line('error of (5): 143(648 + 27*143^2)/T^2 + .0013*45.1 + 8/b^3 < .06', v < F(6, 100), '%.5f' % float(F(6, 100) - v), 'so .44 <= the main sum')
line('143*700/m <= 1/286  (theta >= 1/q - 143*700/m >= 1/(2q))', F(143 * 700, m) <= F(1, 286), '-', '')
line('143*700/m < .001 r  (the near kernel argument)', F(143 * 700, m) < F(1, 1000), '-', '')
line('1/(3.14*.04439) < 7.18', 1 / (3.14 * 0.04439) < 7.18, '%.4f' % (7.18 - 1 / (3.14 * 0.04439)), '')
line('1/sqrt(3) <= .578', 1 / sqrt(3) <= 0.578, '%.5f' % (0.578 - 1 / sqrt(3)), 'Cq 3')
# --- pairs [C7 with R1, R2]
for d in (1, 8, 9):
    D = Dint(d)
    line('R1 size in C7, d=%d: 71 d 700 142 D^2 <= 10 m' % d, 71 * d * 700 * 142 * D * D <= 10 * m, '-', 'q = 2 mod 4, q <= 142')
    line('R1 room in C7, d=%d' % d, m // (4 * d * D) + 4 * 142 * D + 6 <= E, '-', '')
q, t, D = 143, 700, 9
tau = 8 * t
line('R2 (Half.lean size): 2 D tau (qDm - m - 1) <= m^2', 2 * D * tau * (q * D * m - m - 1) <= m * m, '-', 'tau = 8|t|')
line('R2 (Half.lean size): 3(m+1) < qDm - (m+1) at q = 1', 3 * (m + 1) < 9 * m - (m + 1), '-', '')
line('R2 room: m/72 + 3qD <= E - 6', m // 72 + 3 * q * D <= E - 6, '-', '')
# --- lengths [F5]
L = (m + 1 + 4) // 5
line('F5: L - E + 1 > m/9 + 4 and L - E + 1 >= E', L - E + 1 > m // 9 + 4 and L - E + 1 >= E, '%.3e' % (L - E + 1 - m // 9 - 4), '.2m - .0888m against .1111m: margin .00009m')
line('F6: 9*2^i mod 5 != 0', all((9 * 2 ** i) % 5 for i in range(58, 62)), '-', 'period 4')
# --- the count [K5 from K1-K4, K5a]
tab = json.load(open(sys.argv[1]))
cube = {1: [[1, 1], [4, 4]], 8: [[4, 4], [8, 8], [16, 16], [32, 32]]}
non = {1: [p for p in tab['1'] if p not in cube[1]], 8: [p for p in tab['8'] if p not in cube[8]], 9: [[5, 3], [5, 9]]}
for d, i in ((1, 58), (8, 58), (9, 58)):
    k = i - 3 if d == 8 else i
    P = 2 ** k; H0 = P // 10000; S = 4 * P // 100; R = 6 * P // 100
    lam = 1 if d == 9 else 9; l = {1: 9, 8: 18, 9: 1}[d]; g = {1: 1, 8: 4, 9: 9}[d]; rho = 3 if d == 9 else 1
    N0 = m // g
    assert l * P == N0
    line('K2 hypothesis d=%d: 1600 H0 <= P' % d, 1600 * H0 <= P, '-', '')
    v = 0.05 * H0 * S / (P * sqrt(P))
    line('K5 positivity d=%d: .05 H0 S > P sqrt(P)' % d, v > 1, 'ratio %.1f' % v, 'from K1 (error H0 sqrt(P) S R) and K3 (Mm >= .05 S^2 R); grows like sqrt(P)')
    line('K4 d=%d: (q^2 rho^2 + t^2) 200^3 < P on NonCube' % d, all((q * q * rho * rho + t * t) * 200 ** 3 < P for q, t in non[d]), '-', '')
    worst = max(max(F(0), (F(g * gcd(q, d // g), q) - F(8, 100) * d * t / q) / 2) + F(d * t, m) for q, t in non[d])
    line('K5a d=%d: |delta(0)| < .69 on NonCube' % d, worst < F(69, 100), '%.4f' % float(F(69, 100) - worst), 's0 = g gcd(q, d/g)/q; interval .08 d|t|/q')
    qmax = max(q for q, t in non[d]); tmax = max(t for q, t in non[d])
    line('K5a d=%d: d|t| lam H0/m <= .0071' % d, F(d * tmax * lam * H0, m) <= F(71, 10000), '%.5f' % float(F(71, 10000) - F(d * tmax * lam * H0, m)), '')
    line('K5a d=%d: E - 7 - 2 q lam H0 >= .08 m' % d, E - 7 - 2 * qmax * lam * H0 >= F(8, 100) * m, '-', '')
    line('K5a d=%d: l(2S + 2) <= E - 3' % d, l * (2 * S + 2) <= E - 3, '-', '')
    line('K5a d=%d: arc N0(1 - .71) - 8 > 4 l R' % d, N0 * F(29, 100) - 8 > 4 * l * R, '-', '')
v = 0.06 - (1 / (3.14 * 200 * 0.04)) ** 2 - 1 / (3.14 ** 2 * 200 ** 2 * 0.06 * 0.04)
line('K3: R/P - (P/(628 S))^2 - P^2/(628^2 R S) > .05', v > 0.05, '%.4f' % (v - 0.05), 'with S = .04P, R = .06P (floors lose 1/P)')
# --- the interval test [V3]
Rr = 18432
line('V3: 32 R sqrt(m) < .001 m', 32 * Rr * sqrt(m) < 0.001 * m, 'ratio %.3f' % (32 * Rr * sqrt(m) / (0.001 * m)), 'decreasing in m')
J = (2 * isqrt(m)) // Rr
line('V3: R^2 J (J-1)/2 > m, J = floor(2 sqrt(m)/R)', Rr * Rr * J * (J - 1) // 2 > m, 'ratio %.3f' % (Rr * Rr * J * (J - 1) / 2 / m), 'tends to 2')
line('V3: k = kappa m + k0 + 2R + JR inside [2, E-5] (kappa = 1/16)', m // 16 + Rr + 2 * Rr + J * Rr <= E - 5, '-', '3 sqrt(m) against .0888m - m/16')
print('ALL PASS' if all(res) else 'SOME FAIL', len(res), 'lines')
