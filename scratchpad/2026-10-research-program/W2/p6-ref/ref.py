# Independent referee program for W2/P6-CONGRUENCE.md (written from scratch; shares no code with W2/p6/).
# Usage: python3 -I ref.py <cmd> args...   (see main())
import sys, random
from math import gcd

from math import log2
def ndig(N, b):
    """number of base-b digits of N >= 0 (0 has none); exact, corrected by power comparisons"""
    if N == 0: return 0
    k = max(0, int((N.bit_length() - 1) / log2(b)) - 1)
    while b ** k > N: k -= 1
    while b ** (k + 1) <= N: k += 1
    return k + 1

def digits(N, b):
    out = []
    while N:
        N, d = divmod(N, b); out.append(d)
    return out

def admissible(b):
    return b % 5 != 1 and b % 4 != 3

def tot(n, b):
    return ndig(n * n, b) + ndig(n ** 3, b)

def I_range(b):
    """[lo, hi) of n with total digit count of n^2, n^3 equal to b (count is nondecreasing in n)."""
    def first_ge(t):  # least n >= 1 with tot(n) >= t
        hi = 1
        while tot(hi, b) < t:
            hi *= 2
        lo = 1
        while lo < hi:
            mid = (lo + hi) // 2
            if tot(mid, b) >= t: hi = mid
            else: lo = mid + 1
        return lo
    lo = first_ge(b); hi = first_ge(b + 1)
    if lo >= hi or tot(lo, b) != b:
        return None
    return lo, hi

def roots(b):
    m = b - 1
    t = (b * (b - 1) // 2) % m
    return [r for r in range(m) if (r * r * (r + 1) - t) % m == 0]

def hist(n, b):
    h = [0] * b
    for d in digits(n * n, b): h[d] += 1
    for d in digits(n ** 3, b): h[d] += 1
    return h

def hist_split(n, b):
    h = [0] * (2 * b)
    for d in digits(n * n, b): h[d] += 1
    for d in digits(n ** 3, b): h[b + d] += 1
    return h

class Echelon:
    """Row echelon basis (integer, unimodular updates) of the lattice spanned by inserted vectors."""
    def __init__(self, dim):
        self.dim = dim; self.piv = {}
    def insert(self, v):
        v = list(v)
        for c in range(self.dim):
            if v[c] == 0: continue
            if c not in self.piv:
                if v[c] < 0: v = [-x for x in v]
                self.piv[c] = v; return True
            p = self.piv[c]
            a, bb = p[c], v[c]
            # extended gcd
            x0, x1, y0, y1, r0, r1 = 1, 0, 0, 1, a, bb
            while r1:
                q = r0 // r1
                r0, r1 = r1, r0 - q * r1
                x0, x1 = x1, x0 - q * x1
                y0, y1 = y1, y0 - q * y1
            g = r0
            if g < 0: g, x0, y0 = -g, -x0, -y0
            newp = [x0 * p[i] + y0 * v[i] for i in range(self.dim)]
            v = [(a // g) * v[i] - (bb // g) * p[i] for i in range(self.dim)]
            # reduce sizes of the tail of new pivot row is not needed for correctness
            self.piv[c] = newp
        return False
    def rank(self): return len(self.piv)
    def index(self):
        if self.rank() < self.dim: return 0
        d = 1
        for c in self.piv: d *= abs(self.piv[c][c])
        return d

def bareiss_det(M):
    M = [list(r) for r in M]; n = len(M); sign = 1; prev = 1
    for k in range(n - 1):
        if M[k][k] == 0:
            for i in range(k + 1, n):
                if M[i][k]:
                    M[k], M[i] = M[i], M[k]; sign = -sign; break
            else:
                return 0
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                M[i][j] = (M[i][j] * M[k][k] - M[i][k] * M[k][j]) // prev
        prev = M[k][k]
    return sign * M[n - 1][n - 1]

class ModEchelon(Echelon):
    """Image of L in (Z/D)^dim, where D*Z^dim lies in L, as a triangular generating set mod D; finish()
    completes it to a Howell form (D/g_c * row_c reduces into the rows below), after which
    |L/DZ^dim| = prod(D/g_c), hence [Z^dim : L] = prod(g_c)."""
    def __init__(self, dim, D):
        super().__init__(dim); self.D = abs(D)
        for i in range(dim):
            self.piv[i] = [self.D if j == i else 0 for j in range(dim)]
    def insert(self, v):
        D = self.D
        v = [x % D for x in v]
        for c in range(self.dim):
            if v[c] == 0: continue
            p = self.piv[c]
            a, bb = p[c], v[c]
            if bb % a == 0:
                q = bb // a
                v = [(v[i] - q * p[i]) % D for i in range(self.dim)]
                continue
            x0, x1, y0, y1, r0, r1 = 1, 0, 0, 1, a, bb
            while r1:
                q = r0 // r1
                r0, r1 = r1, r0 - q * r1
                x0, x1 = x1, x0 - q * x1
                y0, y1 = y1, y0 - q * y1
            g = r0
            if g < 0: g, x0, y0 = -g, -x0, -y0
            newp = [x0 * p[i] + y0 * v[i] for i in range(self.dim)]
            v = [((a // g) * v[i] - (bb // g) * p[i]) % D for i in range(self.dim)]
            newp = newp[:c + 1] + [x % D for x in newp[c + 1:]]
            self.piv[c] = newp
        return False
    def finish(self):
        D = self.D
        while True:
            before = [tuple(self.piv[c]) for c in range(self.dim)]
            for c in range(self.dim):
                row = self.piv[c]; g = row[c]
                assert D % g == 0
                w = [((D // g) * x) % D for x in row]
                assert all(x == 0 for x in w[:c + 1])
                self.insert(w)
            if [tuple(self.piv[c]) for c in range(self.dim)] == before:
                break
        return self.index()

def lattice_index(vecs, dim, rng):
    """Exact index [Z^dim : span(vecs)] (0 if rank < dim), via one nonsingular dim-subset and ModEchelon."""
    if len(vecs) < dim: return 0
    D = 0
    for _ in range(12):
        sub = rng.sample(vecs, dim)
        D = bareiss_det(sub)
        if D: break
    if D == 0:
        E = Echelon(dim)
        for v in vecs: E.insert(v)
        return E.index()
    E = ModEchelon(dim, D)
    for v in vecs: E.insert(v)
    return E.finish()

def members_all(b, r, Q, lo, hi):
    s = lo + ((r - lo) % Q)
    return list(range(s, hi, Q))

CROSS = True
def certify_class(b, r, Q, lo, hi, target, split=False, rng=None, maxtries=4000):
    """Sample members n of [lo,hi), n = r mod Q; return (status, roots used, rank, index)."""
    m = b - 1
    count = (hi - 1 - (lo + ((r - lo) % Q))) // Q + 1 if hi > lo + ((r - lo) % Q) else 0
    dim = 2 * m if split else m
    H = hist_split if split else hist
    def proj(h):
        return h[1:b] + h[b + 1:2 * b] if split else h[1:b]
    if count <= 0: return ('empty', 0, 0, 0)
    pool = members_all(b, r, Q, lo, hi) if count <= 3 * b + 50 else None
    vecs = []; n0 = None; used = 0; i = 0; tries = 0
    def nxt():
        nonlocal i, tries
        if pool is not None:
            if i >= len(pool): return None
            i += 1; return pool[i - 1]
        tries += 1
        if tries > maxtries: return None
        return lo + ((r - lo) % Q) + Q * rng.randrange(count)
    goal = dim + 6; idx = 0; exhausted = False
    while True:
        while len(vecs) < goal:
            n = nxt()
            if n is None: exhausted = True; break
            assert lo <= n < hi and n % Q == r % Q and tot(n, b) == b
            h = H(n, b)
            if n0 is None:
                n0 = n; h0 = h; used = 1; continue
            v = [h[j] - h0[j] for j in range(len(h))]
            if split:
                assert sum(v[:b]) == 0 and sum(v[b:]) == 0
                assert sum(d * v[d] for d in range(b)) % m == 0 and sum(d * v[b + d] for d in range(b)) % m == 0
            else:
                assert sum(v) == 0 and sum(d * v[d] for d in range(b)) % m == 0
            used += 1; vecs.append(proj(v))
        idx = lattice_index(vecs, dim, rng)
        if idx == target:
            if CROSS and dim <= 40:
                E = Echelon(dim)
                for v in vecs: E.insert(v)
                assert E.index() == target, ('cross-check', E.index())
            return ('OK', used, dim, idx)
        if exhausted:
            E = Echelon(dim)
            for v in vecs: E.insert(v)
            return ('FAIL', used, E.rank(), E.index())
        goal += 6

def cmd_roots(lo_b, hi_b, seed):
    rng = random.Random(seed)
    nb = nc = 0
    for b in range(lo_b, hi_b + 1):
        if not admissible(b): continue
        R = I_range(b); rs = roots(b)
        if R is None or not rs:
            print('NONE', b, R, rs); continue
        nb += 1
        for r in rs:
            nc += 1
            st = certify_class(b, r, b - 1, R[0], R[1], b - 1, rng=rng)
            print('ROOTCLASS', b, r, *st, flush=True)
    print('SUMMARY bases', nb, 'classes', nc)

def cmd_fine(b, e, seed):
    rng = random.Random(seed)
    m = b - 1; Q = m * b ** e
    lo, hi = I_range(b)
    ok = fail = 0; sizes = []
    for r0 in roots(b):
        for t in range(b ** e):
            # CRT: n = r0 mod m, n = t mod b^e
            x = next(x for x in range(r0, Q, m) if x % (b ** e) == t)
            st = certify_class(b, x, Q, lo, hi, m, rng=rng)
            if st[0] == 'OK': ok += 1
            else: fail += 1; print('FINEFAIL', b, x, st)
    print('FINE b', b, 'e', e, 'classes', ok + fail, 'ok', ok, 'fail', fail)

def cmd_split(b, seed):
    rng = random.Random(seed)
    lo, hi = I_range(b)
    for r in roots(b):
        st = certify_class(b, r, b - 1, lo, hi, (b - 1) ** 2, split=True, rng=rng)
        print('SPLIT', b, r, *st)

def cmd_small():
    for b in range(2, 12):
        if not admissible(b): print(b, 'not admissible'); continue
        R = I_range(b)
        if R is None: print(b, 'I_b empty'); continue
        lo, hi = R; m = b - 1
        A = [n for n in range(lo, hi) if (n * n + n ** 3 - b * (b - 1) // 2) % m == 0]
        print('b', b, 'I_b', R, '|A_b|', len(A), 'R(b)', roots(b))
        for r in roots(b):
            C = [n for n in A if n % m == r % m]
            E = Echelon(m)
            for n in C[1:]:
                h = hist(n, b); h0 = hist(C[0], b)
                E.insert([h[j] - h0[j] for j in range(1, b)])
            print('  class r=%d size %d rank %d (need %d) index %s' % (r, len(C), E.rank(), m, E.index()), C)
        if A:
            E = Echelon(m); h0 = hist(A[0], b)
            for n in A[1:]:
                h = hist(n, b); E.insert([h[j] - h0[j] for j in range(1, b)])
            print('  all of A_b: rank', E.rank(), 'index', E.index())

def cmd_stored(path, every):
    k = 0
    for line in open(path):
        if not line.startswith('CERT2 '): continue
        k += 1
        if (k - 1) % every: continue
        head, rest = line.split('|', 1)
        f = head.split(); b = int(f[1]); m = int(f[2]); r = int(f[3])
        toks = rest.split()
        ns = []
        for t in toks:
            if t.isdigit(): ns.append(int(t))
            else: break
        R = I_range(b)
        h0 = hist(ns[0], b)
        okm = all(R[0] <= n < R[1] and n % m == r and tot(n, b) == b for n in ns)
        vecs = []
        for n in ns[1:]:
            h = hist(n, b); vecs.append([h[j] - h0[j] for j in range(1, b)])
        idx = lattice_index(vecs, m, random.Random(b * 1000 + r))
        print('STORED', b, r, 'roots', len(ns), 'members_ok', okm, 'index', idx,
              'OK' if okm and idx == m else 'BAD', flush=True)

def ssum(N, b):
    s = 0
    while N:
        N, d = divmod(N, b); s += d
    return s

def cmd_dsample(lo_b, hi_b, nb, seed, extra):
    rng = random.Random(seed)
    adm = [b for b in range(lo_b, hi_b + 1) if admissible(b)]
    pick = sorted(set(rng.sample(adm, nb)) | set(extra))
    ncls = 0
    for b in pick:
        R = I_range(b); m = b - 1
        rs = roots(b)
        if R is None or not rs: print('DNONE', b); continue
        lo, hi = R; count0 = (hi - lo) // m
        for r in rs:
            ncls += 1
            s = lo + ((r - lo) % m)
            cnt = (hi - 1 - s) // m + 1
            n0 = s + m * rng.randrange(cnt)
            S0 = ssum(n0 * n0, b) + ssum(n0 ** 3, b)
            assert tot(n0, b) == b
            g = 0; used = 1
            while g != 1 and used < 60:
                n = s + m * rng.randrange(cnt); used += 1
                assert tot(n, b) == b and n % m == r
                S = ssum(n * n, b) + ssum(n ** 3, b)
                assert (S - S0) % m == 0
                g = gcd(g, (S - S0) // m)
            print('DCLASS', b, r, 'members', used, 'gcd', g, 'OK' if g == 1 else 'FAIL', flush=True)
    print('DSUMMARY bases', len(pick), 'classes', ncls)

def cmd_thmd(bs):
    """Theorem D four-root construction, built by direct integer arithmetic (no slot formula)."""
    for b in bs:
        if not admissible(b): print('THMD', b, 'not admissible'); continue
        m = b - 1
        j = {2: 0, 3: 1, 4: 2, 0: 3}[b % 5]
        K = (b - 2 - j) // 5
        R = I_range(b)
        # A = least integer >= b^theta0, theta0 = 0, 1/3, 1/2, 2/3
        if j == 0: A = 1
        else:
            num, den = {1: (1, 3), 2: (1, 2), 3: (2, 3)}[j]
            A = 1
            while A ** den < b ** num: A += 1
        G, g = 32, 3
        R1 = [1, 1, 1]; R2 = [1, 1, 0, 1]
        def ev(c, x): return sum(ci * x ** t for t, ci in enumerate(c))
        lines = []
        for r in roots(b):
            u = (r - A - 3) % m
            if u == m: u = 0
            hs = {}
            for w in (0, m):
                for i, Rt in ((1, R1), (2, R2)):
                    n = A * b ** K + u * b ** G + w * b ** (4 * G) + ev(Rt, b ** g)
                    mem = R[0] <= n < R[1] and tot(n, b) == b and n % m == r
                    hs[(w, i)] = (hist(n, b), mem)
            V = [hs[(m, 1)][0][d] - hs[(0, 1)][0][d] - hs[(m, 2)][0][d] + hs[(0, 2)][0][d] for d in range(b)]
            pred = [0] * b
            for d, c in ((b - 9, 1), (8, 1), (b - 3, -1), (2, -1), (b - 6, -1), (5, -1), (0, 2)): pred[d] += c
            allmem = all(x[1] for x in hs.values())
            sig = sum(d * V[d] for d in range(b))
            lines.append((r, allmem, V == pred, sig == -m))
        okall = all(a and bq and c for _, a, bq, c in lines)
        print('THMD', b, 'b%5=', b % 5, 'K', K, 'A', A, 'I_b', 'lo=A*b^K' if R[0] <= A * b ** K else 'A*b^K<lo',
              'classes', len(lines), 'members_in_class', all(x[1] for x in lines),
              'V_as_predicted', all(x[2] for x in lines), 'sigma=-m', all(x[3] for x in lines),
              'ALLOK' if okall else 'NOTOK', flush=True)

def main():
    c = sys.argv[1]; a = sys.argv[2:]
    if c == 'roots': cmd_roots(int(a[0]), int(a[1]), int(a[2]))
    elif c == 'fine': cmd_fine(int(a[0]), int(a[1]), int(a[2]))
    elif c == 'split': cmd_split(int(a[0]), int(a[1]))
    elif c == 'small': cmd_small()
    elif c == 'stored': cmd_stored(a[0], int(a[1]))
    elif c == 'dsample': cmd_dsample(int(a[0]), int(a[1]), int(a[2]), int(a[3]), [int(x) for x in a[4:]])
    elif c == 'selftest':
        rng = random.Random(1)
        for t in range(300):
            dim = rng.randrange(1, 7); k = rng.randrange(dim, dim + 4)
            vecs = [[rng.randrange(-4, 5) for _ in range(dim)] for _ in range(k)]
            E = Echelon(dim)
            for v in vecs: E.insert(v)
            assert lattice_index(vecs, dim, rng) == E.index(), (vecs,)
        print('selftest ok')
    elif c == 'thmd': cmd_thmd([int(x) for x in a])

if __name__ == '__main__':
    main()
