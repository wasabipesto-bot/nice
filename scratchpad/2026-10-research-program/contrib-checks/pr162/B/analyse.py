# Referee B, PR 162: rho_d = T_d/M_d, the shape bound, Conjecture T level by level, T_1 formula. Exact fractions.
import sys, math
from fractions import Fraction as Fr
def ff(b, k):
    r = 1
    for i in range(k): r *= b - i
    return r
def fac(b):
    f, p = {}, 2
    while p * p <= b:
        while b % p == 0: f[p] = f.get(p, 0) + 1; b //= p
        p += 1
    if b > 1: f[b] = f.get(b, 0) + 1
    return f
def tau(b):
    r = 1
    for a in fac(b).values(): r *= a + 1
    return r
def cb(b):
    return max(t for t in range(1, int(b ** 0.5) + 2) if b % (t * t) == 0)
rows = {}
for fn in sys.argv[1:]:
    for line in open(fn):
        p = line.split(); b = int(p[0][2:]); rows[b] = [int(x) for x in p[1:]]
for b in sorted(rows):
    T = rows[b]; D = math.ceil(math.log(b))
    t1 = b
    for p, a in fac(b).items(): t1 -= 0  # placeholder
    prod = 1
    for p, a in fac(b).items(): prod *= 1 + p ** (a // 2)
    ok1 = (T[0] == b - prod)
    rho = [Fr(T[d - 1] * b ** d, ff(b, 2 * d)) for d in range(1, len(T) + 1)]
    shape = Fr(D * D * tau(b) ** 2 * cb(b), b)
    full = (len(T) == b // 2)
    ct = []
    for i in range(1, len(T)):
        if 2 * i < b: ct.append(T[i] <= (b - 2 * i) * T[i - 1])
    worst = max(abs(r - 1) for r in rho)
    print("b=%d D=%d tau=%d c=%d T1formula=%s full=%s  rho: %s" % (b, D, tau(b), cb(b), ok1, full,
          " ".join("%.4f" % float(r) for r in rho)))
    print("     b*|rho-1| max=%.3f  shape D^2tau^2c/b=%.2f  b*(rho_{d+1}-rho_d): %s" % (float(b * worst), float(shape),
          " ".join("%+.3f" % float(b * (rho[d + 1] - rho[d])) for d in range(len(rho) - 1))))
    print("     ConjT levels 1..%d: %s  slack T_(i+1)/((b-2i)T_i): %s" % (len(ct), "".join("Y" if c else "N" for c in ct),
          " ".join("%.3f" % (T[i] / ((b - 2 * i) * T[i - 1])) for i in range(1, len(T)) if 2 * i < b)))
