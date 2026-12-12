"""scan the interior condition for every b in a range; report the failures (prime and composite branch)."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from reductionB_interior import check, is_prime
lo, hi = int(sys.argv[1]), int(sys.argv[2])
fails = []
for b in range(lo, hi + 1):
    lifted = not is_prime(b - 1)
    mn, thr = check(b, lifted)
    if not mn > thr: fails.append((b, 'composite' if lifted else 'prime'))
print(f"b in [{lo},{hi}]: interior condition fails at {len(fails)} bases: {fails}")
