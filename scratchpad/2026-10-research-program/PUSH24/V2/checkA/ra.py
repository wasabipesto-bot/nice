# Referee A: own library, written from the definitions in PROOF.md §0-§1 (not from lib.py / check.py).
import sys
from math import gcd
sys.set_int_max_str_digits(0)


def ndigits(n, b):
    """number of base-b digits of n >= 1"""
    assert n >= 1
    if b == 8:
        return (n.bit_length() + 2) // 3
    if b == 2:
        return n.bit_length()
    if b == 16:
        return (n.bit_length() + 3) // 4
    # estimate then correct
    L = 0
    x = n
    # bit-length estimate
    import math
    est = int(n.bit_length() / math.log2(b))
    lo = max(est - 2, 0)
    pw = b ** lo
    L = lo
    while pw <= n:
        pw *= b
        L += 1
    return L


def digit_counts(n, b):
    """count vector of the base-b digits of n >= 1 (Nat.digits: no leading zeros)."""
    assert n >= 1
    if b == 8:
        s = oct(n)[2:]
        return [s.count(str(c)) for c in range(8)]
    if b == 16:
        s = hex(n)[2:]
        return [s.count("0123456789abcdef"[c]) for c in range(16)]
    if b == 2:
        s = bin(n)[2:]
        return [s.count("0"), s.count("1")]
    if b == 10:
        s = str(n)
        return [s.count(str(c)) for c in range(10)]
    K = 1
    while b ** (K + 1) < (1 << 60):
        K += 1
    pows = [b ** K]
    while pows[-1] * pows[-1] <= n:
        pows.append(pows[-1] * pows[-1])
    counts = [0] * b

    def leaf(x, full):
        if full:
            for _ in range(K):
                x, r = divmod(x, b)
                counts[r] += 1
        else:
            while x:
                x, r = divmod(x, b)
                counts[r] += 1

    def rec(x, level, full):
        # x < pows[level]  (= b^(K*2^level))
        if level == 0:
            leaf(x, full)
            return
        hi, lo = divmod(x, pows[level - 1])
        if hi == 0 and not full:
            rec(lo, level - 1, False)
        else:
            rec(hi, level - 1, full)
            rec(lo, level - 1, True)

    top = len(pows) - 1
    # n < pows[top]^2 ; treat as level top+1
    hi, lo = divmod(n, pows[top])
    if hi == 0:
        rec(lo, top, False)
    else:
        rec(hi, top, False)
        rec(lo, top, True)
    return counts


def digits_list(n, b):
    """least significant first"""
    out = []
    while n:
        n, r = divmod(n, b)
        out.append(r)
    return out


def vadd(u, v, c=1):
    for i in range(len(u)):
        u[i] += c * v[i]


def mult_order(b, D):
    if D == 1:
        return 1
    assert gcd(b, D) == 1
    k, x = 1, b % D
    while x != 1:
        x = x * b % D
        k += 1
    return k


class Calc:
    """Site calculus of PROOF §1, implemented from Setting 1.0 and the definitions of dig, pi, Omega."""

    def __init__(self, b, D, P, w):
        assert gcd(b, D) == 1 and pow(b, P, D) == 1 % D and w % P == 0 and w >= 1
        self.b, self.D, self.P, self.w = b, D, P, w
        self.bw = b ** w
        self._pi = {}
        self._om = {}
        self.ordb = mult_order(b, D)
        assert P % self.ordb == 0

    def dig(self, f, sigma):
        # phi = f/D in [0,1)
        b, D = self.b, self.D
        if f % D != 0:
            return (b * (f % D)) // D
        return 0 if sigma > 0 else b - 1

    def pi(self, f, sigma):
        f %= self.D
        key = (f, sigma)
        v = self._pi.get(key)
        if v is None:
            v = [0] * self.b
            x = f
            # definition: sum over r = 0..P-1 of e_{dig({b^r phi})}; the orbit has period ordb | P
            for _ in range(self.ordb):
                v[self.dig(x, sigma)] += 1
                x = x * self.b % self.D
            assert x == f
            mult = self.P // self.ordb
            v = [c * mult for c in v]
            self._pi[key] = v
        return v

    def omega(self, f, a, sigma):
        """Omega(phi=f/D, A=a/D, sigma): the w digits omega_i = (floor(X_i) - [X_i in Z and sigma=-]) mod b,
        X_i = b^(w-i) phi + A b^(-i) = (b^w f + a) / (D b^i)."""
        f %= self.D
        key = (f, a, sigma)
        v = self._om.get(key)
        if v is None:
            b, D, w = self.b, self.D, self.w
            Nn = self.bw * f + a
            Q, R0 = divmod(Nn, D)
            # floor(X_i) = floor(Q / b^i);  X_i integer iff R0 == 0 and b^i | Q
            low = Q % self.bw  # the w lowest b-adic digits of Q (floor convention)
            cnt = [0] * b
            if low:
                c2 = digit_counts(low, b)
                nd = sum(c2)
                vadd(cnt, c2)
                cnt[0] += w - nd
            else:
                cnt[0] += w
            if sigma < 0 and R0 == 0:
                # positions i with b^i | Q get digit - 1 (mod b)
                if Q == 0:
                    val = w
                else:
                    val = 0
                    q = Q
                    while q % b == 0 and val < w:
                        q //= b
                        val += 1
                    # positions 0..val have b^i | Q (i <= val), capped at w-1
                    val = min(val + 1, w)
                # digits at positions 0..val-1: the first val-1... position i<val-1 has digit 0 (b^(i+1)|Q), position val-1 has digit (Q/b^(val-1)) mod b
                if Q == 0:
                    cnt[0] -= w
                    cnt[b - 1] += w
                else:
                    # positions i = 0..val-1 where b^i | Q
                    for i in range(val):
                        dgt = (Q // b ** i) % b
                        cnt[dgt] -= 1
                        cnt[(dgt - 1) % b] += 1
            v = cnt
            self._om[key] = v
        return v

    def check(self, sites):
        """sites: list of (e, a) with coefficient a/D, a != 0. Returns list of violated hypotheses."""
        b, D, P, w = self.b, self.D, self.P, self.w
        bad = []
        r = len(sites)
        for k in range(r):
            e, a = sites[k]
            if a == 0:
                bad.append(("zero", k))
            if e % P:
                bad.append(("notP", k))
            if k and e - sites[k - 1][0] < w:
                bad.append(("S1", k, e - sites[k - 1][0]))
        mx = max(abs(a) for _, a in sites)
        if not (self.bw * D > 2 * D * mx):  # b^w > 2 D max|A| = 2 max|a|
            bad.append(("S2",))
        if sum(a for _, a in sites) % D:
            bad.append(("S3 nonint",))
        if sites[-1][1] % D or sites[-1][1] < D:
            bad.append(("S4 top",))
        if r >= 2 and sites[-2][1] <= 0:
            bad.append(("S4 second",))
        return bad

    def count(self, sites):
        """Lemma 1.2: returns (count vector, length). sites sorted by e, e_1 = 0."""
        b, D, P, w = self.b, self.D, self.P, self.w
        r = len(sites)
        assert sites[0][0] == 0
        F = [0] * r
        acc = 0
        for k in range(r - 1, -1, -1):
            F[k] = acc % D
            acc += sites[k][1]
        N = [0] * b
        for k in range(r):
            e, a = sites[k]
            sp = 1 if (k == 0 or sites[k - 1][1] > 0) else -1
            vadd(N, self.omega(F[k], a, sp))
            if k < r - 1:
                gap = sites[k + 1][0] - e - w
                assert gap >= 0 and gap % P == 0, (k, gap)
                vadd(N, self.pi(F[k], 1 if a > 0 else -1), gap // P)
        Ar = sites[-1][1] // D
        la = ndigits(Ar, b)
        N[0] -= w - la
        return N, sites[-1][0] + la

    def digit_at(self, sites, F, i, k):
        """cut formula of Lemma 1.1 at position i, k = largest index with e_k <= i (0-based)."""
        b, D, w = self.b, self.D, self.w
        e, a = sites[k]
        if i >= e + w:
            if k == len(sites) - 1:
                return 0
            rho = sites[k + 1][0] - 1 - i
            f = F[k] * pow(b, rho, D) % D
            return self.dig(f, 1 if a > 0 else -1)
        sp = 1 if (k == 0 or sites[k - 1][1] > 0) else -1
        ii = i - e
        Nn = self.bw * F[k] + a
        den = D * b ** ii
        q, rr = divmod(Nn, den)
        if rr == 0 and sp < 0:
            q -= 1
        return q % b


def value(sites, b, D):
    """U = sum a/D b^e as an exact integer"""
    tot = 0
    if b in (2, 4, 8, 16, 32, 64):
        sh = b.bit_length() - 1
        for e, a in sites:
            tot += a << (sh * e)
    else:
        for e, a in sites:
            tot += a * b ** e
    q, r = divmod(tot, D)
    assert r == 0
    return q


def poly_mul(p1, p2):
    """sparse polynomials {exp: int}"""
    out = {}
    if len(p1) < len(p2):
        p1, p2 = p2, p1
    items2 = list(p2.items())
    for e1, c1 in p1.items():
        for e2, c2 in items2:
            e = e1 + e2
            out[e] = out.get(e, 0) + c1 * c2
    return {e: c for e, c in out.items() if c}


def poly_sites(poly):
    return sorted(poly.items())


def digits_arr(n, b):
    """base-b digits of n >= 1 as a bytearray, least significant first (divide and conquer)."""
    assert n >= 1 and b <= 256
    if b == 8:
        s = oct(n)[2:][::-1]
        return bytearray(ord(ch) - 48 for ch in s)
    K = 1
    while b ** (K + 1) < (1 << 60):
        K += 1
    pows = [b ** K]
    while pows[-1] * pows[-1] <= n:
        pows.append(pows[-1] * pows[-1])
    out = bytearray()

    def rec(x, level):
        # appends exactly K*2^level digits of x (padded), least significant first
        if level == 0:
            for _ in range(K):
                x, r = divmod(x, b)
                out.append(r)
            return
        hi, lo = divmod(x, pows[level - 1])
        rec(lo, level - 1)
        rec(hi, level - 1)

    top = len(pows) - 1
    hi, lo = divmod(n, pows[top])
    rec(lo, top)
    rec(hi, top)
    while out and out[-1] == 0:
        out.pop()
    return out
