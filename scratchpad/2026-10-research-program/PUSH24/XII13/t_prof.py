import sys, os
sys.dont_write_bytecode = True; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib13 as L
from math import sqrt, ceil
cb = L.uniV(24)[0]
out = []
for r in range(1, 25):
    w = max(cb[j][r][0] + cb[j][r][1] for j in range(6))
    out.append(max(3, ceil(1600 * sqrt(w))))
print(out, tuple(out) == L.PROFILE_V)
print(sum(L.profile_all()), L.profile_all()[:26])
