import random, sys, time
sys.path.insert(0, '/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII5/check2')
from ends import *

random.seed(12)
t0 = time.time()
# 1. digit formulas vs exact iteration
mis = 0; n = 0; carries = 0
for _ in range(400):
    m = random.choice([random.randint(3, 200), random.randint(200, 5000), random.choice([8, 15, 24, 48, 80, 99, 120, 224, 360])])
    B = Base(m)
    for _ in range(5):
        x = random.randint(1, m - 1)
        if random.random() < 0.3:
            # force b | x^2 sometimes
            for xx in range(1, m):
                if (xx * xx) % B.b == 0 and random.random() < 0.5:
                    x = xx; break
        N = 30
        ex2 = badic_digits(x * x, m * m, B.b, N)
        ex3 = badic_digits(-x ** 3, m ** 3, B.b, N)
        st = B.low_square_setup(x)
        if st[2] > 0:
            carries += 1
        for k in range(N):
            n += 2
            if B.low_square_digit(x, k, st) != ex2[k]:
                mis += 1
            if B.low_cube_digit(x, k) != ex3[k]:
                mis += 1
        h2 = frac_digits(x * x, m * m, B.b, N)
        h3 = frac_digits(x ** 3, m ** 3, B.b, N)
        for j in range(1, N + 1):
            n += 2
            if B.high_square_digit(x, j) != h2[j - 1]:
                mis += 1
            if B.high_cube_digit(x, j) != h3[j - 1]:
                mis += 1
print("digit formulas:", n, "digits, mismatches", mis, "carry cases", carries)

# 2. probes vs exact ends: all digits of several bases, several E0
bad = 0; tested = 0
for m in [100, 101, 120, 224, 360, 499, 500, 600, 1000, 1100, 1101]:
    B = Base(m)
    for x in range(1, m):
        J = J_exact(x, m, B.L - 1)
        K, z2, z3 = K_exact(x, m, B.L - 1)
        for E0 in sorted({8, 10, 15, -(-3 * m // 40), -(-m // 10), -(-m // 8)}):
            if E0 > B.L - 1:
                continue
            tested += 1
            pl = B.probe_low(x, E0)
            ph = B.probe_high(x, E0, z2, z3)
            if (J >= E0 and not pl) or (K >= E0 and not ph):
                bad += 1
                print("PROBE LOST", m, x, E0, J, K, pl, ph)
print("probe soundness:", tested, "tests, lost", bad)

# 3. compare with author's enumeration list for bases 101..400 (ends >= ceil(3m/40))
auth = {}
for line in open('/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII5/enum_101_30001.out'):
    p = line.split()
    if len(p) == 5 and p[0] == 'E':
        b = int(p[1])
        if b <= 1200:
            auth[(b, int(p[2]), p[3])] = int(p[4])
mine = {}
for b in range(101, 1201):
    m = b - 1
    B = Base(m)
    E0 = -(-3 * m // 40)
    for x in range(1, m):
        if B.probe_low(x, E0):
            J = J_exact(x, m, B.L - 1)
            if J >= E0:
                mine[(b, x, 'J')] = J
        z2, z3 = z23(x, m)
        if B.probe_high(x, E0, z2, z3):
            K = K_exact(x, m, B.L - 1)[0]
            if K >= E0:
                mine[(b, x, 'K')] = K
diff = set(auth.items()) ^ set(mine.items())
print("enum compare b in [101,1200]: author", len(auth), "mine", len(mine), "symmetric diff", len(diff), sorted(diff)[:10])
print("time", time.time() - t0)
