"""t9: advisor turn-2 Test C: two switches (types c1, c2) in one H, base 8; prediction (74):
N00-N10 = N01-N11 = d_c1, N00-N01 = N10-N11 = d_c2, N00-N01-N10+N11 = 0 (0 = aligned, 1 = separated).
Offsets on two geometric scales with jitter; all distinct sums of <= 3 labels >= SEP apart except designed pairs
and the in-group guard pairs (>= 40). Optional background: n = R + C + H B^(m+1)."""
import sys, random, itertools
b = 8; p = 7; P = 49; X = p ** 6; h = 10
def cnt(N):
    v = [0] * b
    for ch in format(N, 'o'): v[int(ch)] += 1
    return v
def pred(c):
    e = [0] * b
    if c < p: e[c + 1] += 1; e[c] -= 1; e[1] -= 1; e[0] += 1
    else: e[0] += 2; e[p] -= 1; e[3] += 1; e[2] -= 1; e[1] -= 1
    return e
c1, c2, seed, SEP, L, mode = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5]), sys.argv[6]
random.seed(seed)
def ok(labels, designed):
    sums = []
    for r in (1, 2, 3):
        for comb in itertools.combinations_with_replacement(range(len(labels)), r):
            sums.append((sum(labels[i] for i in comb), comb))
    sums.sort()
    for (x1, a1), (x2, a2) in zip(sums, sums[1:]):
        if x2 - x1 < SEP:
            A = tuple(i for i in a1 if labels[i]); Bq = tuple(i for i in a2 if labels[i])
            if A == Bq: continue
            if frozenset((A, Bq)) in designed: continue
            if (A in ends or Bq in ends) and x2 - x1 >= 25: continue
            return False
    return True
tries = 0
while True:
    tries += 1
    j = lambda: random.randrange(0, L // 3)
    u1, v1, s1 = L + j(), 5 * L + j(), 25 * L + j()
    u2, v2, s2 = 300 * L + j(), 1500 * L + j(), 7500 * L + j()
    w1, w2 = 3 * s1 - h - u1 - v1, 3 * s2 - h - u2 - v2
    Z1, Z2 = random.choice([150, 170]), random.choice([310, 410])
    top = 3 * max(w1, w2, s2 + P) + 1000
    good = True
    for e1 in (0, P):
        for e2 in (0, P):
            labels = [0, u1, v1, w1, s1 - Z1, s1 + e1, u2, v2, w2, s2 - Z2, s2 + e2, top]
            designed = set()
            ends = {(1, 2, 3), (6, 7, 8)}
            if e1 == 0: designed.add(frozenset(((5, 5, 5), (1, 2, 3))))
            if e2 == 0: designed.add(frozenset(((10, 10, 10), (6, 7, 8))))
            if not ok(labels, designed): good = False; break
        if not good: break
    if good: break
    if tries > 20000: print("no config"); sys.exit(1)
def a_of(c): return -(-c * b ** h // (6 * X))
def H(e1, e2):
    return 1 + p * p * (b ** u1 + b ** v1 + a_of(c1) * b ** w1 + b ** (s1 - Z1) + b ** (s1 + e1)
                        + b ** u2 + b ** v2 + a_of(c2) * b ** w2 + b ** (s2 - Z2) + b ** (s2 + e2)) + p * p * b ** top
if mode == 'bg':
    m = 2; V = P * (4 * top // P + 1); B = b ** V
    R = (B - 1) * (1 + B ** m) // p
    Cbg = sum((100 * p + i) * B ** i for i in range(m)) + b ** (7 * P) * sum((-100 * p + i * i) * B ** i for i in range(m))
    root = lambda e1, e2: R + Cbg + H(e1, e2) * B ** (m + 1)
else:
    root = H
N = {}
for e1 in (0, P):
    for e2 in (0, P):
        n = root(e1, e2)
        v = [a + c for a, c in zip(cnt(n * n), cnt(n ** 3))]
        N[(e1 > 0, e2 > 0)] = v
sub = lambda x, y: [a - c for a, c in zip(x, y)]
r1a = sub(N[(0, 0)], N[(1, 0)]); r1b = sub(N[(0, 1)], N[(1, 1)])
r2a = sub(N[(0, 0)], N[(0, 1)]); r2b = sub(N[(1, 0)], N[(1, 1)])
inter = [a - c - d + e for a, c, d, e in zip(N[(0, 0)], N[(0, 1)], N[(1, 0)], N[(1, 1)])]
print(f"mode={mode} c1={c1} c2={c2} seed={seed} SEP={SEP} L={L} tries={tries} offsets s1={s1} s2={s2} top={top}")
print(" N00-N10", r1a, " N01-N11", r1b, " pred d_c1", pred(c1), "OK" if r1a == r1b == pred(c1) else "MISMATCH")
print(" N00-N01", r2a, " N10-N11", r2b, " pred d_c2", pred(c2), "OK" if r2a == r2b == pred(c2) else "MISMATCH")
print(" interaction", inter, "OK" if not any(inter) else "MISMATCH")
