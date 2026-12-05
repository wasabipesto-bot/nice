#!/usr/bin/env python3
"""Aggregate out/k*_*.json into tables (stdout)."""
import json, math, os, sys
from fractions import Fraction

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, "out")
KS = [5, 6, 7, 9, 10, 11, 13, 14]
FAMS = ["A", "B", "C", "D0", "D1", "D2", "D3", "D4", "R", "E", "F"]
PAIRN = ["sL|sH", "sL|c0", "sL|c1", "sL|c2", "sH|c0", "sH|c1", "sH|c2", "c0|c1", "c0|c2", "c1|c2"]


def emax(N):
    """E[max of N iid standard normals] by quadrature."""
    if N <= 1:
        return 0.0
    h = 0.002; s = 0.0; x = -9.0
    while x < 9.0:
        Phi = 0.5 * math.erfc(-x / math.sqrt(2))
        phi = math.exp(-x * x / 2) / math.sqrt(2 * math.pi)
        s += x * N * phi * Phi ** (N - 1) * h if Phi > 0 else 0
        x += h
    return s


def load(k, f):
    p = os.path.join(OUT, f"k{k}_{f}.json")
    if os.path.exists(p):
        return json.load(open(p))
    parts = sorted(x for x in os.listdir(OUT) if x.startswith(f"k{k}_{f}.") and x.endswith(".json"))
    if not parts:
        return None
    ds = [json.load(open(os.path.join(OUT, x))) for x in parts]
    n = sum(d["size"] for d in ds)
    hist = {}
    for d in ds:
        for c, h in d["hist"].items():
            hist[int(c)] = hist.get(int(c), 0) + h
    mean = sum(c * h for c, h in hist.items()) / n
    sd = math.sqrt(sum(c * c * h for c, h in hist.items()) / n - mean * mean)
    top = sorted((t for d in ds for t in d["top"]), key=lambda t: -t[0])[:30]
    out = dict(ds[0]); out.update(size=n, mean=mean, sd=sd, hist=hist, top=top, parts=len(ds))
    return out


def main():
    fams = sys.argv[1:] or FAMS
    print("## best cov/b by k (selection-only expected max in brackets)\n")
    print("| family | " + " | ".join(f"k={k}" for k in KS) + " |")
    print("|---|" + "---|" * len(KS))
    for f in fams:
        row = []
        for k in KS:
            d = load(k, f)
            if not d or not d["size"]:
                row.append("–"); continue
            b = d["b"]
            sel = d["mean"] + d["sd"] * emax(d["size"])
            row.append(f"{d['top'][0][0]/b:.3f} [{sel/b:.3f}]")
        print(f"| {f} | " + " | ".join(row) + " |")
    print("\n## per k, family: size, mean, sd, max (as fractions of b), z of max, best params\n")
    print("| k | fam | size | mean | sd | max | sel-only | z(max) | e_N | best params |")
    print("|---|---|---|---|---|---|---|---|---|---|")
    for k in KS:
        for f in fams:
            d = load(k, f)
            if not d or not d["size"]:
                continue
            b = d["b"]; c, p, v = d["top"][0]
            sel = d["mean"] + d["sd"] * emax(d["size"])
            z = (c - d["mean"]) / d["sd"] if d["sd"] else 0
            if f == "R":
                p = "random"
            print(f"| {k} | {f} | {d['size']} | {d['mean']/b:.4f} | {d['sd']/b:.4f} | {c/b:.4f} | {sel/b:.4f} | {z:.2f} | {emax(d['size']):.2f} | {p} |")
    print("\n## windows of best members (distinct per window sL sH c0 c1 c2; then 10 intersections " + " ".join(PAIRN) + ")\n")
    for k in KS:
        for f in fams:
            d = load(k, f)
            if not d or not d["size"]:
                continue
            tops = d["top"][:3] if f == "A" else d["top"][:1]
            for c, p, v in tops:
                pp = "random" if f == "R" else p
                print(f"k={k} {f} {pp} cov={c} ({c/d['b']:.3f}) win={v[3:8]} inter={v[8:18]}")
    print("\n## family A extras\n")
    for k in KS:
        d = load(k, "A")
        if not d:
            continue
        b, L = d["b"], d["L"]
        alls = d["all"]
        norep = [r for r in alls if r[1][1] == r[2]]
        cubed = {}
        for r in norep:
            cubed[r[1][2]] = cubed.get(r[1][2], 0) + 1
        disj = [r for r in alls if r[1][15] == 0 and r[1][16] == 0 and r[1][17] == 0]
        bestnr = max((r[1][0] for r in norep), default=None)
        nP = len({r[0][0] for r in alls})
        print(f"k={k} A: {len(alls)} roots over {nP} P; square with no repeated digit: {len(norep)}"
              f"; best cov among them {bestnr}{'' if bestnr is None else f' ({bestnr/b:.3f})'}"
              f"; cube distinct among them (min/median/max of {sum(cubed.values())}): "
              + (f"{min(cubed)}/{sorted(x for x in cubed for _ in range(cubed[x]))[len(norep)//2]}/{max(cubed)} of {norep[0][3]} cube digits" if cubed else "–")
              + f"; all three cube windows pairwise disjoint: {len(disj)}")


if __name__ == "__main__":
    main()
