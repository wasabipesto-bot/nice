"""Exact tools for PUSH24/V2 (conjecture 5 by construction). Standard library only.

Sparse rational polynomials in the base b ("site expansions"), the count formula of PROOF.md Lemma 1.2,
real big-integer evaluation and digit counting, and the builder of the structured root n = R + C + H*B^(m+1).
"""
import sys, itertools
from fractions import Fraction as Fr

sys.set_int_max_str_digits(0)
ALPH = "0123456789abcdefghijklmnopqrstuvwxyz"


# ---------- digits of real integers ----------
def digit_string(N, b):
    """Most significant digit first, one character per digit (b <= 36)."""
    assert N >= 0 and 2 <= b <= 36
    if N == 0:
        return ""
    if b == 8:
        return format(N, "o")
    if b == 16:
        return format(N, "x")
    if b == 2:
        return format(N, "b")
    if b == 10:
        return str(N)
    # divide and conquer
    pw = [b]
    while pw[-1] * pw[-1] <= N:
        pw.append(pw[-1] * pw[-1])

    def rec(x, lvl, width):
        # digits of x padded to `width` characters, using pw[lvl] = b^(2^lvl); x < b^(2^(lvl+1))
        if lvl < 0:
            return ALPH[x]
        hi, lo = divmod(x, pw[lvl])
        half = 1 << lvl
        return rec(hi, lvl - 1, width - half) + rec(lo, lvl - 1, half)

    s = rec(N, len(pw) - 1, 1 << len(pw))
    return s.lstrip("0")


def count_digits(N, b):
    s = digit_string(N, b)
    return [s.count(ALPH[c]) for c in range(b)], len(s)


# ---------- sparse polynomials {exponent: Fraction} ----------
def padd(A, B):
    R = dict(A)
    for e, c in B.items():
        R[e] = R.get(e, 0) + c
    return {e: c for e, c in R.items() if c != 0}


def pmul(A, B):
    R = {}
    for e1, c1 in A.items():
        for e2, c2 in B.items():
            e = e1 + e2
            R[e] = R.get(e, 0) + c1 * c2
    return {e: c for e, c in R.items() if c != 0}


def pvalue(A, b):
    """Exact value sum A_e b^e (must be an integer)."""
    den = 1
    for c in A.values():
        den = den * Fr(c).denominator // __import__("math").gcd(den, Fr(c).denominator)
    items = sorted((e, int(Fr(c) * den)) for e, c in A.items())

    def rec(lo, hi):  # value of items[lo:hi] divided by b^(items[lo][0])
        if hi - lo == 1:
            return items[lo][1]
        mid = (lo + hi) // 2
        return rec(lo, mid) + rec(mid, hi) * b ** (items[mid][0] - items[lo][0])

    tot = rec(0, len(items)) * b ** items[0][0]
    q, r = divmod(tot, den)
    assert r == 0, "value is not an integer"
    return q


def sites_of(A):
    return sorted((e, Fr(c)) for e, c in A.items() if c != 0)


def merge_close(sites, w, b):
    """Merge every site that is less than w above the previous kept site into it (designed collisions)."""
    out = []
    for e, c in sites:
        if out and e - out[-1][0] < w:
            e0, c0 = out[-1]
            out[-1] = (e0, c0 + c * b ** (e - e0))
        else:
            out.append((e, c))
    return [(e, c) for e, c in out if c != 0]


# ---------- the count formula (PROOF.md Lemma 1.2) ----------
class Counter:
    def __init__(self, b, D, P, w):
        assert pow(b, P, D) == 1 % D and w % P == 0
        self.b, self.D, self.P, self.w = b, D, P, w
        self._pi, self._om = {}, {}

    def pi(self, num, sign):
        key = (num, sign if num == 0 else 0)
        v = self._pi.get(key)
        if v is None:
            b, D = self.b, self.D
            v = [0] * b
            x = num
            for _ in range(self.P):
                if x == 0:
                    v[0 if sign >= 0 else b - 1] += 1
                else:
                    v[(b * x) // D] += 1
                x = (x * b) % D
            self._pi[key] = v
        return v

    def omega(self, num, A, sgn_below):
        """The w digits (least significant first) of the window of a site with coefficient A, upper fraction num/D."""
        key = (num, A, sgn_below)
        v = self._om.get(key)
        if v is None:
            b, D, w = self.b, self.D, self.w
            Y = b ** w * num + int(A * D)
            den = D
            v = []
            for _ in range(w):
                fl, rem = divmod(Y, den)
                if rem == 0 and sgn_below < 0:
                    fl -= 1
                v.append(fl % b)
                den *= b
            self._om[key] = v
        return v

    def check_hyp(self, sites):
        b, D, P, w = self.b, self.D, self.P, self.w
        amax = max(abs(c) for _, c in sites)
        assert b ** w > 2 * D * amax, "coefficient bound b^w > 2 D A fails"
        for (e1, c1), (e2, c2) in zip(sites, sites[1:]):
            assert e2 - e1 >= w, ("separation", e1, e2)
        for e, c in sites:
            assert e % P == 0, ("site not a multiple of P", e)
            assert (c * D).denominator == 1, "denominator"

    def predict(self, sites, want_digits=False):
        """Digit-count vector and length of U = sum A_e b^e from the ordered site list alone."""
        b, D, P, w = self.b, self.D, self.P, self.w
        self.check_hyp(sites)
        r = len(sites)
        suf = [0] * (r + 1)
        for k in range(r - 1, -1, -1):
            suf[k] = (suf[k + 1] + int(sites[k][1] * D)) % D
        cnt = [0] * b
        cnt[0] += sites[0][0]  # zeros below the lowest site
        length = None
        for k in range(r):
            e, A = sites[k]
            F = suf[k + 1]
            sgb = (1 if sites[k - 1][1] > 0 else -1) if k > 0 else 1
            digs = self.omega(F, A, sgb)
            if k == r - 1:
                top = w
                while top > 0 and digs[top - 1] == 0:
                    top -= 1
                assert top > 0
                for c in digs[:top]:
                    cnt[c] += 1
                length = e + top
            else:
                for c in digs:
                    cnt[c] += 1
                gap = sites[k + 1][0] - e - w
                pv = self.pi(F, 1 if A > 0 else -1)
                g = gap // P
                for c in range(b):
                    cnt[c] += g * pv[c]
        return cnt, length


# ---------- the structured root ----------
def root_poly(b, d, m, V, xs, C, Dm, H):
    """n = (B-1)(1+B^m)/d + sum_i B^i (C_i + sum_j D_ij b^x_j) + H B^(m+1), B = b^V, as {exponent: Fraction}.
    H is a dict {exponent: integer coefficient}."""
    assert m >= 2
    n = {}

    def add(e, c):
        n[e] = n.get(e, 0) + Fr(c)

    M = (m + 1) * V
    add(M, Fr(1, d)); add(m * V, Fr(-1, d)); add(V, Fr(1, d)); add(0, Fr(-1, d))
    for i in range(m):
        add(i * V, C[i])
        for j, x in enumerate(xs):
            add(i * V + x, Dm[i][j])
    for e, c in H.items():
        add(M + e, c)
    return {e: c for e, c in n.items() if c != 0}


def generic_offsets(q, unit, lo_mult, sep, rng):
    """q offsets, multiples of `unit`, x_1 < ... < x_q < 2 x_1, all sums of <= 3 offsets (and 0) pairwise >= sep*unit
    apart. Returns the offsets and the least multiple Vm with 3 x_q + sep*unit <= Vm*unit."""
    while True:
        g = sorted(rng.sample(range(lo_mult, 2 * lo_mult - 1), q))
        sums = sorted(sum(c) for r in range(0, 4) for c in itertools.combinations_with_replacement(g, r))
        if min(y - x for x, y in zip(sums, sums[1:])) >= sep:
            return [x * unit for x in g], sums[-1] + sep
        lo_mult += 1


def mult_order(b, D):
    x, k = b % D, 1
    while x != 1 % D:
        x = x * b % D
        k += 1
    return k
