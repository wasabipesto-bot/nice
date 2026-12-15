#!/usr/bin/env python3
"""Continuation verifier, 2026-12-15: check, from the Lean definition alone, which n can have a
pandigital cube at base b (len(n^3) = b and n^3 = b(b-1)/2 mod b-1, a necessary condition), and
whether the published runs' chunks (C lines of their logs: n0, cand, step b-1) tile exactly that
set, with no gap and no overlap.  Also writes cand_b<B>.txt: my own full segmentation of the
candidate set (n0 count step), chunk size 2^30, for sampling independent of the published chunks.
Run from the program root:  python3 -I REVERIFY/c89/tiling.py"""
import glob

OUT = "REVERIFY/c89/"
LOGS = {27: "CUBE/runs/b27.log", 28: "CUBE/runs/b28.log", 30: "CUBE/runs/m4/b30_p*.log"}
SIZE = 1 << 30


def icbrt(x):
    r = int(round(x ** (1 / 3)))
    while r ** 3 > x:
        r -= 1
    while (r + 1) ** 3 <= x:
        r += 1
    return r


for b, pat in LOGS.items():
    m = b - 1
    lo = icbrt(b ** (b - 1) - 1) + 1          # least n with n^3 >= b^(b-1)
    hi = icbrt(b ** b - 1)                     # greatest n with n^3 < b^b
    assert lo ** 3 >= b ** (b - 1) > (lo - 1) ** 3 and hi ** 3 < b ** b <= (hi + 1) ** 3
    assert hi < b ** ((b - 1) // 3 + 1)        # inside cubeRange
    want = (b * (b - 1) // 2) % m
    cls = [r for r in range(m) if pow(r, 3, m) == want]
    total = 0
    with open(OUT + f"cand_b{b}.txt", "w") as f:
        for r in cls:
            n0 = lo + ((r - lo) % m)
            cnt = (hi - n0) // m + 1
            total += cnt
            i = 0
            while i < cnt:
                c = min(SIZE, cnt - i)
                f.write(f"{n0 + i * m} {c} {m}\n")
                i += c
    # published chunks
    ch = {}
    for fn in sorted(glob.glob(pat)):
        for line in open(fn):
            if line.startswith("C "):
                kv = dict(p.split("=", 1) for p in line.split() if "=" in p)
                n0, c = int(kv["n0"]), int(kv["cand"])
                if n0 in ch and ch[n0] != c:
                    raise SystemExit(f"b={b}: conflicting duplicate {n0}")
                ch[n0] = c
    byc = {}
    for n0, c in ch.items():
        byc.setdefault(n0 % m, []).append((n0, c))
    ok = sorted(byc) == sorted(cls)
    pubtot = 0
    for r in cls:
        segs = sorted(byc.get(r, []))
        start = lo + ((r - lo) % m)
        end = (hi - start) // m * m + start
        cur = start
        for n0, c in segs:
            if n0 != cur:
                ok = False
                print(f"  b={b} class {r}: gap/overlap at {cur} (chunk starts {n0})")
                break
            cur = n0 + c * m
            pubtot += c
        if cur != end + m:
            ok = False
            print(f"  b={b} class {r}: published coverage ends before {cur}, candidate set ends at {end}")
    print(f"b={b}: n in [{lo}, {hi}], classes mod {m}: {cls}; candidates {total:,}; "
          f"published chunks {len(ch)} covering {pubtot:,}; exact tiling: {ok}")
