# Exp 4: Lemma 8.1' (edge shift) and Lemma 8.3' (off-centre) with exact integer arithmetic.
# 8.1': sum s = b, |s_c - B| <= X, lam = m(X+E)/b <= 1/2, v >= 0, sum v = E  =>  s_c >= v_c and
#       |log(P_n(s-v)/P_b(s))| <= eps1 = E(lam+lam^2) + E^2/b, n = b - E.
# 8.3': sum s = b, |x_c| <= B/2  =>  P_b(s) >= M * exp(-sum (|x_c|+1)^2 / B).
# Exact: the ratios are rationals of big integers; logs via math.log on big ints (exact inputs, ~1e-15 rel. error).
# Falsifier: any s_c < v_c, any |log| > eps1, any P_b(s)/M < exp(-...).
import math, random
from math import factorial as F
random.seed(2026)
def logratio_81(m, b, s, v):
    E = sum(v); n = b - E
    num = F(n) * m ** E
    den = F(b)
    for sc, vc in zip(s, v):
        num *= F(sc); den *= F(sc - vc)
    return math.log(num) - math.log(den)
def rand_comp(total, parts, cap=None):
    # random composition of total into parts nonneg ints
    cuts = sorted(random.randint(0, total) for _ in range(parts - 1))
    return [b - a for a, b in zip([0] + cuts, cuts + [total])]
def rand_s(m, B, X):
    # random s with sum mB, |s_c - B| <= X
    while True:
        x = [random.randint(-X, X) for _ in range(m - 1)]
        last = -sum(x)
        if abs(last) <= X:
            x.append(last); random.shuffle(x); return [B + xi for xi in x]
worst = 0.0; worst_case = None; n = 0; fails = 0
lines = []
for trial in range(6000):
    m = random.choice([2, 4, 8, 16, 32])
    B = random.choice([8, 16, 32, 64, 128, 256, 512])
    b = m * B
    # choose E, X with m(X+E)/b <= 1/2, i.e. X + E <= B/2
    tot = B // 2
    if tot < 1: continue
    mode = random.random()
    E = random.randint(1, tot)
    X = tot - E if mode < 0.5 else random.randint(0, tot - E)   # extreme lam = 1/2 half the time
    s = rand_s(m, B, X)
    # extreme placements of s: min block gets B - X
    if random.random() < 0.3 and X > 0 and m >= 2:
        s = [B] * m; s[0] = B - X; s[1] = B + X
    vm = random.random()
    if vm < 0.3:
        v = [0] * m; v[s.index(min(s))] = E            # all edge digits in the smallest block
    elif vm < 0.5:
        v = [0] * m; v[s.index(max(s))] = E
    else:
        v = rand_comp(E, m)
    lam = m * (X + E) / b
    assert lam <= 0.5
    if any(sc < vc for sc, vc in zip(s, v)):
        fails += 1; lines.append('FAIL s<v %s' % ((m, B, E, X),)); continue
    lr = logratio_81(m, b, s, v)
    eps1 = E * (lam + lam * lam) + E * E / b
    n += 1
    r = abs(lr) / eps1
    if r > worst: worst = r; worst_case = (m, B, E, X, lam, lr, eps1)
    if abs(lr) > eps1: fails += 1; lines.append('FAIL 8.1 %s' % ((m, B, E, X, lr, eps1),))
lines.append("Lemma 8.1': %d cases, failures=%d, worst |log ratio|/eps1 = %.4f at (m,B,E,X,lam,log,eps1)=%s" % (n, fails, worst, worst_case))

# 8.3'
worst = 1e9; wc = None; fails3 = 0; n3 = 0
for trial in range(6000):
    m = random.choice([2, 4, 8, 16, 32]); B = random.choice([2, 4, 8, 16, 32, 64, 128, 256])
    X = B // 2
    if random.random() < 0.5:
        s = rand_s(m, B, X)
    else:  # extremes: +-B/2 pairs
        s = [B] * m
        for c in range(0, m - 1, 2):
            if random.random() < 0.7: s[c] = B - X; s[c + 1] = B + X
    # log P_b(s)/M = sum log(B!/s_c!)
    lr = sum(math.lgamma(B + 1) - math.lgamma(sc + 1) for sc in s)
    lr_exact = math.log(math.prod(F(B) for _ in s)) - math.log(math.prod(F(sc) for sc in s))
    rhs = -sum((abs(sc - B) + 1) ** 2 for sc in s) / B
    n3 += 1
    slack = lr_exact - rhs
    if slack < worst: worst = slack; wc = (m, B, s[:6], lr_exact, rhs)
    if lr_exact < rhs: fails3 += 1
lines.append("Lemma 8.3': %d cases, failures=%d, min (log(P_b(s)/M) - bound) = %.4f at %s" % (n3, fails3, worst, wc))
# tightest relative: ratio log/bound for nonzero x
best = 0; bc = None
for B in (2, 4, 8, 16, 64, 256, 1024):
    for u in range(0, B // 2 + 1):
        for sign in (1, -1):
            sc = B + sign * u
            l = math.log(F(B)) - math.log(F(sc)) + (sign * u) * math.log(B)  # remove power of B (cancels across blocks)
            bnd = -(u + 1) ** 2 / B
            # per-block statement after cancelling powers: l >= -(u+1)^2/B, tightness ratio
            if bnd != 0 and l / bnd > best: best = l / bnd; bc = (B, sign * u)
lines.append("Lemma 8.3' per-block (powers of B removed): max (log term)/bound = %.4f at (B,x)=%s (<=1 required)" % (best, bc))
print('\n'.join(lines))
