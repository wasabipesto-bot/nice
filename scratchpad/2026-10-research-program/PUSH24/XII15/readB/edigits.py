# reading B: the digits of E(m) (and their shapes) at real bases.
# part 1: exact ends from the definitions (ends.py) for m up to ~1e11;
# part 2: for larger m, the first square-cube collision inside the windows, found by walking the cube positions and
#         locating the candidate square address by inverting the progression; every collision is re-verified from the
#         definitions (digit = floor(b*{b^j * num / den}) with modular powers).
import sys, random, math
sys.path.insert(0, '.')
from ends import J, K
from math import gcd, isqrt

def edigits(m):
    out = set()
    for h in (2, 3, 9):
        if m % h: continue
        N = m // h
        for a in range(1, h):
            for Z in (1, -1):
                x = Z + a * N
                if 1 <= x <= m - 1 and gcd(x, m) == 1: out.add((x, h))
    return sorted(out)

def in_E(m, x):
    """membership in the set of section 0 (E1, E2, E3a, E3b)"""
    s = set()
    if m % 9 == 0: s |= {m // 3 + 1, m // 3 - 1, 2 * m // 3 + 1, 2 * m // 3 - 1}
    if m % 4 == 0: s |= {m // 2 + 1, m // 2 - 1}
    if m % 27 == 0: s |= {a * m // 9 + Z for a in (1, 2, 4, 5, 7, 8) for Z in (1, -1)}
    if m % 3 == 0 and m % 9: s |= {Z + a * m // 3 for Z in (1, -1) for a in (1, 2) if (a * m // 3 - Z) % 3 == 0}
    return x in s

def digit_frac(num, den, b, j):
    """digit j>=1 after the point of the real num/den mod 1 shifted: floor(b*{b^(j-1)*num/den})"""
    r = (pow(b, j - 1, den) * num) % den
    return (b * r) // den

def D(k, X, m):
    b = m + 1; m3 = m ** 3
    r = (pow(b, k, m3) * X) % m3 if k >= 0 else (pow(b, k, m3) * X) % m3
    return (b * r) // m3

def high_sq(j, x, m):  # digit j >= 1 of (x/m)^2
    return digit_frac(x * x, m * m, m + 1, j)

def low_sq(kap, x, m):  # digit kap >= 1 of the b-adic x^2/m^2 = 1 - (m^2 - x^2)/m^2 (no carry if digit 0 of the periodic part != b-1)
    b = m + 1; m2 = m * m; R = m2 - x * x
    r = (pow(b, -kap - 1, m2) * R) % m2
    return (b * r) // m2

def first_collision(x, m, eps, kmax):
    b = m + 1; E = -(-m // 10); X = x ** 3
    q2, s = divmod(x * x, m)
    sinv = pow(s, -1, m)
    if eps == 1:
        ks = range(2, kmax + 1); lo, hi = 1, E - 4
    else:
        ks = range(-1, -kmax - 1, -1); lo, hi = 3, E - 2
        b0 = ((pow(b, -1, m * m) * (m * m - x * x)) % (m * m)) * b // (m * m)
        assert b0 != m, 'carry case'
    m3 = m ** 3; step = b if eps == 1 else pow(b, -1, m3)
    cur = (pow(b, ks[0], m3) * X) % m3
    for k in ks:
        Dk = (b * cur) // m3
        cur = (cur * step) % m3
        for Nv in (Dk, Dk - 1):
            if not (0 <= Nv < m): continue
            if eps == 1:
                rho = ((Nv - q2) * sinv) % m       # address rho = j - 1
                if lo <= rho <= hi and high_sq(rho + 1, x, m) == Dk: return k, rho
            else:
                rho = ((Nv + q2 + 1) * sinv) % m   # address rho = kappa + 1
                if lo <= rho <= hi and low_sq(rho - 1, x, m) == Dk: return k, rho
    return None

if __name__ == '__main__':
    part = sys.argv[1]
    random.seed(7)
    if part == '1':
        worst = 0; cnt = 0; longs = []
        ms = [m for m in range(10 ** 6, 10 ** 6 + 2000) if m % 3 == 0 or m % 4 == 0][:60]
        ms += [random.randrange(10 ** 7, 10 ** 9) // 108 * 108 for _ in range(15)]
        ms += [2 ** 26, 3 ** 17, 2 ** 3 * 3 ** 15, 27 * 5 * 7 * 11 * 13 * 17 * 19 * 23, 720720 * 1000 + 720720 * 9 // 9 * 0 + 720720 * 27]
        for m in ms:
            for x, h in edigits(m):
                cnt += 1
                for e in (J(x, m), K(x, m)):
                    worst = max(worst, e / math.sqrt(m))
                    if e >= -(-m // 10): longs.append((m, x, e))
        print('part1: bases', len(ms), 'digits', cnt, 'max end/sqrt(m) %.3f' % worst, 'long ends', longs)
        # membership: is every x = Z + aN (h in 2,3,9) unit digit in E(m)? (no: E is the subset Prop 5' allows)
    else:
        lo, hi, nb = float(sys.argv[2]), float(sys.argv[3]), int(sys.argv[4])
        worst = 0; n = 0; fails = []
        for _ in range(nb):
            m = random.randrange(int(lo), int(hi))
            m = m // 108 * 108 + random.choice([0, 0, 27, 36, 9, 4, 54])
            m -= m % random.choice([4, 9, 27, 108, 12])
            kmax = isqrt(2 * m) + 3 * 162 + 1
            for x, h in edigits(m):
                if not in_E(m, x): continue
                for eps in (1, -1):
                    n += 1
                    r = first_collision(x, m, eps, kmax)
                    if r is None: fails.append((m, x, eps)); continue
                    worst = max(worst, abs(r[0]) / math.sqrt(2 * m))
        print('part2 m in [%.0e,%.0e]: digit-ends %d, no collision within sqrt(2m)+3w+1: %d %s, max |k|/sqrt(2m) %.4f' % (lo, hi, n, len(fails), fails[:5], worst))
