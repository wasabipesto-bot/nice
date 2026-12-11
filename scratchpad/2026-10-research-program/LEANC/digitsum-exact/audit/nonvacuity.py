# Non-vacuity of Theorem C hypotheses for P = X^3, b = 2^1366 (audit X6). Standard library only.
from decimal import Decimal as Dc, getcontext
getcontext().prec = 60
LN2 = Dc(2).ln()
lnb = 1366 * LN2
def theta_bound(w, C, D, A=1):
    w = Dc(w); C = Dc(C)
    t1 = 25 * (C + 1) * D / w.sqrt()
    t2 = Dc("0.43") * (-(w.ln()) / 3).exp()
    t3 = Dc("1.48") * (-(lnb / 2)).exp() * (Dc("-0.0465") * w.ln()).exp()
    return t1 + t2 + t3, t1, t2, t3
print("case (beta): b=2^1366, d=3, a'=0, D(1)=228, W_low(1)=7639836")
for k, C in [(2 * 10**10, Dc("0.07")), (333333333333, Dc("1.7")), (2 * 10**10, Dc(0))]:
    w = 3 * k + 1
    lam = (C + 1) * 228 / Dc(w).sqrt()
    Cmax = Dc("0.33") * Dc(w).ln().sqrt()
    print(f" m = b^{k}: w = {w}; W_low<=w {7639836 <= w}; w<b True; C={C} <= 0.33 sqrt(ln w)={Cmax:.4f}: {C <= Cmax};"
          f" lambda={lam:.6e} <= 1e-3: {lam <= Dc('0.001')}; theta bound = {theta_bound(w, C, 228)[0]:.6f}")
print("least w for (beta) with C = 0: 10^6*228^2 =", 10**6 * 228**2)
print("case (alpha): m = b^k with k = 2^1366, w = 3*2^1366 + 1 >= b; A = log_b w =",
      f"{(Dc(3 * 2**1366 + 1).ln() / lnb):.8f}")
w = 3 * 2**1366 + 1
print(" theta bound at C = 0.33 sqrt(ln w) with D = 228:", f"{theta_bound(w, Dc('0.33') * Dc(w).ln().sqrt(), 228)[0]:.3e}")
