#!/usr/bin/env python3
"""Compare this recount's logs with the published numbers.  Run from REVERIFY/c89/:
  python3 -I compare.py
Reads run_*.log (my S/R/X lines), pub_*.txt (published per-chunk numbers, from sample.py),
published/ lists (roots_b*.txt, hits_b*.txt copied from DAN12/C8/runs and CUBE/runs)."""
import os


def slines(fn):
    out = []
    if not os.path.exists(fn):
        return out
    for l in open(fn):
        p = l.split()
        if p and p[0] == "S":
            out.append([int(x) for x in p[1:-1]] + [float(p[-1])])
    return out


def events(fn, tag):
    ev = []
    if os.path.exists(fn):
        for l in open(fn):
            p = l.split()
            if p and p[0] == tag:
                ev.append((int(p[1]), int(p[2])))
    return ev


def listed(fn):
    return [tuple(int(x) for x in l.split()) for l in open(fn) if l.strip()]


cpu_total = 0.0


def full_pb(b, logfn, expect_cand):
    global cpu_total
    S = slines(logfn)
    cpu = sum(s[-1] for s in S); cpu_total += cpu
    cand = sum(s[3] for s in S)
    lev = [sum(s[5 + j] for s in S) for j in range(16)]
    R = events(logfn, "R")
    pub = listed(f"published/roots_b{b}.txt")
    mine = set(R); theirs = set((n, l) for n, l in pub)
    print(f"pb b={b}: segments={len(S)} candidates={cand:,} (exact {expect_cand:,}, "
          f"{'complete' if cand == expect_cand else 'PARTIAL'}) cpu={cpu:.0f}s")
    while lev and lev[-1] == 0:
        lev = lev[:-1]
    print("   Q_j mine (j = 0, 1, ...):", ", ".join(f"{x:,}" for x in lev))
    print(f"   level-0/1 roots: mine {len(mine)}, published {len(theirs)}, only mine {len(mine - theirs)}, "
          f"only published {len(theirs - mine)}")
    return lev, mine, theirs


def sampled(name, logfn, kind, b):
    global cpu_total
    S = {(s[0], s[1]): s for s in slines(logfn)}
    cpu = sum(s[-1] for s in S.values()); cpu_total += cpu
    pub = {}
    for l in open(f"pub_{name}.txt"):
        p = l.split()
        kv = dict(x.split("=") for x in p[2:])
        pub[(int(p[0]), int(p[1]))] = kv
    done = [k for k in pub if k in S]
    diffs = 0
    agg_m = None; agg_p = None
    for k in sorted(done):
        s = S[k]
        if kind == "pb":
            m = [s[4]] + s[5:5 + 16]
            p = [int(pub[k]["pb"])] + [int(x) for x in pub[k]["lev"].split(",")]
            p += [0] * (len(m) - len(p))
        else:
            m = s[4:8]
            p = [int(pub[k][x]) for x in ("exact", "rep0", "repmax", "repother")]
        agg_m = m if agg_m is None else [a + c for a, c in zip(agg_m, m)]
        agg_p = p if agg_p is None else [a + c for a, c in zip(agg_p, p)]
        if m != p:
            diffs += 1
            print(f"   DIFF {name} chunk n0={k[0]}: mine {m} published {p}")
    # event lists inside the sampled chunks
    tag = "R" if kind == "pb" else "X"
    mine_ev = set(events(logfn, tag))
    lst = listed(f"published/{'roots' if kind == 'pb' else 'hits'}_b{b}.txt")
    inside = set()
    for n, c in lst:
        for (n0, cnt) in done:
            if n0 <= n <= n0 + (cnt - 1) * (b - 1) and (n - n0) % (b - 1) == 0:
                inside.add((n, c))
    mine_cmp = set(e for e in mine_ev if (kind == "pb") or e[1] in (0, 1, 2))
    print(f"{name}: chunks done {len(done)}/{len(pub)}, candidates {sum(k[1] for k in done):,}, cpu={cpu:.0f}s, "
          f"chunks differing: {diffs}")
    print(f"   summed mine:      {agg_m}")
    print(f"   summed published: {agg_p}")
    print(f"   listed events in these chunks: published {len(inside)}, mine {len(mine_cmp)}, "
          f"only mine {sorted(mine_cmp - inside)[:10]}, only published {sorted(inside - mine_cmp)[:10]}")


if __name__ == "__main__":
    full_pb(24, "run_pb24.log", 7617937806)
    full_pb(26, "run_pb26.log", 68478897012)
    sampled("c8b30", "run_c8b30.log", "pb", 30)
    sampled("cu27", "run_cu27.log", "cube", 27)
    sampled("cu28", "run_cu28.log", "cube", 28)
    sampled("cu30", "run_cu30.log", "cube", 30)
    print(f"total cpu in counted runs: {cpu_total:.0f}s = {cpu_total / 3600:.3f} core-hours")
