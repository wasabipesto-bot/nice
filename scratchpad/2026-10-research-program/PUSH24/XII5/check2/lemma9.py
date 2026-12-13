# Lemma 9: identity {h in [1,2m): r_h | D} = {h: (m/(dD)) | h}, and the subgroup mass bound, random tests.
import sys, math, cmath, random
sys.path.insert(0, '/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII5/check2')
from ends import divisors
PI = math.pi
def Fh(t):
    t = abs(t)
    return 0.0 if t >= 2 else (2 - t + math.sin(PI * t) / PI) / 4
random.seed(9)
idbad = 0; idn = 0; worst = 0; nm = 0
for trial in range(300):
    m = random.choice([360, 720, 840, 1260, 1680, 2520, 900, 1024, 1350, 2048, 1800, 4 * 251, 9 * 113, 8 * 127, 600, 5040])
    b = m + 1
    x = random.randint(1, m - 1)
    X = x ** 3
    s = (x * x) % m
    g = math.gcd(s, m); d = math.gcd(X, m)
    D = random.choice(divisors(m // d))
    n = m // (d * D)
    for h in range(1, 2 * m):
        gg = math.gcd(h, m); l = m // gg
        e0 = math.gcd(l, X); r = l // e0
        idn += 1
        if (D % r == 0) != (h % n == 0):
            idbad += 1
    # mass bound
    per = m // g
    T = random.randint(2, max(2, min(per // 2, 60)))
    if 2 * T - 1 > per:
        continue
    l0 = random.randrange(m); kc = random.randrange(m)
    a = [(l0 + (kc + i) * s) % m for i in range(T)]
    bb = [(j * s) % m for j in range(T)]
    n2 = (T + 1) // 2
    ia = sorted(range(T), key=lambda i: a[i]); jb = sorted(range(T), key=lambda j: bb[j])
    if a[ia[T - n2]] >= bb[jb[n2 - 1]]:
        I, J = ia[T - n2:], jb[:n2]
    else:
        I, J = ia[:n2], jb[T - n2:]
    tot = 0.0
    for h in range(n, 2 * b, n):
        Ph = abs(sum(cmath.exp(-2j * PI * h * a[i] / b) for i in I)) / n2
        Qh = abs(sum(cmath.exp(-2j * PI * h * bb[j] / b) for j in J)) / n2
        tot += 2 * Fh(h / b) * Ph * Qh
    k = d * D
    Nk = 1 + ((T - 1) * g) // k
    cg = 3 if g == 1 else 1
    M = min(cg * Nk * b * k / m, b) / n2 - 0.5
    nm += 1
    worst = max(worst, (tot + 0.5) / (M + 0.5))
print("identity:", idn, "h tested, failures", idbad, "; mass bound:", nm, "tests, max ratio (incl h=0)", worst)
