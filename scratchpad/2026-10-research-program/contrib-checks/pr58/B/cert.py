# Referee B, PR 58: my own certifier. A certificate that an end of digit x is shorter than W is a pair of distinct
# digit slots inside the window of length W carrying the same value, with every value recomputed from the
# definitions by modular powers (verify_*), independently of the proposals (propose_*).
#   high end (K): square digits j in [z2+1, W-3], cube digits j in [z3+1, W-4] after the point of (x/m)^2, (x/m)^3
#   low end  (J): b-adic digits j in [0, W-1] of x^2/m^2 and of -x^3/m^3
import sys, random
from math import gcd, ceil
from fractions import Fraction

class Base:
    def __init__(s, i):
        s.i = i; s.m = 3 << i; s.b = s.m + 1; m = s.m
        s.m2, s.m3 = m * m, m ** 3
        s.L = -(-s.b // 5)
        s.E = -(-84 * m // 1000); s.E2 = -(-116 * m // 1000)

def hi_sq(B, x, j): return B.b * (x * x * pow(B.b, j - 1, B.m2) % B.m2) // B.m2
def hi_cu(B, x, j): return B.b * (x ** 3 * pow(B.b, j - 1, B.m3) % B.m3) // B.m3
def lo_cu(B, x, j):  # digit j >= 0 of -x^3/m^3 (b-adic): Lemma N of XII2 (validated in valcert.py)
    return B.b * (x ** 3 * pow(B.b, -(j + 1), B.m3) % B.m3) // B.m3
def lo_sq(B, x, j):  # digit j of x^2/m^2 = 1 - R/m^2, R = m^2 - x^2
    R = B.m2 - x * x
    d0 = B.b * (R * pow(B.b, -1, B.m2) % B.m2) // B.m2
    assert d0 != B.m  # no carry beyond digit 0
    if j == 0: return d0 + 1
    return B.b * (R * pow(B.b, -(j + 1), B.m2) % B.m2) // B.m2

def zeros(B, x):
    z2 = 0
    while hi_sq(B, x, z2 + 1) == 0: z2 += 1
    z3 = 0
    while hi_cu(B, x, z3 + 1) == 0: z3 += 1
    return z2, z3

def val(B, x, side, kind, j):
    if side == 'K': return hi_sq(B, x, j) if kind == 's' else hi_cu(B, x, j)
    return lo_sq(B, x, j) if kind == 's' else lo_cu(B, x, j)

def window(B, x, side, kind, W, z):
    if side == 'K':
        return (z[0] + 1, W - 3) if kind == 's' else (z[1] + 1, W - 4)
    return (0, W - 1)

def check(B, x, side, W, a, c, z):
    """a, c = (kind, j). True iff a valid certificate."""
    if a == c: return False
    for kind, j in (a, c):
        lo, hi = window(B, x, side, kind, W, z)
        if not (lo <= j <= hi): return False
    return val(B, x, side, a[0], a[1]) == val(B, x, side, c[0], c[1])

def sq_solutions(B, x, side, target, lo, hi):
    """square indices j in [lo,hi] whose label could equal target (proposal from the affine form, then filtered)."""
    m = B.m
    if side == 'K':
        Bq, s = divmod(x * x, m)       # x^2 b^(j-1) = s + m (Bq + (j-1) s) mod m^2  ->  N_j = Bq + (j-1) s
        off, sl = Bq, s; shift = 1     # N_j = off + (j - shift) * sl
    else:
        R = B.m2 - x * x
        Bq, s = divmod(R, m)           # R b^-(j+1) = s + m (Bq - (j+1) s) mod m^2
        off, sl = Bq, -s; shift = -1   # N_j = off - (j+1) s
    out = []
    g = gcd(sl % m, m) if sl % m else m
    for N in (target, target - 1, target + 1):
        rhs = (N - off) % m
        if rhs % g: continue
        mg = m // g
        t0 = (rhs // g) * pow((sl // g) % mg, -1, mg) % mg if mg > 1 else 0
        j0 = t0 + shift                 # j - shift = t0 mod mg
        # all j = j0 + k mg in [lo, hi]
        k = -((j0 - lo) // mg)
        j = j0 + k * mg
        while j <= hi:
            if j >= lo: out.append(j)
            j += mg
    return out

def certify(B, x, side, W, ncube=3000, seed=1):
    z = zeros(B, x) if side == 'K' else (None, None)
    clo, chi = window(B, x, side, 'c', W, z)
    slo, shi = window(B, x, side, 's', W, z)
    tries = list(range(clo, min(chi, clo + ncube) + 1))
    rnd = random.Random(seed * 1000003 + x)
    tries += [rnd.randint(clo, chi) for _ in range(ncube)]
    for j in tries:
        D = val(B, x, side, 'c', j)
        for js in sq_solutions(B, x, side, D, slo, shi):
            if check(B, x, side, W, ('c', j), ('s', js), z):
                return ('c', j), ('s', js)
    # cube-cube: cube parameters k, k+e (high digit j = k+1, low digit j = -k-1) with X e (2k+e-1)/2 = rho (mod m)
    m = B.m; X = x ** 3 % m
    es = set(range(1, 65))
    for c0 in (1, 3, 5, 7, 9, 15):
        a2 = 1
        while c0 * a2 <= W: es.add(c0 * a2); a2 *= 2
    for e in sorted(es):
        if side == 'K': klo, khi = clo - 1, chi - 1 - e
        else: klo, khi = -W, -1 - e
        if klo > khi: continue
        for rho in range(-8, 9):
            lin = e * ((x ** 3 // m) % m) + (e * X) // m  # integer part of e*x^3/m modulo m
            A = 2 * X * e % (2 * m); C = (2 * rho - X * e * (e - 1) - 2 * lin) % (2 * m)
            g = gcd(A, 2 * m)
            if C % g: continue
            M = 2 * m // g
            k0 = (C // g) * pow(A // g, -1, M) % M if M > 1 else 0
            first = klo + ((k0 - klo) % M)
            ks = []
            k = first
            while k <= khi and len(ks) < 6: ks.append(k); k += M
            k = first + ((khi - first) // M) * M
            while k >= first and len(ks) < 12: ks.append(k); k -= M
            for k in ks:
                if side == 'K': p1, p2 = ('c', k + 1), ('c', k + e + 1)
                else: p1, p2 = ('c', -k - 1), ('c', -k - e - 1)
                if check(B, x, side, W, p1, p2, z): return p1, p2
    # last resort: small grid of cube pairs (j, j + e0 + delta), e0 a simple fraction of m
    for e0 in (m // 12, m // 24, m // 16, m // 48, m // 96):
        vals = {}
        for j1 in range(clo, clo + 61):
            vals[j1] = val(B, x, side, 'c', j1)
        for d in range(-40, 41):
            for j1 in range(clo, clo + 61):
                j2 = j1 + e0 + d
                if j2 <= chi and val(B, x, side, 'c', j2) == vals[j1] and check(B, x, side, W, ('c', j1), ('c', j2), z):
                    return ('c', j1), ('c', j2)
    return None

if __name__ == "__main__":
    i = int(sys.argv[1]); B = Base(i)
    xs = [int(l) for l in open(sys.argv[2])]
    useE2 = len(sys.argv) > 3 and sys.argv[3] == 'E2'
    nE = nE2 = 0; fail = []; cc = 0
    for x in xs:
        for side in ('J', 'K'):
            c = certify(B, x, side, B.E)
            if c:
                nE += 1; cc += c[1][0] == 'c'
                continue
            c = certify(B, x, side, B.E2, ncube=6000)
            if c:
                nE2 += 1; print("E2", x, side, c); continue
            fail.append((x, side)); print("FAIL", x, side)
        sys.stdout.flush()
    print("SUMMARY i", i, "digits", len(xs), "ends certified <E", nE, "(cube-cube", cc, ") <E2 only", nE2, "uncertified", len(fail))
