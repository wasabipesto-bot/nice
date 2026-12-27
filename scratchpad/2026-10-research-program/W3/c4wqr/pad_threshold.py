"""C4WQR: padding thresholds.  For each b in [2, 4e6]:
 P(b): the valid prefixes, U - U/b of them, number at least b^2 4^b;
 S(b): the valid suffixes, B of them, number at least b^2 4^b.
Prints the last b where each fails and the number of b below it where it holds.
Floating-point logs; the printed log-margins show the decisions are not borderline."""
import math
res = {}
for name, top in (("prefixes", lambda s, e, b: (s + e) * math.log(b) + math.log(1 - 1 / b)),
                  ("suffixes", lambda s, e, b: s * math.log(b))):
    last_fail = None; holds_below = []; minabs = float("inf")
    for b in range(2, 4_000_001):
        L = (b + 3) // 5; s = L // 2; e = L - 2 * s
        diff = top(s, e, b) - (2 * math.log(b) + b * math.log(4))
        minabs = min(minabs, abs(diff))
        if diff < 0:
            last_fail = b
        else:
            holds_below.append(b)
    hb = [x for x in holds_below if x < last_fail]
    print(f"{name}: last failing b = {last_fail}; b below it where it holds: {len(hb)} "
          f"{hb[:5]}; min |log-margin| over the scan = {minabs:.3f}")
