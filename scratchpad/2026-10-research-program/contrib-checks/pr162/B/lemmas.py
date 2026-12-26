# Referee B, PR 162: exact tests of the lemmas of NOTES.md sections 1-5 at small parameters (own code, from the statements).
import itertools, math, random, cmath
from fractions import Fraction as Fr

random.seed(162)
fails = {}
def bad(tag, info):
    fails.setdefault(tag, []).append(info)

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
def ff(x, k):
    r = 1
    for i in range(k): r *= x - i
    return r
def digs(x, b, d):
    o = []
    for _ in range(d): o.append(x % b); x //= b
    return o

# ---- L1 frequency separation (section 3, Mixed.lean's lemma): b = h s, gcd(h,s)=1, h a product of WHOLE primary
# factors of b, h does not divide u: u b^r mod h^n distinct for 0 <= r < n.  And the partial-primary counterexample.
cnt = 0
for b in range(2, 400):
    f = fac(b); ps = list(f)
    for mask in range(1, 1 << len(ps)):
        h = 1
        for i, p in enumerate(ps):
            if mask >> i & 1: h *= p ** f[p]
        for n in range(1, 6):
            H = h ** n
            if H > 20000: break
            for u in range(H):
                if u % h == 0: continue
                vals = [u * pow(b, r, H) % H for r in range(n)]
                cnt += 1
                if len(set(vals)) != n: bad("L1", (b, h, n, u))
print("L1 frequency separation: %d (b,h,n,u) cases, failures %d" % (cnt, len(fails.get("L1", []))))
H = 4 ** 5
print("L1 partial factor b=8,h=4,n=5,u=2: rows", [2 * pow(8, r, H) % H for r in range(5)])

# ---- L2 E|P_u(z)|^2 = 1/n! for z uniform iid mod H (numeric, by enumeration of z), h not dividing u
def P(u, z, b, H):
    n = len(z); s = 0
    for sg in itertools.permutations(range(n)):
        s += cmath.exp(2j * math.pi * sum(u * pow(b, sg[r], H) * z[r] for r in range(n)) / H)
    return s / math.factorial(n)
cases = [(6, 2, 3), (6, 3, 2), (10, 2, 3), (12, 4, 2), (12, 3, 2), (14, 2, 3), (15, 3, 2), (18, 2, 3), (20, 4, 2)]
for (b, h, n) in cases:
    H = h ** n
    worst = 0
    for u in range(1, H):
        if u % h == 0: continue
        m2 = sum(abs(P(u, z, b, H)) ** 2 for z in itertools.product(range(H), repeat=n)) / H ** n
        worst = max(worst, abs(m2 * math.factorial(n) - 1))
    print("L2 b=%d h=%d n=%d H=%d: max |n! E|P_u|^2 - 1| = %.2e" % (b, h, n, H, worst))
    if worst > 1e-9: bad("L2", (b, h, n))

# ---- tree objects at small b: V_j(A), rho_j(A)
def Vset(b, j, A):
    out = []
    for v in range(b ** j):
        L = digs(v * v, b, j) + digs(v ** 3, b, j)
        if len(set(L)) == 2 * j and not (set(L) & A): out.append((v, set(L)))
    return out
def rho(b, j, A):
    K = b - len(A)
    return Fr(len(Vset(b, j, A)) * b ** j, ff(K, 2 * j))

# ---- L3 identity (3): (1/(b^j p_j(A))) sum_v E_{z ordered n-sample of S_v} psi(z) = E_{z ordered n-sample outside A} psi(z) rho_j(A u [z])
for (b, j, n, a) in [(10, 2, 1, 0), (10, 2, 2, 1), (12, 2, 2, 0), (12, 2, 2, 2), (9, 2, 2, 1), (14, 2, 2, 2), (11, 2, 3, 1), (8, 1, 2, 2)]:
    A = set(random.sample(range(b), a))
    K = b - len(A)
    psi = {}
    def ps(z):
        if z not in psi: psi[z] = Fr(random.randint(0, 50))
        return psi[z]
    V = Vset(b, j, A)
    lhs = Fr(0)
    for v, Lv in V:
        S = [x for x in range(b) if x not in A and x not in Lv]
        tot = Fr(0); c = 0
        for z in itertools.permutations(S, n): tot += ps(z); c += 1
        lhs += tot / c
    lhs = lhs * b ** (2 * j) / (b ** j * ff(K, 2 * j))
    outside = [x for x in range(b) if x not in A]
    rhs = Fr(0); c = 0
    for z in itertools.permutations(outside, n):
        rhs += ps(z) * rho(b, j, A | set(z)); c += 1
    rhs /= c
    print("L3 b=%d j=%d n=%d |A|=%d: lhs=%s rhs=%s equal=%s" % (b, j, n, a, float(lhs), float(rhs), lhs == rhs))
    if lhs != rhs: bad("L3", (b, j, n, a))

# ---- L4 Fourier split D_n - D_{n-1} = sum over (u,v') not both divisible by h, and |E e(uX+v'Y)| <= E|P_u| (h not | u)
def words(S, n):
    # ordered samples of 2n distinct letters: X = first n (least significant first), Y = next n
    for t in itertools.permutations(S, 2 * n):
        yield t[:n], t[n:]
def val(w, b):
    return sum(x * b ** r for r, x in enumerate(w))
for (b, h, n, Ssize) in [(6, 2, 2, 5), (10, 2, 2, 6), (12, 4, 2, 6), (12, 3, 2, 6), (15, 3, 2, 6), (10, 2, 3, 7), (18, 2, 2, 6), (20, 4, 2, 6)]:
    H = h ** n; Hm = h ** (n - 1)
    S = sorted(random.sample(range(b), Ssize))
    samples = [(val(X, b), val(Y, b), X) for X, Y in words(S, n)]
    N = len(samples)
    worstD = 0; worstB = 0
    F = {}
    for u in range(H):
        for w in range(H):
            if u % h == 0 and w % h == 0: continue
            F[(u, w)] = sum(cmath.exp(2j * math.pi * (u * x + w * y) / H) for x, y, _ in samples) / N
    for c2 in range(H):
        for c3 in range(H):
            Dn = Fr(H * H * sum(1 for x, y, _ in samples if x % H == c2 and y % H == c3), N)
            Dm = Fr(Hm * Hm * sum(1 for x, y, _ in samples if x % Hm == c2 % Hm and y % Hm == c3 % Hm), N)
            four = sum(cmath.exp(-2j * math.pi * (u * c2 + w * c3) / H) * f for (u, w), f in F.items())
            worstD = max(worstD, abs(float(Dn - Dm) - four.real), abs(four.imag))
    for u in range(1, H):
        if u % h == 0: continue
        for w in range(H):
            lhs = abs(F[(u, w)])
            rhs = sum(abs(P(u, X, b, H)) for _, _, X in samples) / N
            worstB = max(worstB, lhs - rhs)
    print("L4 b=%d h=%d n=%d |S|=%d: max Fourier-split error %.1e, max (|E e| - E|P_u|) %.2e" % (b, h, n, Ssize, worstD, worstB))
    if worstD > 1e-9 or worstB > 1e-12: bad("L4", (b, h, n))

# ---- L5 section 5: gcd means and the initial-collision probability, every b <= 3000
mx = [0, 0, 0, 0]
for b in range(3, 3001):
    t, c = tau(b), cb(b)
    g1 = Fr(sum(math.gcd(2 * u, b) for u in range(b)), b)
    g2 = Fr(sum(math.gcd(3 * u * u, b) for u in range(b)), b)
    g3 = Fr(sum(math.gcd(u * (2 - 3 * u), b) for u in range(b)), b)
    p0 = Fr(sum(1 for u in range(b) if (u * u * (u - 1)) % b == 0), b)
    for k, (x, bd) in enumerate([(g1, 6 * t * t * c), (g2, 6 * t * t * c), (g3, 6 * t * t * c), (p0, Fr(t * c, b))]):
        r = x / bd
        if r > mx[k]: mx[k] = r
        if r > 1: bad("L5", (b, k))
print("L5 b<=3000: max ratio to bound: E gcd(2u,b) %.3f, E gcd(3u^2,b) %.3f, E gcd(u(2-3u),b) %.3f, P(b|u^2(u-1)) vs tau c/b %.3f" % tuple(float(x) for x in mx))

# ---- L6 union bound 1 - T_d/b^d <= 12 d^2 tau^2 c / b and 1 - p_d <= 2 d^2/b on the exact counts
import sys
worst = 0
for fn in sys.argv[1:]:
    for line in open(fn):
        p = line.split(); b = int(p[0][2:]); T = [int(x) for x in p[1:]]
        for d in range(1, len(T) + 1):
            lhs = 1 - Fr(T[d - 1], b ** d); bd = Fr(12 * d * d * tau(b) ** 2 * cb(b), b)
            worst = max(worst, lhs / bd)
            if lhs > bd: bad("L6", (b, d))
            pd = Fr(ff(b, 2 * d), b ** (2 * d))
            if 1 - pd > Fr(2 * d * d, b): bad("L6p", (b, d))
print("L6 union bound on exact counts: max (1 - T_d/b^d)/(12 d^2 tau^2 c/b) = %.4f" % float(worst))

# ---- L7 p_i(A) >= (2e)^(-2i) whenever |A| + i <= b/2
w = 0
for b in range(3, 200):
    for i in range(1, b // 2 + 1):
        for a in range(0, b // 2 - i + 1):
            K = b - a
            val_ = math.lgamma(K + 1) - math.lgamma(K - 2 * i + 1) - 2 * i * math.log(b) + 2 * i * math.log(2 * math.e)
            if val_ < -1e-9: bad("L7", (b, i, a))
print("L7 p_i(A) >= (2e)^(-2i): failures %d" % len(fails.get("L7", [])))

print("FAILURES:", {k: v[:5] for k, v in fails.items()} if fails else "none")
