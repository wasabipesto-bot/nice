# Direct certificates of short ends at large i by sampled collisions (cube digit = square label inside the window).
# Cube digits computed directly by modular powers; square labels inverted through the arithmetic-progression form
# of XII5 Lemma 1 (validated against direct digits at small m by `probe.py validate`).
import sys, random
from math import gcd

def setup(m):
    b = m + 1; E = -(-888 * m // 10000); return b, E

def low_cube(x, m, k):   # digit k (k >= 0) of the b-adic -x^3/m^3
    b = m + 1; Q = m ** 3
    return b * ((x ** 3 * pow(b, -(k + 1), Q)) % Q) // Q
def high_cube(x, m, j):  # digit j >= 1 after the point of x^3/m^3
    b = m + 1; Q = m ** 3
    return b * ((x ** 3 * pow(b, j - 1, Q)) % Q) // Q
def low_sq_direct(x, m, n):
    b = m + 1; A = x * x; Q = m * m; out = []
    for _ in range(n):
        d = A % b; out.append(d); A = (A - d * Q) // b
    return out
def high_sq_direct(x, m, n):
    b = m + 1; A = x * x; Q = m * m; out = []
    for _ in range(n):
        A *= b; out.append(A // Q); A %= Q
    return out
def sq_label(x, m, p, low):  # §1 / XII5 Lemma 1 form
    B, s = divmod(x * x, m)
    if low:
        N = ((p + 1) * s - B - 1) % m; return N + (N >= s)
    N = (B + (p - 1) * s) % m; return N + (N >= m - s)
def sq_position(x, m, y, low, E):  # least p in [3, E-4] with label y, or None
    B, s = divmod(x * x, m); g = gcd(s, m); mg = m // g
    if low:
        if y == s: return None
        N = y if y < s else y - 1
        rhs = N + B + 1          # (p+1) s == rhs
        if rhs % g: return None
        p1 = (rhs // g) * pow(s // g, -1, mg) % mg; p = (p1 - 1) % mg
    else:
        if y == m - s: return None
        N = y if y < m - s else y - 1
        rhs = N - B              # (p-1) s == rhs
        if rhs % g: return None
        p1 = (rhs // g) * pow(s // g, -1, mg) % mg; p = (p1 + 1) % mg
    while p < 3: p += mg
    return p if p <= E - 4 else None

def validate():
    bad = 0
    for i in (6, 7, 8):
        m = 9 << i; b, E = setup(m)
        for x in range(1, m):
            ls = low_sq_direct(x, m, E); hs = high_sq_direct(x, m, E)
            for p in range(2, E - 3):
                if ls[p] != sq_label(x, m, p, True): bad += 1
                if hs[p - 1] != sq_label(x, m, p, False): bad += 1   # hs[p-1] = digit p after the point
            if x % 7 == 0:
                A = -x ** 3; Q = m ** 3
                for k in range(0, 40):
                    d = (-A) % b; A = (A - d * Q) // b
                    if d != low_cube(x, m, k): bad += 1
    print("validate: mismatches", bad)

def probe(x, m, low, tries, rng):
    b, E = setup(m)
    for t in range(tries):
        if low: k = rng.randrange(3, E - 4); y = low_cube(x, m, k)
        else: k = rng.randrange(8, E - 5); y = high_cube(x, m, k)
        p = sq_position(x, m, y, low, E)
        if p is not None and sq_label(x, m, p, low) == y:
            return (t + 1, k, p)
    return None

if __name__ == "__main__":
    if sys.argv[1] == "validate": validate(); sys.exit()
    rng = random.Random(54)
    mode = sys.argv[1]
    for i in map(int, sys.argv[2].split(',')):
        m = 9 << i; b, E = setup(m)
        if mode == "special":
            # rational-cube digits of §5 (superset): x = y, y prime to 6, y^3 = ±1 mod m/4; x = 2y, y^3 = ±1 mod m/32, x < m
            xs = set()
            for e in (1, -1):
                for h in range(0, 13):
                    y = h * (m // 12) + e
                    if 0 < y < m and gcd(y, 6) == 1 and (y ** 3 - e) % (m // 4) == 0: xs.add(y)
                for h in range(0, 97):
                    y = h * (m // 96) + e
                    if 0 < 2 * y < m and gcd(y, 6) == 1 and (y ** 3 - e) % (m // 32) == 0: xs.add(2 * y)
            xs = sorted(xs)
        else:
            xs = [m - 3, m - 9, 3, 9, 3 * (m // 9) - 3]
        worst = 0; fails = []
        for x in xs:
            for low in (True, False):
                r = probe(x, m, low, 400, rng)
                if r is None: fails.append((x, 'low' if low else 'high'))
                else: worst = max(worst, r[0])
        print(f"i={i} m={m} {mode}: digits={len(xs)} ends={2*len(xs)} no-hit-in-400={fails} worst tries={worst}", flush=True)
