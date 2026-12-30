# C4A2: natural logs of the failure terms of the simultaneous proposition (floating point, not exact).
# Phi0 = 2Q(199/200)^floor(p/1000) (C4.60 (2)); Phi' = 7 b^24 exp(-p^(4/5)/4) (this report, E1 to E3).
import math
for lp10, A in ((8, 6), (8, 23), (12, 6), (30, 6), (30, 23), (30, 1000)):
    lnp = lp10 * math.log(10); p = 10.0 ** lp10
    lnQ = A * lnp; lnb = lnp + lnQ
    ln_phi0 = math.log(2) + lnQ + math.floor(p / 1000) * math.log(199 / 200)
    ln_phi1 = math.log(7) + 24 * lnb - p ** 0.8 / 4
    print(f"p=10^{lp10} Q=p^{A}: ln Phi0 = {ln_phi0:.4g}   ln Phi' = {ln_phi1:.4g}")
