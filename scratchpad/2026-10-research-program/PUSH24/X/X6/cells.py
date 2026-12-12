"""X6: top certificates on output-cell pieces vs digit prefixes (exact, small bases).

Usage: python3 -I cells.py b [b ...]
For every shape (t, k) with t + k > L (overlap o = t + k - L >= 1), and every top
refinement mode, counts top entries (prefixes or pieces), bottom entries and
pairs touched = #n in the field with live top piece, live bottom residue, and
n mod (b-1) a root of n^2 + n^3 = b(b-1)/2. Pairs are counted exactly per piece
by bisection on bottom residues grouped by (overlap digits, class).
Modes:
  plain   : top entry = digit prefix interval (production)
  cellR   : split each live prefix at the cell boundaries of output positions
            q = max(k, j - R) of n^2 and n^3 (j = lowest certified position)
  capC    : like cell1, but only split a prefix when it yields <= C pieces
Sanity: per-n brute force at small bases (pairs and nice numbers).
"""
import sys
from bisect import bisect_left
from math import isqrt


def icbrt(x):
    r = int(round(x ** (1 / 3))) if x < 1 << 60 else int(x ** (1 / 3))
    while r ** 3 > x:
        r -= 1
    while (r + 1) ** 3 <= x:
        r += 1
    return r


def ndig(x, b):
    c = 0
    while x:
        x //= b
        c += 1
    return c


def field(b):
    # smallest n with len(n^2)+len(n^3) >= b, and first n with > b
    def f(n):
        return ndig(n * n, b) + ndig(n ** 3, b)
    lo, hi = 1, 1
    while f(hi) < b:
        hi *= 2
    # first n with f(n) >= b
    a, c = 1, hi
    while a < c:
        m = (a + c) // 2
        if f(m) >= b:
            c = m
        else:
            a = m + 1
    start = a
    if f(start) != b:
        return None
    a, c = start, hi * 4
    while f(c) <= b:
        c *= 2
    while a < c:
        m = (a + c) // 2
        if f(m) > b:
            c = m
        else:
            a = m + 1
    return start, a  # [start, a)


def digits_from(x, j, b):
    """digits of x at positions >= j, as a list."""
    x //= b ** j
    out = []
    while x:
        out.append(x % b)
        x //= b
    return out


def cert(u, w, k, b):
    """certified (positions >= k) digits common to all n in [u, w]: (mask, ok, j2, j3)."""
    mask = 0
    ok = True
    js = []
    for e in (2, 3):
        x, y = u ** e, w ** e
        j = k
        bj = b ** k
        while x // bj != y // bj:
            j += 1
            bj *= b
        js.append(j)
        for d in digits_from(x, j, b):
            bit = 1 << d
            if mask & bit:
                ok = False
            mask |= bit
    return mask, ok, js[0], js[1]


def breakpoints(u, w, q, e, b):
    """n in (u, w] where floor(n^e / b^q) changes."""
    bq = b ** q
    c0 = u ** e // bq
    c1 = w ** e // bq
    pts = []
    for c in range(c0 + 1, c1 + 1):
        t = c * bq
        r = isqrt(t - 1) + 1 if e == 2 else icbrt(t - 1) + 1
        pts.append(r)
    return pts


def run(b, brute):
    fr = field(b)
    if fr is None:
        print(f"b={b}: no field")
        return
    lo, hi = fr
    L = ndig(lo, b)
    assert ndig(hi - 1, b) == L
    m1 = b - 1
    T = b * (b - 1) // 2
    roots = [r for r in range(m1) if (r * r + r ** 3 - T) % m1 == 0]
    print(f"b={b} L={L} field=[{lo},{hi}) size={hi-lo} roots={roots}")
    if not roots:
        return
    results = []
    # top tree: evaluated nodes per depth (children of live parents), live prefixes per depth
    # certification at a node uses positions >= k, so it depends on k; computed per k below.
    def top_tree(k):
        live = {0: [0]}
        evals = {0: 0}
        for d in range(1, L):
            bf = b ** (L - d)
            ev = 0
            nl = []
            for Pp in live[d - 1]:
                for c in range(b):
                    P = Pp * b + c
                    u = max(lo, P * bf)
                    w = min(hi - 1, P * bf + bf - 1)
                    if u > w:
                        continue
                    ev += 1
                    if cert(u, w, k, b)[1]:
                        nl.append(P)
            live[d] = nl
            evals[d] = ev
        return live, evals
    def bot_evals(k):
        tot = 0
        cur = [0]
        for d in range(1, k + 1):
            bd = b ** d
            nxt = []
            for r0 in cur:
                for c in range(b):
                    r = r0 + c * b ** (d - 1)
                    tot += 1
                    s2, c3 = r * r % bd, r ** 3 % bd
                    ds = []
                    for x in (s2, c3):
                        for _ in range(d):
                            ds.append(x % b); x //= b
                    if len(set(ds)) == 2 * d:
                        nxt.append(r)
            cur = nxt
        return tot
    for k in range(1, L):
        bk = b ** k
        # bottom residues
        bot = {}
        nbot = 0
        for r in range(bk):
            s, c = r * r % bk, r ** 3 % bk
            mask = 0
            ok = True
            for x in (s, c):
                for _ in range(k):
                    bit = 1 << (x % b)
                    if mask & bit:
                        ok = False
                        break
                    mask |= bit
                    x //= b
                if not ok:
                    break
            if ok:
                nbot += 1
                bot[r] = mask
        live, evals = top_tree(k)
        bcost = bot_evals(k)
        for t in range(1, L):
            if t + k <= L or t + k > L + 2:
                continue
            tcost = sum(evals[d] for d in range(1, t + 1))
            f0 = L - t
            bf = b ** f0
            ov = k - f0  # overlap digits
            bo = b ** ov
            # group bottom by (high part o = r // bf, class of m = r % bf mod m1)
            grp = {}
            for r in bot:
                o, m = divmod(r, bf)
                grp.setdefault((o, m % m1), []).append(m)
            for v in grp.values():
                v.sort()

            def count(P, a, z):
                """#n in [P*bf + a, P*bf + z) (m in [a, z)) with live bottom and root class."""
                o = P % bo
                tot = 0
                for rt in roots:
                    cls = (rt - P) % m1
                    lst = grp.get((o, cls))
                    if lst:
                        tot += bisect_left(lst, z) - bisect_left(lst, a)
                return tot

            P0, P1 = lo // bf, (hi - 1) // bf
            stats = {}
            modes = ["plain", "cell1", "cell2", "cap2", "cap3"]
            for md in modes:
                stats[md] = [0, 0]  # entries, pairs
            for P in live[t]:
                u = max(lo, P * bf)
                w = min(hi - 1, P * bf + bf - 1)
                mask, ok, j2, j3 = cert(u, w, k, b)
                assert ok
                full = count(P, u - P * bf, w - P * bf + 1)
                stats["plain"][0] += 1
                stats["plain"][1] += full
                for md in modes[1:]:
                    R = int(md[-1]) if md.startswith("cell") else 1
                    pts = set()
                    for e, j in ((2, j2), (3, j3)):
                        q = max(k, j - R)
                        if q < j:
                            pts.update(breakpoints(u, w, q, e, b))
                    pts = sorted(p for p in pts if u < p <= w)
                    npieces = len(pts) + 1
                    if md.startswith("cap") and npieces > int(md[-1]):
                        stats[md][1] += full
                        continue
                    edges = [u] + pts + [w + 1]
                    for a, z in zip(edges, edges[1:]):
                        stats[md][0] += 1  # each piece costs one evaluation (extra over plain)
                        _, pok, _, _ = cert(a, z - 1, k, b)
                        if pok:
                            stats[md][1] += count(P, a - P * bf, z - P * bf)
            for md in modes:
                stats[md][0] += tcost  # tree cost; pieces are extra
            stats["plain"][0] = tcost
            results.append((t, k, bcost, stats))
            s = stats
            line = f"  t={t} k={k} o={ov} bot={nbot} botcost={bcost} topcost={tcost} livetop={len(live[t])}"
            for md in modes:
                line += f" | {md}: top={s[md][0]} pairs={s[md][1]}"
            print(line)
            if brute and k == 2:
                # per-n check of the plain count
                cnt = 0
                liveset = set(live[t])
                nice = []
                for n in range(lo, hi):
                    if n % m1 not in roots or (n % bk) not in bot:
                        continue
                    P = n // bf
                    u = max(lo, P * bf)
                    w = min(hi - 1, P * bf + bf - 1)
                    if P in liveset:
                        cnt += 1
                    ds = digits_from(n * n, 0, b) + digits_from(n ** 3, 0, b)
                    if len(set(ds)) == b:
                        nice.append(n)
                print(f"  brute plain pairs t={t} k={k}: {cnt} (expect {s['plain'][1]}), nice={nice}")
                assert cnt == s["plain"][1]
    # summary: best total cost per mode, w in {1, 1/64}
    for wgt in (1.0, 1 / 64):
        best = {}
        for t, k, nbot, s in results:
            for md, (ntop, pr) in s.items():
                c = ntop + nbot + wgt * pr
                if md not in best or c < best[md][0]:
                    best[md] = (c, t, k, pr)
        bp = best["plain"]
        out = f"  w={wgt:.4f} best plain {bp[0]:.0f} (t={bp[1]},k={bp[2]})"
        for md in best:
            if md != "plain":
                out += f" | {md}/plain={best[md][0]/bp[0]:.3f} (t={best[md][1]},k={best[md][2]})"
        print(out)
    # pair-term ratios at each shape
    for t, k, nbot, s in results:
        pp = s["plain"][1]
        if pp:
            print(f"  pair ratio t={t} k={k} plainpairs={pp}: " + " ".join(
                f"{md}={pp/max(1,s[md][1]):.3f}(topcost x{s[md][0]/max(1,s['plain'][0]):.2f})" for md in s if md != "plain"))


if __name__ == "__main__":
    for a in sys.argv[1:]:
        b = int(a)
        run(b, brute=b <= 16)
        sys.stdout.flush()
