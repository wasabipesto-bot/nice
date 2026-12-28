# Referee B, PR 216: why the pairs of the first generic base-20 matrix (t2_b20.out) fail, clause by clause.
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from pin import *
b = 20
X, Y = (147, 337, 223, 148), (213, 252, 271, 194)
for x in X:
    for y in Y:
        c = clauses(b, x, y)
        print(x, y, "pass" if JoinPasses(b, x, y) else "FAIL", "inA", c["A"], "nodup", c["nodup"], "win", c["win"],
              "E", c["E"], "D", c["D"], "W", c["W"], "shared", c["shared"])
