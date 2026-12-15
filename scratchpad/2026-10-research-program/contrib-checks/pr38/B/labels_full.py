import sys
sys.path.insert(0, sys.argv[1])
from ends24 import low_digits, high_digits, class24_digits
from labels_lib import labels
P = int(sys.argv[2]); m = 8 * P; b = m + 1; L = -(-b // 5)
for x, tau in class24_digits(P):
    for end in ("low", "high"):
        lab = labels(x, P, end, L + 1)
        g = low_digits(x * x, m * m, b) if end == "low" else high_digits(x * x, m * m, b)
        bad = 0
        for j in range(0 if end == "low" else 1, L + 1):
            d = next(g)
            if j >= 2 and d != lab[j]:
                bad += 1
        print(P, x, tau, end, "checked p=2..", L, "mismatches", bad, flush=True)
