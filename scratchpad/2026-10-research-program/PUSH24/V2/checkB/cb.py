"""checkB library: independent implementation of the objects of PUSH24/V2/PROOF.md (referee B).
Standard library only. Written from PROOF.md's definitions; lib.py/check.py were not imported."""
import sys, itertools, random
from fractions import Fraction as Fr
from math import gcd, comb

sys.set_int_max_str_digits(0)


def params(b):
    p = b - 1
    d = p if p % 2 else 2 * p
    ups = pow(2, -1, p) if p % 2 else 1
    return p, d, d ** 3, ups


def order(b, D):
    x, k = b % D, 1
    while x != 1 % D:
        x = x * b % D
        k += 1
    return k


# ---------------- real digits ----------------
def digits(N, b):
    """bytes, most significant digit first, digit values 0..b-1."""
    assert N >= 0
    if N == 0:
        return b""
    if b in (2, 8, 16, 10):
        s = {2: format(N, "b"), 8: format(N, "o"), 16: format(N, "x"), 10: str(N)}[b]
        tbl = bytes.maketrans(b"0123456789abcdef", bytes(range(16)))
        return s.encode().translate(tbl)
    k = 1
    while b ** (k + 1) < (1 << 62):
        k += 1
    pw = [b ** k]
    while pw[-1] * pw[-1] <= N:
        pw.append(pw[-1] * pw[-1])
    leafcache = {}

    def leaf(x):
        out = bytearray(k)
        for i in range(k - 1, -1, -1):
            x, r = divmod(x, b)
            out[i] = r
        return bytes(out)

    def rec(x, i):
        if i < 0:
            return leaf(x)
        hi, lo = divmod(x, pw[i])
        return rec(hi, i - 1) + rec(lo, i - 1)

    s = rec(N, len(pw) - 1)
    j = 0
    while s[j] == 0:
        j += 1
    return s[j:]


def counts(N, b):
    s = digits(N, b)
    return [s.count(bytes([c])) for c in range(b)], len(s)


# ---------------- sparse rational polynomials in b ----------------
def padd(*ps):
    R = {}
    for A in ps:
        for e, c in A.items():
            R[e] = R.get(e, 0) + c
    return {e: c for e, c in R.items() if c != 0}


def pmul(A, B):
    R = {}
    for e1, c1 in A.items():
        for e2, c2 in B.items():
            R[e1 + e2] = R.get(e1 + e2, 0) + c1 * c2
    return {e: c for e, c in R.items() if c != 0}


def pval(A, b):
    den = 1
    for c in A.values():
        dd = Fr(c).denominator
        den = den * dd // gcd(den, dd)
    items = sorted((e, int(Fr(c) * den)) for e, c in A.items())

    def rec(lo, hi):
        if hi - lo == 1:
            return items[lo][1]
        mid = (lo + hi) // 2
        return rec(lo, mid) + rec(mid, hi) * b ** (items[mid][0] - items[lo][0])

    v = rec(0, len(items)) * b ** items[0][0]
    q, r = divmod(v, den)
    assert r == 0
    return q


# ---------------- Lemma 1.2: the count formula ----------------
class Formula:
    def __init__(self, b, D, P, w):
        assert pow(b, P, D) == 1 % D, "b^P != 1 mod D"
        assert w % P == 0
        self.b, self.D, self.P, self.w = b, D, P, w
        self.pic, self.omc = {}, {}

    def pi(self, x, sg):
        """pi(phi, sigma), phi = x/D."""
        key = (x, sg if x == 0 else 0)
        if key not in self.pic:
            b, D = self.b, self.D
            v = [0] * b
            y = x
            for _ in range(self.P):
                if y == 0:
                    v[0 if sg > 0 else b - 1] += 1
                else:
                    v[(b * y) // D] += 1
                y = y * b % D
            self.pic[key] = v
        return self.pic[key]

    def omega(self, x, A, sg):
        """Omega(phi, A, sigma) as a count vector; phi = x/D, A rational with D*A integer."""
        key = (x, A, sg)
        if key not in self.omc:
            b, D, w = self.b, self.D, self.w
            AD = A * D
            assert AD.denominator == 1
            Y = b ** w * x + int(AD)  # X_i = Y / (D b^i)
            v = [0] * b
            den = D
            for i in range(w):
                fl, rem = divmod(Y, den)
                if rem == 0 and sg < 0:
                    fl -= 1
                v[fl % b] += 1
                den *= b
            self.omc[key] = v
        return self.omc[key]

    def check(self, sites):
        b, D, P, w = self.b, self.D, self.P, self.w
        amax = max(abs(c) for _, c in sites)
        assert b ** w > 2 * D * amax, "S2"
        for (e1, _), (e2, _) in zip(sites, sites[1:]):
            assert e2 - e1 >= w, ("S1", e1, e2)
        for e, c in sites:
            assert e % P == 0 and e >= 0
            assert (c * D).denominator == 1
        assert sites[-1][1].denominator == 1 and sites[-1][1] >= 1, "S4"
        if len(sites) > 1:
            assert sites[-2][1] > 0, "S4b"

    def count(self, sites):
        """sites: sorted list of (exponent, Fraction). Returns (N, length) by Lemma 1.2 (e_1 > 0 allowed: zeros below)."""
        b, D, P, w = self.b, self.D, self.P, self.w
        self.check(sites)
        r = len(sites)
        F = [0] * r
        acc = 0
        for k in range(r - 1, -1, -1):
            F[k] = acc
            acc = (acc + int(sites[k][1] * D)) % D
        N = [0] * b
        N[0] += sites[0][0]
        for k in range(r):
            e, A = sites[k]
            sgb = 1 if k == 0 else (1 if sites[k - 1][1] > 0 else -1)
            om = self.omega(F[k], A, sgb)
            for c in range(b):
                N[c] += om[c]
            if k < r - 1:
                g = sites[k + 1][0] - e - w
                assert g % P == 0
                pv = self.pi(F[k], 1 if A > 0 else -1)
                g //= P
                for c in range(b):
                    N[c] += g * pv[c]
        top = sites[-1][1]
        lt = len(digits(int(top), b))
        N[0] -= (w - lt)
        return N, sites[-1][0] + lt

    def upper_fracs(self, sites):
        D = self.D
        r = len(sites)
        F = [0] * r
        acc = 0
        for k in range(r - 1, -1, -1):
            F[k] = acc
            acc = (acc + int(sites[k][1] * D)) % D
        return F


def merge_designed(sites, w, b):
    """Merge a site that is < w above the previous site into it (designed collision pairs; both integers)."""
    out = []
    merged = 0
    for e, c in sites:
        if out and e - out[-1][0] < w:
            e0, c0 = out[-1]
            assert c0.denominator == 1 and c.denominator == 1
            out[-1] = (e0, c0 + c * b ** (e - e0))
            merged += 1
        else:
            out.append((e, c))
    return [(e, c) for e, c in out if c != 0], merged


# ---------------- Lemma 4.1 strings ----------------
def lemma41_string(p, v, M0):
    v = [Fr(x) for x in v]
    assert sum(v) == 1 and min(v) >= Fr(1, 2 * (p - 1))
    lam = [(2 * (p - 1) * x - 1) / (p - 2) for x in v]
    n = [int(l * M0) for l in lam]  # floor (lam >= 0)
    rest = M0 - sum(n)
    order_ = sorted(range(p), key=lambda a: -(lam[a] * M0 - n[a]))
    for a in order_[:rest]:
        n[a] += 1
    s = []
    for a in range(p):
        W = []
        for r in range(p):
            if r != a:
                W += [a, r]
        s += W * n[a]
    assert len(s) == 2 * (p - 1) * M0
    return s, n


# ---------------- Definition 4.2 + 3.0 : the root ----------------
def macro_coeffs(b, strings, L):
    p, d, _, ups = params(b)
    q = len(strings) - 1
    m = len(strings[0])
    c = [[(ups * a) % p for a in st] for st in strings]
    dd = [[0] * (q + 1) for _ in range(m)]  # dd[i][j], j = 1..q
    for j in range(1, q + 1):
        acc = 0
        for i in range(m):
            acc += c[j][i] - c[j - 1][i]
            dd[i][j] = acc % p
    Dm = [[None] + [-2 * p + dd[i][j] for j in range(1, q + 1)] for i in range(m)]
    C = []
    for i in range(m):
        prev = sum(dd[i - 1][1:]) if i >= 1 else 0
        C.append(2 * p + (c[0][i] - prev) % p + p * L[i])
    return C, Dm, c


def root_poly(b, m, C, Dm, Hc, Hplus, V, xs):
    """n = R + C + H B^{m+1}; xs = [x_1..x_q]; Hplus = {tau: h_tau}. Returns (n, n0) as {exp: Fraction}."""
    p, d, _, _ = params(b)
    q = len(xs)
    M = (m + 1) * V
    n0 = {}

    def add(e, c):
        n0[e] = n0.get(e, 0) + Fr(c)

    add(M, Fr(1, d)); add(m * V, Fr(-1, d)); add(V, Fr(1, d)); add(0, Fr(-1, d))
    for i in range(m):
        add(i * V, C[i])
        for j in range(1, q + 1):
            add(i * V + xs[j - 1], Dm[i][j])
    if Hc:
        add(M, Hc)
    n0 = {e: c for e, c in n0.items() if c != 0}
    n = dict(n0)
    for t, h in Hplus.items():
        n[M + t] = n.get(M + t, 0) + Fr(h)
    return n, n0


def b3_set(k, start=0):
    """Greedy set of k non-negative integers whose sums of <= 3 elements (with repetition) are pairwise distinct."""
    g = []
    sums = {0}
    x = start
    while len(g) < k:
        cand = g + [x]
        S = set()
        ok = True
        for r in range(4):
            for c in itertools.combinations_with_replacement(cand, r):
                s = sum(c)
                if s in S:
                    ok = False
                    break
                S.add(s)
            if not ok:
                break
        if ok:
            g.append(x)
        x += 1
    return g


def generic_offsets(q, unit):
    """x_j = unit*(X0 + g_j); all sums of <= 3 offsets (incl. 0) >= unit apart; x_q < 2x_1. Returns xs, minimal V/unit."""
    g = b3_set(q)
    X0 = 3 * g[-1] + 1
    xs = [unit * (X0 + gg) for gg in g]
    sums = sorted(set(sum(c) for r in range(4) for c in itertools.combinations_with_replacement(xs, r)))
    assert min(y - x for x, y in zip(sums, sums[1:])) >= unit and xs[-1] < 2 * xs[0]
    return xs, 3 * (X0 + g[-1]) + 1


def dvec(b, c):
    v = [0] * b
    p = b - 1
    if c < p:
        v[c + 1] += 1; v[c] -= 1; v[1] -= 1; v[0] += 1
    else:
        v[0] += 2; v[p] -= 1; v[1] -= 1; v[b - 5] += 1; v[b - 6] -= 1
    return v


def u_def(b):
    p, d, _, _ = params(b)
    us = []
    for kp in (1, 2):
        g = gcd(3 * kp, d * d // p)
        tot = [Fr(0)] * b
        for delta in range(1, p):
            x0 = (3 * kp * delta) % (g * p)
            step = g * p
            nel = d * d // step
            cnt = [0] * b
            # count t in [0,nel) with floor(b*(x0+step*t)/d^2) = c
            for c in range(b):
                lo = -(-(c * d * d) // b)       # smallest xi with b*xi >= c d^2
                hi = -(-((c + 1) * d * d) // b)  # smallest xi with b*xi >= (c+1) d^2
                # t with lo <= x0 + step t < hi
                tl = max(0, -(-(lo - x0) // step)); th = min(nel, -(-(hi - x0) // step))
                cnt[c] = max(0, th - tl)
            assert sum(cnt) == nel
            for c in range(b):
                tot[c] += Fr(cnt[c], nel)
        us.append([x / (p - 1) for x in tot])
    u = [(2 * x + y) / 3 for x, y in zip(*us)]
    return us, u


