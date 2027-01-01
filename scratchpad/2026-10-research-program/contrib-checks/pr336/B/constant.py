"""Referee B, PR 336: the constant of `five` at 60 digits (Machin pi, Decimal sqrt); standard library only."""
from decimal import Decimal as D, getcontext

getcontext().prec = 70


def arctan_inv(n):
    x = D(1) / n
    s, t, k, sign = D(0), x, 1, 1
    while t > D(10) ** -68:
        s += sign * t / k
        t = t / (n * n)
        k += 2
        sign = -sign
    return s


pi = 16 * arctan_inv(5) - 4 * arctan_inv(239)
p1 = 64 + 36 * pi ** 2
p2 = 32 + 40 * pi + 36 * pi ** 2
p3 = (16 * pi ** 2 + 1024 * pi + 837).sqrt()
C = p1 + p2 + p3
alt = 96 + 40 * pi + 72 * pi ** 2 + p3
print("pi      ", str(pi)[:62])
print("64+36pi^2        ", str(p1)[:40])
print("32+40pi+36pi^2   ", str(p2)[:40])
print("sqrt(...)        ", str(p3)[:40])
print("C (sum of three) ", str(C)[:40])
print("96+40pi+72pi^2+sqrt equal:", abs(C - alt) < D(10) ** -60)
print("C in [997.174410, 997.174411]:", D("997.174410") <= C <= D("997.174411"))
