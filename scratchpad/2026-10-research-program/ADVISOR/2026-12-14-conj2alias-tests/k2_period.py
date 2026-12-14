#!/usr/bin/env python3
"""k2_period.py: exact minimal period in n of n -> digit_p(n^e) in base b, against b^(p+1)/gcd(e, b)."""
from math import gcd
def dig(m, b, p): return (m // b ** p) % b
bad = 0; rows = 0
for b in (10, 12, 13, 14, 15):
    for e in (2, 3):
        for p in range(0, 3):
            M = b ** (p + 1)
            seq = [dig(n ** e, b, p) for n in range(2 * M)]
            per = next(T for T in range(1, M + 1) if M % T == 0 and all(seq[i] == seq[i + T] for i in range(M)))
            pred = M // gcd(e, b)
            rows += 1
            if per != pred: bad += 1; print("b", b, "e", e, "p", p, "period", per, "predicted", pred)
print(rows, "cases,", bad, "differ")
