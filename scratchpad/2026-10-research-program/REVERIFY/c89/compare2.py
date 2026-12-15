#!/usr/bin/env python3
"""Continuation verifier, 2026-12-15: compare the conjecture-9 recount with the published hits.
Run from REVERIFY/c89/ after copying the eventeo logs here:  python3 -I compare2.py
Inputs: run_h<B>.log (this continuation, hit-only binaries), run_cu<B>.log (first verifier, full
binaries; only code-0 X lines are used here), published/hits_b<B>.txt, and the published per-chunk
'exact' numbers from the published runs' C lines (../../CUBE/runs, output only).
For each base: candidates recounted and their fraction f of the candidate set (tiling.py), my
hits, the published hits inside the recounted chunks, the per-chunk 'exact' agreement, and the
sampling statement: if M hits were missed by the published count, placed uniformly at random
among the candidates independently of the sample, then P(no miss inside the sample) <= (1-f)^M."""
import glob
import math
import os

TOTAL = {27: 195528140641, 28: 7181322244728, 30: 13808714635451}
PUBLOG = {27: "../../CUBE/runs/b27.log", 28: "../../CUBE/runs/b28.log", 30: "../../CUBE/runs/m4/b30_p*.log"}
NEED = 223  # misses needed to break the upper bound (S >= 2572 > 1.1 * 2338.16)


def pub_exact(b):
    d = {}
    for fn in glob.glob(PUBLOG[b]):
        for line in open(fn):
            if line.startswith("C "):
                kv = dict(p.split("=", 1) for p in line.split() if "=" in p)
                d[(int(kv["n0"]), int(kv["cand"]))] = int(kv["exact"])
    return d


def parse(fn):
    S, X = {}, set()
    if os.path.exists(fn):
        for line in open(fn):
            p = line.split()
            if not p:
                continue
            if p[0] == "S":
                S[(int(p[1]), int(p[2]), int(p[3]))] = (int(p[5]), float(p[-1]))
            elif p[0] == "X" and p[2] == "0":
                X.add(int(p[1]))
    return S, X


def mfor(f, p):
    return math.ceil(math.log(p) / math.log1p(-f)) if f > 0 else None


grand_n = grand_N = 0
cpu_all = 0.0
for b in (27, 28, 30):
    S1, X1 = parse(f"run_h{b}.log")
    S2, X2 = parse(f"run_cu{b}.log")
    S = dict(S2); S.update(S1)
    mine = X1 | X2
    pe = pub_exact(b)
    listed = [int(l.split()[0]) for l in open(f"published/hits_b{b}.txt") if l.split()[1] == "0"]
    inside = set()
    nchunk_diff = 0
    cand = 0
    for (n0, c, h), (hits, cpu) in S.items():
        cand += c
        cpu_all += cpu if (n0, c, h) in S1 else 0
        ins = {n for n in listed if n0 <= n <= n0 + (c - 1) * h and (n - n0) % h == 0}
        inside |= ins
        if pe.get((n0, c)) != hits or len(ins) != hits:
            nchunk_diff += 1
            print(f"  DIFF b={b} chunk {n0} {c}: mine {hits}, published exact {pe.get((n0, c))}, listed {len(ins)}")
    f = cand / TOTAL[b]
    grand_n += cand; grand_N += TOTAL[b]
    print(f"b={b}: chunks {len(S)}, candidates {cand:,} of {TOTAL[b]:,} (f = {100 * f:.3f} %); "
          f"hits mine {len(mine)}, listed inside {len(inside)}, only mine {sorted(mine - inside)[:5]}, "
          f"only listed {sorted(inside - mine)[:5]}; chunks differing {nchunk_diff}")
    if f >= 1:
        print("   complete")
    elif f > 0:
        print(f"   P(no miss seen | {NEED} misses in this base) <= {(1 - f) ** NEED:.3g}; "
              f"misses M with P <= 0.05: M >= {mfor(f, 0.05)}; P <= 0.01: M >= {mfor(f, 0.01)}")
F = grand_n / grand_N
print(f"pooled: {grand_n:,} of {grand_N:,} (F = {100 * F:.3f} %); P(no miss seen | {NEED} misses "
      f"spread over the three bases) <= {(1 - F) ** NEED:.3g}; M at 0.05: {mfor(F, 0.05)}, at 0.01: {mfor(F, 0.01)}")
print(f"cpu in this continuation's S lines: {cpu_all:.0f} s = {cpu_all / 3600:.3f} core-hours")
