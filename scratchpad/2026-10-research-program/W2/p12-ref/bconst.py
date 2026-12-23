#!/usr/bin/env python3
"""Referee recomputation of Theorem B's constants (50-digit Decimal; own code)."""
from decimal import Decimal as Dm, getcontext
getcontext().prec = 50
one = Dm(1)


def H(x):
    return -x * x.ln() - (one - x) * (one - x).ln()


def f(t):
    return (one - t) * (one - t).ln() + t


def phi(a):
    return Dm("0.4") * H(a) + f(Dm("0.8") * a)


def dphi(a):  # 0.4 ln((1-a)/a) - 0.8 ln(1 - 0.8a)
    return Dm("0.4") * ((one - a) / a).ln() - Dm("0.8") * (one - Dm("0.8") * a).ln()


lo, hi = Dm("0.5"), Dm("0.999999")
assert dphi(lo) > 0 > dphi(hi)
for _ in range(200):
    mid = (lo + hi) / 2
    if dphi(mid) > 0:
        lo = mid
    else:
        hi = mid
a = (lo + hi) / 2
g = phi(a)
H8 = H(Dm("0.8"))
print("alpha* =", a)
print("check (1-a)/a - (1-0.8a)^2 =", (one - a) / a - (one - Dm("0.8") * a) ** 2)
print("g = phi(alpha*) =", g)
print("H(0.8) =", H8, " H(0.8)/2 =", H8 / 2)
print("slope g + H(0.8)/2 =", g + H8 / 2)
c1 = Dm(8) / Dm(7) + H8 / 2 + Dm("2.4") * Dm(4).ln()
print("2.4 ln 4 =", Dm("2.4") * Dm(4).ln())
print("8/7 + H(0.8)/2 + 2.4 ln 4 =", c1)
print("2 ln 0.4 =", 2 * Dm("0.4").ln())
print("additive constant 8/7 + H(0.8)/2 + 2.4 ln 4 + 2 ln 0.4 =", c1 + 2 * Dm("0.4").ln())
# sample: phi on a grid never exceeds g (concavity sanity)
mx = max(phi(Dm(i) / 1000) for i in range(1, 1000))
print("max of phi on grid i/1000 =", mx, "<= g:", mx <= g)
