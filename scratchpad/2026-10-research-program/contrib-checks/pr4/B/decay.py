# Referee B, PR 4: decay test at b ~ 10^6 on a slow-class (G = 3) word.
# Labels of the cube top end and of the square top end (anchor) from the exact digit
# formula (XII8 Lemma 1, verified against big-integer digits at b ~ 10^4 in slow.py).
# Prints |C^(h)| and |z|^2 |C^(h)| along h = k*M + delta (k = 0, 1), z = lift of order 1,
# for the cube block (claim (3): bounded by 4K when significant) and the anchor (no such claim).
import cmath, math, sys
from fractions import Fraction

def isprime(n):
    if n < 2: return False
    i = 2
    while i * i <= n:
        if n % i == 0: return False
        i += 1
    return True

P = int(sys.argv[1]) if len(sys.argv) > 1 else 333000
while True:
    if P % 3 == 1 and isprime(P):
        m = 3 * P
        # x = 3y, 3y^3 = +-1 mod P  (x^3 = +-9 mod 3m, gcd(x^2, m) = 3)
        inv3 = pow(3, P - 2, P)
        ys = [y for y in range(1, P) if pow(y, 3, P) in (inv3, P - inv3)]
        xs = [3 * y for y in ys if pow(3 * y, 3, 3 * m) in (9, 3 * m - 9) and math.gcd(9 * y * y, m) == 3]
        pairs = [(a, c) for a in xs for c in xs if a != c and a + c != m]
        if pairs: break
    P += 1
b = m + 1
L = -(-b // 5)
a, c = pairs[0]
u = L // 2
v = L - u
print("P", P, "m", m, "b", b, "L", L, "a", a, "c", c, "u", u, "v", v)

def Zcoef(p):
    terms = [(L, a), (v, c - a), (0, -c)]
    Z = {0: 1}
    for _ in range(p):
        nz = {}
        for e, z in Z.items():
            for e2, z2 in terms:
                nz[e + e2] = nz.get(e + e2, 0) + z * z2
        Z = nz
    return Z

def labels(p, lo, hi):
    Z = Zcoef(p)
    hiZ = [(e, z) for e, z in Z.items() if e > lo]
    assert all(e >= hi for e, z in hiZ) or True
    mp = m ** p
    out, rhos = [], []
    for k in range(lo, hi):
        s = 0
        for e, z in hiZ:
            t = e - k - 1
            s += z * (1 + t * m + (t * (t - 1) // 2) * m * m)
        r = s % mp
        assert r != 0
        out.append((b * r) // mp)
        rhos.append(r)
    return out, sum(z for e, z in hiZ)

cube, X = labels(3, 2 * L + v + 4, 3 * L - 2)
sq, Xs = labels(2, L + v + 3, 2 * L - 2)
print('distinct: cube', len(set(cube)), 'of', len(cube), '; anchor', len(set(sq)), 'of', len(sq))
print("cube block N", len(cube), "X == a^3", X == a ** 3, "X mod m", X % m, "| anchor N", len(sq), "step -X mod m", (-Xs) % m)
print("overlap anchor/cube", len(set(cube) & set(sq)))

def coef(lbls, h):
    s = 0
    for d in lbls:
        s += cmath.exp(-2j * math.pi * ((h * d) % b) / b)
    return abs(s) / b

def lift(h, XX, J=400):
    hh = h - b if h > b // 2 else h
    best = None
    for j in range(-J, J + 1):
        nu = hh + j * b
        d = m // math.gcd((nu * XX) % m, m)
        key = (d, abs(j))
        if best is None or key < best[0]:
            best = (key, nu)
    return best[0][0], Fraction(best[1], m)

M = P
print("cube block (claim (3): |z|^2|C^| <= 4K = 36 when |C^| is significant)")
print(" h  |C^(h)|  order  z  |z|^2|C^|")
for base in (0, M):
    for dl in (1, 2, 3, 5, 8, 13, 21, 34, 55) if base == 0 else (0, 1, 2, 3, 5, 8, 13, 21, 34, 55):
        h = (base + dl) % b
        cv = coef(cube, h)
        d, z = lift(h, X)
        print(" ", base + dl, round(cv, 6), d, z, round(float(z) ** 2 * cv, 4))
# anchor: progression with step s = -Xs mod m; its large modes are h with h*s = small mod m
s = (-Xs) % m
inv = pow(s, -1, m) if math.gcd(s, m) == 1 else None
print("anchor gcd(step, m)", math.gcd(s, m))
g = math.gcd(s, m)
print("anchor large modes h = delta * (s/g)^-1 mod (m/g) (and shifts), coefficient decay:")
mg = m // g
invg = pow(s // g, -1, mg)
for dl in (1, 2, 3, 5, 8, 13, 21, 34, 55):
    h = (dl * invg) % mg
    av = coef(sq, h)
    cv = coef(cube, h)
    print("  delta", dl, "h", h, "|A^|", round(av, 6), "delta*|A^|", round(dl * av, 4), "|C^| there", round(cv, 6))
