"""Part A arithmetic: recompute the numbers of section 7.4 and the parameter claims, independently."""
from fractions import Fraction as Fr
import math
d = 1e-3
P4 = lambda g: g - g**2/2 + g**3/6 - g**4/24
dP4 = lambda g: 1 - g + g**2/2 - g**3/6
sig = (1 - 10*d)/(10 - 50*d)
print("sigma* =", sig)
print("min P4' on [0,1.5] =", min(dP4(i/10000*1.5) for i in range(10001)), " max P4 on [0,1.5] =", max(P4(i/10000*1.5) for i in range(10001)))
g_lim = 1 - 2*sig - 15*d*(0.2 - sig)
print("limit gamma =", g_lim, " limit bound 2s*+(1-2s*)P4 =", 2*sig + (1-2*sig)*P4(g_lim))
print("delta->0 limit:", 2*0.1 + 0.8*P4(0.8))
def worst(lb, ib, eb):  # lam/b, 1/b, eps_b
    s_lo = sig - lb/(2 - 10*d) - 3*ib
    s_hi = sig + ib
    g_lo = 1 - 2*s_hi - 15*d*(0.2 + 0.6*ib - s_lo) - 2*lb - 16*ib
    f = 2*s_lo + (1 - 2*s_lo)*(P4(g_lo) - ib - 3*eb)
    return s_lo, g_lo, f
print("worst case (lam/b=1e-4, 1/b=1e-6, eps=1e-6): s_lo, g_lo, f =", worst(1e-4, 1e-6, 1e-6))
# direct check of s/b bounds from the definition, at large b with a given lam/b
for b in (10**7, 10**9 + 2, 10**12 + 3):
    for lr in (0, 1e-4):
        lam = int(lr*b)
        if b % 5 == 1: continue
        L = (b + 3)//5
        s = math.floor(((1 - 10*d)*(L - 2) - lam)/(2 - 10*d))
        slo = sig - (lam/b)/(2 - 10*d) - 3/b; shi = sig + 1/b
        print(f"b={b} lam={lam}: s/b={s/b:.9f} in [{slo:.9f},{shi:.9f}]: {slo <= s/b <= shi}")
# the inequality (1-10d) <= (1-5d)^2 and s <= (1-5d)b/10
print("1-10d <= (1-5d)^2:", 1 - 10*d <= (1 - 5*d)**2)
# lambda/b ~ ln(250)/(10 ln b): threshold for lam/b <= 1e-4
print("ln 250/10 =", math.log(250)/10, "=> need ln b >~", math.log(250)/10/1e-4)
# D_i growth and B3/B5 at ln b = 6000 (log-domain)
y = 6000.0; lb2 = y/math.log(2)
D = [1]
for i in range(4): D.append(math.ceil((16*D[-1] + 24)*lb2) + 1)
print("D_i at ln b = 6000:", [f"{x:.3e}" for x in D], " log_b H* =", f"{16*D[3]+24:.3e}", " vs b/11 = e^", y - math.log(11))
# B4a scale: need (3d/8) ln X0 >= ln C_eps ; ln C_eps ~ pi(2^16000) ln(16000/ln2)
lnC_over_2k = (1/(16000*math.log(2))) * math.log(16000/math.log(2))  # pi(M) ~ M/ln M
print("ln C_eps ~ 2^16000 *", lnC_over_2k, "; need b ln b >~ 2^16000 *", lnC_over_2k*11*8/(3*d))
