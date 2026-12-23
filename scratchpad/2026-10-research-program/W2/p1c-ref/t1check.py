"""Proposition 2: T_1(b) = b - prod_{p^a || b}(p^floor(a/2)+1), against the direct counts of t2scan (column 2)."""
import sys
sys.path.insert(0, '.')
from ucalc import factor
bad = 0; n = 0
for line in open(sys.argv[1]):
    w = line.split(); b = int(w[0]); t1 = int(w[1])
    s = 1
    for p, a in factor(b).items():
        s *= p ** (a // 2) + 1
    n += 1
    if t1 != b - s:
        bad += 1; print("MISMATCH", b, t1, b - s)
    # and T1 = b-2 iff prime
    if (t1 == b - 2) != (len(factor(b)) == 1 and list(factor(b).values())[0] == 1):
        print("prime-iff fails", b)
print("bases", n, "mismatches", bad)
