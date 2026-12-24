# leg L4 (builder I): exact tests of the five statements at small, degenerate and random values before proving
import random
from math import gcd, isqrt
random.seed(1)
bad = []
# C3 zero9: exhaustive small search, also outside the hypotheses to see which are needed
for L in range(1, 6):
    for n in range(-40, 41):
        for y in range(-12, 13):
            for t in range(-300, 301):
                if L**3 * t*t + n**3 * y*y != 0: continue
                hyp = (L <= 2) and n != 0 and gcd(L, abs(n)) == 1 and y != 0
                c = isqrt(-n) if n < 0 else -1
                concl = L == 1 and n < 0 and c*c == -n and c >= 1 and (t == c**3*y or t == -(c**3*y))
                if hyp and not concl: bad.append(('zero9', L, n, y, t))
# C2 elim9 / C4 recover random
for _ in range(200000):
    m = random.randint(1, 60); r = random.randint(0, 60)
    L, x, y, n = (random.randint(-30, 30) for _ in range(4))
    if (r*(L*x*x+n)) % m == 0:
        t = y*x**3 + m*random.randint(-5, 5)
        if (r*(L**3*t*t + n**3*y*y)) % m: bad.append(('elim9', m, r, L, x, y, n, t))
    Z = random.randint(-10, 10)
    if gcd(x, m) == 1 and (r*(x*x-Z*Z)) % m == 0 and (y*(x**3-Z**3)) % m == 0:
        l = r*abs(y)//gcd(r, abs(y)) if r and y else 0
        if (l*(x-Z)) % m: bad.append(('recover', m, r, x, Z, y))
# C7 u0_coprime
for _ in range(100000):
    m = random.randint(1, 200); R = random.randint(-300, 300); L = random.randint(0, 40); n = random.randint(-40, 40)
    A = L + n*R; g = gcd(m, abs(A)); r = m // g; u0 = (A // g) % r
    if not (1 <= r and u0 < r and gcd(u0, r) == 1): bad.append(('u0', m, R, L, n))
# D1 lemmaT: the digit facts used in the proof, m = 9..400
def fd(b, p, q, j): return b**j * p // q % b
for m in range(9, 401):
    b = m + 1
    # x = 1 low: y = 1/m^2, z = -1/m^3 mod b
    y = pow(m*m, -1, b); z = (-pow(m**3, -1, b)) % b
    if not (y == 1 and z == 1): bad.append(('T low 1', m))
    # x = m-1 low: y mod b^2 = 4 + 4b (m >= 5)
    y2 = ((m-1)**2 * pow(m*m, -1, b*b)) % (b*b)
    if m >= 5 and y2 != 4 + 4*b: bad.append(('T low m-1', m))
    # high: x=1: square digit 2 = cube digit 3 = 1; x=m-1: square digit 1 = cube digit 1 = m-2
    if not (fd(b, 1, m*m, 2) == 1 == fd(b, 1, m**3, 3)): bad.append(('T high 1', m))
    if not (fd(b, (m-1)**2, m*m, 1) == m-2 == fd(b, (m-1)**3, m**3, 1)): bad.append(('T high m-1', m))
print('failures', len(bad), bad[:10])
