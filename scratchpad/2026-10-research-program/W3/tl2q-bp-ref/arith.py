"""Referee tl2q-bp-ref: the arithmetic of TL-2Q-BP §3.3, §4, §5, and a parity-controlled balance notion against §5's 't <= q/50'."""
import math
print("(2-sqrt3)/4 =", (2 - math.sqrt(3)) / 4)
z = 0.264; print("z/(1-z)^2 at z=0.264:", z / (1 - z) ** 2, " 0.736^2 =", 0.736 ** 2)
a = 0.264 / 0.541696; c = 1 / (8 * 0.264); print("0.264/0.541696 =", a, " 1/(8*0.264) =", c)
print("exp(2c) =", math.exp(2 * c), " a^-3 =", a ** -3, " log2 a =", math.log2(a), " product =", math.exp(2 * c) * a ** -3)
br = 2 * 0.264 / 1.736 + (0.264 / 1.736) ** 2; print("bracket(0.066b) =", br, " 22.27*0.33 =", 22.27 * 0.33, " 0.132*7.35 =", 0.132 * 7.35)
print("e-1 =", math.e - 1, " 1.72*0.971 =", 1.72 * 0.971, " 1/30 =", 1 / 30)
# Corollary B''
print("q needed for 16 q^(-1/5) <= 0.9 q^(-1/6) (roughly):", (16 / 0.9) ** 30)
# model bound
print("(1/1600)^2/1.6 = 1/", 1 / ((1 / 1600) ** 2 / 1.6))
# section 5
print("sum_{b/16}^{b/5} 2i/b in units of q:", 2 * ((0.4) ** 2 - (0.125) ** 2) / 2 * 2 / 2, "(= (0.4^2-0.125^2) q)")
print("(q/50)^2/(0.109 q) =", (1 / 50) ** 2 / 0.109, " ratio 0.0722/0.00367 =", 0.0722 / ((1 / 50) ** 2 / 0.109))
print("N_avail/N_need = 0.0037*log2q/(0.275 K ln q) =", 0.0037 / math.log(2) / 0.275, "/K")
print("iota case:", (1 / 1600) ** 2 / 0.109, " ratio:", (1 / 1600) ** 2 / 0.109 * 0.4 * 1.443 / 0.275, "/K (n'' = 0.4 log2 q)")
# parity-controlled notion at eps = 3/5: |u0-u1| <= P*q and I_h <= t*q; worst factor of Lambda over 2j <= 0.8q
def worst_factor(P, t):
    w = 0
    for jj in [x / 1000 for x in range(1, 401)]:  # j/q
        fmin = 1 - jj - P / 2; fmax = 1 - jj + P / 2
        if fmin <= 0: return 9
        w = max(w, fmax * t / fmin ** 2)
    return w
for P, t in ((0.1, 0.2), (0.3, 0.135), (0.2, 0.17)):
    sig_I = max(jj * (1 - jj) for jj in [x / 1000 for x in range(125, 401)])
    sig_P = max(2 * jj * (1 - jj) for jj in [x / 1000 for x in range(125, 401)])
    print(f"parity <= {P}q, I_h <= {t}q: worst Lambda factor {worst_factor(P, t):.3f}; "
          f"generous gains t^2/sigma^2: I {t*t/sig_I:.4f} q, parity {P*P/sig_P:.4f} q  (author's bound for every notion: 0.0037 q)")
