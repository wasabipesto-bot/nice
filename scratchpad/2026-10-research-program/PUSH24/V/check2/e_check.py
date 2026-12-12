# Independent exact experiments at small bases (PUSH24/V check 2).
# For a base b and a total length w: enumerate every root n with len(n^2) + len(n^3) = w, compute the
# digit-count vector N(n) of the word (digits of n^2 then n^3), and test:
#  (I)  sum_c c N_c == n^2 + n^3 (mod b-1)  and  sum_c N_c == w   for every root;
#  (L)  for each residue r of n^2+n^3 mod b-1: the index in {sum = 0} of the lattice spanned by the
#       differences of the attained vectors (predicted: b - 1, i.e. no obstruction beyond Theorem F (a));
#  (K)  if w = k b: the number of k-nice roots (N = k*1) and the smallest one; KFeasible from the definition;
#  (V)  if w = k b: for J = {c}: the smallest defect sum_{c' != c} (N_c' - k)^2 over the roots with N_c = k
#       and n^2+n^3 == t_k (mod b-1) (the shape of Theorem V: J exact, the rest near k).
import sys, math, random

def tables(b, C):
    size = b ** C
    T = [0] * size   # padded to C digits
    U = [0] * size   # unpadded (no leading zeros)
    for x in range(size):
        v = 0; y = x; nd = 0
        u = 0
        digs = []
        for _ in range(C):
            y, d = divmod(y, b)
            digs.append(d)
        v = 0
        for d in digs:
            v += 1 << (8 * d)
        T[x] = v
        # unpadded: drop leading zeros
        top = C
        while top > 0 and digs[top - 1] == 0:
            top -= 1
        for d in digs[:top]:
            u += 1 << (8 * d)
        U[x] = u
    return T, U

def counts(x, b, C, BC, T, U):
    v = 0
    while x >= BC:
        x, r = divmod(x, BC)
        v += T[r]
    return v + U[x]

def unpack(v, b):
    return tuple((v >> (8 * c)) & 255 for c in range(b))

def ilen(x, b):
    m = 0
    while x:
        x //= b; m += 1
    return m

def interval(b, w):
    # brute: the total length is nondecreasing; binary search on n
    def tot(n): return ilen(n * n, b) + ilen(n ** 3, b)
    lo, hi = 1, 1
    while tot(hi) < w + 1:
        hi *= 2
    def first(target):
        l, h = 1, hi
        while l < h:
            m = (l + h) // 2
            if tot(m) >= target: h = m
            else: l = m + 1
        return l
    a = first(w); c = first(w + 1)
    if tot(a) != w:
        return a, a
    return a, c

def lattice_index(vecs, b):
    # vecs: integer vectors with sum 0; project to first b-1 coords; return |det| of the lattice
    # they span if full rank b-1, else None.  Integer row reduction (Hermite form).
    n = b - 1
    rows = [list(v[:n]) for v in vecs]
    basis = []
    col = 0
    piv_rows = []
    for col in range(n):
        # gather rows with nonzero in col
        while True:
            nz = [r for r in rows if r[col] != 0]
            if len(nz) <= 1:
                break
            nz.sort(key=lambda r: abs(r[col]))
            p = nz[0]
            for r in nz[1:]:
                q = r[col] // p[col]
                for i in range(col, n):
                    r[i] -= q * p[i]
            rows = [r for r in rows if any(r)]
        nz = [r for r in rows if r[col] != 0]
        if not nz:
            return None
        p = nz[0]
        piv_rows.append(abs(p[col]))
        rows = [r for r in rows if r is not p]
    d = 1
    for x in piv_rows:
        d *= x
    return d

def run(b, w, rng, maxroots, out):
    a, c = interval(b, w)
    M = c - a
    if M == 0:
        out.append("b=%d w=%d: empty class" % (b, w)); return
    if M > maxroots:
        out.append("b=%d w=%d: class has %d roots > cap, skipped" % (b, w, M)); return
    C = 6 if b <= 6 else 5
    BC = b ** C
    T, U = TAB[b]
    q = b - 1
    k = w // b if w % b == 0 else None
    tk = (k * (b * (b - 1) // 2)) % q if k is not None else None
    target = sum(k << (8 * d) for d in range(b)) if k is not None else None
    byres = {}
    nice = 0; smallest = None; bad_identity = 0
    best = {}  # c -> min defect
    for n in range(a, c):
        n2 = n * n; n3 = n2 * n
        v = counts(n2, b, C, BC, T, U) + counts(n3, b, C, BC, T, U)
        r = (n2 + n3) % q
        if k is not None:
            if v == target:
                nice += 1
                if smallest is None: smallest = n
            if r == tk:
                N = unpack(v, b)
                for cc in range(b):
                    if N[cc] == k:
                        dfc = sum((N[x] - k) ** 2 for x in range(b) if x != cc)
                        if cc not in best or dfc < best[cc]:
                            best[cc] = dfc
        lst = byres.setdefault(r, [])
        if len(lst) < 400:
            lst.append(v)
        elif rng.random() < 0.01:
            lst[rng.randrange(400)] = v
    # identity check on a sample (exact)
    for r, lst in byres.items():
        for v in lst:
            N = unpack(v, b)
            if sum(N) != w or (sum(cc * N[cc] for cc in range(b)) - r) % q:
                bad_identity += 1
    idx = {}
    for r, lst in byres.items():
        vs = [unpack(v, b) for v in lst]
        diffs = [tuple(x - y for x, y in zip(v, vs[0])) for v in vs[1:]]
        idx[r] = lattice_index(diffs, b) if len(diffs) >= b - 1 else None
    line = "b=%d w=%d roots=%d identity-fail=%d lattice index by residue=%s" % (
        b, w, M, bad_identity, dict(sorted(idx.items())))
    if k is not None:
        feas = any(((n * n + n ** 3 - tk) % q == 0) for n in range(a, min(c, a + q)))
        line += " | k=%d KFeasible=%s k-nice=%d smallest=%s | V-shape min defect with J={c} exact: %s" % (
            k, feas, nice, smallest, dict(sorted(best.items())))
    out.append(line)

TAB = {}
if __name__ == "__main__":
    b = int(sys.argv[1]); ws = [int(x) for x in sys.argv[2].split(",")]
    cap = int(sys.argv[3]) if len(sys.argv) > 3 else 3_000_000
    TAB[b] = tables(b, 6 if b <= 6 else 5)
    rng = random.Random(b)
    out = []
    for w in ws:
        run(b, w, rng, cap, out)
        print(out[-1], flush=True)
