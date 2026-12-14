# Export the exact prefix residues of the c6c2 construction (corrected head) for the C evaluator t4_eval.c.
# Usage: t4_export.py k m [V_override_mode] > file
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from reset_lib import build
from t3_fast import solve
k, m = int(sys.argv[1]), int(sys.argv[2])
C = solve(build(k, m)); p, s, E, L = C['p'], C['s'], C['E'], C['L']
print(k, m, s, E, L, C['V'])
print(" ".join(str(w) for w in C['W']))
print(" ".join(str(w) for w in C['W2']))
