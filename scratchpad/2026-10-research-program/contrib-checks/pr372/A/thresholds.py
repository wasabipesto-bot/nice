"""Referee A, pull request 372: the thresholds of `branching`, exactly."""
from fractions import Fraction as Fr
T = 60000
b0 = (32 * T**4)**5
print("T=60000: (32T^4)^5 =", b0)
print("  digits:", len(str(b0)), " leading:", str(b0)[:6])
print("  0.005*b0 =", Fr(5, 1000) * b0 == Fr(b0, 200), "(= b0/200)")
print("  2T^2 =", 2 * T**2, " so #E+#F <= B/", 2 * T**2)
print("  b >= 10000 from T >= 1:", (32 * 1**4)**5, ">= 10000:", (32 * 1**4)**5 >= 10000)
# the slope hypothesis K(a+16/B) <= K-1 with 2/3 <= a <= 1 and 0 < K: smallest admissible K
for K in range(1, 6):
    # need a <= 1 - 1/K - 16/B; with a >= 2/3 this needs 1 - 1/K > 2/3 strictly (B finite)
    print("  K=%d: max slope 1-1/K-16/B < %s; admissible with a >= 2/3: %s" % (K, Fr(K - 1, K), Fr(K - 1, K) > Fr(2, 3)))
# count vs. number of units: v-u >= b d(a) - 2 >= 0.61 b - 2
print("  ratio 0.005/0.61 =", Fr(5, 1000) / Fr(61, 100), "=", float(Fr(5, 1000) / Fr(61, 100)))
# depth range
d = lambda a: Fr(3, 10) * (1 + 1 / a) + Fr(1, 100)
print("  d(2/3) =", d(Fr(2, 3)), " d(1) =", d(Fr(1)), " d(3/4) =", d(Fr(3, 4)))
