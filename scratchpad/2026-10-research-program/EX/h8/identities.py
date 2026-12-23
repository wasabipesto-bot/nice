# Exact checks of the falling-factorial identities used in the paper's Section 8 (H8 reading).
# (i)  (b)_m * p_s * p_c = (b)_(b-L)/b^(b-L)            [Section 8.3 telescoping], with
#      m = b-L-2g-ts, d = b-m, p_s = (d)_ts/b^ts, p_c = (L+2g)_(2g)/b^(2g)
# (ii) pi_u * [p_s(A)/p_s] * [p_c(A)/p_c] = (L)_u/(b)_u  [Section 8.4, before (1a)'s conclusion]
# (iii) (b-u)_m/(b)_m = (d)_u/(b)_u                        [Section 4 (2) from (1)]
# (iv) log((b)_(b-L)/b^(b-L)) / b -> -(1 - (1+ln 5)/5) = -0.4781...
from fractions import Fraction as Fr
import math, random

def ff(x, k):
    r = 1
    for i in range(k):
        r *= (x - i)
    return r

random.seed(1)
bad = 0
for trial in range(400):
    b = random.randint(40, 400)
    L = -(-b // 5)
    g = random.randint(1, L // 4)
    ts = random.randint(0, L // 4)
    m = b - L - 2 * g - ts
    d = b - m
    u = random.randint(0, min(L, b // 20))
    ps = Fr(ff(d, ts), b ** ts)
    pc = Fr(ff(L + 2 * g, 2 * g), b ** (2 * g))
    lhs = Fr(ff(b, m), b ** m) * ps * pc
    if lhs != Fr(ff(b, b - L), b ** (b - L)):
        bad += 1
    pi_u = Fr(ff(d, u), ff(b, u))
    psA = Fr(ff(d - u, ts), b ** ts)
    pcA = Fr(ff(L + 2 * g - u, 2 * g), b ** (2 * g))
    if pi_u * (psA / ps) * (pcA / pc) != Fr(ff(L, u), ff(b, u)):
        bad += 1
    if Fr(ff(b - u, m), ff(b, m)) != Fr(ff(d, u), ff(b, u)):
        bad += 1
print("identity failures:", bad, "of", 3 * 400)
for b in (10**3, 10**4, 10**5, 10**6):
    L = -(-b // 5)
    lg = math.lgamma(b + 1) - math.lgamma(L + 1) - (b - L) * math.log(b)
    print(b, "log((b)_(b-L)/b^(b-L))/b =", round(lg / b, 5))
print("limit -(1-(1+ln5)/5) =", round(-(1 - (1 + math.log(5)) / 5), 5))
