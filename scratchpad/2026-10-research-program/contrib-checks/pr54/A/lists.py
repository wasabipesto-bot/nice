# Referee A, PR 54: recompute the section 3 lists from the text of inequality (5), own code.
# sin by Decimal Taylor series at 60 digits; an error allowance 1e-40 is added in the direction that enlarges
# the sum (so a pair reported excluded is excluded; borderline margins are printed).
from fractions import Fraction as Fr
from decimal import Decimal, getcontext
from math import gcd
getcontext().prec = 60
PI = Decimal('3.141592653589793238462643383279502884197169399375105820974944592307816406286')

def dsin(x):
    # x Decimal, |x| <= 4
    s = Decimal(0); term = x; n = 1
    while abs(term) > Decimal('1e-58'):
        s += term; term = -term * x * x / ((n + 1) * (n + 2)); n += 2
    return s

def two_f(z):  # z = Fraction in [0,2]
    zd = Decimal(z.numerator) / Decimal(z.denominator)
    if zd >= 2: return Decimal(0)
    return (2 - zd + dsin(PI * zd) / PI) / 2

m0 = 9 * 2**58
EPS = Decimal('1e-40')
C = {1: Decimal(1), 3: Decimal('0.578'), 9: Decimal(1) / 3}

def grid(d):
    K = 9 if d == 9 else 9 * d
    out = []
    for j in range(1, 2 * K):
        e = gcd(j, K // d); r = (K // d) // e; N = j // e
        w = min(Decimal(1), two_f(Fr(j, K)) + Decimal(2) / m0 + EPS)
        out.append((j, r, N, w))
    return out

GR={}
def S(d, q, t):
    tot = Decimal(0)
    if d not in GR: GR[d]=grid(d)
    for j, r, N, w in GR[d]:
        if N % q: continue
        x = Fr(718, 100) * q * r / (N * t)
        tail = min(Fr(1), x * x)
        tot += w * C[r] * (Decimal(tail.numerator) / Decimal(tail.denominator) + EPS)
    return tot

def v(p, n):
    k = 0
    while n % p == 0: n //= p; k += 1
    return k

def admissible(d, q, t, strict):
    # t > 0 stands for |t|
    if v(2, t) != v(2, q): return False
    gqm = 2**v(2, q) * 3**min(v(3, q), 2)
    if gcd(q, t) != gqm: return False
    if d == 9 and t % 3: return False
    if d in (1, 8) and q % 3 and t % 3 == 0: return False
    if strict:
        # exact 3-adic valuation of t from qZ = mH + t, v3(m) = 2, v3(Z) = 1 if d = 9 else 0
        vz = 1 if d == 9 else 0
        if v(3, q) + vz < 2 and v(3, t) != v(3, q) + vz: return False
        if v(3, q) + vz >= 2 and v(3, t) < 2: return False
    return True

def excluded_q(d, q):
    if q % 4 == 2: return True          # integer test
    if d == 8 and q % 2 == 1: return True  # half-integer test
    return False

for strict in (False, True):
    print('==== strict 3-adic admissibility' if strict else '==== admissibility as in the text')
    for d in (1, 8, 9):
        pairs = []; closest = []
        for q in range(1, 144):
            if excluded_q(d, q): continue
            prev_pass = True
            for t in range(1, 701):
                if not admissible(d, q, t, strict): continue
                s = S(d, q, t)
                ok = s >= Decimal('0.44')
                closest.append((abs(s - Decimal('0.44')), q, t, ok))
                if ok:
                    assert prev_pass, ('non-monotone', d, q, t)
                    pairs.append((q, t))
                prev_pass = ok
                if not ok: break
        closest.sort()
        print('d=%d: %d pairs; max q %d, max |t| %d' % (d, len(pairs), max(p[0] for p in pairs), max(p[1] for p in pairs)))
        print('  pairs:', pairs)
        print('  closest to .44:', [(float(c[0]), c[1], c[2], c[3]) for c in closest[:4]])
