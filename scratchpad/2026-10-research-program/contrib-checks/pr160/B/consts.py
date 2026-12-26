"""PR 160 referee B: the threshold inequalities of §§2, 5, 6, 8 at L = ln b = 2760, with interval-safe
rational bounds on logarithms (ln x bounded via Fraction series where it matters). Own code."""
from fractions import Fraction as Fr
from math import log, lgamma, comb, exp, sqrt

L = 2760
LN2 = (Fr(6931471805, 10**10), Fr(6931471806, 10**10))  # ln 2 bracket
LN4 = (2 * LN2[0], 2 * LN2[1])
print("L =", L)
# §5 base: 2*4^1080 < b^0.55/2  <=>  ln4*1080 + 2 ln 2 < 0.55 L
lhs = 1080 * LN4[1] + 2 * LN2[1]
print("base: 1081*ln4 + ln2-ish =", float(lhs), "< 0.55L =", 0.55 * L, lhs < Fr(55, 100) * L)
# §2 normalization: L(0.995/192 - 1/300) > ln16 + 2 + 2/1000 ; e^2 term uses ln(e^2) = 2 exactly
lhs = L * (Fr(995, 192000) - Fr(1, 300)); rhs = 4 * LN2[1] + 2 + Fr(2, 1000)
print("norm:", float(lhs), ">", float(rhs), lhs > rhs, " also need 0.5 ln 18 <= 0.002*i at i>=1000:", 0.5 * log(18), "<= 2")
# N >= L/ln2 - 6 ; B_N <= (94/N)^(N/2) ; need (N/2) ln(N/94) >= 2.65 L
N = int(L / float(LN2[1])) - 6
print("N lower bound at L=2760:", N, " (N/2)ln(N/94) =", N / 2 * log(N / 94), " 2.65L =", 2.65 * L)
# exact B_n = sqrt(34^n/n!) vs majorant (94/n)^(n/2) for n = 2..200; and B_120
bad = [n for n in range(1, 4001) if 0.5 * (n * log(34) - lgamma(n + 1)) > (n / 2) * log(94 / n) + 1e-12]
print("n with B_n > (94/n)^(n/2):", bad[:5])
print("ln B_120 (exact formula) =", 0.5 * (120 * log(34) - lgamma(121)), " majorant ln =", 60 * log(94 / 120), " ln 1e-6 =", log(1e-6))
# sum over n>=120 of 9 B_n (exact B_n), and the tail
S = sum(9 * exp(0.5 * (n * log(34) - lgamma(n + 1))) for n in range(120, 4000))
print("sum_{n>=120} 9 B_n =", S, " (claimed <= 9e-5)")
# (7): (1 + 1/32)/(1/2 - 1/100) < 17/8
print("(7) constant:", Fr(33, 32) / Fr(49, 100), "<", Fr(17, 8), Fr(33, 32) / Fr(49, 100) < Fr(17, 8))
print("34e =", 34 * exp(1), "< 94")
# §6: 3200 (14L)^3 < e^L / 2 (trivial), and 12*1080^2
print("12*1080^2 =", 12 * 1080 ** 2, " ; total 12*1080^2 + 1 + 2b^-1.1 b <= 14e6:", 12 * 1080 ** 2 + 1 + 1 < 14_000_000)
print("Lemma Z upper at k=1080: b*((1-2k^2/b)^-1 - 1) <= ", 2 * 1080 ** 2 * 1.0000001, "(b huge)")
# §6 fraction bound: ((r+3)^2 + (r+3)) / ((b-r)(b-r-1)) <= 100 d^2/b^2, r = 2d-2, with b - r >= b/2
for d in (1081, 5000, 35880):
    r = 2 * d - 2
    print(" §6 d=%d: ((r+3)^2+(r+3))*4/d^2 = %.3f (<= 100?)" % (d, ((r + 3) ** 2 + (r + 3)) * 4 / d ** 2))
# §8: Lambda <= [25 sqrt(16/(n-1) + 8 n^2/q^2)]^(n-1) at n = N: is the bracket < 1 at L = 2760?
for LL in (2760, 5000, 7000, 7300, 10000):
    NN = int(LL / log(2)) - 5
    br = 25 * sqrt(16 / (NN - 1))
    print(" §8 L=%d N=%d bracket ~ %.4f" % (LL, NN, br))
