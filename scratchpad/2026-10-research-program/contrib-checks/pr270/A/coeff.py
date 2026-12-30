# Exact value of Taylor.coeff n 4 from the recorded Lean definitions (read from the sources):
#   coeff n M   = Absolute.constant n n + (4n+1) * stepSize n M * Absolute.coarse n n
#   stepSize a M = 2a(M+1);  coarse n a = (2 + 4*3^(2(n+1)))*a
#   Absolute.constant n a = max(Tuple.rateK n, 10*coarse n a)
#   rateK n = 3n(Avoid.constant n + 1) + 4n^2(3^(2(n+1)) + n + 1)
#   Avoid.constant n = (8((3/2)^(2(n+1)) - 1)*2(n+1) + (4 + cost n n)) * (4/3)^(2n+1)
#   cost n f = n*n + 5nf + 2n + 1
#   block A = (A+1)((A+1)(A+1)+A+2)+A+10
from fractions import Fraction as F
import sys

def cost(n, f): return n*n + 5*n*f + 2*n + 1
def avoid(n): return (8*(F(3, 2)**(2*(n+1)) - 1)*(2*(n+1)) + (4 + cost(n, n))) * F(4, 3)**(2*n+1)
def rateK(n): return 3*n*(avoid(n) + 1) + 4*n*n*(3**(2*(n+1)) + n + 1)
def coarse(n, a): return (2 + 4*3**(2*(n+1)))*a
def constant(n, a): return max(rateK(n), 10*coarse(n, a))
def step(a, M): return 2*a*(M+1)
def coeff(n, M): return constant(n, n) + (4*n+1)*step(n, M)*coarse(n, n)
def block(A): return (A+1)*((A+1)*(A+1)+A+2)+A+10

def show(label, x):
    q = x.numerator // x.denominator
    s = str(q)
    print(f"{label}: integer part has {len(s)} digits; leading 12 digits {s[:12]}; "
          f"= {s[0]}.{s[1:7]}e{len(s)-1}; exact rational? denominator {x.denominator if x.denominator < 10**30 else 'large'}")
    return q

for n in (800,):
    c = coeff(n, 4)
    show(f"coeff {n} 4", c)
    show(f"100*coeff {n} 4 (smallest admissible log p, fixed row)", 100*c)
    print("check coeff_lower 640 n^3 <= coeff:", 640*n**3 <= c)
    print("which branch of max at n=800: rateK >= 10*coarse ?", rateK(n) >= 10*coarse(n, n))
for a in (0, 1, 9):
    n = block(a)
    c = coeff(n, 4)
    print(f"block {a} = {n}")
    show(f"100*coeff (block {a}) 4 (smallest admissible log p, growing row a={a})", 100*c)
# threshold lemma: coeff n 4 <= log p/100 with n >= 1 gives log p >= 160
print("coeff 1 4 =", float(coeff(1, 4)), " 100*coeff 1 4 =", float(100*coeff(1, 4)))
