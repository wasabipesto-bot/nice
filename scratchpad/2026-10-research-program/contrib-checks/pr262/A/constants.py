# Referee A, PR 262: the constants, in exact arithmetic, from the Lean definitions
# (Taylor.coeff, Taylor.stepSize, Absolute.constant, Absolute.coarse, Tuple.rateK, Avoid.constant, cost).
from fractions import Fraction as F
import math

def cost(n, f): return n * n + 5 * n * f + (2 * n + 1)
def avoid_constant(n):
    return (8 * (F(3, 2) ** (2 * (n + 1)) - 1) * (2 * (n + 1)) + (4 + cost(n, n))) * F(4, 3) ** (2 * n + 1)
def rateK(n): return 3 * n * (avoid_constant(n) + 1) + 4 * n * n * (3 ** (2 * (n + 1)) + (n + 1))
def coarse(n, a): return (2 + 4 * 3 ** (2 * (n + 1))) * a
def constant(n, a): return max(rateK(n), 10 * coarse(n, a))
def stepSize(a, M): return 2 * a * (M + 1)
def coeff(n, M): return constant(n, n) + (4 * n + 1) * stepSize(n, M) * coarse(n, n)
def block(A): return (A + 1) * ((A + 1) * (A + 1) + A + 2) + A + 10

def log10(x):
    x = F(x)
    k = len(str(x.numerator)) - len(str(x.denominator))
    return k + math.log10(x / F(10) ** k)

def digits_bracket(x):
    x = F(x); e = len(str(x.numerator // x.denominator)) - 1
    assert F(10) ** e <= x < F(10) ** (e + 1)
    return e

for n, M in [(800, 4), (1129, 4)]:
    C = coeff(n, M)
    print(f"n={n} M={M}: 10^{digits_bracket(C)} <= coeff < 10^{digits_bracket(C)+1}; log10 = {log10(C):.6f}")
    print(f"   constant(n,n) is {'rateK' if rateK(n) >= 10*coarse(n,n) else '10*coarse'}; log10 rateK={log10(rateK(n)):.4f}, log10 10coarse={log10(10*coarse(n,n)):.4f}")
    print(f"   second term (4n+1)*stepSize*coarse: log10 = {log10((4*n+1)*stepSize(n,M)*coarse(n,n)):.4f}")
    sc = ((n + 1) * stepSize(n, M)) ** 2
    print(f"   scale ((n+1)*2n(M+1))^2 = {sc}; ln = {math.log(sc):.4f}")
    print(f"   ln p needed for K >= coeff with K <= ln p/100: ln p >= 100*coeff, log10 of that = {log10(100*C):.4f}")

# thresholds
print("fixed threshold 10000*1*9*(800+46) =", 10000 * 9 * (800 + 46))
for A in range(0, 10):
    nA = block(A)
    print(f"A={A}: n=block={nA}, N={1000*(A+1)}, threshold 10000(A+1)^2(n+46) = {10000*(A+1)**2*(nA+46)}, "
          f"log10 coeff(n,4) = {log10(coeff(nA,4)):.3f}")

# C/b at the smallest admitted b: b = pR >= p >= exp(76,140,000)
L = 76_140_000
lb = L / math.log(10)
print(f"fixed: log10 b >= {lb:.3f}; log10(C/b) <= {log10(coeff(800,4)) - lb:.3f}")
L9 = 10000 * 100 * (1129 + 46)
print(f"growing A=9: log10 b >= {L9/math.log(10):.3f}; log10(C/b) <= {log10(coeff(1129,4)) - L9/math.log(10):.3f}")
# schedule: |t| <= exp(0.26 ln p) so |t|^3 <= p^0.78; Small via Taylor.temperature at p >= 8
# budget from Ready: 40(n+1) <= 3p since 10000*N*L <= ln p <= p-1
print("budget p >= 40*801/3 =", F(40 * 801, 3), " (n=800)")
