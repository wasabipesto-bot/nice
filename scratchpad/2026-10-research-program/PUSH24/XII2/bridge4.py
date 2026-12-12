"""BRIDGE4: measured cost of the family-restricted bridge.  For sample bases b = 8P+1 (F core) and b = 3P+1 (G3 core),
find the family digits (CRT cube roots: brute force here only for timing of J, K), time J + K of each digit."""
import sys, os, time, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from cls4_lib import Jfull, Kfull
def isprime(n):
    if n < 2: return False
    d = 2
    while d * d <= n:
        if n % d == 0: return False
        d += 1
    return True
for target in (10 ** 5, 3 * 10 ** 5, 10 ** 6):
    P = target // 8
    while not (isprime(P) and P % 3 == 1 and (8 * P + 1) % 5 != 1): P += 1
    b = 8 * P + 1; m = b - 1; M = m // 4; L = -(-b // 5)
    x = m - 2
    t0 = time.time(); j = Jfull(b, x, L); k = Kfull(b, x, L); dt = time.time() - t0
    print("b=%d (m = 8P): J(m-2)=%d K(m-2)=%d  time %.2f s for one slow digit (both ends); steps ~ %d, %.2e s/step" % (b, j, k, dt, j + k, dt / (j + k)), flush=True)
