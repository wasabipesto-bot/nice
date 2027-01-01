# N8-REFEREE-2: exact small-base tests of the pieces of Lemmas N8.1-N8.3 (own program, Fractions throughout).
# T1  Lemma N8.1 (parity forcing) at every root, b in {10, 14, 12, 16}, d <= 3.
# T2  Lemma N8.2 step (e): rho~ (phi replaced by its average over the L-coset, computed from the definition)
#     equals the displayed main term  sum_v w_v E_t D_n(mu_v; c_n(v,t))  exactly; t runs over all of [0, b^n).
#     Also prints rho_i itself (the difference is the f-part, bounded by E1 only at large b).
# T3  Lemma N8.3's core: |D_n(mu';c) - D_(n-1)(mu'; c mod 2^(n-1))| <= 4^n (R^n/n!)^(1/2), R = H*maxclass/(F-2n+1),
#     and for u odd |E e_H(uX+v'Y)| <= (R^n/n!)^(1/2), on every mu_v met in T2 and on random mu'.
import sys
from fractions import Fraction as Fr
from itertools import permutations
import cmath, math, random

def digits(x, b, d):
    out = []
    for _ in range(d):
        out.append(x % b)
        x //= b
    return out

def weight(mu, letters):
    h = {}
    for c in letters:
        h[c] = h.get(c, 0) + 1
    w = 1
    for c, k in h.items():
        v = mu.get(c, 0)
        for q in range(k):
            w *= max(v - q, 0)
        if w == 0:
            return 0
    return w

def size(mu):
    return sum(mu.values())

def mass(s, b, m):
    p = Fr(1)
    for q in range(m):
        p *= Fr(s - q, b)
    return p

def sub(mu, letters):
    nu = dict(mu)
    for c in letters:
        nu[c] = nu.get(c, 0) - 1
        assert nu[c] >= 0
    return nu

def low(x, b, d):
    return digits(x * x, b, d) + digits(x ** 3, b, d)

def rho(mu, b, d):
    s = sum(weight(mu, low(x, b, d)) for x in range(b ** d))
    return Fr(s, b ** d) / mass(size(mu), b, 2 * d)

_Dcache = {}
def Ddist(mu, b, n):
    """distribution (counts) of (X mod H, Y mod H) over ordered 2n-tuples of distinct tokens"""
    key = (tuple(sorted(mu.items())), b, n)
    if key in _Dcache:
        return _Dcache[key]
    H = 2 ** n
    toks = [c for c, k in mu.items() for _ in range(k)]
    cnt = {}
    tot = 0
    for tup in permutations(range(len(toks)), 2 * n):
        X = sum(toks[tup[r]] * b ** r for r in range(n)) % H
        Y = sum(toks[tup[n + r]] * b ** r for r in range(n)) % H
        cnt[(X, Y)] = cnt.get((X, Y), 0) + 1
        tot += 1
    _Dcache[key] = (cnt, tot)
    return cnt, tot

def D(mu, b, n, c):
    if n == 0:
        return Fr(1)
    cnt, tot = Ddist(mu, b, n)
    return Fr(4 ** n * cnt.get(c, 0), tot)

def T1():
    bad = 0
    tested = 0
    for b in (10, 14, 12, 16):
        for d in (1, 2, 3):
            for root in range(b ** (d + 1)):
                v = root % b ** d
                t = root // b ** d
                dig2 = (root * root // b ** d) % b
                dig3 = (root ** 3 // b ** d) % b
                tested += 1
                if dig2 % 2 != (v * v // b ** d) % 2:
                    bad += 1
                if dig3 % 2 != ((v ** 3 // b ** d) + v * v * t) % 2:
                    bad += 1
    print(f"T1 parity forcing: {tested} roots tested, {bad} failures")

def T2(b, mu, i, m, n, T3rec):
    r = i - m
    k = m - n
    j = r + k
    assert r >= m and 0 <= k
    B = b ** m
    H = 2 ** n
    step = b ** k * H
    nc = B // step
    # rho~ from the definition
    tot = Fr(0)
    for root in range(b ** i):
        lo = low(root, b, r)
        W2 = (root * root // b ** r) % B
        W3 = (root ** 3 // b ** r) % B
        acc = 0
        for s2 in range(nc):
            for s3 in range(nc):
                w2 = (W2 + step * s2) % B
                w3 = (W3 + step * s3) % B
                acc += weight(mu, lo + digits(w2, b, m) + digits(w3, b, m))
        tot += Fr(acc, nc * nc)
    rt = tot / b ** i / mass(size(mu), b, 2 * i)
    # main term
    main = Fr(0)
    pj = mass(size(mu), b, 2 * j)
    for v in range(b ** j):
        lw = low(v, b, j)
        wv = weight(mu, lw)
        if wv == 0:
            continue
        muv = sub(mu, lw)
        e = Fr(0)
        for t in range(b ** n):
            R = v + b ** j * t
            c = ((R * R // b ** j) % H, (R ** 3 // b ** j) % H)
            e += D(muv, b, n, c)
            if n >= 1 and t < H:
                T3rec.append((muv, b, n, c))
        main += Fr(wv, b ** j) / pj * e / b ** n
    ri = rho(mu, b, i)
    print(f"T2 b={b} i={i} m={m} n={n} k={k} j={j} size={size(mu)}: rho~ == main: {rt == main}"
          f"   rho_i={float(ri):.6f} rho~={float(rt):.6f} f-part={float(ri - rt):+.6f}")
    return rt == main

def T3check(recs, label):
    worst = 0.0
    worst_char = 0.0
    n_checked = 0
    seen = set()
    for (muv, b, n, c) in recs:
        key = (tuple(sorted(muv.items())), b, n, c)
        if key in seen:
            continue
        seen.add(key)
        H = 2 ** n
        F = size(muv)
        if F < 2 * n:
            continue
        cls = {}
        for lab, kk in muv.items():
            cls[lab % H] = cls.get(lab % H, 0) + kk
        R = H * max(cls.values()) / (F - 2 * n + 1)
        kap = 4 ** n * math.sqrt(R ** n / math.factorial(n))
        diff = abs(D(muv, b, n, c) - D(muv, b, n - 1, (c[0] % 2 ** (n - 1), c[1] % 2 ** (n - 1))))
        worst = max(worst, float(diff) / kap)
        # characters with u odd
        cnt, tot = Ddist(muv, b, n)
        for u in range(1, H, 2):
            for vv in range(H):
                ch = sum(cc * cmath.exp(2j * math.pi * (u * X + vv * Y) / H) for (X, Y), cc in cnt.items()) / tot
                worst_char = max(worst_char, abs(ch) / math.sqrt(R ** n / math.factorial(n)))
        n_checked += 1
    print(f"T3 {label}: {n_checked} (mu',n,c) checked; max |D_n-D_(n-1)|/kappa = {worst:.4f} ; "
          f"max |E e_H(uX+v'Y)| / (R^n/n!)^(1/2) over u odd = {worst_char:.4f}  (both must be <= 1)")

if __name__ == "__main__":
    T1()
    recs = []
    ok = True
    # inventories with D <= 4
    mu10 = {c: 1 for c in range(10)}; mu10[3] = 2; mu10[8] = 2            # size 12
    mu10b = {c: 1 for c in range(10) if c not in (1, 5, 7)}; mu10b[4] = 2  # size 8, fewer odd labels
    mu14 = {c: 1 for c in range(14)}; mu14[0] = 2; mu14[13] = 2            # size 16
    for (b, mu) in ((10, mu10), (10, mu10b), (14, mu14)):
        ok &= T2(b, mu, 3, 1, 1, recs)
    ok &= T2(10, mu10, 4, 1, 1, recs)
    ok &= T2(10, mu10, 4, 2, 1, recs)
    ok &= T2(10, mu10b, 4, 2, 1, recs)
    print("T2 all identities exact:", ok)
    T3check(recs, "on the mu_v of T2 (n=1)")
    random.seed(1)
    rec2 = []
    for b in (10, 14, 22):
        for trial in range(6):
            labs = random.sample(range(b), random.randint(5, 8))
            mu = {c: 1 for c in labs}
            for c in random.sample(labs, 2):
                mu[c] = 2
            for n in (1, 2):
                H = 2 ** n
                for c2 in range(H):
                    for c3 in range(H):
                        rec2.append((mu, b, n, (c2, c3)))
    T3check(rec2, "random mu', b in {10,14,22}, n in {1,2}")
    sys.stdout.flush()
