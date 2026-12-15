#!/usr/bin/env python3
"""Continuation verifier, 2026-12-15: build the work queue for the conjecture-9 recount.
Units are the published runs' chunks (tiling.py checked that they tile the candidate set
exactly).  Writes queue.txt, lines "B n0 count step", in this order:
  phase A: bases 28 and 30, a random permutation of each (seed SEED), interleaved so that both
           bases reach the same candidate fraction together, up to FRAC_A of each base;
  phase C: the rest of the two permutations, same interleaving;
  phase B: every base-27 chunk (the full base-27 count), last.
(Order changed 2026-12-15 07:11 UTC after phase A: B moved after C, because more base-28/30
coverage tightens the upper bound more than a full base-27 count; phase A is unchanged.)
The driver works through the queue in order and skips chunks already in a log, so any prefix
of the work done is a random sample of bases 28 and 30.
Run from the program root:  python3 -I REVERIFY/c89/gen_queue.py"""
import glob
import random

OUT = "REVERIFY/c89/"
SEED = 20261216
FRAC_A = 0.0135
LOGS = {27: "CUBE/runs/b27.log", 28: "CUBE/runs/b28.log", 30: "CUBE/runs/m4/b30_p*.log"}


def chunks(pat):
    ch = {}
    for fn in sorted(glob.glob(pat)):
        for line in open(fn):
            if line.startswith("C "):
                kv = dict(p.split("=", 1) for p in line.split() if "=" in p)
                ch[int(kv["n0"])] = int(kv["cand"])
    return sorted(ch.items())


rng = random.Random(SEED)
ch = {b: chunks(p) for b, p in LOGS.items()}
tot = {b: sum(c for _, c in ch[b]) for b in ch}
perm = {}
for b in (28, 30):
    p = list(ch[b])
    rng.shuffle(p)
    perm[b] = p


def interleave(lists, limit):
    """merge so the base with the smaller covered fraction goes next; stop each at limit"""
    idx = {b: 0 for b in lists}
    cov = {b: 0 for b in lists}
    out = []
    while True:
        live = [b for b in lists if idx[b] < len(lists[b]) and cov[b] / tot[b] < limit]
        if not live:
            return out, idx
        b = min(live, key=lambda x: cov[x] / tot[x])
        n0, c = lists[b][idx[b]]
        out.append((b, n0, c))
        cov[b] += c
        idx[b] += 1


A, idx = interleave(perm, FRAC_A)
rest = {b: perm[b][idx[b]:] for b in perm}
Bq = [(27, n0, c) for n0, c in ch[27]]
C, _ = interleave(rest, 2.0)
with open(OUT + "queue.txt", "w") as f:
    for b, n0, c in A + C + Bq:
        f.write(f"{b} {n0} {c} {b - 1}\n")
print("phase A", len(A), "phase B", len(Bq), "phase C", len(C), "seed", SEED,
      {b: f"{tot[b]:,}" for b in tot})
