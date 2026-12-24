# Audit 19, round 13 phase 1: independent small and degenerate instances of the frozen statements (my programs).
import math, cmath, random, itertools, sys
from fractions import Fraction as Fr
random.seed(19)
bad = []; cnt = {}
def tick(n): cnt[n] = cnt.get(n, 0) + 1
def Fmin(t):
    t = abs(t)
    return (2 - t + math.sin(math.pi * t) / math.pi) / 4 if t <= 2 else 0.0
def eX(t): return cmath.exp(2j * math.pi * t)
def cg(g): return 3 if g == 1 else 1
# ---- M3 sub_count: m >= 2, k | m, g = gcd(s, m) | k, any s, l, a0, i, T >= 0 (incl. T = 0, s = 0, k = m)
for m in range(2, 11):
    for k in [k for k in range(1, m + 1) if m % k == 0]:
        for s in range(-m, 2 * m + 1):
            g = math.gcd(s, m)
            if k % g: continue
            for l, a0 in ((0, 0), (-3, 2), (7, -5)):
                for T in range(0, 7):
                    a = lambda j: (l + (a0 + j) * s) % m
                    for i in range(0, T + 2):
                        c = sum(1 for j in range(T) if any((a(i) - a(j) + e) % k == 0 for e in (0, 1, -1)))
                        tick('M3')
                        if c > cg(g) * (1 + (T - 1) * g / k) + 1e-12: bad.append(('M3', m, k, s, l, a0, T, i, c))
# ---- M2 sub_kernel at the boundary values of B and Delta (B = 1 exactly; Delta = B v + 1/2)
for B in (1.0, 1.0 + 1e-9, 1.5, 2.0, 3.0 + 1 / 7):
    H = range(-int(2 * B) - 1, int(2 * B) + 2)
    for D in [x / 40 for x in range(-200, 201)] + [B * v + 0.5 for v in range(-3, 4)] + [B * v - 0.5 for v in range(-3, 4)]:
        re = sum(Fmin(h / B) * math.cos(2 * math.pi * h * D / B) for h in H)
        tick('M2')
        if re > B + 1e-12: bad.append(('M2a', B, D, re))
        if all(abs(B * v - D) >= 0.5 for v in range(-10, 11)) and re > 1e-12: bad.append(('M2b', B, D, re))
# ---- M4 sub_mass and M5a med_sub on random and structured index sets, every n*k = m
def mass(m, n, alphas, sign=-1):
    b = m + 1; tot = 0.0
    for z in range(-2 * b // n - 2, 2 * b // n + 3):
        w = Fmin(z * n / b)
        if w == 0: continue
        S = sum(eX(sign * z * n * al / b) for al in alphas)
        tot += w * abs(S) ** 2
    return tot
for m in range(2, 13):
    for n in [n for n in range(1, m + 1) if m % n == 0]:
        k = m // n
        for trial in range(6):
            I = random.sample(range(10), random.randint(0, 6))
            al = {i: random.randrange(m) for i in range(10)}
            if trial == 0: al = {i: 0 for i in range(10)}          # all residues equal
            C = max([sum(1 for j in I if any((al[i] - al[j] + e) % k == 0 for e in (0, 1, -1))) for i in I] or [0])
            lhs = mass(m, n, [al[i] for i in I]); rhs = (m + 1) / n * len(I) * C
            tick('M4')
            if lhs > rhs + 1e-9: bad.append(('M4', m, n, I, lhs, rhs))
for m in range(2, 11):
    for s in range(0, m):
        g = math.gcd(s, m)
        for T in range(1, 6):
            n2 = (T + 1) // 2
            for l, a0 in ((0, 0), (3, -2)):
                ai = [(l + (a0 + i) * s) % m for i in range(T)]; bj = [(j * s) % m for j in range(T)]
                for trial in range(1):
                    I = random.sample(range(T), n2); J = random.sample(range(T), n2)
                    for n in [n for n in range(1, m + 1) if m % n == 0]:
                        k = m // n
                        if k % g: continue
                        b = m + 1; tot = 0.0
                        for z in range(-2 * b // n - 2, 2 * b // n + 3):
                            w = Fmin(z * n / b)
                            if w == 0: continue
                            P = abs(sum(eX(-z * n * ai[i] / b) for i in I)) / n2
                            Q = abs(sum(eX(z * n * bj[j] / b) for j in J)) / n2
                            tot += w * P * Q
                        rhs = 2 * cg(g) * (g + k / T) * (b / m)
                        tick('M5a')
                        if tot > rhs + 1e-9: bad.append(('M5a', m, s, T, n, tot, rhs))
# ---- S1 labels against the package's definitions, exact (digit m u = floor((m+1) fract u))
def fl(q): return q.numerator // q.denominator
def digit(m, u): return fl((m + 1) * (u - fl(u)))
def phase(m, x, k): return Fr(x ** 3) * Fr(k * (k - 1), 2) + Fr(x ** 3 * k, m) + Fr(x ** 3, m * m)
def square(m, x, e, a): return digit(m, Fr(x * x * (e + m * a), m * m))
def labC(m, x, k): return (m + 1) * ((x ** 3 * (m * m * (k * max(k - 1, 0) // 2) + m * k + 1)) % m ** 3) // m ** 3
def labCn(m, x, n): return (m + 1) * ((x ** 3 * (max(m * m * (n * (n + 1) // 2) - m * n, 0) + 1)) % m ** 3) // m ** 3
def labS(m, x, a): return (m + 1) * ((x * x * (1 + m * a)) % (m * m)) // (m * m)
def labSn(m, x, a): return (m + 1) * ((x * x * max(m * a - 1, 0)) % (m * m)) // (m * m)
for m in list(range(1, 26)) + [288, 1152, 9 * 2 ** 21]:
    xs = range(0, m + 3) if m < 30 else [1, 2, 3, m // 3 - 2, m // 2 + 1, m - 3, m - 1, m, m + 1]
    for x in xs:
        for k in list(range(0, 9)) + [m, 2 * m + 5]:
            tick('S1')
            if labC(m, x, k) != digit(m, phase(m, x, k) / m): bad.append(('labC', m, x, k))
            if labCn(m, x, k) != digit(m, phase(m, x, -k) / m): bad.append(('labCn', m, x, k))
            if labS(m, x, k) != square(m, x, 1, k): bad.append(('labS', m, x, k))
            if k >= 1 and labSn(m, x, k) != square(m, x, -1, k): bad.append(('labSn', m, x, k))
# ---- S3a cube_root_unique: a = 0..13, all odd y, r below 2^a (and one period beyond)
for a in range(0, 14):
    M = 2 ** a; seen = {}
    for y in range(1, 2 * M + 2, 2):
        c = pow(y, 3, M) if M > 1 else 0
        if c in seen and seen[c] % M != y % M: bad.append(('S3a', a, y, seen[c]))
        seen.setdefault(c, y); tick('S3a')
# ---- nest_sum (A3): random instances incl. non-nested S, negative U, k0 = L; and the counterexample with L < k0
for trial in range(3000):
    k0 = random.randint(0, 3); L = k0 + random.randint(0, 3); H = list(range(random.randint(0, 6)))
    a = {h: random.random() * 2 for h in H}
    u = {}; v = 5.0
    for k in range(k0, L + 2): v -= random.random(); u[k] = max(v, 0.0)
    u[L + 1] = max(u[L + 1], 0.0)
    for k in range(k0, L + 1): u[k] = max(u[k], u[k + 1])
    S = {k: set(h for h in H if random.random() < .5) for k in range(k0, L + 1)}
    Uh = {}
    for h in H:
        cap = u[k0]
        for k in range(k0, L + 1):
            if h not in S[k]: cap = min(cap, u[k + 1])
        Uh[h] = cap - random.random() * 3
    M = {k: sum(a[h] for h in S[k]) + random.random() for k in range(k0, L + 1)}
    Mt = sum(a.values()) + random.random()
    lhs = sum(a[h] * Uh[h] for h in H); rhs = sum((u[k] - u[k + 1]) * M[k] for k in range(k0, L + 1)) + u[L + 1] * Mt
    tick('A3')
    if lhs > rhs + 1e-9: bad.append(('A3', k0, L, lhs, rhs))
for n in sorted(cnt): print(n, cnt[n], 'instances')
print('BAD:', bad[:10], len(bad))
