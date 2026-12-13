"""G0 calibration: hill-climb on the digits of n in I_b (not an explicit family).
usage: g0_climb.py k seconds seed [start]   start in {rand, rep}"""
import sys, os, time, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import *

k, secs, seed = int(sys.argv[1]), float(sys.argv[2]), int(sys.argv[3])
start = sys.argv[4] if len(sys.argv) > 4 else 'rand'
b = 1 << k
L = L_of(b)
lo, hi = root_interval(k)
rng = random.Random(seed)
if start == 'rand':
    n = rng.randrange(lo, hi)
else:
    raise SystemExit('unknown start')
cur = D(n, k)
first = cur
t0 = time.time()
ev = 0
while time.time() - t0 < secs:
    i = rng.randrange(L - 2)  # keep the top 2 digits (stay in I_b mostly)
    old = (n // b ** i) % b
    new = rng.randrange(b)
    if new == old:
        continue
    m = n + (new - old) * b ** i
    if not (lo <= m < hi):
        continue
    ev += 1
    v = D(m, k)
    if v >= cur:
        n, cur = m, v
assert in_Ib(n, k) and D_checked(n, k) == cur
print(f"k={k} b={b} seed={seed} start={start} evals={ev} first={first} ({first/b:.4f}) final={cur} ({cur/b:.4f})", flush=True)
