"""Check the forced-offset rule against the definition: words w < b^(q+1), w = C mod R^(q+1), low digits fixed."""
import itertools
from taylor import forced
bad = tot = 0
for p, R in [(3, 2), (5, 2), (5, 3), (3, 4), (7, 2)]:
    b = p * R
    for q in range(0, 3):
        for C in range(R ** (q + 1)):
            for low in range(b ** q):
                ds = {(w // b ** q) % b % R for w in range(low, b ** (q + 1), b ** q) if (w - C) % R ** (q + 1) == 0}
                if not ds:
                    continue
                tot += 1
                if ds != {forced(R, p, C, low, q)}:
                    bad += 1
print("offset rule: classes x prefixes checked", tot, "mismatches", bad)
