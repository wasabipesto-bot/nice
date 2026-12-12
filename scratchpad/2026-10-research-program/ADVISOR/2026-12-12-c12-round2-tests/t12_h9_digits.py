"""T12 (round-2 turn-3 Sections 4.2-4.3): h = 9 family digits when the cofactor is small.
Type II (M = 2^s C, 3 does not divide M, C in {1, 5}, s >= 3): claim {3, m-3}.  Type III (M = 3^f B, f >= 3, B in {1, 2, 4, 5}):
claim x = i m/3 + 3t, i in {1, 2} (after removing h = 27).  Every such base up to hi."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from t8_g9_M9 import family, v
hi = int(sys.argv[1]); n2 = n3 = bad = 0
for b in range(10, hi+1):
    m = b-1
    if m % 9: continue
    M = m//9; f = v(M, 3); s = v(M, 2)
    if f == 0 and s >= 3 and (M >> s) in (1, 5): typ = 'II'
    elif f >= 3 and M // 3**f in (1, 2, 4, 5): typ = 'III'
    else: continue
    h9 = sorted(x for x, t, h in family(b) if h == 9)
    if typ == 'II':
        n2 += 1; exp = sorted({3, m-3})
    else:
        n3 += 1; exp = sorted({i*m//3 + 3*t for i in (1, 2) for t in (1, -1)})
    if h9 != exp: bad += 1; print("MISMATCH", typ, b, h9[:8], exp)
print(f"Type II bases {n2}, Type III bases {n3}, mismatches {bad}")
