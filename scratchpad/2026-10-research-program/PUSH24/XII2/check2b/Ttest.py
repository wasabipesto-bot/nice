"""Lemma T, its conclusion from the definitions: for M = D*H (D odd >= 23, H even >= 32, gcd 1, M >= 1000) and every
family digit with t = +-1, the longest window of consecutive positions k with pairwise distinct cube digits
D(k) = floor(b {b^k x^3/m^3}), over k in [-2M, 2M] plus a random far window of length 4M, is < 0.29M.
Also the inequality chain of steps 3-5 for every odd D in [23, 10^5] and even H in [32, 2000] (exact floats).
Usage: Ttest.py ncases seed"""
import sys, random, math, time
sys.path.insert(0, '/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII2/check2')
from lib2 import family, max_distinct_window
nc, seed = int(sys.argv[1]), int(sys.argv[2])
random.seed(seed)
t0 = time.time()
cases = [(23, 44), (27, 38), (23, 50), (25, 42), (31, 32), (33, 32), (999, 32), (23, 1024), (1001, 34)]
while len(cases) < nc:
    D = random.randrange(23, 2000, 2); H = random.randrange(32, 400, 2)
    if math.gcd(D, H) == 1 and 1000 <= D * H <= 30000:
        cases.append((D, H))
worst = 0; ndig = 0; fails = 0
for D, H in cases:
    M = D * H
    if M < 1000 or math.gcd(D, H) != 1:
        continue
    b = 4 * M + 1; m = b - 1; m3 = m ** 3
    for (x, r, t, p) in family(b):
        if abs(t) != 1:
            continue
        ndig += 1
        X = x ** 3
        best = 0
        for start, length in ((-2 * M, 4 * M + 1), (random.randrange(m * m), 4 * M)):
            cur = pow(b, start, m3) * X % m3
            seq = []
            for _ in range(length):
                nb = cur * b; seq.append(nb // m3); cur = nb % m3
            best = max(best, max_distinct_window(seq))
        worst = max(worst, best / M)
        if best >= 0.29 * M:
            fails += 1; print("T-FAIL", D, H, x, best, 0.29 * M)
# inequality chain
ineq_bad = 0
for D in range(23, 100001, 2):
    for H in range(32, 2001, 2):
        w = 4.001 / H
        N = 0.58 * D - 2 * (2 * D + 1) / H - 1
        n = (N - 2) / 2
        if not (n >= 1 and n * n / D >= 2 * w):
            ineq_bad += 1
            if ineq_bad < 5: print("INEQ", D, H, N, n)
    if D > 3000 and D % 1001 != 1:
        continue
print("Lemma T: %d (D,H) cases, %d digits, worst window/M %.4f, failures %d; inequality chain failures %d; %.1fs"
      % (len(cases), ndig, worst, fails, ineq_bad, time.time() - t0))
