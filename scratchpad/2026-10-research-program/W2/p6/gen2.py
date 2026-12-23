#!/usr/bin/env python3
"""P6 certificate generator, version 2 (for larger bases).

For base b and a class C (root class r mod b-1, or a residue class mod Q = (b-1) b^J), or for the two-scale
family (mode 'fam'), it outputs roots n_0, ..., n_K of C and a list of (b-1)-subsets S_1, ..., S_t of {1..K}
such that gcd_j det[ hist(n_i) - hist(n_0) , i in S_j ; columns d = 1..b-1 ] = b-1.
Since every difference lies in Lambda_triv (index b-1 in Z^(b-1)), each such determinant is a multiple of the index
of the lattice L spanned by the differences, and that index is a multiple of b-1; so the gcd = b-1 proves L = Lambda_triv.

Usage:
  gen2.py roots B_MIN B_MAX J OUT       classes = residues mod (b-1) b^J that are root classes, random members of I_b
  gen2.py fam   B_MIN B_MAX OUT         two-scale family n = A b^k + x b^i + y, 0 <= x, y < b (i = 4, k >= 16), see report
Output: 'CERT2 b Q r | n_0 ... n_K | S_1 ; S_2 ; ...' (subsets as space-separated indices into n_1..n_K, 1-based),
        'FAIL b Q r info', 'BASE ...', 'DONE ...'.
"""
import math
import random
import sys

P1 = (1 << 61) - 1


def ndig(x, b):
    c = 0
    while x:
        x //= b
        c += 1
    return c


def interval(b):
    f = lambda n: ndig(n * n, b) + ndig(n ** 3, b)
    lo, hi = 1, 1
    while f(hi) < b:
        hi *= 2
    while lo < hi:
        mid = (lo + hi) // 2
        if f(mid) >= b:
            hi = mid
        else:
            lo = mid + 1
    a = lo
    if f(a) != b:
        return None
    lo, hi = a, a
    while f(hi) <= b:
        hi *= 2
    while lo < hi:
        mid = (lo + hi) // 2
        if f(mid) > b:
            hi = mid
        else:
            lo = mid + 1
    return a, lo - 1


def hist(n, b):
    h = [0] * b
    for x in (n * n, n ** 3):
        while x:
            x, d = divmod(x, b)
            h[d] += 1
    return h


def det_bareiss(M):
    M = [row[:] for row in M]
    n = len(M)
    sign, prev = 1, 1
    for k in range(n - 1):
        if M[k][k] == 0:
            for i in range(k + 1, n):
                if M[i][k] != 0:
                    M[k], M[i] = M[i], M[k]
                    sign = -sign
                    break
            else:
                return 0
        pk = M[k][k]
        rk = M[k]
        for i in range(k + 1, n):
            ri = M[i]
            a = ri[k]
            for j in range(k + 1, n):
                ri[j] = (ri[j] * pk - a * rk[j]) // prev
        prev = pk
    return sign * M[n - 1][n - 1]


class RankModP:
    def __init__(self, dim, p=P1):
        self.dim, self.p, self.rows = dim, p, {}

    def add(self, v):
        p = self.p
        v = [x % p for x in v]
        for c in range(self.dim):
            if v[c] == 0:
                continue
            if c in self.rows:
                r = self.rows[c]
                f = v[c]
                v = [(x - f * y) % p for x, y in zip(v, r)]
            else:
                inv = pow(v[c], p - 2, p)
                self.rows[c] = [(x * inv) % p for x in v]
                return True
        return False


def certify(vecs, m, rng, max_dets=60):
    """vecs: list of difference vectors (length b-1). Returns list of subsets (0-based) with gcd det = m, or None."""
    dim = len(vecs[0])
    R = RankModP(dim)
    base = []
    for i, v in enumerate(vecs):
        if R.add(v):
            base.append(i)
            if len(base) == dim:
                break
    if len(base) < dim:
        return None, f"rank<{dim} (rank {len(base)} mod p from {len(vecs)} vectors)"
    subsets = [base[:]]
    g = abs(det_bareiss([vecs[i] for i in base]))
    tries = 0
    order = list(range(len(vecs)))
    while g != m and tries < max_dets:
        tries += 1
        rng.shuffle(order)
        R2 = RankModP(dim)
        S = []
        for i in order:
            if R2.add(vecs[i]):
                S.append(i)
                if len(S) == dim:
                    break
        d = abs(det_bareiss([vecs[i] for i in S]))
        if d and math.gcd(g, d) < g:
            g = math.gcd(g, d)
            subsets.append(sorted(S))
    if g != m:
        return None, f"gcd of dets {g} after {tries} tries"
    return subsets, None


def roots_mod_m(b):
    m = b - 1
    c = (b * (b - 1) // 2) % m
    return [r for r in range(m) if (r * r * (r + 1) - c) % m == 0]


def run_roots(bmin, bmax, J, out):
    with open(out, "w") as f:
        for b in range(bmin, bmax + 1):
            iv = interval(b)
            if iv is None:
                f.write(f"EMPTY_I {b}\n")
                continue
            lo, hi = iv
            m = b - 1
            roots = roots_mod_m(b)
            f.write(f"BASE {b} I_lo {lo} I_hi {hi} roots_mod_m {roots}\n")
            if not roots:
                continue
            Q = m * b ** J
            classes = sorted(x for x in range(Q) if x % m in roots) if J > 0 else roots
            rng = random.Random(7919 * b + J)
            nf = 0
            for r in classes:
                first = lo + ((r - lo) % Q)
                if first > hi:
                    f.write(f"FAIL {b} {Q} {r} empty\n")
                    nf += 1
                    continue
                size = (hi - first) // Q + 1
                want = b + 20
                if size <= want:
                    ns = [first + Q * t for t in range(size)]
                else:
                    ts = rng.sample(range(size), want) if size < 10 ** 7 else list({rng.randrange(size) for _ in range(want)})
                    ns = [first + Q * t for t in ts]
                h0 = hist(ns[0], b)
                vecs = []
                for n in ns[1:]:
                    h = hist(n, b)
                    vecs.append([h[d] - h0[d] for d in range(1, b)])
                subsets, err = certify(vecs, m, rng)
                if subsets is None and size > want:
                    # one retry with more members
                    extra = [first + Q * rng.randrange(size) for _ in range(2 * b)]
                    extra = [n for n in extra if n not in set(ns)]
                    ns += extra
                    for n in extra:
                        h = hist(n, b)
                        vecs.append([h[d] - h0[d] for d in range(1, b)])
                    subsets, err = certify(vecs, m, rng)
                if subsets is None:
                    nf += 1
                    f.write(f"FAIL {b} {Q} {r} size={size} {err}\n")
                else:
                    f.write(f"CERT2 {b} {Q} {r} | " + " ".join(map(str, ns)) + " | "
                            + " ; ".join(" ".join(str(i + 1) for i in S) for S in subsets) + "\n")
                f.flush()
            f.write(f"DONE {b} classes={len(classes)} fails={nf}\n")
            f.flush()


def run_family(bmin, bmax, out):
    """two-scale family: n = A b^k + x b^i + y, 0 <= x, y < b, i = 4, k = ndig(lo) - 1, A = ceil(lo / b^k)."""
    with open(out, "w") as f:
        for b in range(bmin, bmax + 1):
            iv = interval(b)
            if iv is None or not roots_mod_m(b):
                continue
            lo, hi = iv
            m = b - 1
            k = ndig(lo, b) - 1
            i = 4
            A = -(-lo // b ** k)
            if k < 3 * i + 4 or A >= b or A * b ** k + b ** (i + 1) > hi:
                f.write(f"SKIP {b} k={k} A={A}\n")
                continue
            rng = random.Random(104729 * b)
            nf = 0
            for r in roots_mod_m(b):
                ns = [A * b ** k + x * b ** i + y for x in range(b) for y in range(b) if (A + x + y - r) % m == 0]
                h0 = hist(ns[0], b)
                vecs = []
                for n in ns[1:]:
                    h = hist(n, b)
                    vecs.append([h[d] - h0[d] for d in range(1, b)])
                subsets, err = certify(vecs, m, rng)
                if subsets is None:
                    nf += 1
                    f.write(f"FAIL {b} {m} {r} A={A} k={k} members={len(ns)} {err}\n")
                else:
                    f.write(f"CERT2 {b} {m} {r} | " + " ".join(map(str, ns)) + " | "
                            + " ; ".join(" ".join(str(i + 1) for i in S) for S in subsets) + "\n")
                f.flush()
            f.write(f"DONE {b} A={A} k={k} fails={nf}\n")
            f.flush()


if __name__ == "__main__":
    if sys.argv[1] == "roots":
        run_roots(int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), sys.argv[5])
    else:
        run_family(int(sys.argv[2]), int(sys.argv[3]), sys.argv[4])
