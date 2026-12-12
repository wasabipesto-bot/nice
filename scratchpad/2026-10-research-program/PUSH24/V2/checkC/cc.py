"""Referee C library: PROOF.md sections 2, 4, 5, 7 at the proof's real parameters, exact arithmetic.

Everything written from PROOF.md's definitions (Def 2.3, 2.6, Lemma 4.1, Def 5.1, 5.2, 5.3, Lemma 5.4,
Lemma 7.3 column formulas (i), (ii), Lemmas 7.4-7.6, section 9 steps 1-2). Standard library only.
"""
from fractions import Fraction as Fr
from math import gcd, comb, floor
from itertools import combinations_with_replacement


def params(b):
    p = b - 1
    d = p if p % 2 else 2 * p
    P = d ** 3
    ups = pow(2, -1, p) if p % 2 else 1
    return p, d, P, ups


def omega(b, kp, delta):
    """omega_{k'}(delta) of Definition 2.3 as a list of Fractions (length b)."""
    p, d, P, _ = params(b)
    D2 = d * d
    g = gcd(3 * kp, D2 // p)
    mod = g * p
    r = (3 * kp * delta) % mod
    cnt = [0] * b
    n = 0
    for xi in range(r, D2, mod):
        cnt[(b * xi) // D2] += 1
        n += 1
    return [Fr(c, n) for c in cnt]


def ulaw(b):
    p = b - 1
    us = {}
    for kp in (1, 2):
        acc = [Fr(0)] * b
        for dl in range(1, p):
            w = omega(b, kp, dl)
            acc = [x + y for x, y in zip(acc, w)]
        us[kp] = [x / (p - 1) for x in acc]
    u = [(2 * us[1][c] + us[2][c]) / 3 for c in range(b)]
    return u, us


def design(b):
    """Definitions 5.1, 5.2; returns dict with exact Fractions."""
    p, d, P, ups = params(b)
    q = p + 1
    t1 = Fr(3, 20)
    N1 = (5 * p) // 4
    sig = t1 / (N1 + Fr(1, 4))
    e0 = sig / Fr(4) ** (q + 2)
    t0 = [None] + [t1 + (j - 1) * sig + e0 * (4 ** (j - 1) - 1) for j in range(1, q + 1)]  # 1-indexed
    z = t0[q]
    rho = e0 / 12
    wl = [None] + [(t0[l + 1] - t0[l]) / (z - t1) for l in range(1, p + 1)]
    u, us = ulaw(b)
    Q = Fr(5, b) - 3 * u[0]
    Abar = [Q] + [(Fr(5, b) - 3 * u[c]) / 2 for c in range(1, p)]
    As0 = Q / (2 * (1 - t1))
    Astar = [As0] + [(1 - As0) / (p - 1)] * (p - 1)
    Ap = [(Abar[c] - (1 + t1 - z) * Astar[c]) / (z - t1) for c in range(p)]
    eps = Fr(1, 20)
    A = [None]
    for l in range(1, p + 1):
        v = [Ap[c] - eps * wl[c + 1] for c in range(p)]
        v[l - 1] += eps
        A.append(v)
    marg = [Astar] + [A[l] for l in range(1, p + 1)] + [Astar]  # states 0..q
    thr = Fr(1, 2 * (p - 1))
    IC = all(x >= thr for x in Astar) and all(x >= thr for l in range(1, p + 1) for x in A[l])
    minmarg = min(min(Astar), min(min(A[l]) for l in range(1, p + 1)))
    iota = (1 + 3 / As0) / eps
    return dict(b=b, p=p, d=d, P=P, ups=ups, q=q, t1=t1, sig=sig, e0=e0, t0=t0, z=z, rho=rho, u=u, us=us,
                Astar=Astar, A=A, marg=marg, IC=IC, minmarg=minmarg, iota=iota, eps=eps)


def S_of_t(D, t):
    """Definition 5.3. t is 1-indexed list length q+1 (t[0] unused)."""
    p, q = D['p'], D['q']
    As, A = D['Astar'], D['A']
    S = [Fr(0)] * (p + 1)
    S[0] = (1 - t[1]) * As[0]
    for c in range(1, p):
        S[c] = (1 + t[1] - t[q]) * As[c] + sum((t[l + 1] - t[l]) * A[l][c] for l in range(1, p + 1))
    S[p] = sum((t[l + 1] - t[l]) * A[l][0] for l in range(1, p + 1)) + (2 * t[1] - t[q]) * As[0]
    return S


def Fid(D, m, t):
    S = S_of_t(D, t)
    return [m * (2 * S[c] + 3 * D['u'][c]) for c in range(D['p'] + 1)]


# ---------------------------------------------------------------- Lemma 4.1 strings (compressed)

def string_counts(p, M0, v):
    lam = [(2 * (p - 1) * va - 1) / (p - 2) for va in v]
    assert all(x >= 0 for x in lam) and sum(lam) == 1
    fl = [floor(M0 * x) for x in lam]
    fr = [M0 * x - f for x, f in zip(lam, fl)]
    extra = M0 - sum(fl)
    order = sorted(range(p), key=lambda a: (-fr[a], a))
    n = fl[:]
    for a in order[:extra]:
        n[a] += 1
    assert sum(n) == M0 and all(abs(n[a] - M0 * lam[a]) < 1 for a in range(p))
    return n


def block(p, a):
    rs = [r for r in range(p) if r != a]
    out = []
    for r in rs:
        out += [a, r]
    return out


def string_explicit(p, n):
    s = []
    for a in range(p):
        for _ in range(n[a]):
            s += block(p, a)
    return s


def string_stats(p, n, M0):
    """Compressed statistics of the Lemma 4.1 string with block multiplicities n (order W_0..W_{p-1}).
    Returns: full symbol counts, a_0, a_1, a_{m-1}, and the multiset of differences a_{i-1}-a_i (i=1..m-1)
    as a dict residue->count, plus the first two differences (i=1,2)."""
    m = 2 * (p - 1) * M0
    cnt = [(p - 2) * n[a] + M0 for a in range(p)]
    letters = [a for a in range(p) if n[a] > 0]
    first, last = letters[0], letters[-1]
    blk = block(p, first)
    a0, a1, a2 = blk[0], blk[1], blk[2]
    alast = block(p, last)[-1]
    diff = {}

    def add(x, k):
        x %= p
        diff[x] = diff.get(x, 0) + k
    for a in letters:
        bl = block(p, a)
        for i in range(1, len(bl)):
            add(bl[i - 1] - bl[i], n[a])
        # wrap within the same letter: last of block -> first of next block (same letter), n[a]-1 times
        add(bl[-1] - bl[0], n[a] - 1)
    for x, y in zip(letters, letters[1:]):
        add(block(p, x)[-1] - y, 1)
    assert sum(diff.values()) == m - 1
    return dict(cnt=cnt, a0=a0, a1=a1, a2=a2, alast=alast, diff=diff, d12=[(a0 - a1) % p, (a1 - a2) % p], m=m)


# ---------------------------------------------------------------- formal gaps

def formal_gaps(D):
    """Formal sites (multisets of <=3 offsets) ordered at t0; returns per-state lists of gap slope vectors
    (dlambda_g/dt_j as dict) and the Lambda_j bounds."""
    q, t0 = D['q'], D['t0']
    sites = []
    for r in range(0, 4):
        for S in combinations_with_replacement(range(1, q + 1), r):
            sites.append((sum(t0[j] for j in S), S))
    sites.sort()
    vals = [s[0] for s in sites]
    assert all(vals[i] < vals[i + 1] for i in range(len(vals) - 1))
    assert vals[-1] < 1
    gaps = []  # (state, slope dict, length at t0)
    for i, (v, S) in enumerate(sites):
        if i + 1 < len(sites):
            nv, nS = sites[i + 1]
        else:
            nv, nS = Fr(1), ()
        sl = {}
        for j in nS:
            sl[j] = sl.get(j, 0) + 1
        for j in S:
            sl[j] = sl.get(j, 0) - 1
        # state: largest l with t_l <= v (t_0 = 0)
        l = 0
        for j in range(1, q + 1):
            if t0[j] <= v:
                l = j
        gaps.append((l, sl, nv - v))
    Lam = {}  # Lam[l][j]
    for l in range(q + 1):
        Lam[l] = [0] * (q + 1)
    for l, sl, _ in gaps:
        for j, k in sl.items():
            Lam[l][j] += abs(k)
    Lall = [sum(Lam[l][j] for l in range(q + 1)) for j in range(q + 1)]
    return gaps, Lam, Lall


# ---------------------------------------------------------------- affine maps

class Aff:
    """affine map t -> const + sum_j t_j * sl[j], vectors of length b, j = 1..q."""
    def __init__(self, b, q):
        self.b, self.q = b, q
        self.c = [Fr(0)] * b
        self.sl = [[Fr(0)] * b for _ in range(q + 1)]

    def add_state(self, l, vec, k=1):
        """add (t_{l+1} - t_l) * vec * k  (t_0 = 0, t_{q+1} = 1)."""
        q = self.q
        if l + 1 <= q:
            self._addsl(l + 1, vec, k)
        else:
            self._addc(vec, k)
        if l >= 1:
            self._addsl(l, vec, -k)

    def _addsl(self, j, vec, k):
        row = self.sl[j]
        for c, x in enumerate(vec):
            if x:
                row[c] += k * x

    def _addc(self, vec, k):
        for c, x in enumerate(vec):
            if x:
                self.c[c] += k * x

    def at(self, t):
        out = self.c[:]
        for j in range(1, self.q + 1):
            if t[j]:
                for c in range(self.b):
                    out[c] += t[j] * self.sl[j][c]
        return out


def unit(b, c):
    v = [Fr(0)] * b
    v[c] = Fr(1)
    return v


def known_part(D, M0, sstats=None):
    """Bulk part of F that the column formulas (i), (ii) determine (for composite p: with X replaced by
    Xbar). Returns Aff, the unknown mass decomposition, and string data."""
    b, p, q, ups = D['b'], D['p'], D['q'], D['ups']
    m = 2 * (p - 1) * M0
    if sstats is None:
        sstats = [string_stats(p, string_counts(p, M0, D['marg'][l]), M0) for l in range(q + 1)]
    F = Aff(b, q)
    om = {(kp, dl): omega(b, kp, dl) for kp in (1, 2) for dl in range(1, p)}
    zero_counts = []
    for l in range(q + 1):
        st = sstats[l]
        # square: band 0 bulk i in [2, m-1]: remove a0, a1; band 1 bulk i in [2, m-2]: remove a0,a1,a_{m-1}
        for band in (0, 1):
            cnt = st['cnt'][:]
            cnt[st['a0']] -= 1
            cnt[st['a1']] -= 1
            if band == 1:
                cnt[st['alast']] -= 1
            for a in range(p):
                k = cnt[a]
                if k == 0:
                    continue
                if a != 0:
                    F.add_state(l, unit(b, a), k)
                elif l == 0:
                    F.add_state(l, unit(b, 0), k)
                elif l < q:
                    F.add_state(l, unit(b, p), k)
                else:  # (1 - t_q) psi_q(0) = (2t1 - tq) e_p + (1 - 2t1) e_0
                    F._addsl(1, unit(b, p), 2 * k)
                    F._addsl(q, unit(b, p), -k)
                    F._addc(unit(b, 0), k)
                    F._addsl(1, unit(b, 0), -2 * k)
        # cube: bulk i in [3, m-1]: difference list minus the first two (i = 1, 2)
        dif = dict(st['diff'])
        for x in st['d12']:
            dif[x] -= 1
        zc = dif.get(0, 0)
        zero_counts.append(zc)
        for beta, kp in ((0, 1), (1, 2), (2, 1)):
            vec = [Fr(0)] * b
            for x, k in dif.items():
                if x == 0 or k == 0:
                    continue
                dl = (ups * x) % p
                w = om[(kp, dl)]
                for c in range(b):
                    vec[c] += k * w[c]
            F.add_state(l, vec, 1)
    return F, zero_counts, sstats, m


def known_part_direct(D, M0):
    """Same as known_part but column by column from explicit strings (validation of the compression)."""
    b, p, q, ups = D['b'], D['p'], D['q'], D['ups']
    m = 2 * (p - 1) * M0
    strs = [string_explicit(p, string_counts(p, M0, D['marg'][l])) for l in range(q + 1)]
    F = Aff(b, q)
    zc = [0] * (q + 1)
    for l in range(q + 1):
        s = strs[l]
        assert len(s) == m
        for band, rng in ((0, range(2, m)), (1, range(2, m - 1))):
            for i in rng:
                a = s[i]
                if a != 0:
                    F.add_state(l, unit(b, a))
                elif l == 0:
                    F.add_state(l, unit(b, 0))
                elif l < q:
                    F.add_state(l, unit(b, p))
                else:
                    F._addsl(1, unit(b, p), 2)
                    F._addsl(q, unit(b, p), -1)
                    F._addc(unit(b, 0), 1)
                    F._addsl(1, unit(b, 0), -2)
        for beta, kp in ((0, 1), (1, 2), (2, 1)):
            for i in range(3, m):
                x = (s[i - 1] - s[i]) % p
                if x == 0:
                    if beta == 0:
                        zc[l] += 1
                    continue
                F.add_state(l, omega(b, kp, (ups * x) % p))
    return F, zc, strs


# ---------------------------------------------------------------- exact linear algebra

def inverse(M):
    n = len(M)
    A = [row[:] + [Fr(int(i == j)) for j in range(n)] for i, row in enumerate(M)]
    for col in range(n):
        piv = next((r for r in range(col, n) if A[r][col] != 0), None)
        if piv is None:
            return None
        A[col], A[piv] = A[piv], A[col]
        pv = A[col][col]
        A[col] = [x / pv for x in A[col]]
        for r in range(n):
            if r != col and A[r][col] != 0:
                f = A[r][col]
                A[r] = [x - f * y for x, y in zip(A[r], A[col])]
    return [row[n:] for row in A]


def matvec(M, v):
    return [sum(a * x for a, x in zip(row, v)) for row in M]
