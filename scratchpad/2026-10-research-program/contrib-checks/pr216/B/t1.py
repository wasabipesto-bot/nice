# Referee B, PR 216, test 1: the base-20 one-marker example, clause by clause, and mutants.
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from pin import *

b = 20
X, Y = [283, 321], [135, 268]
print("b", b, "L", rootLen(b), "s", rootLen(b) // 2, "rootBound", rootBound(b), "JoinInput", JoinInput(b, X, Y))
M = []
for x in X:
    row = []
    for y in Y:
        c = clauses(b, x, y)
        p = JoinPasses(b, x, y)
        row.append(int(p))
        print(f"x={x} y={y} n={c and x*400+y} E={c['E']} D={c['D']} W={c['W']} inA={c['A']} "
              f"Enodup={c['Enodup']} Dnodup={c['Dnodup']} shared={c['shared']} nodup={c['nodup']} "
              f"window-clear={c['win']} PASS={p}")
    M.append(row)
print("matrix", M)
# fail-at-shared-marker check
c = clauses(b, 321, 268)
print("failing pair (321,268): only failing clause is nodup, shared letters", c["shared"],
      "inA", c["A"], "win", c["win"], "E,D each nodup", c["Enodup"], c["Dnodup"])
# n residues and lengths
for x in X:
    for y in Y:
        n = x * 400 + y
        print("n", n, "n mod 19", n % 19, "x+y mod 19", (x + y) % 19, "len n2,n3", ln(b, n * n), ln(b, n ** 3))

print("--- mutants (each must change the verdict or break the pattern)")
# m1: replace column 135 by a column with a non-marker letter shared with D(321)
D321 = set(clauses(b, 321, 135)["D"])
D283 = set(clauses(b, 283, 135)["D"])
found = None
for y in range(400):
    c1, c2 = clauses(b, 283, y), clauses(b, 321, y)
    if c1["A"] and c2["A"] and c1["win"] and c2["win"] and c1["Enodup"] and (set(c1["E"]) & D283) and 12 not in c1["E"]:
        found = y
        break
if found is not None:
    print("m1 column", found, "shares non-marker", sorted(set(clauses(b, 283, found)["E"]) & D283),
          "with D(283): passes(283,y) =", JoinPasses(b, 283, found), "(disjoint labels, must be 1 for the matrix: FAILS)")
# m2: wrong residue on one column
for y in [136, 134, 268 + 1]:
    print("m2 column", y, "row", [int(JoinPasses(b, x, y)) for x in X], "inA", [inA(b, x * 400 + y) for x in X])
# m3: window at the wrong position (L+1 instead of L) and cap s+1 instead of s
def passes_mut(b, x, y, off=0, cap=0):
    L = rootLen(b); s = L // 2; B = b ** s; n = x * B + y
    E = lowDigits(b, n * n, s) + lowDigits(b, n ** 3, s)
    D = commonTop(b, (x * B) ** 2, (x * B + B - 1) ** 2, s + cap) + commonTop(b, (x * B) ** 3, (x * B + B - 1) ** 3, s + cap)
    W = [dig(b, n ** 3, L + off + i) for i in range(s)]
    F = E + D
    return inA(b, n) and nodup(F) and all(d not in W for d in F)
for off, cap in [(1, 0), (-1, 0), (0, 1), (2, 0)]:
    print("m3 window offset", off, "cap +", cap, [[int(passes_mut(b, x, y, off, cap)) for y in Y] for x in X])
