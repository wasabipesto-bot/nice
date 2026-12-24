"""Referee: the numbers of Theorem P (TL-2Q-BP §9.3) and the reach of the method, recomputed independently."""
import math
y1, a, lam = 0.17, 0.21, 0.721
phi = (1 - y1 + a / 2) * (y1 + a / 2) / (1 - y1 - a / 2) ** 2
d1 = math.log2(1 / phi) - 1
h = lambda x: (1 - x) * math.log(1 - x) + x
F = lambda y, a, l: l * a / 2 - y * math.log(math.cosh(l)) - 2 * h(y)
print(f"phi={phi:.6f} delta1={d1:.6f} delta3=delta1/2={d1/2:.6f}")
print(f"lam*a/2={lam*a/2:.6f} cosh={math.cosh(lam):.6f} y ln cosh={y1*math.log(math.cosh(lam)):.6f} 2h={2*h(y1):.6f} F={F(y1,a,lam):.6f}")
best = max((F(y1, a, l / 1000), l / 1000) for l in range(1, 4000)); print("best lambda for (0.17, 0.21):", best)
C1 = 6 * math.exp(1 / (8 * a)) * phi ** -5; print(f"C1={C1:.1f}  4e^(2lam+2)={4*math.exp(2*lam+2):.2f}  exponent 2+2log2(1/0.83)={2+2*math.log2(1/0.83):.4f}")
f1 = F(y1, a, lam); ex = 2 + 2 * math.log2(1 / 0.83)
qs = [q for q in range(5, 10**6) if f1 * q >= ex * math.log(q) + math.log(4 * math.exp(2 * lam + 2))]
# smallest q from which it holds for all larger (monotone after crossing)
print("room 125.x e^(-f1 q) <= q^-2.538 holds from q =", qs[0])
# reach: largest y1 with some a (phi<1/2) and lambda making F>0
def amax(y):
    lo, hi = 0.0, 1.0
    for _ in range(60):
        mid = (lo + hi) / 2
        p = (1 - y + mid / 2) * (y + mid / 2) / (1 - y - mid / 2) ** 2
        lo, hi = (mid, hi) if p < 0.5 else (lo, mid)
    return lo
def Fbest(y):
    a = amax(y); return max(F(y, a, l / 500) for l in range(1, 2000))
lo, hi = 0.1, 0.3
for _ in range(50):
    mid = (lo + hi) / 2
    lo, hi = (mid, hi) if Fbest(mid) > 0 else (lo, mid)
print(f"reach of P2.1 route: y1* = {lo:.5f} (c = {lo/2:.5f})")
print("dF/dy sign check:", all(F(y+1e-6,a,lam) < F(y,a,lam) for y in [x/100 for x in range(1,49)]))
