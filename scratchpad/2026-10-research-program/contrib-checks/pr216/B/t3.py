# Referee B, PR 216, test 3: EXHAUSTIVE marker-structured two-marker search on given rows/cols.
# Usage: t3.py b mode [args]; mode "all" (b=20: every prefix, every suffix), "res" r-list (b=30: residue classes),
# "prog" p Q hmax (translated progression, one h at a time, every residue).
import sys, os, itertools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from pin import *

TYPES = [(1, 2), (1,), (2,), ()]


def bits(m):
    out = []
    while m:
        l = m & -m
        out.append(l.bit_length() - 1)
        m ^= l
    return out


def search(b, rows, cols, want=2, label=""):
    """Exhaustive over marker pairs: rows/cols typed by D cap {a1,a2} / E cap {a1,a2}; all 16 pairs must have
    inA, window clear of E and D, E and D nodup, shared letters inside the marker pair."""
    Dx = {x: parts(b, x, 0)[1] for x in rows}
    Ey = {y: parts(b, 0, y)[0] for y in cols}
    rows = [x for x in rows if nodup(Dx[x])]
    cols = [y for y in cols if nodup(Ey[y])]
    ri = {x: i for i, x in enumerate(rows)}
    good = {}            # (y) -> list of (row index, shared frozenset) with inA and window clear
    npairs = 0
    for y in cols:
        lst = []
        for x in rows:
            c = clauses(b, x, y)
            if c["A"] and c["win"]:
                sh = frozenset(c["shared"])
                if len(sh) <= 2:
                    lst.append((ri[x], sh))
            npairs += 1
        good[y] = lst
    gm = {}
    for y in cols:
        g = {}
        for i, sh in good[y]:
            g[sh] = g.get(sh, 0) | (1 << i)
        gm[y] = g
    found = []
    checked = 0
    for a1, a2 in itertools.combinations(range(b), 2):
        mk = {a1, a2}
        def typ(S):
            return tuple(sorted(({a1: 1, a2: 2}[a]) for a in set(S) & mk))
        rowtype = {t: 0 for t in TYPES}
        for x in rows:
            rowtype[typ(Dx[x])] |= 1 << ri[x]
        coltype = {t: [] for t in TYPES}
        for y in cols:
            coltype[typ(Ey[y])].append(y)
        if any(rowtype[t] == 0 or not coltype[t] for t in TYPES):
            continue
        nb = {}
        e0, e1, e2, e12 = frozenset(), frozenset({a1}), frozenset({a2}), frozenset({a1, a2})
        for t in TYPES:
            for y in coltype[t]:
                g = gm[y]
                nb[y] = g.get(e0, 0) | g.get(e1, 0) | g.get(e2, 0) | g.get(e12, 0)
        checked += 1
        def dfs(k, inter, chosen):
            if any(inter & rowtype[t] == 0 for t in TYPES):
                return None
            if k == 4:
                return chosen
            for y in coltype[TYPES[k]]:
                r = dfs(k + 1, inter & nb[y], chosen + [y])
                if r:
                    return r
            return None
        r = dfs(0, (1 << len(rows)) - 1, [])
        if r:
            ys = r[::-1]                      # order (), (1,), (2,), (1,2)
            inter = (1 << len(rows)) - 1
            for y in ys:
                inter &= nb[y]
            xs = [rows[bits(inter & rowtype[t])[0]] for t in TYPES[::-1]]
            M = [[int(JoinPasses(b, x, y)) for y in ys] for x in xs]
            found.append(((a1, a2), xs, ys, M, JoinInput(b, xs, ys)))
            if len(found) >= want:
                break
    print(f"{label} rows={len(rows)} cols={len(cols)} pairs={npairs} marker pairs with all 8 types={checked} found={len(found)}")
    for f in found:
        print("   markers", f[0], "X", f[1], "Y", f[2], "matrix", f[3], "JoinInput", f[4])
        for x in f[1]:
            print("     D", x, Dx[x], [clauses(b, x, y)["shared"] for y in f[2]])
        for y in f[2]:
            print("     E", y, Ey[y], "W", [joinWindow(b, x, y) for x in f[1]])
    return found


if __name__ == "__main__":
    b = int(sys.argv[1]); mode = sys.argv[2]
    L = rootLen(b); s = L // 2; B = b ** s
    if mode == "all":
        search(b, list(range(b ** (s - 1), B)), list(range(B)), label=f"b={b} all")
    elif mode == "res":
        for r in map(int, sys.argv[3].split(",")):
            rows = [x for x in range(b ** (s - 1), B) if x % (b - 1) == r and 2 * x >= B]
            cols = [y for y in range(B) if (y + r) % (b - 1) == 0]
            search(b, rows, cols, want=1, label=f"b={b} residue x={r} y={-r % (b - 1)} band")
    elif mode == "prog":
        p, Q, hmax = int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5])
        rlist = None if len(sys.argv) < 7 else set(map(int, sys.argv[6].split(",")))
        tot = 0
        for h in range(min(hmax, p ** s)):
            rowsall = [p ** s * h + p ** (2 * s) * t for t in range(B // p ** (2 * s) + 2)]
            rowsall = [x for x in rowsall if B <= 2 * x < 2 * B]
            colsall = [Q ** s * e for e in range(p ** s)]
            for r in range(b - 1):
                if rlist is not None and r not in rlist:
                    continue
                rows = [x for x in rowsall if x % (b - 1) == r]
                cols = [y for y in colsall if (y + r) % (b - 1) == 0]
                if len(rows) >= 4 and len(cols) >= 4:
                    f = search(b, rows, cols, want=1, label=f"b={b} p={p} Q={Q} h={h} r={r}")
                    tot += len(f)
        print("total found", tot)
