"""Referee B, PR 280: summary of grid.txt and edge8000.txt (text parsing only, seconds)."""
import re
import sys
from fractions import Fraction as F

KEYS = ["K=", "beta=", "reg=", "count=", "count/K^(5/3)=", "rowmax=", "(v=", "rowmax/K^(2/3)=",
        "tot<=525pi2R5:", "row<=105pi2R2:", "spacing9(8bK+1)&81R2:", "ties=", "eq2delta=", "t=1/4:", "t=1:",
        "max=K:", "wit2delta=", "wit2beta=", "mut_open=", "mut_strict=", "mut_delta=", "nv="]


def parse(line):
    d = {}
    for tok in line.split():
        for k in KEYS:
            if tok.startswith(k):
                d[k[:-1]] = tok[len(k):].rstrip(")")
                break
    return d


rows = []
for fn in sys.argv[1:]:
    for line in open(fn):
        if line.startswith("K="):
            rows.append(parse(line))

print("cases", len(rows))
for key in ("tot<=525pi2R5", "row<=105pi2R2", "spacing9(8bK+1)&81R2"):
    vals = [r[key] for r in rows]
    print(key, {v: vals.count(v) for v in set(vals)})
best = max(rows, key=lambda r: float(r["count/K^(5/3)"]))
print("max count/K^(5/3) = %s at K=%s beta=%s (%s), count=%s" % (best["count/K^(5/3)"], best["K"], best["beta"],
                                                                 best["reg"], best["count"]))
big = [r for r in rows if int(r["K"]) >= 65]
if big:
    b2 = max(big, key=lambda r: float(r["count/K^(5/3)"]))
    print("  among K>=65: %s at K=%s beta=%s (%s)" % (b2["count/K^(5/3)"], b2["K"], b2["beta"], b2["reg"]))
bestr = max(rows, key=lambda r: float(r["rowmax/K^(2/3)"]))
print("max rowmax/K^(2/3) = %s at K=%s beta=%s v=%s" % (bestr["rowmax/K^(2/3)"], bestr["K"], bestr["beta"],
                                                        bestr["(v"]))
if big:
    b3 = max(big, key=lambda r: float(r["rowmax/K^(2/3)"]))
    print("  among K>=65: %s at K=%s beta=%s" % (b3["rowmax/K^(2/3)"], b3["K"], b3["beta"]))
for key in ("ties", "eq2delta", "t", "max", "mut_open", "mut_strict", "mut_delta"):
    pass
tot = lambda k: sum(int(r[k]) for r in rows)
print("sum ties=%d eq2delta=%d t=1/4:%d t=1:%d max=K:%d mut_open=%d mut_strict=%d mut_delta=%d" % (
    tot("ties"), tot("eq2delta"), tot("t=1/4"), tot("t=1"), tot("max=K"), tot("mut_open"), tot("mut_strict"),
    tot("mut_delta")))
print("cases with mut_open>0: %d, mut_strict>0: %d, mut_delta>0: %d" % (
    sum(int(r["mut_open"]) > 0 for r in rows), sum(int(r["mut_strict"]) > 0 for r in rows),
    sum(int(r["mut_delta"]) > 0 for r in rows)))
print("max per witness (radius 2delta) = %d, (radius 2beta, K<=400) = %d" % (
    max(int(r["wit2delta"]) for r in rows), max(int(r["wit2beta"]) for r in rows)))
eqc = [r for r in rows if int(r["eq2delta"]) > 0]
print("cases with equality at 2delta:", len(eqc), "regimes", sorted({r["reg"] for r in eqc}),
      "example", [(r["K"], r["beta"]) for r in eqc[:4]])
# the contributed control's 104 cases, reproduced with my own enumeration
CK = {1, 2, 3, 4, 5, 7, 8, 12, 16, 27, 32, 64, 65}
CB = {F(s) for s in ("1/200", "1/9", "1/6", "1/4", "1/3", "1/2", "3/4", "1")}
sel = [r for r in rows if int(r["K"]) in CK and F(r["beta"]) in CB]
print("check.py cases reproduced: %d, pairs=%d ties=%d eq2delta=%d t=1/4:%d t=1:%d max=K:%d" % (
    len(sel), sum(int(r["count"]) for r in sel), sum(int(r["ties"]) for r in sel),
    sum(int(r["eq2delta"]) for r in sel), sum(int(r["t=1/4"]) for r in sel), sum(int(r["t=1"]) for r in sel),
    sum(int(r["max=K"]) for r in sel)))
# K = 1
for r in rows:
    if r["K"] == "1":
        print("K=1:", r["beta"], r["count"])
