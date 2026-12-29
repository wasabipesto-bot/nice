"""Referee B, PR 228: exact rebuild of both sides of identify_draw from the RECORDED definitions
(C4.36 section 2 and 3.4), plus a literal transcription of the Lean definitions, plus mutants.
Standard library only; exact rationals.  Usage: python3 draw228.py <part>
"""
import sys
from fractions import Fraction as Fr

LIMIT = 2_500_000  # largest enumeration allowed (roots x offset pairs, or draw leaves)


def need(n, what):
    if n > LIMIT:
        raise SystemExit("size limit: %s = %d > %d" % (what, n, LIMIT))


def pairs_digits(V2, V3, b, n):
    out = []
    for t in range(n):
        out.append((V2 // b**t) % b)
        out.append((V3 // b**t) % b)
    return tuple(out)


def avail(p, s, zero_p=False):
    return p if (s != 0 or zero_p) else p - 1


def weight(path, p, R, cap=None):
    """O section 2: zero on a zero letter, a repeat, or a bin count above floor(p/2)."""
    cap = p // 2 if cap is None else cap
    seen, cnt = set(), {}
    for d in path:
        if d == 0 or d in seen:
            return Fr(0)
        seen.add(d)
        cnt[d % R] = cnt.get(d % R, 0) + 1
    w = Fr(1)
    for s, q in cnt.items():
        if q > cap:
            return Fr(0)
        m, ff = avail(p, s), 1
        for u in range(q):
            ff *= m - u
        w *= Fr(p**q, ff)
    return w


def rep(p, R, i, c, e, y):
    return R**i * ((c * pow(y, e, p**i)) % p**i)


def inv_c(p, R, i):
    return pow(R**i, -1, p**i)


# ---------------- left side: original roots at depth i, both upper words refreshed ----------------
def lhs(p, R, a0, r, m, k, same_offset=False, refresh=True):
    b, i, l = p * R, r + m, m - k
    c = inv_c(p, R, i)
    nroots, noff = p**(i - 1), (p**l if same_offset else p**(2 * l)) if refresh else 1
    need(nroots * noff, "roots*offsets")
    out = {}
    tot = Fr(1, nroots * noff)
    for h in range(nroots):
        y = a0 + p * h
        V = [rep(p, R, i, c, e, y) for e in (2, 3)]
        low = [v % b**r for v in V]
        w = [v // b**r for v in V]
        offs = [(0, 0)] if not refresh else (
            [(a, a) for a in range(p**l)] if same_offset else
            [(a, a3) for a in range(p**l) for a3 in range(p**l)])
        for a2, a3 in offs:
            w2 = (w[0] + b**k * R**l * a2) % b**m
            w3 = (w[1] + b**k * R**l * a3) % b**m
            path = pairs_digits(low[0], low[1], b, r) + pairs_digits(w2, w3, b, m)
            wt = weight(path, p, R)
            if wt:
                out[path] = out.get(path, 0) + wt * tot
    return out


# ---------------- right side, my construction from O section 3.4 ----------------
def rhs(p, R, a0, i, j, mut=frozenset(), stats=None):
    """Roots at depth j with their own inverse R^l c; draw l pairs letter by letter."""
    b, l = p * R, i - j
    c = inv_c(p, R, i)
    cj = (c % p**j) if "inverse_c" in mut else (R**l * c) % p**j
    cap = p // 2 + (1 if "cap_up" in mut else 0) - (1 if "cap_down" in mut else 0)
    nroots = p**(j - 1)
    need(nroots * (p * R)**(2 * l) // max(1, R**(2 * l)), "roots*draw leaves")
    out = {}
    st = dict(stops=0, partial=0, undefined=0) if stats is None else stats
    for h in range(nroots):
        y = a0 + p * h
        V = [rep(p, R, j, cj, e, y) for e in (2, 3)]
        pre = pairs_digits(V[0], V[1], b, j)
        Mj = weight(pre, p, R)
        if Mj == 0:
            continue
        acc = {}

        def rec(P, path, mass, t):
            if t == l:
                if "nokill" in mut and weight(path, p, R) == 0:
                    return  # survival indicator
                acc[path] = acc.get(path, 0) + mass
                return
            # square letter, then cube letter (or the reverse under the mutant)
            order = (1, 0) if "cube_first" in mut else (0, 1)
            # expand the two letters of position j+t
            def letter(ei, P, path, mass, hist_for_odds):
                pos = j + t
                src = P[0] if ("wrong_word" in mut and ei == 1) else P[ei]
                cands = [d for d in range(b) if (src + b**pos * d) % R**(pos + 1) == 0]
                assert len(cands) == p and len({d % R for d in cands}) == 1, "bin"
                s = cands[0] % R
                hist = hist_for_odds
                q = sum(1 for d in hist if d % R == s)
                if "no_delete" in mut:
                    rem = [d for d in cands if d != 0 and d not in pre]
                    q0 = sum(1 for d in pre if d % R == s)
                    qq = q0
                else:
                    rem = [d for d in cands if d != 0 and d not in hist]
                    qq = q
                if "zero_p" not in mut and "no_delete" not in mut:
                    assert len(rem) == avail(p, s) - q, "remaining count"
                if "nokill" not in mut and q >= cap:
                    st["stops"] += 1
                    return []
                if not rem:
                    st["undefined"] += 1
                    return []
                den = (avail(p, s, True) - qq) if "zero_p" in mut else (
                    avail(p, s) - qq if "no_delete" in mut else len(rem))
                return [(d, mass * Fr(1, den)) for d in rem]
            first, second = order
            for d1, m1 in letter(first, P, path, mass, path):
                hist2 = path if "stale" in mut else path + (d1,)
                for d2, m2 in letter(second, P, path, m1, hist2):
                    dd = [None, None]
                    dd[first], dd[second] = d1, d2
                    P2 = (P[0] + b**(j + t) * dd[0], P[1] + b**(j + t) * dd[1])
                    rec(P2, path + (dd[0], dd[1]), m2, t + 1)

        rec((V[0], V[1]), pre, Mj, 0)
        surv = sum(acc.values()) / Mj if acc else Fr(0)
        if 0 < surv < 1:
            st["partial"] += 1
        if "renorm" in mut and surv > 0:
            acc = {k_: v / surv for k_, v in acc.items()}
        for k_, v in acc.items():
            out[k_] = out.get(k_, 0) + v / nroots
    return out, st


# ---------------- right side, literal transcription of the Lean definitions ----------------
def lean_drawn(p, R, a0, r, m, k):
    """drawn p R r m k c a0: short integer root, words at depth r+m with c, mass on 2(r+k)
    letters, then draw (m-k) k via shift by b^k R^(m-k) a, a < p, odds / factor."""
    b, i = p * R, r + m
    c = inv_c(p, R, i)
    l = m - k
    nroots = p**(r + k - 1)
    need(nroots * p**(2 * l), "lean draw leaves")

    def lweight(mm, q):  # Weights.lean
        if q <= p // 2:
            ff = 1
            for u in range(q):
                ff *= mm - u
            return Fr(p**q, ff)
        return Fr(0)

    def mass(path, n):
        d = path[:n]
        for jj in range(n):
            if d[jj] == 0 or d[jj] in d[:jj]:
                return Fr(0)
        w = Fr(1)
        for s in range(R):
            w *= lweight(avail(p, s), sum(1 for x in d if x % R == s))
        return w

    def factor(mm, q):
        return Fr(p, mm - q) if q < p // 2 else Fr(0)

    def odds(path, n, x):
        if x == 0 or x in path[:n]:
            return Fr(0)
        s = x % R
        return factor(avail(p, s), sum(1 for z in path[:n] if z % R == s))

    def mkpath(xlow, w):
        return xlow + pairs_digits(w[0], w[1], b, m)

    out = {}
    for h in range(nroots):
        y = a0 + p * h
        V = [rep(p, R, i, c, e, y) for e in (2, 3)]
        xlow = pairs_digits(V[0] % b**r, V[1] % b**r, b, r)
        w0 = (V[0] // b**r, V[1] // b**r)
        M = mass(mkpath(xlow, w0), 2 * r + 2 * k)
        if M == 0:
            continue

        def draw(ll, kk, w, wt):
            if ll == 0:
                pth = mkpath(xlow, w)
                out[pth] = out.get(pth, 0) + wt
                return
            for a in range(p):
                for bb in range(p):
                    v = ((w[0] + b**kk * R**(m - kk) * a) % b**m,
                         (w[1] + b**kk * R**(m - kk) * bb) % b**m)
                    pth = mkpath(xlow, v)
                    n = 2 * r + 2 * kk
                    ch = odds(pth, n, pth[n]) * odds(pth, n + 1, pth[n + 1])
                    if ch:
                        draw(ll - 1, kk + 1, v, wt * ch / (p * p))

        draw(l, k, w0, M / nroots)
    return out


def same(A, B):
    keys = set(A) | set(B)
    bad = [x for x in keys if A.get(x, 0) != B.get(x, 0)]
    return len(bad), len(keys)


def total(A):
    return sum(A.values(), Fr(0))


def show(x):
    return str(x)


# ---------------- tests (fixed_gap, timed_gap) ----------------
def left_at(path, h, i):
    """S_h: nonzero letters not used in the first min(h, i) pairs (my reading of C4.44)."""
    used = set(path[:2 * min(h, i)])
    return lambda d: d != 0 and d not in used


def respects(path, r, tup, due):
    """C4.46 respects on the lower part (d = 0) and on the upper part (d = r)."""
    low, up = path[:2 * r], path[2 * r:]
    for d, dl in zip(tup, due):
        if d == 0:
            return False
        if any(low[jj] == d for jj in range(len(low)) if jj // 2 < dl):
            return False
        if any(up[jj] == d for jj in range(len(up)) if r + jj // 2 < dl):
            return False
    return True


def paired_U(path, p, R, U):
    if any(d in U for d in path):
        return Fr(0)
    return weight(path, p, R)
