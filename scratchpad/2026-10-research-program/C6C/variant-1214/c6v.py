#!/usr/bin/env python3
"""Stand-in for the requested C6 variant: the p1 "sweet-spot" rational family of
danstoyell/nice_numbers_research attack/p1-structure (REPORT.md line 9, lines 42-44;
sweet_spot.py lines 36-44 and 81-83; family_scan.py family_A), at bases b = 2^k.

Family: n = (a*b^m + r)/d, with
  d sweet: d^2 in [0.4b, b], gcd(d, b) = 1, ord_{d^2}(b) >= 0.4b;
  m = (number of base-b digits of hi) - 1, as in sweet_spot.py;
  gcd(a, d) = 1, r = -a*b^m mod d, |r| <= R = 30*d^2 (sweet_spot.py line 82);
  n in I_b (all of it: the union of candidate intervals, exact integer roots).
Sieve: n in A_b, i.e. n^2 + n^3 = b(b-1)/2 (mod b-1).
D(n) = number of distinct base-b digit values among the digits of n^2 and n^3.

usage:
  c6v.py run K VARIANT LIMIT SEED   VARIANT in A,B,C,D; LIMIT = max members evaluated;
                                    exhaustive if the family has <= LIMIT members
  c6v.py validate B                 report-style numbers at a non-power-of-two base
"""
import json
import math
import random
import sys
import time


def floor_root(n, e):
    """Exact floor of the e-th root (Newton from above; result checked)."""
    if n < 2:
        return n
    x = 1 << ((n.bit_length() + e - 1) // e)   # x^e >= n
    while True:
        y = ((e - 1) * x + n // x ** (e - 1)) // e
        if y >= x:
            break
        x = y
    while x ** e > n:
        x -= 1
    while (x + 1) ** e <= n:
        x += 1
    return x


def ceil_root(n, e):
    r = floor_root(n, e)
    return r + (r ** e != n)


def intervals(b):
    """I_b as a list of [lo, hi] (inclusive): l(n^2) = s, l(n^3) = b - s."""
    out = []
    for s in range(1, b):
        c = b - s
        # same pruning as verify.candidate_intervals; other s give empty intervals
        if c < s or 3 * s < 2 * c - 2 or 3 * s > 2 * c + 3:
            continue
        lo = max(ceil_root(b ** (s - 1), 2), ceil_root(b ** (c - 1), 3), 1)
        hi = min(floor_root(b ** s - 1, 2), floor_root(b ** c - 1, 3))
        if lo <= hi:
            out.append((lo, hi))
    return out


def order(b, q):
    x, k = b % q, 1
    while x != 1:
        x = x * b % q
        k += 1
    return k


def sweet(b):
    out = []
    for d in range(2, math.isqrt(b) + 1):
        q = d * d
        if 5 * q < 2 * b or math.gcd(d, b) != 1:
            continue
        if 5 * order(b, q) >= 2 * b:
            out.append(d)
    return out


def interval_d(b):
    return [d for d in range(2, math.isqrt(b) + 1)
            if 5 * d * d >= 2 * b and math.gcd(d, b) == 1]


def ndigits(x, b):
    if b & (b - 1) == 0:
        k = b.bit_length() - 1
        return (x.bit_length() + k - 1) // k
    k = 0
    while x:
        x //= b
        k += 1
    return k


def digits_generic(x, b):
    out = []
    pw = [b]
    while pw[-1].bit_length() * 2 <= x.bit_length() + 64:
        pw.append(pw[-1] * pw[-1])

    def rec(v, i, pad):
        if i < 0:
            out.append(v)
            return
        hi, lo = divmod(v, pw[i])
        if hi or pad:
            rec(lo, i - 1, True)
            rec(hi, i - 1, pad)
        else:
            rec(lo, i - 1, pad)
    i = len(pw) - 1
    while i >= 0 and pw[i] > x:
        i -= 1
    rec(x, i, False)
    while len(out) > 1 and out[-1] == 0:
        out.pop()
    return out


_SL = {}


def digit_set_pow2(x, k):
    """(set of digit strings, number of digits) of x in base 2^k."""
    s = format(x, 'b')
    pad = (-len(s)) % k
    if pad:
        s = '0' * pad + s
    nd = len(s) // k
    sl = _SL.get((nd, k))
    if sl is None:
        sl = _SL[(nd, k)] = [slice(i, i + k) for i in range(0, len(s), k)]
    return set(map(s.__getitem__, sl)), nd


def stats_pow2(n, k, b):
    sq = n * n
    S, ls = digit_set_pow2(sq, k)
    C, lc = digit_set_pow2(sq * n, k)
    assert ls + lc == b, "length"
    return len(S | C), ls - len(S)


def sieve_residues(b):
    """S = {x mod b-1 : x^2 + x^3 = b(b-1)/2 mod b-1}, i.e. n in A_b iff n mod (b-1) in S."""
    M = b - 1
    t = b * (b - 1) // 2
    return [x for x in range(M) if (x * x + x * x * x - t) % M == 0]


def sieve_ok(n, b):
    M = b - 1
    x = n % M
    return (x * x + x * x * x - b * (b - 1) // 2) % M == 0


def count_prog(c, q, L, U):
    """#{r in [L, U] : r = c mod q}."""
    if U < L:
        return 0
    return (U - c) // q - (L - 1 - c) // q


class Family:
    """p1 family A members (d, a, r): n = (a*B + r)/d, B = b^m, gcd(a, d) = 1,
    |r| <= R = 30 d^2, d | aB + r, n in I_b (one interval for b = 2^k)."""

    def __init__(self, b, dlist, ivs, sieve):
        assert len(ivs) == 1
        self.b = b
        self.lo, self.hi = ivs[0]
        self.m = ndigits(self.hi, b) - 1
        self.B = b ** self.m
        self.M = b - 1
        self.S = sieve_residues(b) if sieve else None
        self._c = {}
        self.rows = []      # (d, amin, amax, R)
        for d in dlist:
            amin = max(1, self.lo * d // self.B)
            amax = self.hi * d // self.B + 1
            self.rows.append((d, amin, amax, 30 * d * d))

    def _cache(self, d, R):
        c = self._c.get(d)
        if c is None:
            B = self.B
            a1 = -((-(self.lo * d + R)) // B)       # a >= a1: lo*d - aB <= -R
            a2 = (self.hi * d - R) // B             # a <= a2: hi*d - aB >= R
            c = self._c[d] = (a1, a2, B % d, B % (d * self.M))
        return c

    def rbounds(self, d, a, R):
        a1, a2 = self._cache(d, R)[:2]
        if a1 <= a <= a2:
            return -R, R
        aB = a * self.B
        return max(-R, self.lo * d - aB), min(R, self.hi * d - aB)

    def progs(self, d, a):
        """(residue, modulus) classes of r that give members (and sieve members)."""
        Bd, Bq = self._cache(d, 30 * d * d)[2:]
        if self.S is None:
            return [((-a * Bd) % d, d)]
        q = d * self.M
        aB = a * Bq % q
        return [((d * x - aB) % q, q) for x in self.S]

    def count(self):
        tot = 0
        per_d = {}
        for d, amin, amax, R in self.rows:
            c = 0
            for a in range(amin, amax + 1):
                if math.gcd(a, d) != 1:
                    continue
                L, U = self.rbounds(d, a, R)
                if U < L:
                    continue
                for c0, q in self.progs(d, a):
                    c += count_prog(c0, q, L, U)
            per_d[d] = c
            tot += c
        return tot, per_d

    def stream(self):
        """Every member (d, a, r) in a fixed order (n not computed)."""
        for d, amin, amax, R in self.rows:
            for a in range(amin, amax + 1):
                if math.gcd(a, d) != 1:
                    continue
                L, U = self.rbounds(d, a, R)
                if U < L:
                    continue
                rs = []
                for c0, q in self.progs(d, a):
                    first = L + ((c0 - L) % q)
                    rs.extend(range(first, U + 1, q))
                for r in sorted(rs):
                    yield d, a, r

    def grid_sample(self, rng):
        """Uniform member by rejection from the (d, a, r) grid (non-sieve families)."""
        w = [(amax - amin + 1) * (2 * R // d + 1) for d, amin, amax, R in self.rows]
        while True:
            d, amin, amax, R = rng.choices(self.rows, weights=w)[0]
            a = rng.randint(amin, amax)
            if math.gcd(a, d) != 1:
                continue
            r0 = (-a * self.B) % d
            start = r0 - ((R + r0) // d) * d
            nr = (R - start) // d + 1
            if rng.random() * (2 * R // d + 1) >= nr:
                continue        # keep the grid rectangular, so draws are uniform
            r = start + d * rng.randrange(nr)
            L, U = self.rbounds(d, a, R)
            if L <= r <= U:
                return d, a, r

    def n_of(self, d, a, r):
        N = a * self.B + r
        assert N % d == 0
        n = N // d
        assert self.lo <= n <= self.hi
        return n


def phi(d):
    return sum(1 for x in range(1, d + 1) if math.gcd(x, d) == 1)


def fixed_d(k, b, sw):
    """Assumption: the request's fixed values at k = 14, 15; elsewhere the sweet d nearest 0.98*sqrt(b)."""
    if k == 14:
        return 125
    if k == 15:
        return 163
    if not sw:
        return None
    t = 0.98 * math.sqrt(b)
    return min(sw, key=lambda d: (abs(d - t), d))


def run(k, variant, limit, seed):
    """A: fixed d + sieve; B: fixed d; C: every sweet d + sieve; D: every sweet d;
    E: every d of the interval (no order condition) + sieve; F: same, no sieve."""
    b = 2 ** k
    ivs = intervals(b)
    sw = sweet(b)
    res = {"k": k, "b": b, "variant": variant, "sweet_d": sw, "limit": limit, "seed": seed}
    if variant in "AB":
        d0 = fixed_d(k, b, sw)
        res["fixed_d"] = d0
        res["fixed_d_is_sweet"] = d0 in sw
        dl = [d0] if d0 else []
    elif variant in "CD":
        dl = sw
    else:
        dl = interval_d(b)
        res["interval_d"] = [dl[0], dl[-1], len(dl)] if dl else []
    sieve = variant in "ACE"
    if not dl:
        res["note"] = "no sweet d at this base"
        print(json.dumps(res))
        return
    fam = Family(b, dl, ivs, sieve)
    res["m"] = fam.m
    t0 = time.process_time()
    C, per_d = fam.count()
    res["candidates"] = C
    res["per_d"] = per_d
    res["count_cpu_s"] = round(time.process_time() - t0, 1)
    cnt = tot = hit = sqfree = 0
    best = (-1, None)
    hist = {}
    hits = []

    def take(d, a, r):
        nonlocal cnt, tot, best, hit, sqfree
        n = fam.n_of(d, a, r)
        if sieve:
            assert sieve_ok(n, b)
        D, rsq = stats_pow2(n, k, b)
        cnt += 1
        tot += D
        hist[D] = hist.get(D, 0) + 1
        if rsq == 0:
            sqfree += 1
        if D > best[0]:
            best = (D, (d, a, r))
        if 4 * D >= 3 * b:
            hit += 1
            if len(hits) < 20:
                hits.append((D, d, a, r))

    rng = random.Random(seed)
    if C <= limit:
        res["mode"] = "exhaustive"
        for t in fam.stream():
            take(*t)
        assert cnt == C
    elif sieve:
        res["mode"] = "sampled (uniform subset of the enumerated members)"
        pick = set(rng.sample(range(C), limit))
        for i, t in enumerate(fam.stream()):
            if i in pick:
                take(*t)
        assert i + 1 == C
    else:
        res["mode"] = "sampled (uniform draws with replacement)"
        for _ in range(limit):
            take(*fam.grid_sample(rng))
    res.update({
        "evaluated": cnt, "mean_D_over_b": tot / cnt / b,
        "max_D": best[0], "max_D_over_b": best[0] / b,
        "witness_d_a_r": best[1], "count_D_ge_3b4": hit, "hits": hits,
        "square_repeat_free": sqfree, "cpu_s": round(time.process_time() - t0, 1),
        "hist": sorted(hist.items()),
    })
    print(json.dumps(res), flush=True)


def validate(b, nsample=0):
    """Report-style numbers at b (sweet_spot.py measure): the full family, or nsample
    uniform draws from it (seed b) when nsample > 0."""
    ivs = intervals(b)
    lo, hi = ivs[0]
    sw = sweet(b)
    fam = Family(b, sw, [ivs[0]], False)
    rows = []
    if nsample:
        rng = random.Random(b)
        src = (fam.grid_sample(rng) for _ in range(nsample))
    else:
        src = fam.stream()
    for d, a, r in src:
        n = fam.n_of(d, a, r)
        sq, cu = digits_generic(n * n, b), digits_generic(n ** 3, b)
        assert len(sq) + len(cu) == b
        S, C = set(sq), set(cu)
        rows.append((len(sq) - len(S), len(cu) - len(C), len(S & C), len(S | C)))
    z = [x for x in rows if x[0] == 0]
    mean = lambda xs, i: sum(x[i] for x in xs) / len(xs)  # noqa: E731
    out = {"b": b, "sweet_d": sw, "members": len(rows),
           "P_rep_sq_0": len(z) / len(rows),
           "given_rep_sq_0": {"rep_cu": mean(z, 1), "cross": mean(z, 2),
                              "def": b - mean(z, 3), "min_def": b - max(x[3] for x in z),
                              "D_over_b": mean(z, 3) / b} if z else None,
           "all_mean_D_over_b": mean(rows, 3) / b, "max_D_over_b": max(x[3] for x in rows) / b}
    print(json.dumps(out))


if __name__ == "__main__":
    if sys.argv[1] == "run":
        run(int(sys.argv[2]), sys.argv[3], int(sys.argv[4]), int(sys.argv[5]))
    else:
        validate(int(sys.argv[2]), int(sys.argv[3]) if len(sys.argv) > 3 else 0)
