"""t6: does the orbit identity (1) hold for composite p = b-1 when gcd(r, p) = 1? and what for non-units?"""
from math import gcd
for b in (10, 16, 22, 26, 36, 50, 65, 92, 122):
    p = b - 1; P2 = p * p; bad_u = 0; nonunit = {}
    for r in range(P2):
        if r % p == 0: continue
        x = r; ds = []
        L = p // gcd(r % p, p)
        for _ in range(L):
            ds.append(b * x // P2); x = b * x % P2
        if gcd(r % p, p) == 1:
            if sorted(ds) != sorted(set(range(p + 1)) - {p - r % p}): bad_u += 1
        else:
            nonunit.setdefault(gcd(r % p, p), set()).add(len(set(ds)) == len(ds))
    print(f"b={b} p={p}: unit-a mismatches {bad_u}; non-unit gcds with orbit length p/g: {sorted(nonunit)}")
