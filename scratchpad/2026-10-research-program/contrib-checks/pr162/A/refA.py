"""Referee A, PR 162: own exact controls (standard library only). Written from the mathematics, not from check.py."""
import sys, cmath, random
from fractions import Fraction as Fr
from math import gcd, isqrt, factorial, prod
from itertools import permutations, product

def fac(n):
    f, p = {}, 2
    while p * p <= n:
        while n % p == 0:
            f[p] = f.get(p, 0) + 1; n //= p
        p += 1
    if n > 1: f[n] = f.get(n, 0) + 1
    return f

def tau(b): return prod(a + 1 for a in fac(b).values())
def cc(b): return prod(p ** (a // 2) for p, a in fac(b).items())

def digits(x, b, d):
    out = []
    for _ in range(d):
        out.append(x % b); x //= b
    return out

def Tcount(b, d, A=frozenset()):
    n = 0
    for v in range(b ** d):
        L = digits(v * v, b, d) + digits(v ** 3, b, d)
        if len(set(L)) == 2 * d and not (set(L) & A): n += 1
    return n

def ff(K, m): return prod(range(K - m + 1, K + 1)) if m > 0 else 1

# 1. survival of a discarded mode at a prime power: #{a mod p^beta : p^beta | a(2u+3v a)} <= 4 p^(beta-ceil(beta/2))
def survival():
    npairs, worst = 0, Fr(0)
    for p, top in [(2, 7), (3, 4), (5, 3), (7, 2), (11, 2), (13, 2)]:
        for beta in range(1, top + 1):
            M = p ** beta; g = (beta + 1) // 2
            for u in range(M):
                for v in range(M):
                    if u % p == 0 and v % p == 0: continue
                    npairs += 1
                    cnt = sum(1 for a in range(M) if (a * (2 * u + 3 * v * a)) % M == 0)
                    r = Fr(cnt * p ** g, 4 * M)
                    worst = max(worst, r)
                    assert r <= 1, (p, beta, u, v, cnt)
    print("survival: primitive pairs", npairs, "max count/(4 p^(beta-g))", worst)
    # the contributor's count: p^(2beta)-p^(2beta-2) over its list
    lst = [(2, 7), (3, 5), (5, 3), (7, 2), (11, 2)]
    print("their stated set size", sum(p ** (2 * be) - p ** (2 * be - 2) for p, t in lst for be in range(1, t + 1)))

# 2. depth one exactly, and the initial budgets of section 5
def depth_one(bmax):
    worst = [Fr(0)] * 4
    for b in range(3, bmax + 1):
        t, c = tau(b), cc(b)
        z = sum(1 for u in range(b) if (u * u * (u - 1)) % b == 0)
        assert z == prod(1 + p ** (a // 2) for p, a in fac(b).items())
        assert Fr(z, b) <= Fr(t * c, b)
        worst[0] = max(worst[0], Fr(z, t * c))
        for k, P in enumerate([lambda u: 2 * u, lambda u: 3 * u * u, lambda u: u * (2 - 3 * u)]):
            s = sum(gcd(P(u), b) for u in range(b))
            r = Fr(s, b * 6 * t * t * c)
            assert r <= 1, (b, k)
            worst[k + 1] = max(worst[k + 1], r)
    print("depth one formula ok to", bmax, "; max ratios (pair/(tau c), mean gcds/(6 tau^2 c)):", [float(w) for w in worst])

def small_T():
    rows = []
    for b in list(range(3, 41)) + [48, 60]:
        for d in (1, 2, 3):
            if 2 * d > b or b ** d > 220000: continue
            T = Tcount(b, d); Md = Fr(ff(b, 2 * d), b ** d)
            lhs = 1 - Fr(T, b ** d); rhs = Fr(12 * d * d * tau(b) ** 2 * cc(b), b)
            assert lhs <= rhs
            rows.append((b, d, T, float(Fr(T) / Md)))
    print("1 - T_d/b^d <= 12 d^2 tau^2 c / b: ok on", len(rows), "(b,d)")
    for r in rows:
        if r[0] in (12, 16, 18, 24, 30, 36, 48, 60): print("  b=%d d=%d T=%d rho=%.6f" % r)

# 3. identity (3), exact
def identity3():
    random.seed(162)
    tests = 0
    for b in (6, 7, 8):
        for A in (frozenset(), frozenset({0}), frozenset({1, 5})):
            K = b - len(A)
            for j in (1, 2):
                for n in (1, 2):
                    if 2 * j + n > K: continue
                    psi = {}
                    def P(z):
                        if z not in psi: psi[z] = random.randint(0, 9)
                        return psi[z]
                    pj = lambda AA: Fr(ff(b - len(AA), 2 * j), b ** (2 * j))
                    lhs = Fr(0)
                    for v in range(b ** j):
                        L = digits(v * v, b, j) + digits(v ** 3, b, j)
                        if len(set(L)) < 2 * j or set(L) & A: continue
                        S = [x for x in range(b) if x not in A and x not in L]
                        zs = list(permutations(S, n))
                        lhs += Fr(sum(P(z) for z in zs), len(zs))
                    lhs /= b ** j * pj(A)
                    rest = [x for x in range(b) if x not in A]
                    zs = list(permutations(rest, n)); rhs = Fr(0)
                    for z in zs:
                        AA = A | set(z)
                        rhs += P(z) * Fr(Tcount(b, j, frozenset(AA)), b ** j * pj(AA))
                    rhs /= len(zs)
                    assert lhs == rhs, (b, A, j, n); tests += 1
    print("identity (3) exact:", tests, "cases")

# 4. the retained product: the main term of (2) computed directly vs by the formula; s = 1 and h = 1 exactness
def main_term(b, h, i, l, A=frozenset()):
    j = i - l; H = h ** l; K = b - len(A)
    pj = Fr(ff(K, 2 * j), b ** (2 * j))
    tot = Fr(0)
    for v in range(b ** j):
        L = digits(v * v, b, j) + digits(v ** 3, b, j)
        if len(set(L)) < 2 * j or set(L) & A: continue
        S = [x for x in range(b) if x not in A and x not in L]
        samp = list(permutations(S, 2 * l))
        cnt = {}
        for w in samp:
            X = sum(w[r] * b ** r for r in range(l)); Y = sum(w[l + r] * b ** r for r in range(l))
            cnt[(X % H, Y % H)] = cnt.get((X % H, Y % H), 0) + 1
        acc = Fr(0)
        for t in range(H):
            x = v + b ** j * t
            c = ((x * x // b ** j) % H, (x ** 3 // b ** j) % H)
            acc += Fr(H * H * cnt.get(c, 0), len(samp))
        tot += acc / H
    return tot / (b ** j * pj)

def direct_projected(b, h, i, l, A=frozenset()):
    # Pr over the root mod b^i, the top-l digit blocks of square and cube replaced by uniform members of their class mod h^l
    j = i - l; H = h ** l; K = b - len(A); good = Fr(0)
    for x in range(b ** i):
        L = digits(x * x, b, j) + digits(x ** 3, b, j)
        if len(set(L)) < 2 * j or set(L) & A: continue
        q2 = (x * x // b ** j) % b ** l; q3 = (x ** 3 // b ** j) % b ** l
        c2 = [y for y in range(b ** l) if y % H == q2 % H]; c3 = [y for y in range(b ** l) if y % H == q3 % H]
        ok = 0
        for y2 in c2:
            for y3 in c3:
                LL = L + digits(y2, b, l) + digits(y3, b, l)
                if len(set(LL)) == 2 * i and not (set(LL) & A): ok += 1
        good += Fr(ok, len(c2) * len(c3))
    return good / b ** i / Fr(ff(K, 2 * i), b ** (2 * i))

def retained():
    for (b, h, i, l, A) in [(6, 2, 2, 1, frozenset()), (6, 3, 2, 1, frozenset()), (10, 2, 2, 1, frozenset()),
                            (10, 5, 2, 1, frozenset({0})), (12, 4, 2, 1, frozenset()), (12, 3, 3, 1, frozenset()),
                            (7, 7, 2, 1, frozenset()), (7, 1, 3, 1, frozenset()), (8, 8, 3, 1, frozenset({2}))]:
        mt = main_term(b, h, i, l, A); dp = direct_projected(b, h, i, l, A)
        rho_i = Fr(Tcount(b, i, A), b ** i) / Fr(ff(b - len(A), 2 * i), b ** (2 * i))
        rho_j = Fr(Tcount(b, i - l, A), b ** (i - l)) / Fr(ff(b - len(A), 2 * (i - l)), b ** (2 * (i - l)))
        assert mt == dp
        if h == b: assert mt == rho_i
        if h == 1: assert mt == rho_j
        print("  retained b=%d h=%d i=%d l=%d |A|=%d: formula=direct=%.6f rho_i=%.6f rho_j=%.6f" % (b, h, i, l, len(A), mt, rho_i, rho_j))

# 5. one discarded mode: D_n - D_{n-1} expansion, |E e_H(uX+vY)| <= E|P_u|, E_unif|P_u|^2 = 1/n!, frequency separation
def eH(H, z): return cmath.exp(2j * cmath.pi * (z % H) / H)

def discarded(b, h, n, S):
    H = h ** n; G = H // h
    samp = list(permutations(S, 2 * n))
    words = [(sum(w[r] * b ** r for r in range(n)), sum(w[n + r] * b ** r for r in range(n))) for w in samp]
    words1 = [(sum(w[r] * b ** r for r in range(n - 1)), sum(w[n + r] * b ** r for r in range(n - 1))) for w in samp]
    N = len(samp); worst = 0.0; maxratio = 0.0
    E = {}
    for u in range(H):
        for v in range(H):
            E[u, v] = sum(eH(H, u * X + v * Y) for X, Y in words) / N
    for c2 in range(H):
        for c3 in range(H):
            Dn = H * H * sum(1 for X, Y in words if X % H == c2 and Y % H == c3) / N
            Dm = G * G * sum(1 for X, Y in words1 if X % G == c2 % G and Y % G == c3 % G) / N
            s = sum(eH(H, -u * c2 - v * c3) * E[u, v] for u in range(H) for v in range(H) if u % h or v % h)
            worst = max(worst, abs(Dn - Dm - s))
    # P_u bound over the first word's marginal
    marg = list(permutations(S, n))
    for u in range(H):
        for v in range(H):
            if not (u % h or v % h): continue
            uu = u if u % h else v
            Pm = sum(abs(sum(eH(H, sum(uu * b ** sg[r] * z[r] for r in range(n))) for sg in permutations(range(n))) / factorial(n)) for z in marg) / len(marg)
            maxratio = max(maxratio, abs(E[u, v]) / Pm if Pm > 1e-12 else (0 if abs(E[u, v]) < 1e-9 else 9e9))
    # orthogonality with independent uniform z mod H
    for u in range(H):
        if u % h == 0: continue
        assert len({u * b ** r % H for r in range(n)}) == n
        m2 = sum(abs(sum(eH(H, sum(u * b ** sg[r] * z[r] for r in range(n))) for sg in permutations(range(n))) / factorial(n)) ** 2
                 for z in product(range(H), repeat=n)) / H ** n
        assert abs(m2 - 1 / factorial(n)) < 1e-9, (u, m2)
    print("  discarded modes b=%d h=%d n=%d |S|=%d: max |D_n-D_(n-1)-sum| = %.1e; max |E e|/E|P_u| = %.4f; E|P_u|^2=1/n! ok" % (b, h, n, len(S), worst, maxratio))
    assert worst < 1e-9 and maxratio <= 1 + 1e-9

def frequency_cases():
    bad = 0
    for h in range(2, 13):
        for s in range(1, 13):
            if gcd(h, s) != 1: continue
            for n in range(1, 6):
                H = h ** n
                for u in range(H):
                    if u % h and len({u * (h * s) ** r % H for r in range(n)}) < n: bad += 1
    print("frequency separation (coprime h,s; h<=12, s<=12, n<=5):", bad, "failures; b=8,h=4 example:",
          [2 * 8 ** r % 4 ** 5 for r in range(5)])

if __name__ == "__main__":
    part = sys.argv[1]
    if part == "a":
        survival(); depth_one(int(sys.argv[2])); frequency_cases()
    elif part == "b":
        small_T(); identity3()
    elif part == "c":
        print("retained product:"); retained()
        print("discarded modes:")
        discarded(6, 2, 2, range(6)); discarded(10, 2, 2, [0, 1, 3, 4, 6, 9]); discarded(12, 3, 2, range(6))
        discarded(15, 3, 2, [0, 2, 5, 7, 11, 14]); discarded(12, 4, 2, [0, 1, 4, 6, 8, 11])
