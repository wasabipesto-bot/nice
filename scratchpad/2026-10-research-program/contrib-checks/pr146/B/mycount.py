#!/usr/bin/env python3
"""Referee B, PR 146: my own implementation of the counting method of NOTES.md §3/§4,
written from the text only (count.py not read before this file was written).

Rows: (e, p, w). Block of n = floor(n^e / b^p) mod b^w = floor(Q * (n^e mod D) / D), D = b^(p+w), Q = b^w.
Sample: n = a + s*j, 0 <= j < H.

Node: global j = off + step*i, 0 <= i < N. Per row: P (active, integer poly in i, coefficients reduced mod D),
T (list of saved polys in i, each bounded by D in absolute value on the node's samples).
Invariant: n^e == P(i) + sum T(i)  (mod D).
"""
import sys
from collections import Counter
from math import comb


class Stats:
    def __init__(self):
        self.probes = 0      # t values tried in choose
        self.nodes = 0
        self.leaves = 0
        self.runs = 0        # merged common runs emitted at leaves
        self.rowruns = 0     # per-row floor runs
        self.evals = 0       # polynomial evaluations in leaf binary searches
        self.check = False   # assert invariants
        self.stagelog = None # list of (row, d, N, R, t) if a list
        self.maxrange = 0.0  # max over leaves/rows of (#floor values)/(2eQ+2)
        self.maxrowruns = 0.0  # max over leaves/rows of rowruns/(2eQ+2)


def peval(c, x):
    v = 0
    for k in reversed(c):
        v = v * x + k
    return v


def compose(c, u0, t):
    """coefficients of c(u0 + t*y) in y"""
    d = len(c) - 1
    out = [0] * (d + 1)
    for k, ck in enumerate(c):
        if ck == 0:
            continue
        # ck * (u0 + t y)^k
        for m in range(k + 1):
            out[m] += ck * comb(k, m) * (t ** m) * (u0 ** (k - m))
    return out


def trim(c):
    c = list(c)
    while len(c) > 1 and c[-1] == 0:
        c.pop()
    return c


def iroot_floor(x, d):
    """largest r >= 0 with r^d <= x (x >= 0 integer)"""
    if x <= 0:
        return 0
    r = int(round(x ** (1.0 / d))) if x < 1 << 1000 else 1 << ((x.bit_length() + d - 1) // d)
    # fix up
    while r > 0 and r ** d > x:
        r -= 1
    while (r + 1) ** d <= x:
        r += 1
    return r


def centered(x, D):
    r = x % D
    if 2 * r > D:
        r -= D
    return r


def choose(c, d, D, N, st):
    """largest R with some t>=1, t*R <= N, |rho| R^d <= D, rho = centered(c t^d mod D)."""
    best_R, best_t = 0, 1
    t = 1
    while True:
        if t * (best_R + 1) > N:
            break
        st.probes += 1
        rho = centered(c * t ** d, D)
        Rt = N // t
        if rho != 0 and abs(rho) * Rt ** d > D:
            # binary search largest R in [0, Rt] with |rho| R^d <= D
            lo_, hi_ = 0, Rt
            while hi_ - lo_ > 1:
                m = (lo_ + hi_) // 2
                if abs(rho) * m ** d <= D:
                    lo_ = m
                else:
                    hi_ = m
            Rt = lo_
        if Rt > best_R:
            best_R, best_t = Rt, t
        t += 1
    assert best_R >= 1
    return best_R, best_t


# ---------- leaf: exact floor runs of an integer polynomial of degree <= 3 ----------

def sign_cuts(g, lo, hi, st):
    """cut points splitting [lo,hi) into intervals on which (g(i) >= 0) is constant."""
    if hi - lo <= 1:
        return []
    cuts = []
    for (u, v) in mono_pieces(g, lo, hi, st):
        # g monotone on samples u..v-1: binary search transition
        st.evals += 2
        s0 = peval(g, u) >= 0
        if (peval(g, v - 1) >= 0) == s0:
            if u != lo:
                cuts.append(u)
            continue
        L, Rr = u, v - 1  # g(L) has s0, g(Rr) has not
        while Rr - L > 1:
            m = (L + Rr) // 2
            st.evals += 1
            if (peval(g, m) >= 0) == s0:
                L = m
            else:
                Rr = m
        if u != lo:
            cuts.append(u)
        cuts.append(Rr)
    return sorted(set(cuts))


def mono_pieces(f, lo, hi, st):
    """split [lo,hi) into intervals on which f is monotone on integer samples."""
    f = trim(f)
    if len(f) <= 2 or hi - lo <= 2:
        return [(lo, hi)]
    # first difference g(i) = f(i+1) - f(i)
    g1 = compose(f, 1, 1)
    g = trim([g1[k] - (f[k] if k < len(f) else 0) for k in range(len(g1))])
    # sign intervals of g on [lo, hi-1); interval [i,j) of constant sign -> f monotone on samples i..j
    cuts = sign_cuts(g, lo, hi - 1, st)
    pts = [lo] + cuts + [hi]
    return [(pts[k], pts[k + 1]) for k in range(len(pts) - 1) if pts[k + 1] > pts[k]]


def floor_cuts(f, Q, D, lo, hi, st):
    """cut points (excluding lo) where floor(Q f(i)/D) changes, i in [lo,hi)."""
    cuts = []
    for (u, v) in mono_pieces(f, lo, hi, st):
        if u != lo:
            cuts.append(u)
        cur_start = u
        st.evals += 1
        cur = (Q * peval(f, u)) // D
        while True:
            # first i in (cur_start, v) with floor != cur; monotone so binary search
            st.evals += 1
            if (Q * peval(f, v - 1)) // D == cur:
                break
            L, Rr = cur_start, v - 1
            while Rr - L > 1:
                m = (L + Rr) // 2
                st.evals += 1
                if (Q * peval(f, m)) // D == cur:
                    L = m
                else:
                    Rr = m
            cuts.append(Rr)
            cur_start = Rr
            st.evals += 1
            cur = (Q * peval(f, Rr)) // D
    st.rowruns += len(cuts) + 1
    return cuts


# ---------- recursion ----------

def solve(b, rows, a, s, H, st, order=None):
    """rows: list of (e,p,w). returns Counter of key tuples."""
    Ds = [b ** (p + w) for (e, p, w) in rows]
    Qs = [b ** w for (e, p, w) in rows]
    base = [a, s]
    P0 = []
    for (e, p, w), D in zip(rows, Ds):
        c = [1]
        for _ in range(e):
            # multiply by (a + s j)
            n = [0] * (len(c) + 1)
            for k, ck in enumerate(c):
                n[k] += ck * a
                n[k + 1] += ck * s
            c = n
        P0.append([x % D for x in c])
    out = Counter()
    rec(b, rows, Ds, Qs, P0, [[] for _ in rows], 0, 1, H, out, st, (a, s))
    return out


def deg(c):
    c = trim(c)
    return len(c) - 1 if any(c) else -1


def rec(b, rows, Ds, Qs, Ps, Ts, off, step, N, out, st, aS):
    st.nodes += 1
    if st.check:
        check_node(rows, Ds, Ps, Ts, off, step, N, aS)
    # pick a row with nonconstant active part (fixed order: first such row)
    k = None
    for idx, P in enumerate(Ps):
        if len(trim(P)) >= 2:
            k = idx
            break
    if k is None:
        leaf(rows, Ds, Qs, Ps, Ts, N, out, st)
        return
    P = trim(Ps[k])
    d = len(P) - 1
    c = P[d]
    D = Ds[k]
    R, t = choose(c, d, D, N, st)
    rho = centered(c * t ** d, D)
    if st.stagelog is not None:
        st.stagelog.append((k, d, N, R, t))
    for x in range(t):
        m = (N - x + t - 1) // t  # number of samples in residue class x
        i0 = 0
        while i0 < m:
            ln = min(R, m - i0)
            u0 = x + t * i0
            nPs, nTs = [], []
            for r in range(len(rows)):
                Dr = Ds[r]
                nP = compose(trim(Ps[r]), u0, t)
                nT = [compose(T, u0, t) for T in Ts[r]]
                if r == k:
                    assert nP[d] == c * t ** d
                    nP[d] = 0
                    sv = [0] * (d + 1)
                    sv[d] = rho
                    nT.append(sv)
                nPs.append([v % Dr for v in nP])
                nTs.append(nT)
            rec(b, rows, Ds, Qs, nPs, nTs, off + step * u0, step * t, ln, out, st, aS)
            i0 += R


def leaf(rows, Ds, Qs, Ps, Ts, N, out, st):
    st.leaves += 1
    fs = []
    allcuts = set()
    for r in range(len(rows)):
        f = [Ps[r][0]] + [0, 0, 0]
        for T in Ts[r]:
            for kk, v in enumerate(T):
                f[kk] += v
        f = trim(f)
        fs.append(f)
        cuts = floor_cuts(f, Qs[r], Ds[r], 0, N, st)
        for cpt in cuts:
            allcuts.add(cpt)
        if st.check:
            e = rows[r][0]
            bound = 2 * e * Qs[r] + 2
            vals = {(Qs[r] * peval(f, i)) // Ds[r] for i in ([0, N - 1] + cuts)}
            st.maxrange = max(st.maxrange, (max(vals) - min(vals) + 1) / bound)
            st.maxrowruns = max(st.maxrowruns, (len(cuts) + 1) / bound)
    pts = [0] + sorted(allcuts) + [N]
    for q in range(len(pts) - 1):
        u, v = pts[q], pts[q + 1]
        if v <= u:
            continue
        key = tuple(((Qs[r] * peval(fs[r], u)) // Ds[r]) % Qs[r] for r in range(len(rows)))
        out[key] += v - u
        st.runs += 1


def check_node(rows, Ds, Ps, Ts, off, step, N, aS):
    """verify the invariant on a few samples: n^e == P + sum T (mod D), each |T| <= D."""
    a, s = aS
    import random
    samp = {0, N - 1, N // 2} | {random.randrange(N) for _ in range(3)}
    for i in samp:
        n = a + s * (off + step * i)
        for r, (e, p, w) in enumerate(rows):
            D = Ds[r]
            tot = peval(Ps[r], i) + sum(peval(T, i) for T in Ts[r])
            assert (n ** e - tot) % D == 0, ("congruence", r, i)
            for T in Ts[r]:
                assert abs(peval(T, i)) <= D, ("bound", r, i, peval(T, i), D)
            assert len(Ts[r]) <= e


def brute(b, rows, a, s, H):
    out = Counter()
    for j in range(H):
        n = a + s * j
        out[tuple((n ** e // b ** p) % b ** w for (e, p, w) in rows)] += 1
    return out


def dig(x, b, p):
    return (x // b ** p) % b
