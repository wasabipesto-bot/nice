"""Referee's structural test of the proof of Proposition 3.2 (MiddleUsesLeftover is rare at small b, so the
implication itself is tested only vacuously by ref_count): for random n in [b^(L-1), b^L) with
len(n^2)+len(n^3) = b, check (1) forcedDigits is a sub-multiset of cubeExterior, (2) joinWindow is the first s
entries of cubeMiddle.  Also b = 7..11 (outside the hypothesis b >= 12) to see whether (1) needs it.
Usage: python3 -I prop32_struct.py SEED NPER b1 b2 ..."""
import sys, os, random
from collections import Counter
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import ref_pinned as R
seed, nper = int(sys.argv[1]), int(sys.argv[2])
rng = random.Random(seed)
for b in map(int, sys.argv[3:]):
    L = R.root_len(b); s = L // 2; B = b ** s
    tried = ok1 = ok2 = 0
    while tried < nper:
        n = rng.randrange(b ** (L - 1), b ** L)
        if R.length(b, n * n) + R.length(b, n ** 3) != b:
            continue
        tried += 1
        x, y = divmod(n, B)
        f = Counter(R.forced_digits(b, x, y)); ext = Counter(R.cube_exterior(b, n))
        ok1 += all(ext[d] >= c for d, c in f.items())
        ok2 += R.join_window(b, x, y) == R.cube_middle(b, n)[:s]
    print(f"b={b} L={L} s={s} samples={tried} forced_submultiset_of_exterior={ok1} window_prefix_of_middle={ok2}", flush=True)
