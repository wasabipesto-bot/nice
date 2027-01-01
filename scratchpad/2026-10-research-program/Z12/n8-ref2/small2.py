# N8-REFEREE-2: the n = 2 case of test T2/T3 of small.py (L-coset of 25 x 25 words, H = 4), b = 10, i = 4.
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import small
recs = []
mu10 = {c: 1 for c in range(10)}; mu10[3] = 2; mu10[8] = 2
mu10c = {c: 1 for c in range(10) if c not in (0, 6)}; mu10c[1] = 2; mu10c[9] = 2
ok = small.T2(10, mu10, 4, 2, 2, recs)
ok &= small.T2(10, mu10c, 4, 2, 2, recs)
print("T2 (n=2) identities exact:", ok)
small.T3check(recs, "on the mu_v of T2 (n=2)")
