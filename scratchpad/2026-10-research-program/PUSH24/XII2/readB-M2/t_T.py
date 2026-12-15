# Lemma T on exact digits: M = D H, D odd >= 23, H even >= 32, gcd 1, M >= 1000; every family digit with t = +-1;
# D(k) from the definitions for k in [-2M, 2M); longest run of pairwise distinct digits must be < 0.29 M.
import sys, math, random
sys.path.insert(0, sys.argv[1])
from rb import *
lo, hi, step = int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
random.seed(lo)
nb = nd = 0; worst = 0
for M in range(lo, hi, step):
    dec = [(D, M // D) for D in range(23, M // 32 + 1, 2) if M % D == 0 and (M // D) % 2 == 0 and math.gcd(D, M // D) == 1]
    if not dec: continue
    b = 4 * M + 1; nb += 1
    for x, r, t, p in family(M):
        dg = cube_digits(b, x, -2 * M, 2 * M)
        seq = [dg[k] for k in range(-2 * M, 2 * M)]
        run = longest_distinct(seq); nd += 1
        worst = max(worst, run / M)
        if run >= 0.29 * M: print('FAIL', M, x, t, run / M, dec); sys.stdout.flush()
print('bases', nb, 'digits', nd, 'worst run/M', round(worst, 4))
