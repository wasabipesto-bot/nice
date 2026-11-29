#!/usr/bin/env python3
"""summary.py: one Markdown table row per interval with every output present; re-checks every n that brute.c put in
B_{10,10} or B* with Python integers (bf.classify), and gives the uniform-digit prediction of |B_{10,10}| / |S|:
for each n of S, the probability that the 20 - j2 - j3 digits of the highest 10 of n^2 and n^3 that its block does
not certify are distinct from the 20 + j2 + j3 digits already distinct and from each other."""
import os
import subprocess
import sys
from bf import classify

d = os.path.dirname(os.path.abspath(__file__))
rows = [l.split() for l in open(f"{d}/intervals.txt") if not l.startswith("#")]
print("| interval | n | |A| | |B10,10| | |B12,10| | |B*| | |P*| | |S| | |P| | B10⊆S | B12⊆P | B*=S | P*=P | "
      "|B10|/|S| (uniform) | Python recheck |")
print("|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|")
for name, b, lo, hi in rows:
    b, lo, hi = int(b), int(lo), int(hi)
    if not os.path.exists(f"{d}/runs/{name}.ref"):
        print(f"| {name} | {hi - lo} | not run | | | | | | | | | | | | |")
        continue
    out = subprocess.run([sys.executable, f"{d}/compare.py", name], capture_output=True, text=True).stdout
    first = out.split("\n")[0]
    tok = first.split()
    vals = dict(zip(tok[1::2], tok[2::2]))
    flags = dict(t.split(":") for t in tok if ":" in t and not t.endswith(":"))
    tab = [tuple(map(int, l.split())) for l in open(f"{d}/runs/{name}.tab")]
    w = b ** 4

    def load(f):
        return {int(l.split()[0]): l.split()[1] == "1" for l in open(f) if not l.startswith("#")}

    fix, exa = load(f"{d}/runs/{name}.fix"), load(f"{d}/runs/{name}.exa")
    S = load(f"{d}/runs/{name}.ref")
    bad = 0
    for n in set(fix) | set(exa):
        j2, j3 = tab[n // w - lo // w]
        b10, b12, bs, ps = classify(n, b, j2, j3)
        bad += (b10 != (n in fix)) or (n in fix and b12 != fix[n]) or (bs != (n in exa)) or (n in exa and ps != exa[n])
    pred = 0.0
    for n in S:
        j2, j3 = tab[n // w - lo // w]
        have, extra, p = 20 + j2 + j3, 20 - j2 - j3, 1.0
        for i in range(extra):
            p *= (b - have - i) / b
        pred += p
    ratio = f"{len(fix) / len(S):.3f} ({pred / len(S):.3f})" if S else "–"
    print(f"| {name} | {hi - lo} | {vals['A']} | {vals['|B10|']} | {vals['|B12|']} | {vals['|B*|']} | {vals['|P*|']} | "
          f"{vals['|S|']} | {vals['|P|']} | {flags['B10<=S']} | {flags['B12<=P']} | {flags['B*==S']} | "
          f"{flags['P*==P']} | {ratio} | {len(set(fix) | set(exa))} n, {bad} disagree |")
