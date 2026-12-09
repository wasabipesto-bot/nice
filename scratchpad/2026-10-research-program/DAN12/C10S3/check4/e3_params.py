# E3: every parameter condition of PROOF-NX sec. 3 in exact/high-precision arithmetic.
# Falsified if any margin < 0 (item 5 is allowed to be exactly 0).
from fractions import Fraction as F
from decimal import Decimal as Dm, getcontext
import math, random
getcontext().prec = 60
LN2 = Dm(2).ln()

def ceil(x): return -((-x.numerator)//x.denominator) if isinstance(x, F) else math.ceil(x)

def params(A):  # A Fraction
    a = ceil(A); m0 = ceil(F(18, 10)*A) + 4
    K1 = 78*m0 + 1; K2 = 232*m0 + 1; D = 311*m0 + 3*a + 5
    return a, m0, K1, K2, D

# B0: zero of f(x) = x - 1164 ln(x+4), x>1160
lo, hi = Dm(1160), Dm(20000)
for _ in range(250):
    mid = (lo+hi)/2
    if mid - 1164*(mid+4).ln() < 0: lo = mid
    else: hi = mid
L_B0 = hi / LN2
print("x0 =", str(hi)[:20], " log2 B0 =", str(L_B0)[:20])
c = 4*2**(1/3)/(1-2**(-2/3)); print("4*2^(1/3)/(1-2^(-2/3)) =", c, "<= 13.62:", c <= 13.62)

Ls = [L_B0, Dm("15598.65"), Dm(15599), Dm(10**5)]
As = set()
for k in range(1, 61): As.add(F(k)); As.add(F(k) + F(1, 10**9)); As.add(F(5*k, 9)); As.add(F(5*k, 9) + F(1, 10**9))
for e_ in range(0, 7):
    for mant in [1, 1.0001, 1.3, 2, 2.5, 3.7, 5, 7.77, 9.99]:
        v = F(mant).limit_denominator(10**6) * 10**e_
        if 1 <= v <= 10**6: As.add(v)
random.seed(3)
for _ in range(2000): As.add(F(random.randint(10**6, 10**12), 10**6))
As = sorted(x for x in As if 1 <= x <= 10**6)

worst = {}
def rec(name, margin, ctx):
    if name not in worst or margin < worst[name][0]: worst[name] = (margin, ctx)

for L in Ls:
    lnb = L*LN2
    G = lnb + 4
    rec("(K) ln b - 1164 ln G", lnb - 1164*G.ln(), (str(L)[:12],))
    rec("item1: L-711 (V), L-240 (Q)", min(L-711, L-240), (str(L)[:12],))
    rec("item2/4: 1 - 713/L ; 1 - 1194/L", min(1-713/L, 1-1194/L), (str(L)[:12],))
    for A in As:
        a, m0, K1, K2, D = params(A)
        Ad = Dm(A.numerator)/Dm(A.denominator)
        for k0 in range(0, 11):
            # item 2 exact-ish: s0x = ceil(log_b(2V+1)) with V = 2^711 b^(232 m0 + k0); log_b(2V+1) <= (712 + log2(1+2^-712))/L + 232m0+k0
            s0x_bound = 232*m0 + k0 + 1  # valid iff 712.0000.../L <= 1, recorded above
            p0 = 156*m0 + 1             # valid iff 481/L <= 1
            rec("item3a: D - s0x", D - s0x_bound, (float(A), k0))
            rec("item3b: 2D - p0 - s0x", 2*D - p0 - s0x_bound, (float(A), k0))
            rec("item3c: D - p0", D - p0, (float(A), k0))
            rec("item5: D - K1 - K2x - 2", D - K1 - (K2 + k0) - 2, (float(A), k0))
            rec("item6: D - K2x - 4", D - (K2 + k0) - 4, (float(A), k0))
            rec("item6b: D - K1 - 1", D - K1 - 1, (float(A), k0))
            # E_small exponent with the true G (not the 1/1164 bound), and with the bound
            es_true = (Dm("13.62").ln()/lnb) + 1 + (3+k0)*G.ln()/lnb - Dm(2*m0)/3 + Dm("1.2")*Ad
            es_bnd = (Dm("13.62").ln()/lnb) + 1 + Dm(3+k0)/1164 - Dm(2*m0)/3 + Dm("1.2")*Ad
            rec("E_small: -1.5 - (exp+1.2A) [true G]", Dm("-1.5") - es_true, (float(A), k0, str(L)[:10]))
            rec("E_small: -1.5 - (exp+1.2A) [G<=b^(1/1164)]", Dm("-1.5") - es_bnd, (float(A), k0, str(L)[:10]))
            # (i): D - K2x >= 2.2A + m0/3 + 3  (uses 2pi <= b, w <= b^A)
            rec("(i): D-K2x - (2.2A+m0/3+3)", Dm(D - K2 - k0) - (Dm("2.2")*Ad + Dm(m0)/3 + 3), (float(A), k0))
            # E_big exponent: log_b 12 + (p0+s0x) lnG/lnb - m0/3 - 2  <= -1.5
            eb = Dm(12).ln()/lnb + (388*m0 + k0 + 2)*G.ln()/lnb - Dm(m0)/3 - 2
            rec("E_big: -1.5 - (exp+1.2A) [true G]", Dm("-1.5") - eb, (float(A), k0, str(L)[:10]))
            eb2 = Dm(12).ln()/lnb + Dm(388*m0 + k0 + 2)/1164 - Dm(m0)/3 - 2
            rec("E_big: -1.5 - (exp+1.2A) [bound]", Dm("-1.5") - eb2, (float(A), k0, str(L)[:10]))
            # p_T + s_T: per-T bound 3 + k0 + 388 log_b T -> margin 1 - 1194/L (above)
        # unchanged (ii),(iii): rho^{N_rho} <= b^-(m0/3+1.2A+2) from N_rho >= ceil(c1 L), 17*ln(1/0.96) >= ln 2
        c1 = 17*(Dm(m0)/3 + Dm("1.2")*Ad + 2)
        rec("(ii): c1*L*ln(1/0.96) - (m0/3+1.2A+2) L ln2", c1*L*(1/Dm("0.96")).ln() - (Dm(m0)/3+Dm("1.2")*Ad+2)*L*LN2, (float(A),))
        Mp_min = (K1 + 2)*math.ceil(float(c1*L))
        rec("(iii): M'min - (K1+4+m0/3+1.2A)", Dm(Mp_min) - (K1 + 4 + Dm(m0)/3 + Dm("1.2")*Ad), (float(A),))

for k, (mg, ctx) in worst.items():
    print(f"{k:55s} least margin {float(mg):+.6g} at {ctx}")
bad = [k for k, (mg, _) in worst.items() if mg < 0]
print("NEGATIVE:", bad if bad else "none")
# extreme of item 5 identified
for A in [F(1), F(1)+F(1,10**9), F(5,9)*2, F(2)]:
    a, m0, K1, K2, D = params(A); print("A=", float(A), "a,m0=", a, m0, "D-K1-K2-2 =", D-K1-K2-2)
