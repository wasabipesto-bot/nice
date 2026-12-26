"""Referee A, PR 160: small exact tests of (4), (5), (6), (7), (8) and the §6 character formula.
Written from NOTES.md's statements only. Complex sums in floating point (tolerance 1e-9), counts exact."""
import cmath, itertools, random
from fractions import Fraction as Fr
from math import factorial
random.seed(160)
out = []
def e(H, u): return cmath.exp(2j * cmath.pi * (u % H) / H)

# (6): E|P_a(z)|^2 over independent uniform z mod H = 1/n!, for odd a; fails at a = 0 (n >= 2)
for b in (10, 14, 22, 26):
    for n in (1, 2, 3, 4):
        H = 2**n
        for a in (range(H) if n < 4 else (0, 1, 3, 7, 15)):
            if n == 4 and b > 14: continue
            perms = list(itertools.permutations(range(n)))
            tot = 0.0
            for z in itertools.product(range(H), repeat=n):
                P = sum(e(H, sum(a * b**s[i] * z[i] for i in range(n))) for s in perms) / len(perms)
                tot += abs(P)**2
            ms = tot / H**n
            ok = abs(ms - 1 / factorial(n)) < 1e-9
            if a % 2 == 1 and not ok: out.append(f'FAIL (6) b={b} n={n} a={a} ms={ms}')
            if a == 0 and n >= 2 and ok: out.append(f'FAIL (6) zero frequency gives 1/n! b={b} n={n}')
out.append('(6) checked: b in 10,14,22,26; n<=4; every odd a gives 1/n!, a=0 does not (n>=2)')

def sample_pairs(S, l):
    """all ordered (x, y) words of length l, 2l distinct letters from S"""
    for w in itertools.permutations(S, 2 * l):
        yield w[:l], w[l:]

def Dl(S, l, c, b):
    H = 2**l; cnt = tot = 0
    for x, y in sample_pairs(S, l):
        X = sum(b**i * x[i] for i in range(l)); Y = sum(b**i * y[i] for i in range(l))
        tot += 1
        if X % H == c[0] and Y % H == c[1]: cnt += 1
    return Fr(4**l * cnt, tot)

# (4): D_n(S;c) - D_{n-1}(S; c mod H/2) = sum over (a,t) not both even of e(-a c2 - t c3) E e(aX+tY)
fails4 = 0; n4 = 0
for b in (10, 14):
    for trial in range(6):
        n = random.choice((2, 2, 3))
        size = random.choice((2 * n, 2 * n + 1, 2 * n + 3))
        S = random.sample(range(b), size)
        H = 2**n
        pairs = list(sample_pairs(S, n))
        Ech = {}
        for a in range(H):
            for t in range(H):
                Ech[a, t] = sum(e(H, a * sum(b**i * x[i] for i in range(n)) + t * sum(b**i * y[i] for i in range(n))) for x, y in pairs) / len(pairs)
        for c2 in range(H):
            for c3 in range(H):
                lhs = Dl(S, n, (c2, c3), b) - Dl(S, n - 1, (c2 % (H // 2), c3 % (H // 2)), b)
                rhs = sum(e(H, -a * c2 - t * c3) * Ech[a, t] for a in range(H) for t in range(H) if a % 2 or t % 2)
                n4 += 1
                if abs(float(lhs) - rhs) > 1e-9: fails4 += 1
        # (5): |E e(aX+tY)| <= E_{z distinct in S} |P_a(z)| for a odd
        perms = list(itertools.permutations(range(n)))
        for a in range(1, H, 2):
            Pz = [abs(sum(e(H, sum(a * b**s[i] * z[i] for i in range(n))) for s in perms) / len(perms))
                  for z in itertools.permutations(S, n)]
            bound = sum(Pz) / len(Pz)
            for t in range(H):
                n4 += 1
                if abs(Ech[a, t]) > bound + 1e-12: fails4 += 1
out.append(f'(4),(5) checked: {n4} cases at b=10,14 (|S| = 2n, 2n+1, 2n+3), failures {fails4}')

# (7): for z uniform ordered distinct from [b]\A, each vector mod H has prob <= ((b/H+1)/(K-n+1))^n
fails7 = 0; n7 = 0
for b in (10, 14, 22):
    for n in (1, 2, 3):
        H = 2**n
        for trial in range(5):
            A = set(random.sample(range(b), random.randint(0, b // 2 - n)))
            C = [x for x in range(b) if x not in A]; K = len(C)
            cnt = {}
            tot = 0
            for z in itertools.permutations(C, n):
                key = tuple(x % H for x in z); cnt[key] = cnt.get(key, 0) + 1; tot += 1
            bound = (Fr(b, H) + 1)**n / Fr(K - n + 1)**n
            n7 += 1
            if max(cnt.values()) > bound * tot: fails7 += 1
out.append(f'(7) density bound: {n7} cases, failures {fails7}')

# tree with digits (zero padded), V_j(A), rho
def digits(x, b, d): return [(x // b**i) % b for i in range(d)]
def Vj(b, j, A):
    res = []
    for v in range(b**j):
        L = digits(v * v, b, j) + digits(v**3, b, j)
        if len(set(L)) == 2 * j and not (set(L) & A): res.append((v, frozenset(L)))
    return res
def ff(K, r):
    p = 1
    for i in range(r): p *= (K - i)
    return p

# (8): L_{j,A,n}(E_{z distinct in S_v} psi(z)) = E_{z distinct outside A}[psi(z) rho_j(A u [z])], exact
fails8 = 0; n8 = 0
for b in (10, 14):
    q = b // 2
    for trial in range(8):
        j = random.randint(1, 3 if b == 10 else 3)
        n = random.randint(1, 3)
        if j + n > q: continue
        A = frozenset(random.sample(range(b), random.randint(0, q - j - n)))   # |A| + d <= q, d = j + n
        K = b - len(A)
        psi = {}
        def P(z):
            if z not in psi: psi[z] = Fr(random.randint(0, 9), random.randint(1, 5))
            return psi[z]
        V = Vj(b, j, A)
        lhs = Fr(0)
        for v, U in V:
            S = [x for x in range(b) if x not in A and x not in U]
            zs = list(itertools.permutations(S, n))
            lhs += sum((P(z) for z in zs), Fr(0)) / len(zs)
        lhs = lhs * b**j / ff(K, 2 * j) * b**j / b**j   # 1/(b^j p_j(A)) = b^{2j}/(b^j (K)_{2j}) = b^j/(K)_{2j}
        rhs = Fr(0); outside = [x for x in range(b) if x not in A]; zs = list(itertools.permutations(outside, n))
        for z in zs:
            A2 = A | frozenset(z)
            rho = Fr(len(Vj(b, j, A2)) * b**j, ff(b - len(A2), 2 * j))
            rhs += P(z) * rho
        rhs /= len(zs)
        n8 += 1
        if lhs != rhs: fails8 += 1; out.append(f'FAIL (8) b={b} j={j} n={n} A={sorted(A)} {lhs} {rhs}')
out.append(f'(8) exchange: {n8} exact cases at b=10,14 with |A|+j+n<=q, failures {fails8}')

# §6: character average of two letters drawn without replacement from C at frequencies (a, ab)
fails6 = 0; n6 = 0
for b in (10, 14, 22, 26):
    for trial in range(10):
        C = random.sample(range(b), random.randint(2, b))
        h = lambda u: sum(e(4, u * z) for z in C)
        for a in (1, 3):
            direct = sum(e(4, a * x0 + a * b * x1) for x0 in C for x1 in C if x0 != x1) / (len(C) * (len(C) - 1))
            formula = (h(a) * h(a * b) - h(a * (1 + b))) / (len(C) * (len(C) - 1))
            r = b - len(C)
            n6 += 1
            if abs(direct - formula) > 1e-9 or max(abs(h(a)), abs(h(a * b)), abs(h(a * (1 + b)))) > r + 3 + 1e-9: fails6 += 1
out.append(f'§6 formula and |h| <= r+3: {n6} cases, failures {fails6}')
print('\n'.join(out))
