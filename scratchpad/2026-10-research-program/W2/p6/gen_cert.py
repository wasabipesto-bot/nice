#!/usr/bin/env python3
"""P6 certificate generator.

For base b and a residue class C = {n in I_b : n = r (mod Q)} (Q = (b-1)*b^j, r a root class),
find roots n_0, n_1, ..., n_K in C such that the lattice spanned by the rows
  V[i][d-1] = h_d(n_i) - h_d(n_0)   (i = 1..K, d = 1..b-1)
has rank b-1 and index b-1 in Z^(b-1) (incremental Hermite form).  h_d(n) = number of base-b digits equal to d in
n^2 and n^3.  Such a list certifies that the difference lattice of C equals
  Lambda_triv = {v in Z^b : sum v = 0, sum d v_d = 0 mod (b-1)}   (see P6-CONGRUENCE.md, Lemmas 1-3).

Usage: gen_cert.py B_MIN B_MAX J OUTFILE   (J = 0: classes mod b-1; J >= 1: classes mod (b-1) b^J)
Output lines:  CERT b Q r n_0 n_1 ... n_K (the differences n_i - n_0 generate a lattice of index b-1)     or   FAIL b Q r <class size or 'sampled'> <hnf diag>
"""
import random
import sys


def ndig(x, b):
    c = 0
    while x:
        x //= b
        c += 1
    return c


def interval(b):
    """I_b = [lo, hi]: n with ndig(n^2)+ndig(n^3) == b (monotone in n)."""
    f = lambda n: ndig(n * n, b) + ndig(n ** 3, b)
    # smallest n with f(n) >= b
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
    while lo < hi:  # smallest n with f(n) > b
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
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                M[i][j] = (M[i][j] * M[k][k] - M[i][k] * M[k][j]) // prev
        prev = M[k][k]
    return sign * M[n - 1][n - 1]


class HNF:
    """Incremental row-style Hermite basis over Z (dimension dim)."""

    def __init__(self, dim):
        self.dim = dim
        self.rows = {}  # pivot column -> row (pivot positive)

    def add(self, v):
        v = v[:]
        for c in range(self.dim):
            if v[c] == 0:
                continue
            if c not in self.rows:
                if v[c] < 0:
                    v = [-x for x in v]
                self.rows[c] = v
                return
            r = self.rows[c]
            # extended gcd combine
            a, bb = r[c], v[c]
            g, x, y = egcd(a, bb)
            new_r = [x * r[i] + y * v[i] for i in range(self.dim)]
            v = [(a // g) * v[i] - (bb // g) * r[i] for i in range(self.dim)]
            self.rows[c] = new_r
        return

    def diag(self):
        return [self.rows[c][c] if c in self.rows else 0 for c in range(self.dim)]


def egcd(a, b):
    x0, y0, x1, y1 = 1, 0, 0, 1
    while b:
        q, a, b = a // b, b, a % b
        x0, x1 = x1, x0 - q * x1
        y0, y1 = y1, y0 - q * y1
    if a < 0:
        a, x0, y0 = -a, -x0, -y0
    return a, x0, y0


def run_class(b, Q, r, lo, hi, rng, max_samples=4000):
    m = b - 1
    dim = b - 1
    first = lo + ((r - lo) % Q)
    if first > hi:
        return None, 0, []
    size = (hi - first) // Q + 1
    if size <= 6 * b:
        cands = [first + Q * t for t in range(size)]
    else:
        seen = set()
        cands = []
        while len(cands) < min(max_samples, size):
            t = rng.randrange(size)
            if t not in seen:
                seen.add(t)
                cands.append(first + Q * t)
    n0 = cands[0]
    h0 = hist(n0, b)
    H = HNF(dim)
    vecs = []
    used = []
    done = False
    for n in cands[1:]:
        h = hist(n, b)
        v = [h[d] - h0[d] for d in range(1, b)]
        vecs.append(v)
        used.append(n)
        H.add(v)
        dg = H.diag()
        if all(dg) and abs_prod(dg) == m:
            done = True
            break
    if not done:
        return None, size, H.diag()
    # certificate = n0 followed by every root whose difference was added (the HNF index reached m)
    return [n0] + used, size, H.diag()


def abs_prod(xs):
    p = 1
    for x in xs:
        p *= abs(x)
    return p


def main():
    bmin, bmax, J, out = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]), sys.argv[4]
    with open(out, "w") as f:
        for b in range(bmin, bmax + 1):
            iv = interval(b)
            if iv is None:
                f.write(f"EMPTY_I {b}\n")
                continue
            lo, hi = iv
            m = b - 1
            c = (b * (b - 1) // 2) % m
            roots = [r for r in range(m) if (r * r * (r + 1) - c) % m == 0]
            f.write(f"BASE {b} I_lo {lo} I_hi {hi} roots_mod_m {roots}\n")
            if not roots:
                continue
            Q = m * b ** J
            classes = [r0 + m * t for r0 in roots for t in range(b ** J)]
            # CRT: residues mod Q that are r0 mod m; enumerate all residues mod Q congruent to a root
            classes = sorted(x for x in range(Q) if x % m in roots) if J > 0 else roots
            rng = random.Random(1000003 * b + J)
            nfail = 0
            for r in classes:
                cert, size, dg = run_class(b, Q, r, lo, hi, rng)
                if cert is None:
                    nfail += 1
                    f.write(f"FAIL {b} {Q} {r} size={size} hnfdiag={dg}\n")
                else:
                    f.write(f"CERT {b} {Q} {r} " + " ".join(map(str, cert)) + "\n")
            f.write(f"DONE {b} classes={len(classes)} fails={nfail}\n")
            f.flush()


if __name__ == "__main__":
    main()
