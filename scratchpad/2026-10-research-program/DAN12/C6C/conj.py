#!/usr/bin/env python3
"""Q2 conjecture test for family A (n = P*(b^L-1)/m + e).

Conjecture (stated from k <= 13): (i) the square of an A member is an arithmetic progression of digits:
its two windows are (almost) internally distinct and disjoint, |S| ~ 0.4b; (ii) the cube windows meet each
other and the square like independent random sets, so cov ~ cov_ind = b(1 - (1-|S|/b) prod(1-|Ci|/b)) with
|cov - cov_ind| = O(sqrt b); hence max_A cov/b <= 1 - 0.6*0.8^3 + o(1) = 0.6928.
Usage: conj.py K [K ...]   (k<=14 read from out/k*_A.json if present; else computed; k=18 uses 400 random P, e=0)
"""
import ctypes, json, math, os, random, subprocess, sys
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import probe

LIB2 = os.path.join(HERE, "libdigits2.so")
if not os.path.exists(LIB2) or os.path.getmtime(LIB2) < os.path.getmtime(os.path.join(HERE, "digits2.c")):
    subprocess.check_call(["gcc", "-O2", "-shared", "-fPIC", "-o", LIB2, os.path.join(HERE, "digits2.c")])
lib2 = ctypes.CDLL(LIB2)
lib2.analyze.argtypes = probe._lib.analyze.argtypes
lib2.analyze.restype = ctypes.c_int
probe._lib = lib2


def icbrt(x):
    """floor of the real cube root of x >= 0."""
    if x < 8:
        return 1 if x >= 1 else 0
    y = 1 << ((x.bit_length() + 2) // 3)
    while True:
        z = (2 * y + x // (y * y)) // 3
        if z >= y:
            break
        y = z
    while y ** 3 > x: y -= 1
    while (y + 1) ** 3 <= x: y += 1
    return y


def fast_interval(self):
    """Root interval from integer square/cube roots (the binary search in probe.Base takes k*L cube steps)."""
    from math import isqrt
    b, L = self.b, self.L
    lo = hi = None
    for s in range(max(1, 2 * L - 4), min(b, 2 * L + 3)):  # root square lengths lie near 2L
        c = b - s
        a1 = isqrt(b ** (s - 1) - 1) + 1; a2 = isqrt(b ** s - 1)
        c1 = icbrt(b ** (c - 1) - 1) + 1; c2 = icbrt(b ** c - 1)
        x, y = max(a1, c1), min(a2, c2)
        if x <= y:
            lo = x if lo is None else min(lo, x); hi = y if hi is None else max(hi, y)
    assert self.f(lo) == b and self.f(lo - 1) < b and self.f(hi) == b and self.f(hi + 1) > b
    return lo, hi


probe.Base._root_interval = fast_interval


def members(k):
    p = os.path.join(probe.OUT, f"k{k}_A.json")
    if k <= 14 and os.path.exists(p):
        d = json.load(open(p))
        return d["b"], d["L"], [(r[0], r[1]) for r in d["all"]]
    bs = probe.Base(k)
    Plo, Phi = bs.prange(bs.m)
    Ps = list(range(max(1, Plo - 1), min(bs.m - 1, Phi + 1) + 1))
    es = range(-2, 3)
    if k >= 18:
        Ps = sorted(random.Random(18).sample(Ps, min(400, len(Ps)))); es = [0]
    out = []
    R = (bs.B - 1) // bs.m
    for P in Ps:
        for e in es:
            n = P * R + e
            assert n == P * bs.B // bs.m + e
            if bs.is_root(n):
                v, _, _ = bs.stats(n)
                out.append(([P, e], v))
    return bs.b, bs.L, out


def main():
    for k in map(int, sys.argv[1:]):
        b, L, ms = members(k)
        res = []; sqdisj = 0
        for par, v in ms:
            S = v[1]; c = v[5:8]
            ind = b * (1 - (1 - S / b) * math.prod(1 - x / b for x in c))
            res.append((v[0] - ind) / math.sqrt(b))
            sqdisj += v[8] == 0
        best = max(ms, key=lambda t: t[1][0])
        S = best[1][1]
        mu = sum(res) / len(res); sd = math.sqrt(sum((r - mu) ** 2 for r in res) / len(res))
        meanS = sum(v[1] for _, v in ms) / len(ms) / b
        cubew = sum(sum(v[5:8]) for _, v in ms) / len(ms) / (3 * L)
        print(f"k={k} b={b} members={len(ms)} mean|S|/b={meanS:.4f} square windows disjoint in {sqdisj}/{len(ms)};"
              f" mean cube-window distinct/L={cubew:.3f}; (cov-cov_ind)/sqrt(b): mean {mu:+.3f} sd {sd:.3f} "
              f"min {min(res):+.2f} max {max(res):+.2f}; best cov/b={best[1][0]/b:.4f} at {best[0]} "
              f"(<= 0.6928? {best[1][0]/b <= 0.6928})", flush=True)


if __name__ == "__main__":
    main()
