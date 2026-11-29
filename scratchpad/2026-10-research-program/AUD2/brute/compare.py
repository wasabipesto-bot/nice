#!/usr/bin/env python3
"""compare.py <name>: runs/<name>.{ref,fix,exa} -> the inclusions, n for n; prints one summary line (and any
offending n with its digits). Exit 1 if an inclusion that soundness requires fails."""
import sys
sys.path.insert(0, __import__("os").path.dirname(__file__))
from bf import digits  # noqa: E402

name = sys.argv[1]
d = __import__("os").path.dirname(__file__) or "."


def load(path):
    rows, trailer = {}, ""
    for line in open(f"{d}/runs/{path}"):
        if line.startswith("#"):
            trailer += line
            continue
        n, f = line.split()
        rows[int(n)] = f == "1"
    return rows, trailer


ref, rhead = load(f"{name}.ref")
fix, ftr = load(f"{name}.fix")
exa, etr = load(f"{name}.exa")
S = set(ref)
P = {n for n, p in ref.items() if p}
B10 = set(fix)
B12 = {n for n, p in fix.items() if p}
Bs = set(exa)
Ps = {n for n, p in exa.items() if p}
b = int(rhead.split()[2])
A = int(ftr.split()[2])
bad = 0


def show(tag, ns):
    global bad
    for n in sorted(ns)[:20]:
        s, c = digits(n * n, b), digits(n ** 3, b)
        print(f"  {tag} n={n} n^2 digits(low->high)={s} n^3={c}")
    bad += len(ns)


res = {
    "B10<=S": B10 <= S, "B12<=P": B12 <= P, "B*<=S": Bs <= S, "P*<=P": Ps <= P,
    "B*==S": Bs == S, "P*==P": Ps == P,
}
print(f"{name}: A {A} |B10| {len(B10)} |B12| {len(B12)} |B*| {len(Bs)} |P*| {len(Ps)} |S| {len(S)} |P| {len(P)} "
      + " ".join(f"{k}:{'ok' if v else 'FAIL'}" for k, v in res.items()))
show("B10-S", B10 - S)
show("B12-P", B12 - P)
show("B*-S", Bs - S)
show("P*-P", Ps - P)
if S - Bs:
    print(f"  (informational) S-B*: {len(S - Bs)} e.g. {sorted(S - Bs)[:5]}")
if P - Ps:
    print(f"  (informational) P-P*: {len(P - Ps)} e.g. {sorted(P - Ps)[:5]}")
sys.exit(1 if bad else 0)
