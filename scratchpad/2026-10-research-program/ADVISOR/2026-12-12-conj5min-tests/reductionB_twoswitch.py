"""Two-switch interaction test (answer 2, Test C, (74)), base 8, bare H (no rational background, which would need
V >= 4*top digits per column), offsets spread to 1e5..1e6 digits so that all distinct sums of <= 3 labels are
>= SEP apart (designed pairs excepted; the designed partner's own guard copies >= 25 apart).
Prediction: N00-N10 = N01-N11 = d_c1, N00-N01 = N10-N11 = d_c2, N00-N01-N10+N11 = 0.
Usage: reductionB_twoswitch.py c1 c2 seed SEP scale"""
import sys, random, itertools, time
b = 8; p = 7; P = 49; X = p ** 6; h = 10
c1, c2, seed, SEP, scale = (int(a) for a in sys.argv[1:6])
BG = len(sys.argv) > 6 and sys.argv[6] == "bg"
random.seed(seed)
def cnt(N):
    v = [0] * b
    for ch in format(N, 'o'): v[int(ch)] += 1
    return v
def pred(c):
    e = [0] * b
    if c < p: e[c + 1] += 1; e[c] -= 1; e[1] -= 1; e[0] += 1
    else: e[0] += 2; e[p] -= 1; e[3] += 1; e[2] -= 1; e[1] -= 1
    return e
def ok(labels, e1, e2):
    sums = sorted((sum(labels[i] for i in comb), comb) for r in (1, 2, 3)
                  for comb in itertools.combinations_with_replacement(range(len(labels)), r))
    for (x1, a1), (x2, a2) in zip(sums, sums[1:]):
        if x2 - x1 >= SEP: continue
        A = tuple(i for i in a1 if labels[i]); B = tuple(i for i in a2 if labels[i])
        if A == B: continue
        if e1 == 0 and {A, B} == {(5, 5, 5), (1, 2, 3)}: continue
        if e2 == 0 and {A, B} == {(10, 10, 10), (6, 7, 8)}: continue
        if (A in ((1, 2, 3), (6, 7, 8)) or B in ((1, 2, 3), (6, 7, 8))) and x2 - x1 >= 25: continue
        return False
    return True
t0 = time.time(); tries = 0
while True:
    tries += 1
    u1, v1 = random.randrange(scale, 3 * scale), random.randrange(scale, 3 * scale)
    s1 = random.randrange(3 * scale, 5 * scale)
    u2, v2 = random.randrange(scale, 10 * scale), random.randrange(scale, 10 * scale)
    s2 = random.randrange(5 * scale, 10 * scale)
    w1, w2 = 3 * s1 - h - u1 - v1, 3 * s2 - h - u2 - v2
    if w1 <= 0 or w2 <= 0: continue
    Z1, Z2 = random.randrange(150, 600), random.randrange(150, 600)
    top = 3 * max(u1, v1, w1, s1, u2, v2, w2, s2) + 1000
    if all(ok([0, u1, v1, w1, s1 - Z1, s1 + e1, u2, v2, w2, s2 - Z2, s2 + e2, top], e1, e2) for e1 in (0, P) for e2 in (0, P)):
        break
    if tries > 3000: print("no configuration found"); sys.exit(1)
a_ = lambda c: -(-c * b ** h // (6 * X))
def H(e1, e2):
    return 1 + p * p * (b ** u1 + b ** v1 + a_(c1) * b ** w1 + b ** (s1 - Z1) + b ** (s1 + e1)
                        + b ** u2 + b ** v2 + a_(c2) * b ** w2 + b ** (s2 - Z2) + b ** (s2 + e2)) + p * p * b ** top
if BG:
    import os; VF = int(os.environ.get("VF", "4")); m = 2; V = P * (VF * top // P + 1); B = b ** V
    R = (B - 1) * (1 + B ** m) // p
    if os.environ.get("NOX"):
        Cbg = sum((100 * p + i) * B ** i for i in range(m))      # no offset: macro exponents aV only (certificate (49) met)
    else:
        Cbg = sum((100 * p + i) * B ** i for i in range(m)) + b ** (7 * P) * sum((-100 * p + i * i) * B ** i for i in range(m))
    root = lambda e1, e2: R + Cbg + H(e1, e2) * B ** (m + 1)
else:
    root = H
N = {}
for e1 in (0, P):
    for e2 in (0, P):
        n = root(e1, e2)
        N[(e1 > 0, e2 > 0)] = [x + y for x, y in zip(cnt(n * n), cnt(n ** 3))]
sub = lambda x, y: [a - c for a, c in zip(x, y)]
r1a, r1b = sub(N[(0, 0)], N[(1, 0)]), sub(N[(0, 1)], N[(1, 1)])
r2a, r2b = sub(N[(0, 0)], N[(0, 1)]), sub(N[(1, 0)], N[(1, 1)])
inter = [a - c - d + e for a, c, d, e in zip(N[(0, 0)], N[(0, 1)], N[(1, 0)], N[(1, 1)])]
ok_all = r1a == r1b == pred(c1) and r2a == r2b == pred(c2) and not any(inter)
print(f"{'background' if BG else 'bare'} c1={c1} c2={c2} seed={seed} SEP={SEP} scale={scale} tries={tries}: top={top} digits (cube of H ~ {3*top} octal digits); "
      f"switch1 {r1a}/{r1b} pred {pred(c1)}; switch2 {r2a}/{r2b} pred {pred(c2)}; interaction {inter}: {'OK' if ok_all else 'MISMATCH'} ({time.time()-t0:.0f} s)", flush=True)
