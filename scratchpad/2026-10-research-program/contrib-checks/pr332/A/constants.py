"""Referee A, PR 332: constants of weighted_energy, measured, test; comparison with C4.92's translated_test.
Exact rationals; pi enclosed in [PL, PU]; logarithms bounded with Decimal at 60 digits (error far below 1e-40)."""
from fractions import Fraction as Fr
from decimal import Decimal, getcontext
getcontext().prec = 60
PL = Fr(314159265358979, 10**14)
PU = Fr(314159265358980, 10**14)
out = []
def rng(f):
    lo, hi = f(PL), f(PU)
    return (min(lo, hi), max(lo, hi))
c_meas = rng(lambda p: 512 * p + 1)
c_92 = rng(lambda p: 16 * p * p + 1024 * p + 837)
c_low = rng(lambda p: 16 * p * p)
out.append(f"512pi+1 in [{float(c_meas[0]):.9f}, {float(c_meas[1]):.9f}]")
out.append(f"16pi^2 in [{float(c_low[0]):.9f}, {float(c_low[1]):.9f}]")
out.append(f"C4.92 constant 16pi^2+1024pi+837 in [{float(c_92[0]):.9f}, {float(c_92[1]):.9f}]")
out.append(f"ratio (512pi+1)/(16pi^2+1024pi+837) in [{float(c_meas[0]/c_92[1]):.9f}, {float(c_meas[1]/c_92[0]):.9f}]")
# C4.92 - 332 = G^-3 [16pi^2 (1 - G^-7) + 512pi + 833 + 3(1 - G^-1)]: check at several G exactly
for G in [Fr(1), Fr(16), Fr(2)**100, Fr(10)**6]:
    for p in (PL, PU):
        e332 = 16*p*p*G**-10 + 3*G**-4 + (512*p+1)*G**-3
        e92 = (16*p*p + 1024*p + 837)*G**-3
        form = G**-3*(16*p*p*(1-G**-7) + 512*p + 833 + 3*(1-G**-1))
        assert e92 - e332 == form and form > 0
out.append("identity C4.92 - (upper + (512pi+1)G^-3) = G^-3[16pi^2(1-G^-7) + 512pi + 833 + 3(1-G^-1)] > 0 checked exactly at G = 1, 16, 2^100, 10^6 (both pi ends)")
# test: upper + (512pi+1)G^-3 <= (16pi^2 G^-7 + 3 G^-1 + 512pi + 1) G^-3; at G >= 16 this is <= (512pi + 1 + 3/16 + 16pi^2/16^7) G^-3
G = Fr(16)
k16 = (16*PU*PU*G**-7 + 3*G**-1 + 512*PU + 1)
out.append(f"at G=16 the end bound is at most {float(k16):.9f} * G^-3 (vs C4.92's {float(c_92[1]):.9f} * G^-3)")
# sizes at the smallest admissible point: b = 500010, gamma*i = 100, G = b^100
def log10(x):
    return Decimal(x).ln() / Decimal(10).ln()
for b, label in [(500010, "b=500010 (test, measured, prepared: needs d <= b/10)"), (2, "b=2 (weighted_energy alone: no d <= b/10)")]:
    lg = 100 * log10(b)  # log10 G
    t_meas = log10(float(c_meas[1])) - 3*lg
    t_4 = log10(3) - 4*lg
    t_10 = log10(float(c_low[1])) - 10*lg
    t_92 = log10(float(c_92[1])) - 3*lg
    out.append(f"{label}: log10 G = {lg:.6f}; log10 (512pi+1)G^-3 = {t_meas:.4f}; log10 3G^-4 = {t_4:.4f}; "
               f"log10 16pi^2 G^-10 = {t_10:.4f}; C4.92's bound log10 = {t_92:.4f}")
# admissibility of gamma*i = 100 at i = 50001: 100 gamma = 10000/50001 < min(c, 1-4c) needs c in (10000/50001, 40001/200004)
lo, hi = Fr(10000, 50001), Fr(40001, 200004)
out.append(f"i=50001, gamma=100/50001: c must lie in ({lo}, {hi}), nonempty: {lo < hi}; ceil(100/gamma) = {-(-100*50001//100)}")
# low-sum mutant: a = delta_(1,0): energy >= (1 - 2 pi^2 (H beta 2t)^2)^2 >= (1 - 4.5 pi^2 G^-2)^2 while upper is tiny
G = Fr(16)
lowb = (1 - Fr(9, 2)*PU*PU/G**2)**2
upp = 16*PU*PU*G**-10 + 3*G**-4
out.append(f"low-sum mutant at G=16: energy of delta_(1,0) >= {float(lowb):.6f} > upper = {float(upp):.3e}: {lowb > upp}")
# weighted_energy from split_sum: L + B with L = 16pi^2 G^-10, B = 3G^-4; no arithmetic beyond addition
out.append("weighted_energy = split_sum(L=16pi^2 G^-10, B=3G^-4): L+B is exactly `upper`; measured = time_mean constant (512pi+1) unchanged")
# the notes' alias control: F = i e(-2x) + (1+i) e(2x): grid q=4 gives |1+2i|^2 = 5, integral gives 1 + 2 = 3
out.append(f"alias control: |i + (1+i)|^2 = {abs(1j + (1+1j))**2:.0f} on the q=4 grid; |i|^2+|1+i|^2 = {abs(1j)**2 + abs(1+1j)**2:.0f} integral")
print("\n".join(out))
