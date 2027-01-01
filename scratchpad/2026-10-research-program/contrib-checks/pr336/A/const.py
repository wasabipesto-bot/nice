# Referee A, PR 336: the constant of `five` (= that of C4.94's `paired`), 60-digit decimal arithmetic.
from decimal import Decimal as D, getcontext
getcontext().prec = 70
def arctan_inv(n):
    x = D(1) / n; x2 = x * x; s = D(0); t = x; k = 0
    while True:
        term = t / (2 * k + 1)
        if abs(term) < D(10) ** -68: break
        s += term if k % 2 == 0 else -term
        t *= x2; k += 1
    return s
pi = 16 * arctan_inv(5) - 4 * arctan_inv(239)
a = 64 + 36 * pi**2
b = 32 + 40 * pi + 36 * pi**2
c = (16 * pi**2 + 1024 * pi + 837).sqrt()
C0 = a + b + c
print("pi      ", str(pi)[:52])
print("64+36pi^2            ", str(a)[:30])
print("32+40pi+36pi^2       ", str(b)[:30])
print("sqrt(16pi^2+1024pi+837)", str(c)[:30])
print("C0                   ", str(C0)[:30])
print("96+40pi+72pi^2+sqrt  ", str(96 + 40 * pi + 72 * pi**2 + c)[:30])
print("C0 in [997.174410, 997.174411]:", D("997.174410") <= C0 <= D("997.174411"))
