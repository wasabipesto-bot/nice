# Exact value of Taylor.coeff n 4 from the recorded definitions (masked-taylor, absolute-drift, tuple-loss, avoidance-law).
from fractions import Fraction as F
def coeff(n, M=4):
    cost = n*n + 5*n*n + (2*n + 1)
    avoid = (8*(F(3, 2)**(2*(n+1)) - 1)*(2*(n+1)) + (4 + cost)) * F(4, 3)**(2*n+1)
    rateK = 3*n*(avoid + 1) + 4*n*n*(3**(2*(n+1)) + n + 1)
    coarse = (2 + 4*3**(2*(n+1)))*n
    step = 2*n*(M+1)
    return max(rateK, 10*coarse) + (4*n+1)*step*coarse
for n in (800, 13, 1129):
    c = 100*coeff(n)
    s = str(c.numerator // c.denominator)
    print(f"n={n}: floor(100*coeff n 4) has {len(s)} digits, leading {s[0]}.{s[1:12]}e{len(s)-1}; >= 640n^3*100: {c >= 64000*n**3}")
