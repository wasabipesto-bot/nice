"""Referee B, PR 368: constants in exact rationals (the arithmetic joint/surplus of 366 rests on, and the thresholds)."""
from fractions import Fraction as F
rate = lambda a: F(2, 5) + F(19, 50) * a
depth = lambda a: F(3, 10) * (1 + 1 / a) + F(1, 100)
for a in (F(2, 3), F(3, 4), F(9, 10), F(1)):
    # record: b*rate*(depth - 3/10(1+1/a)) = b*rate/100
    print("a", a, "rate", rate(a), "rate/100", rate(a) / 100, float(rate(a) / 100),
          "a*depth-1/2", a * depth(a) - F(1, 2), "depth-1/2", depth(a) - F(1, 2), "2d-1/a", 2 * depth(a) - 1 / a)
T = 60000
thr = (32 * T ** 4) ** 5
print("threshold (32T^4)^5 at T=60000:", thr, "digits", len(str(thr)), "~%.4e" % thr)
# lower bound 366's surplus gives: rate*b/100 - 2rate - 24b/T - 64 - 128/5 with rate >= 49/75
c = F(49, 7500) - F(24, T)
print("coefficient of b after errors:", c, float(c), "minus 0.006:", float(c - F(6, 1000)))
const = 2 + 64 + F(128, 5)
print("constant loss", const, "; 0.006b reached from b >=", float(const / (c - F(6, 1000))))
print("2T^2 =", 2 * T * T, "; exceptional parents at most B/", 2 * T * T)
