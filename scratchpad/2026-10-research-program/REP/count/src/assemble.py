#!/usr/bin/env python3
"""Assemble counts.csv, ranges.csv, extreme.csv, known_T_eq_b.csv from raw counter outputs.
usage: assemble.py <ranges_all.csv> <outdir> <rawdir>...   (raw_<b>_<T>.txt files; first occurrence wins, all equal)"""
import csv, glob, os, sys

R = {(int(r["base"]), int(r["T"])): r for r in csv.DictReader(open(sys.argv[1]))}
OUT = sys.argv[2]
raw = {}
for d in sys.argv[3:]:
    for f in sorted(glob.glob(os.path.join(d, "raw_*.txt"))):
        b, T = map(int, os.path.basename(f)[4:-4].split("_"))
        lines = open(f).read().split("\n")
        if (b, T) in raw:
            assert sorted(raw[(b, T)]) == sorted(lines), f"disagreement {f}"
        else:
            raw[(b, T)] = lines

def parse(b, T):
    H, X, S = {}, {}, None
    for ln in raw[(b, T)]:
        if not ln: continue
        p = ln.split(",")
        if p[0] == "H": H[int(p[3])] = int(p[4])
        elif p[0] == "X": X.setdefault(int(p[3]), []).append(int(p[4]))
        elif p[0] == "S": S = ln
    N = int(R[(b, T)]["N"])
    assert S is not None and sum(H.values()) == N, (b, T)
    xth = int(S.split("xthresh=")[1].split(",")[0])
    for K, ns in X.items():
        assert K >= xth and len(ns) == H[K], (b, T, K)
    for K in H:
        if K >= xth: assert len(X.get(K, [])) == H[K], (b, T, K)
    return H, X, xth

def classes(Ts):
    for b in range(12, 37):
        for T in Ts(b):
            yield b, T

with open(os.path.join(OUT, "ranges.csv"), "w") as f:
    f.write("base,T,n_lo,n_hi_exclusive,N\n")
    for b, T in classes(lambda b: (b - 1, b + 1)):
        r = R[(b, T)]
        f.write(f"{b},{T},{r['n_lo']},{r['n_hi_exclusive']},{r['N']}\n")

notes = []
with open(os.path.join(OUT, "counts.csv"), "w") as fc, open(os.path.join(OUT, "extreme.csv"), "w") as fx:
    fc.write("base,T,K,count\n"); fx.write("base,T,K,n\n")
    for b, T in classes(lambda b: (b - 1, b + 1)):
        if int(R[(b, T)]["N"]) == 0:
            continue
        H, X, xth = parse(b, T)
        for K in sorted(H):
            fc.write(f"{b},{T},{K},{H[K]}\n")
        top = sorted(H, reverse=True)[:2]
        for K in top:
            if H[K] <= 2000:
                assert K >= xth, (b, T, K, "bin below extreme threshold; rerun with lower threshold")
                for n in sorted(X[K]):
                    fx.write(f"{b},{T},{K},{n}\n")
            else:
                notes.append(f"base {b} T={T}: K={K} holds {H[K]} > 2000, not listed")

with open(os.path.join(OUT, "known_T_eq_b.csv"), "w") as f:
    f.write("base,T,K,count\n")
    for b in range(12, 25):
        if int(R[(b, b)]["N"]) == 0:
            continue
        H, _, _ = parse(b, b)
        for K in sorted(H):
            f.write(f"{b},{b},{K},{H[K]}\n")

print("\n".join(notes) if notes else "every top-two bin listed")
