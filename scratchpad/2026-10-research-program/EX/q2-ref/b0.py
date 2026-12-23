# Smallest b (as ln b) for which the explicit chain of Corollary C1 gives error <= e^(-Kb)/2
# and the |S| range [2(Kb+1)/ln(b/2), (1/2-2eps)L] is nonempty. Works with ln b to avoid overflow.
import math
def ok(lnb, eps, K):
    b = math.exp(lnb); L = b / 5
    lnC = (2 ** (1 / eps)) * math.log(2 / eps)
    err = (math.log(3 + L * lnb) + L * math.log(2 * (4 + lnb))
           + 0.25 * (math.log(56) + lnC + math.log(1 + 2 * L * lnb)) + 2.25 * lnb - eps * L * lnb / 2)
    rng = 2 * (K * b + 1) / (lnb - math.log(2)) <= (0.5 - 2 * eps) * L
    return err <= -K * b - math.log(2) and rng
for K in (1, 3):
    for eps in (1/8, 1/16, 1/32):
        lo = 3.0
        while lo < 700 and not ok(lo, eps, K): lo += 0.5
        print(f"K={K} eps={eps}: chain closes from ln b ~ {lo} (b ~ 10^{lo/math.log(10):.0f}); max |S|/L = {0.5-2*eps}")
