# N8 referee: exact tests at tiny sizes (hypotheses on b do not matter for these identities).
#  T1  sign identity: sum_P weight_P(u) weight_{P^c}(v) = 2^size 4^-d weight(u++v)
#  T2  E|P_u(z)|^2 = 1/n! for z uniform in (Z/H)^n, H = 2^n, u odd, b = 2*odd
#  T3  D_n(c) - D_{n-1}(c mod 2^(n-1)) = sum over frequencies (u,v) mod H not both even (both-even part = D_{n-1}),
#      D_n and D_{n-1} each by enumerating ordered without-replacement samples; and the pointwise bound
#      |D_n - D_{n-1}| <= (4^n - 4^(n-1)) * sqrt(cmax^n / n!), cmax = the actual max density ratio of the residue vectors
#  T4  Lemma N8.2 (e): the projected sum computed two ways (direct average over W' = W mod L vs the D_n formula)
import itertools, math, cmath, sys
from collections import Counter
from fractions import Fraction as Fr

def falling(a, h):
    r = 1
    for q in range(h): r *= (a - q)
    return r

def weight(mu, word):
    cnt = {}
    for x in word: cnt[x] = cnt.get(x, 0) + 1
    r = 1
    for x, h in cnt.items(): r *= falling(mu[x], h)
    return r

def digits(x, b, k):
    out = []
    for _ in range(k): out.append(x % b); x //= b
    return out

def tokens_of(mu): return [lab for lab, c in enumerate(mu) for _ in range(c)]

def sub(mu, word):
    m = list(mu)
    for x in word: m[x] -= 1
    return m

def mass(s, b, n): return Fr(falling(s, n), b ** n)

# ---------- T1
def t1():
    ok = 0
    for mu, u, v in [([2, 1, 1, 2, 0, 1], [0, 3], [3, 1]), ([1, 2, 2, 1], [1, 2, 1], [2, 0, 3])]:
        toks = list(range(sum(mu))); lab = tokens_of(mu); d2 = len(u) + len(v)
        tot = 0
        for mask in range(1 << len(toks)):
            P = [0] * len(mu); Q = [0] * len(mu)
            for t in toks:
                if mask >> t & 1: P[lab[t]] += 1
                else: Q[lab[t]] += 1
            tot += weight(P, u) * weight(Q, v)
        rhs = Fr(2 ** sum(mu) * weight(mu, u + v), 2 ** d2)  # 2^size 4^-d with 2d = d2 letters
        assert tot == rhs, (tot, rhs); ok += 1
    print("T1 sign identity: %d cases exact" % ok)

# ---------- T2
def t2():
    for b in (6, 10, 14):
        for n in (1, 2, 3, 4):
            H = 2 ** n
            perms = list(itertools.permutations(range(n)))
            for u in (1, 3):
                acc = 0.0
                for z in itertools.product(range(H), repeat=n):
                    s = sum(cmath.exp(2j * math.pi * (u * sum(b ** p[r] * z[r] for r in range(n)) % H) / H) for p in perms)
                    acc += abs(s / len(perms)) ** 2
                val = acc / H ** n
                assert abs(val - 1 / math.factorial(n)) < 1e-9, (b, n, u, val)
    print("T2 E|P_u|^2 = 1/n!: b in {6,10,14}, n <= 4, u in {1,3}: all hold")

# ---------- D_n by enumeration of ordered samples
def D(mu, b, n, c):
    if n == 0: return Fr(1)
    H = 2 ** n; toks = tokens_of(mu)
    hit = tot = 0
    for samp in itertools.permutations(range(len(toks)), 2 * n):
        L = [toks[t] for t in samp]
        X = sum(L[2 * r] * b ** r for r in range(n)); Y = sum(L[2 * r + 1] * b ** r for r in range(n))
        tot += 1
        if X % H == c[0] % H and Y % H == c[1] % H: hit += 1
    return Fr(4 ** n * hit, tot)

def t3():
    worst = 0.0
    for b, mu, n in [(6, [1, 1, 2, 1, 2, 1], 1), (6, [1, 1, 2, 1, 2, 1], 2), (10, [1, 0, 1, 2, 1, 1, 0, 2, 1, 1], 2),
                     (10, [1] * 10, 2), (14, [1, 2, 1, 0, 1, 1, 1, 1, 2, 1, 1, 0, 1, 1], 2), (6, [1, 1, 2, 1, 2, 1], 3)]:
        H = 2 ** n; toks = tokens_of(mu); S = len(toks)
        # Fourier coefficients E e_H(uX + vY) from the n-sample
        samples = []
        for samp in itertools.permutations(range(S), 2 * n):
            L = [toks[t] for t in samp]
            samples.append((sum(L[2 * r] * b ** r for r in range(n)) % H, sum(L[2 * r + 1] * b ** r for r in range(n)) % H))
        N = len(samples)
        # density ratio of the residue vectors of X's letters (positions 0,2,..) and Y's: max over vectors of Pr * H^n

        cx = Counter(tuple(toks[s[2 * r]] % H for r in range(n)) for s in itertools.permutations(range(S), 2 * n))
        cmax = max(cx.values()) / N * H ** n
        cmax1 = cmax ** (1 / n)
        bins = Counter(samples)
        F = {(uu, vv): sum(cnt * cmath.exp(2j * math.pi * ((uu * X + vv * Y) % H) / H) for (X, Y), cnt in bins.items()) / N
             for uu in range(H) for vv in range(H)}
        # D_n and D_(n-1) by their own enumerations
        Dn_all = {c: D(mu, b, n, c) for c in itertools.product(range(H), repeat=2)} if n <= 2 else None
        for c in itertools.product(range(H), repeat=2):
            Dn = Dn_all[c] if Dn_all else Fr(4 ** n * bins.get(c, 0), N)
            Dm = D(mu, b, n - 1, (c[0] % (H // 2), c[1] % (H // 2)))
            four = 0; even = 0
            for uu in range(H):
                for vv in range(H):
                    coef = F[(uu, vv)] * cmath.exp(-2j * math.pi * ((uu * c[0] + vv * c[1]) % H) / H)
                    if uu % 2 == 0 and vv % 2 == 0: even += coef
                    else: four += coef
            assert abs(even - float(Dm)) < 1e-9 and abs(four - float(Dn - Dm)) < 1e-9, (b, n, c, even, Dm)
            bound = (4 ** n - 4 ** (n - 1)) * math.sqrt(cmax / math.factorial(n))
            worst = max(worst, abs(float(Dn - Dm)) / bound)
        print(f"T3 b={b} n={n} size={S}: both-even part = D_(n-1) exactly, all c; per-letter density constant "
              f"(geometric mean) {cmax1:.3f}")
    print(f"T3 max |D_n - D_(n-1)| / ((4^n-4^(n-1)) sqrt(cmax^n/n!)) = {worst:.3f} (<= 1 required)")

# ---------- T4
def t4():
    for b, m, nn, r, mu in [(6, 2, 1, 2, [2, 1, 2, 1, 2, 2]), (6, 2, 2, 2, [2, 1, 2, 1, 2, 2]), (10, 2, 1, 2, [1, 2, 1, 2, 1, 2, 1, 2, 1, 1])]:
        k = m - nn; i = r + m; j = r + k; H = 2 ** nn
        P = b ** r; B = b ** m; Lm = b ** k * 2 ** nn
        s = sum(mu)
        left = Fr(0)
        for n in range(b ** i):
            low_r = digits(n * n % P, b, r) + digits(n ** 3 % P, b, r)
            W2 = n * n // P % B; W3 = n ** 3 // P % B
            tot = 0; cnt = 0
            for a2 in range(W2 % Lm, B, Lm):
                for a3 in range(W3 % Lm, B, Lm):
                    tot += weight(mu, low_r + digits(a2, b, m) + digits(a3, b, m)); cnt += 1
            left += Fr(tot, cnt)
        left /= b ** i
        right = Fr(0); Dcache = {}
        for v in range(b ** j):
            low_j = digits(v * v % b ** j, b, j) + digits(v ** 3 % b ** j, b, j)
            w = weight(mu, low_j)
            if w == 0: continue
            muv = sub(mu, low_j)
            acc = Fr(0); cs = set()
            for t in range(b ** nn):
                nv = v + b ** j * t
                c = (nv * nv // b ** j % H, nv ** 3 // b ** j % H)
                key = (tuple(muv), c)
                if key not in Dcache: Dcache[key] = D(muv, b, nn, c)
                acc += Dcache[key]
                cs.add((t % H, c))
            # c depends on t mod H only
            assert len(cs) == len({tc[0] for tc in cs}), (v, cs)
            right += Fr(w, b ** j) * mass(s - 2 * j, b, 2 * nn) * acc / b ** nn
        assert left == right, (b, m, nn, left, right)
        rho = Fr(sum(weight(mu, digits(n * n % b ** i, b, i) + digits(n ** 3 % b ** i, b, i)) for n in range(b ** i)),
                 b ** i) / mass(s, b, 2 * i)
        print(f"T4 b={b} m={m} n={nn} k={k} r={r} (i={i}, j={j}): projected sum two ways equal exactly = {float(left):.6f}"
              f" (times 1/p_i: {float(left / mass(s, b, 2 * i)):.6f}; rho_i = {float(rho):.6f})")

which = sys.argv[1:] or ["1", "2", "3", "4"]
if "1" in which: t1()
if "2" in which: t2()
if "3" in which: t3()
if "4" in which: t4()
