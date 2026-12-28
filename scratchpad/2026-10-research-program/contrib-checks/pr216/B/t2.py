# Referee B, PR 216, test 2: search for a two-marker disjointness matrix (4 prefixes x 4 suffixes,
# JoinPasses exactly on disjoint supports, valid lists) at small bases, without and with the translated
# progression x = p^s h + p^(2s) t, y = Q^s eta (one h).  Usage: t2.py b [p Q h-limit]
import sys, os, itertools, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from pin import *

TYPES = [(), (1,), (2,), (1, 2)]


def disjoint(a, c):
    return not (set(a) & set(c))


def generic(b, rows, cols, cap=2_000_000):
    """Any 4x4 submatrix with pass pattern [A cap C empty]; returns list of found (rows, cols)."""
    P = {x: 0 for x in rows}
    Pc = {y: 0 for y in cols}
    ci = {y: i for i, y in enumerate(cols)}
    ri = {x: i for i, x in enumerate(rows)}
    npass = 0
    for x in rows:
        for y in cols:
            if JoinPasses(b, x, y):
                P[x] |= 1 << ci[y]
                Pc[y] |= 1 << ri[x]
                npass += 1
    allc = (1 << len(cols)) - 1
    allr = (1 << len(rows)) - 1
    bits = lambda m: [i for i in range(m.bit_length()) if m >> i & 1]
    found, visits = [], 0
    for x0 in rows:
        if bin(P[x0]).count("1") < 4:
            continue
        for y0 in bits(P[x0]):
            yy0 = cols[y0]
            if bin(Pc[yy0]).count("1") < 4:
                continue
            for y12 in bits(P[x0] & ~(1 << y0)):
                yy12 = cols[y12]
                # x12 passes y0, fails y12
                for x12 in bits(Pc[yy0] & ~Pc[yy12] & ~(1 << ri[x0])):
                    xx12 = rows[x12]
                    c1 = P[x0] & ~P[xx12] & ~(1 << y0) & ~(1 << y12)
                    for y1 in bits(c1):
                        for y2 in bits(c1 & ~(1 << y1)):
                            visits += 1
                            if visits > cap:
                                return npass, found, "cap"
                            yy1, yy2 = cols[y1], cols[y2]
                            a1 = Pc[yy0] & Pc[yy2] & ~Pc[yy1] & ~Pc[yy12]
                            a2 = Pc[yy0] & Pc[yy1] & ~Pc[yy2] & ~Pc[yy12]
                            if a1 and a2:
                                xx1, xx2 = rows[bits(a1)[0]], rows[bits(a2)[0]]
                                found.append(((rows[ri[x0]], xx1, xx2, xx12), (yy0, yy1, yy2, yy12)))
                                if len(found) >= 3:
                                    return npass, found, "ok"
    return npass, found, "exhausted"


def marker_search(b, rows, cols, iters=30, seed=1):
    """Marker-structured: markers a1,a2; type(x)=D(x) cap {a1,a2}, type(y)=E(y) cap {a1,a2};
    all 16 pairs: inA, D,E nodup, D cap E inside markers, window clear. Then pass <=> disjoint types."""
    s = rootLen(b) // 2
    Dx = {x: parts(b, x, 0)[1] for x in rows}
    Ey = {y: parts(b, 0, y)[0] for y in cols}
    rows = [x for x in rows if nodup(Dx[x])]
    cols = [y for y in cols if nodup(Ey[y])]
    res = []
    rnd = random.Random(seed)
    for a1, a2 in itertools.permutations(range(b), 2):
        mk = {a1: 1, a2: 2}
        tx = {}
        for x in rows:
            t = tuple(sorted(mk[a] for a in set(Dx[x]) & {a1, a2}))
            tx.setdefault(t, []).append(x)
        ty = {}
        for y in cols:
            t = tuple(sorted(mk[a] for a in set(Ey[y]) & {a1, a2}))
            ty.setdefault(t, []).append(y)
        if any(t not in tx or t not in ty for t in TYPES):
            continue
        ok_cache = {}

        def ok(x, y):
            k = (x, y)
            if k not in ok_cache:
                c = clauses(b, x, y)
                ok_cache[k] = (c["A"] and c["win"] and set(c["E"]) & set(c["D"]) <= {a1, a2})
            return ok_cache[k]
        for _ in range(iters):
            xs = [rnd.choice(tx[t]) for t in TYPES]
            # for these rows, find a column per type compatible with all four rows
            ys = []
            for t in TYPES:
                cand = [y for y in ty[t] if all(ok(x, y) for x in xs)]
                if not cand:
                    break
                ys.append(cand[0])
            if len(ys) == 4:
                M = [[int(JoinPasses(b, x, y)) for y in ys] for x in xs]
                want = [[int(disjoint(A, C)) for C in TYPES] for A in TYPES]
                res.append(((a1, a2), xs, ys, M == want, JoinInput(b, xs, ys)))
                break
        if len(res) >= 3:
            break
    return res


if __name__ == "__main__":
    b = int(sys.argv[1])
    L = rootLen(b); s = L // 2; B = b ** s
    if len(sys.argv) > 2:
        p, Q, hl = int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
        assert p * Q == b and Q % p != 0
        print(f"b={b} p={p} Q={Q} s={s} progression x=p^s h+p^(2s) t (band B/2<=x<B), y=Q^s eta")
        best = []
        for h in range(min(hl, p ** s)):
            rowsall = [p ** s * h + p ** (2 * s) * t for t in range(B // p ** (2 * s) + 1)]
            rowsall = [x for x in rowsall if B <= 2 * x < 2 * B]
            colsall = [Q ** s * e for e in range(p ** s)]
            for r in range(b - 1):
                rows = [x for x in rowsall if x % (b - 1) == r]
                cols = [y for y in colsall if (y + r) % (b - 1) == 0]
                if len(rows) >= 4 and len(cols) >= 4:
                    best.append((len(rows) * len(cols), h, r, rows, cols))
        best.sort(reverse=True)
        print("candidate (h, r) groups with >=4 rows and cols:", len(best))
        nfound = 0
        for _, h, r, rows, cols in best[:40]:
            res = marker_search(b, rows, cols, iters=20)
            np_, gen, st = generic(b, rows, cols, cap=300000)
            print(f"h={h} r={r} rows={len(rows)} cols={len(cols)} passes={np_} generic={st} found={len(gen)} marker={len(res)}")
            for g in gen[:1]:
                print("  generic", g)
            for m in res[:1]:
                print("  marker", m)
            nfound += len(gen) + len(res)
            if nfound >= 3:
                break
    else:
        rows = list(range(b ** (L - s - 1), b ** (L - s)))
        cols = list(range(B))
        print(f"b={b} L={L} s={s} rows={len(rows)} cols={len(cols)} (no progression)")
        np_, gen, st = generic(b, rows, cols)
        print("pass pairs", np_, "generic search", st, "found", len(gen))
        for g in gen:
            xs, ys = g
            print("  generic", g, "JoinInput", JoinInput(b, list(xs), list(ys)))
            for x in xs:
                print("    ", [int(JoinPasses(b, x, y)) for y in ys],
                      [clauses(b, x, y)["shared"] for y in ys])
        res = marker_search(b, rows, cols)
        for m in res:
            print("  marker", m)
            (a1, a2), xs, ys, okm, ji = m
            for x in xs:
                print("    ", [int(JoinPasses(b, x, y)) for y in ys], [clauses(b, x, y)["shared"] for y in ys],
                      "D", parts(b, x, 0)[1])
            for y in ys:
                print("     E", y, parts(b, 0, y)[0])
