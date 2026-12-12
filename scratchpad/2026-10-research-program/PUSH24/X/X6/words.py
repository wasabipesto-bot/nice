"""X6, second experiment: exchange rate and word-level effect of cell pieces.

Usage: python3 -I words.py b [b ...]
For each shape (t, k), t, k <= L-1, t + k in {L+1, L+2}:
  - live tops, pairs touched (plain), pairs touched with cell1 pieces (dead pieces excised),
  - F  = pieces per live top, Fd = dead runs per live top (cost if only dead runs are excised),
  - pair ratio G = plain / cell1,
  - word touches: tops grouped by key (P mod b^ov) in production order, chunks of C consecutive tops;
    a (chunk, bottom entry) touch counts if any top of the chunk probes that entry. Ratio plain / cell1.
Also prints the plain shape (t+1, k) pairs and top cost so cell1 can be compared with plain deepening.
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
    def f(n):
        return ndig(n * n, b) + ndig(n ** 3, b)
    hi = 1
    while f(hi) < b:
        hi *= 2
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
    return start, a


def digits_from(x, j, b):
    x //= b ** j
    out = []
    while x:
        out.append(x % b)
        x //= b
    return out


def cert(u, w, k, b):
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
    bq = b ** q
    c0 = u ** e // bq
    c1 = w ** e // bq
    pts = []
    for c in range(c0 + 1, c1 + 1):
        t = c * bq
        pts.append(isqrt(t - 1) + 1 if e == 2 else icbrt(t - 1) + 1)
    return pts


def run(b):
    fr = field(b)
    if fr is None:
        return
    lo, hi = fr
    L = ndig(lo, b)
    m1 = b - 1
    T = b * (b - 1) // 2
    roots = [r for r in range(m1) if (r * r + r ** 3 - T) % m1 == 0]
    print(f"b={b} L={L} field size={hi-lo} roots={len(roots)}")
    if not roots or L < 4:
        return
    for k in range(1, L):
        bk = b ** k
        bot = set()
        for r in range(bk):
            ds = []
            for x in (r * r % bk, r ** 3 % bk):
                for _ in range(k):
                    ds.append(x % b)
                    x //= b
            if len(set(ds)) == 2 * k:
                bot.add(r)
        # live tops per depth
        live = {0: [0]}
        tc = {0: 0}
        for d in range(1, L):
            bf = b ** (L - d)
            nl = []
            ev = 0
            for Pp in live[d - 1]:
                for c in range(b):
                    P = Pp * b + c
                    u, w = max(lo, P * bf), min(hi - 1, P * bf + bf - 1)
                    if u > w:
                        continue
                    ev += 1
                    if cert(u, w, k, b)[1]:
                        nl.append(P)
            live[d] = nl
            tc[d] = tc[d - 1] + ev
        for t in range(1, L):
            if t + k <= L or t + k > L + 2:
                continue
            f0 = L - t
            bf = b ** f0
            ov = k - f0
            bo = b ** ov
            grp = {}
            for r in bot:
                o, m = divmod(r, bf)
                grp.setdefault((o, m % m1), []).append(m)
            for v in grp.values():
                v.sort()

            def entries(P, a, z):
                """bottom entries (as r) probed by top P for m in [a, z)."""
                o = P % bo
                out = []
                for rt in roots:
                    cl = (rt - P) % m1
                    lst = grp.get((o, cl))
                    if lst:
                        i, j = bisect_left(lst, a), bisect_left(lst, z)
                        out.extend((o, cl, x) for x in range(i, j))
                return out

            plain_sets = {}
            cell_sets = {}
            npieces = 0
            ndead = 0
            pc_sum = 0
            pred = 0.0
            norefine = 0
            digkept = 0
            for P in live[t]:
                u, w = max(lo, P * bf), min(hi - 1, P * bf + bf - 1)
                msk, ok, j2, j3 = cert(u, w, k, b)
                plain_sets[P] = entries(P, u - P * bf, w - P * bf + 1)
                c = bin(msk).count("1")
                pc_sum += c
                nnew = (j2 > k) + (j3 > k)
                if nnew == 0:
                    norefine += 1
                sv = 1.0
                for i in range(nnew):
                    sv *= max(0.0, 1 - (c + i) / b)
                pred += len(plain_sets[P]) * sv
                pts = set()
                for e, j in ((2, j2), (3, j3)):
                    q = max(k, j - 1)
                    if q < j:
                        pts.update(breakpoints(u, w, q, e, b))
                pts = sorted(p for p in pts if u < p <= w)
                edges = [u] + pts + [w + 1]
                keep = []
                prev_dead = False
                # digit-resolution excision: digit value d of m at position f0-1 is excised only if
                # its whole sub-interval lies in dead pieces
                bsub = b ** (f0 - 1)
                deadsub = set()
                livesub = set()
                for a, z in zip(edges, edges[1:]):
                    da, dz = (a - P * bf) // bsub, (z - 1 - P * bf) // bsub
                    tgt = livesub if cert(a, z - 1, k, b)[1] else deadsub
                    tgt.update(range(da, dz + 1))
                ex = deadsub - livesub
                dig_keep = [e for e in plain_sets[P] if True]
                for a, z in zip(edges, edges[1:]):
                    npieces += 1
                    if cert(a, z - 1, k, b)[1]:
                        keep.extend(entries(P, a - P * bf, z - P * bf))
                        prev_dead = False
                    else:
                        if not prev_dead:
                            ndead += 1
                        prev_dead = True
                cell_sets[P] = keep
                # count plain entries whose m-digit at f0-1 is not excised
                o = P % bo
                for rt in roots:
                    cl = (rt - P) % m1
                    lst = grp.get((o, cl))
                    if lst:
                        i, j = bisect_left(lst, u - P * bf), bisect_left(lst, w - P * bf + 1)
                        digkept += sum(1 for m in lst[i:j] if m // bsub not in ex)
            nl = max(1, len(live[t]))
            pp = sum(len(v) for v in plain_sets.values())
            pc = sum(len(v) for v in cell_sets.values())
            line = (f"  t={t} k={k} ov={ov} livetops={len(live[t])} topcost={tc[t]} bot={len(bot)} "
                    f"pairs plain={pp} cell1={pc} G={pp/max(1,pc):.3f} F={npieces/nl:.2f} Fd={ndead/nl:.2f} "
                    f"pairs/top={pp/nl:.1f} meancert={pc_sum/nl:.2f} G_model={pp/max(1e-9,pred):.3f} G_digitres={pp/max(1,digkept):.3f} norefine={norefine/nl:.3f}")
            if t + 1 < L:
                # plain deepening by one digit at the same k (pairs counted directly)
                bf1 = b ** (f0 - 1)
                pd = 0
                for P in live[t + 1]:
                    u, w = max(lo, P * bf1), min(hi - 1, P * bf1 + bf1 - 1)
                    for n in range(u, w + 1, 1) if False else []:
                        pass
                # count via n-ranges: n in [u, w] with n mod bk in bot and class root
                rootset = set(roots)
                for P in live[t + 1]:
                    u, w = max(lo, P * bf1), min(hi - 1, P * bf1 + bf1 - 1)
                    Pt = P // b
                    a, z = u - Pt * bf, w - Pt * bf + 1
                    pd += len(entries(Pt, a, z))
                line += f" | plain t+1: topcost={tc[t+1]} pairs={pd} G={pp/max(1,pd):.3f}"
            print(line)
            # word touches by key group, chunks of C consecutive tops
            bykey = {}
            for P in live[t]:
                bykey.setdefault(P % bo, []).append(P)
            gs = [len(v) for v in bykey.values()]
            out = f"    key groups={len(gs)} mean tops/group={sum(gs)/max(1,len(gs)):.1f}"
            for W in (8, 64):
                bp = sum(len({(o, cl, x // W) for (o, cl, x) in plain_sets[P]}) for P in plain_sets)
                bc = sum(len({(o, cl, x // W) for (o, cl, x) in cell_sets[P]}) for P in cell_sets)
                out += f" | bottom-major W={W}: words plain/cell1={bp/max(1,bc):.3f}"
            for C in (1, 8, 64):
                wp = wc = 0
                for v in bykey.values():
                    for i in range(0, len(v), C):
                        ch = v[i:i + C]
                        wp += len(set().union(*(plain_sets[P] for P in ch)))
                        wc += len(set().union(*(cell_sets[P] for P in ch)))
                out += f" | C={C}: word touches plain/cell1={wp/max(1,wc):.3f}"
            print(out)
            sys.stdout.flush()


if __name__ == "__main__":
    for a in sys.argv[1:]:
        run(int(a))
