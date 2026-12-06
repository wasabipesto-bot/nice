# Exp 6: Section 9 arithmetic. Phi_j(k) = k ln2 - 2328 ln(m(k ln2 + 2)), m = 2^j.
# For j = 1..30 (and the quoted j = 1000): least k with Phi_j(k) >= 0 (k0), least admissible k (4 does not divide k),
# against 2400 j + 36369; eps_j(b) (log10) at the least admissible k; all side conditions (C1),(C2),(B4_j) and
# the parameter inequalities of Section 7 at that k, evaluated in logarithms.
# Falsifier: k0(j) > 2400j+36369, a side condition failing at k0, quoted k0 values or eps values not reproduced.
import math
from fractions import Fraction
LN2 = math.log(2)
def Phi(j, k): return k * LN2 - 2328 * (j * LN2 + math.log(k * LN2 + 2))
def k0(j):
    lo, hi = 1, 10 ** 9
    # Phi_j <0 for k < 4656, increasing after 3356
    lo = 4000
    while lo < hi:
        mid = (lo + hi) // 2
        if Phi(j, mid) >= 0: hi = mid
        else: lo = mid + 1
    return lo
def log10_eps(j, k):
    m = 2 ** j; E = 932 * m + 32
    l1 = math.log10(2 * (m + 2) * E * E) - k * math.log10(2)
    l2 = math.log10(220) - (m / 6 + 0.4879) * k * math.log10(2)
    mx = max(l1, l2)
    return mx + math.log10(10 ** (l1 - mx) + 10 ** (l2 - mx))
def check_conditions(j, k):
    m = 2 ** j; E = 932 * m + 32; D = 233 * m + 8; K1 = 78 * m + 4; K2 = 232 * m + 5
    lb = k * LN2  # ln b
    bad = []
    def le(lnx, lny, name):
        if not lnx <= lny: bad.append(name)
    le(math.log(8), lb - math.log(m), 'B>=8')
    # w2 >= (2b-7)/5 >= 2D+2: compare ln(2D+2) vs ln(0.39 b) (b huge)
    le(math.log(2 * D + 2), lb + math.log(0.39), '2D+2<=w2')
    le(math.log(m * m * E), lb, 'm^2E<=b')
    le(math.log((m + 2) * E * E), lb, '(m+2)E^2<=b')
    le(math.log(10 ** 6 * m * m), lb, 'm^2<=1e-6 b')
    le(math.log(100 * (466 * m + 18)), lb, '0.01b>=466m+18')
    G = m * (lb + 2)
    le(math.log(G), lb / 2328, 'B2_j')
    # B4_j: N_rho >= b/(250m); need N_rho * (-ln rho) >= (m+2) ln b - ln(pi)   [2 rho^N <= 2 pi b^{-m-2}]
    # -ln rho >= 1/(6m^2). ln(N_rho/(6m^2)) = ln b - ln(250 m * 6 m^2)
    le(math.log((m + 2) * lb), lb - math.log(1500 * m ** 3), 'B4_j')
    # Section 7 parameter facts: 2^240 <= b, 2^719 <= b, p<=156m+7 (481/k<1), s<=232m+5 (721/k<1), p,s,K1<=D, k>=721
    if k < 721: bad.append('k>=721')
    if not (156 * m + 7 <= D and 232 * m + 5 <= D and K1 <= D): bad.append('p,s,K1<=D')
    if not (2 * (156 * m + 7 + 232 * m + 5) <= 776 * m + 24): bad.append('2(p+s)<=776m+24')
    if K2 - D - 1 != -m - 4: bad.append('K2-D-1')
    # E_tot <= 175 b^{-2m/3+28/2328}: 174 + 64 pi b^{-2-4/2328} <= 175
    return bad
lines = []
ok = True
for j in list(range(1, 31)) + [1000]:
    kk = k0(j)
    ka = kk if kk % 4 else kk + 1
    bound = 2400 * j + 36369
    bad = check_conditions(j, ka)
    jr = ka / 2328 - math.log2(ka * LN2 + 2)
    lines.append('j=%4d k0=%8d Phi(k0-1)=%9.4f Phi(k0)=%8.4f least admissible k=%8d  2400j+36369=%8d  slack=%6d  log10 eps_j=%10.1f  j<=k/2328-log2(k ln2+2)=%.3f  bad=%s'
                 % (j, kk, Phi(j, kk - 1), Phi(j, kk), ka, bound, bound - ka, log10_eps(j, ka), jr, bad))
    if ka > bound or bad or jr < j: ok = False
    # monotonic sanity: conditions at a few larger k
    for kx in (ka + 1, ka + 1000, 2 * ka):
        if kx % 4 and check_conditions(j, kx): ok = False; lines.append('  condition fails at k=%d: %s' % (kx, check_conditions(j, kx)))
lines.append('all ok: %s' % ok)
# quoted numbers
lines.append('quoted: k0(1)=36368 k0(2)=38924 k0(3)=41464 k0(10)=58941 k0(1000)=2376077 -> computed %s' % [k0(1), k0(2), k0(3), k0(10), k0(1000)])
lines.append('quoted eps: k=36369 j=1 ~1e-8989 -> %.1f ; k=38925 j=2 ~1e-11709 -> %.1f ; k=58941 j=10 ~1e-17728 -> %.1f'
             % (log10_eps(1, 36369), log10_eps(2, 38925), log10_eps(10, 58941)))
# psi(j) minimum
def psi(j): return (72 * j + 36369) * LN2 - 2328 * math.log((2400 * j + 36369) * LN2 + 2)
jstar = ((77600 - 2) / LN2 - 36369) / 2400
lines.append('psi stationary j*=%.4f psi(j*)=%.3f ; psi(1)=%.3f psi(31)=%.3f psi(32)=%.3f ; min over integer j<=10^6 = %.3f'
             % (jstar, psi(jstar), psi(1), psi(31), psi(32), min(psi(j) for j in range(1, 10 ** 6))))
# brute check of k0(j) <= 2400j+36369 for j up to 20000 (Phi monotone for k>3356)
viol = [j for j in range(1, 20001) if Phi(j, 2400 * j + 36369) < 0]
lines.append('j<=20000 with Phi_j(2400j+36369) < 0: %s' % viol[:5])
# small numeric constants
lines.append('constants: 64/(1-2^(-2/3))=%.3f ; 32*2^(1/3)/(1-2^(-2/3))=%.3f ; (2pi/2)^(1)/sqrt(2pi)=%.5f ; 175*1.25331*1.000001^2=%.3f ; -1/2+28/2328=%.6f'
             % (64 / (1 - 2 ** (-2 / 3)), 32 * 2 ** (1 / 3) / (1 - 2 ** (-2 / 3)), math.pi / math.sqrt(2 * math.pi), 175 * 1.25331 * 1.000001 ** 2, -0.5 + 28 / 2328))
lines.append('max over m=2^j of (2pi)^((m-1)/2) m^(-m/2): %s' % str(max((math.exp((2 ** j - 1) / 2 * math.log(2 * math.pi) - (2 ** j) / 2 * math.log(2 ** j)), j) for j in range(1, 30))))
lines.append('Lemma 3.2 constants: 0.98629*pi^2/54=%.5f, 1-(pi/6)^2/20=%.5f, pi^2/(54*64)=%.5f' % (0.98629 * math.pi ** 2 / 54, 1 - (math.pi / 6) ** 2 / 20, math.pi ** 2 / (54 * 64)))
print('\n'.join(lines))
