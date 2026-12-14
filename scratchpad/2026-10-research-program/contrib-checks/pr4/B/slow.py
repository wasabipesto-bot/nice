# Referee B, PR 4: exact experiment on a slow-class (G = 3) two-run word at b ~ 10^4.
# Tests, on a word that is NOT nice, the steps of PROOF.md that do not use niceness:
#  (i)  label formula (1) on the cube top end;
#  (ii) forcing: anchor (square top end) vs cube top end;
#  (iii) frequency lemma / drift: for every large mode of the cube block, the single
#        small-order bin j, z = (h+jb)/m, e0, and |z|^2 |C^(h)| against 4K;
#  (iv) the same lift test applied to f_lin = 1 - (all square blocks), the function that
#       niceness would identify with the quadratic side.
# Python 3 standard library only. Own code; none of the contribution's code is used.
import cmath, math, sys
from fractions import Fraction

def isprime(n):
    if n < 2: return False
    i = 2
    while i * i <= n:
        if n % i == 0: return False
        i += 1
    return True

def pick(P0):
    P = P0
    while True:
        if P % 3 == 1 and isprime(P):
            m = 3 * P
            xs = [x for x in range(1, m + 1) if pow(x, 3, 3 * m) in (9, 3 * m - 9) and math.gcd(x * x, m) == 3]
            pairs = [(a, c) for a in xs for c in xs if a != c and a + c != m]
            if pairs:
                return P, m, xs, pairs
        P += 1

P, m, xs, pairs = pick(int(sys.argv[1]) if len(sys.argv) > 1 else 3300)
b = m + 1
L = -(-b // 5)
a, c = pairs[0]
u = L // 2
v = L - u
print("P", P, "m", m, "b", b, "L", L, "class digits", xs, "a", a, "c", c, "u", u, "v", v)
n = (a * (b ** L - b ** v) + c * (b ** v - 1)) // m
assert m * n == a * b ** L + (c - a) * b ** v - c

def digs(N):
    out = []
    while N:
        N, r = divmod(N, b)
        out.append(r)
    return out

D2, D3 = digs(n * n), digs(n ** 3)
print("len n^2", len(D2), "len n^3", len(D3), "total", len(D2) + len(D3))
allv = D2 + D3
print("distinct labels", len(set(allv)), "of", b)

# junction coefficients Z_e of (a y^L + (c-a) y^v - c)^p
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

Z2, Z3 = Zcoef(2), Zcoef(3)

def rho(Z, p, k):
    mp = m ** p
    s = 0
    for e, z in Z.items():
        if e > k:
            t = e - k - 1
            s += z * (1 + t * m + (t * (t - 1) // 2) * m * m)
    return s % mp

def Xof(Z, k):
    return sum(z for e, z in Z.items() if e > k)

# (i) label formula on blocks
def block(Z, p, D, lo, hi):
    ks = list(range(lo, hi))
    bad = 0
    for k in ks:
        r = rho(Z, p, k)
        d = (b * r) // (m ** p)
        if r == 0 or d != D[k]:
            bad += 1
    return ks, bad

ex3 = sorted(Z3)
ex2 = sorted(Z2)
cube_lo = max(e for e in ex3 if e < 3 * L) + 4
cube_hi = len(D3) - 1
sq_lo = max(e for e in ex2 if e < 2 * L) + 3
sq_hi = len(D2) - 1
kc, badc = block(Z3, 3, D3, cube_lo, cube_hi)
ks, bads = block(Z2, 2, D2, sq_lo, sq_hi)
X = Xof(Z3, cube_lo)
Xs = Xof(Z2, sq_lo)
print("cube top end", cube_lo, cube_hi, "X", X, "== a^3", X == a ** 3, "formula mismatches", badc)
print("square top end", sq_lo, sq_hi, "X", Xs, "formula mismatches", bads)
Cset = [D3[k] for k in kc]
Aset = [D2[k] for k in ks]
print("cube block distinct", len(set(Cset)) == len(Cset), "anchor distinct", len(set(Aset)) == len(Aset),
      "overlap anchor/cube", len(set(Cset) & set(Aset)))

# best small relation q X = tau mod m
best = None
for q in range(1, 200):
    t = (q * X) % m
    if t > m // 2: t -= m
    K = max(q, abs(t))
    if t != 0 and (best is None or K < best[0]):
        best = (K, q, t)
print("relation (K,q,tau)", best, "gcd(X,m)", math.gcd(X, m))
K = best[0]

R = [cmath.exp(-2j * math.pi * t / b) for t in range(b)]
def dft(labels):
    out = []
    for h in range(b):
        s = 0
        for d in labels:
            s += R[(h * d) % b]
        out.append(s / b)
    return out

Ch = dft(Cset)
Ah = dft(Aset)
W_A = sum(abs(x) for x in Ah)
L0 = 10 + math.log2(b)
beta, gam = len(Aset) / b, len(Cset) / b
cross = sum(Ah[h] * Ch[h].conjugate() for h in range(1, b))
maxC = max(abs(Ch[h]) for h in range(1, b))
print("W(anchor)", round(W_A, 3), "100 L0^2", round(100 * L0 * L0, 1), "beta*gamma", beta * gam,
      "sum_{h!=0} A^ conj C^", cross, "max|C^(h)|", maxC, "forcing bound", beta * gam / W_A)

def rep(h):
    return h - b if h > b // 2 else h

def cj(h, j):
    th = h / b + j
    return (1 - cmath.exp(-2j * math.pi * h / b)) / (2j * math.pi * th) if th != 0 else 1

def lift(h, J=300):
    hh = rep(h)
    bestl = None
    for j in range(-J, J + 1):
        nu = hh + j * b
        g = math.gcd((nu * X) % m, m)
        d = m // g
        key = (d, abs(j))
        if bestl is None or key < bestl[0]:
            bestl = (key, j, nu)
    return bestl

phis = [rho(Z3, 3, k) for k in kc]
M3 = m ** 3
def Sj(nu):
    s = 0
    for r in phis:
        s += cmath.exp(2j * math.pi * ((nu * r) % M3) / M3)
    return s

def lift_report(name, coef, thr, quad):
    rows = []
    for h in range(1, b):
        if abs(coef[h]) >= thr:
            (d, aj), j, nu = lift(h)
            z = Fraction(nu, m)
            p, r = z.numerator, z.denominator
            e0 = (2 * p * X) % m
            if e0 > m // 2: e0 -= m
            row = [rep(h), abs(coef[h]), d, j, str(z), float(abs(z)) ** 2 * abs(coef[h]), e0]
            if quad:
                # binning main term: e(-h d / b) convention -> conj; compare magnitudes
                cjv = (1 - cmath.exp(2j * math.pi * rep(h) / b)) / (-2j * math.pi * (rep(h) / b + j)) if (rep(h) / b + j) != 0 else 1
                S = Sj(nu)
                row += [abs(cjv * S / b), (r / abs(e0)) if e0 else float('inf')]
            rows.append(row)
    rows.sort(key=lambda r: -r[1])
    print("==", name, "modes with |coef| >=", thr, ":", len(rows))
    print("   h  |coef|  order_d  j  z  |z|^2|coef|  e0", "| |c_j S_j/b|  r/|e0|" if quad else "")
    for r in rows[:40]:
        print("  ", *[(round(x, 5) if isinstance(x, float) else x) for x in r])
    return rows

rq = lift_report("cube top-end block C", Ch, 0.004, True)
print("max |z|^2|C^| over listed modes", max(r[5] for r in rq), "4K =", 4 * K)

# (iv) f_lin = 1 - all square blocks (every square interval, trimmed by 3 at its bottom)
sqints = []
ex2s = [e for e in ex2 if e < len(D2)] + [len(D2)]
for i in range(len(ex2s) - 1):
    lo, hi = ex2s[i] + 3, ex2s[i + 1]
    if hi > lo:
        sqints.append((lo, hi))
lin = []
for lo, hi in sqints:
    lin += D2[lo:hi]
print("square intervals", sqints, "linear labels", len(lin), "distinct", len(set(lin)))
Lh = dft(lin)
flin = [(1 if h == 0 else 0) - Lh[h] for h in range(b)]
print("W(f_lin)", sum(abs(x) for x in flin))
def smallest_lift(h, R0=60):
    best = None
    for r in range(1, R0 + 1):
        p = (-r * rep(h)) % b
        if p > b // 2: p -= b
        if p == 0: continue
        key = max(r, abs(p))
        if best is None or key < best[0]:
            best = (key, Fraction(p, r))
    return best
for name, coef in (("cube block C", Ch), ("f_lin = 1 - squares (equals the quadratic side iff nice)", flin)):
    rows = []
    for h in range(1, b):
        if abs(coef[h]) >= 0.004:
            ht, z = smallest_lift(h)
            rows.append((rep(h), abs(coef[h]), ht, str(z), float(abs(z)) ** 2 * abs(coef[h])))
    rows.sort(key=lambda r: -r[1])
    print("== smallest-height lifts:", name, len(rows), "modes; h |coef| height z |z|^2|coef|")
    for r in rows[:30]:
        print("  ", *[(round(x, 5) if isinstance(x, float) else x) for x in r])
    print("   max |z|^2|coef|", max(r[4] for r in rows), "max height", max(r[2] for r in rows))
