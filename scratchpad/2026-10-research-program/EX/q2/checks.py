# Sanity checks for Q-CUBES.md (agent Q2). Small exact computations, seconds on ivory.
# Usage: python3 -I checks.py
import cmath, math, random

def e(x):
    return cmath.exp(2j * math.pi * x)

def prime_powers(lo, hi):
    out = []
    for b in range(lo, hi + 1):
        n, p = b, None
        for q in range(2, b + 1):
            if n % q == 0:
                p = q
                break
        while n % p == 0:
            n //= p
        if n == 1:
            out.append((b, p))
    return out

# (1) Gauss sums: |mean_d e(c d^2/b)|*sqrt(b) and ||phi_hat||_1 / sqrt(b) for units c.
print("(1) Gauss-sum moduli, prime powers 5..150")
worst_mean, worst_l1 = 0.0, 0.0
odd_dev = 0.0
for b, p in prime_powers(5, 150):
    for c in range(1, b):
        if c % p == 0:
            continue
        vals = [e(c * d * d / b) for d in range(b)]
        m = abs(sum(vals)) / b
        worst_mean = max(worst_mean, m * math.sqrt(b / 2))
        if p != 2:
            odd_dev = max(odd_dev, abs(m * math.sqrt(b) - 1))
        if c <= 3:
            l1 = sum(abs(sum(vals[d] * e(-h * d / b) for d in range(b))) / b for h in range(b))
            worst_l1 = max(worst_l1, l1 / math.sqrt(2 * b))
print("  max |mean|/sqrt(2/b) =", round(worst_mean, 6), "(<= 1 claimed)")
print("  max | |mean|*sqrt(b) - 1 | over odd p =", f"{odd_dev:.2e}", "(0 claimed)")
print("  max ||phi_hat||_1 / sqrt(2b) =", round(worst_l1, 6), "(<= 1 claimed)")

# (2) W(phi) <= (4+ln b)*||phi_hat||_1 and W(1) <= 4 + ln b, sup over theta on a grid (grid gives a lower estimate of W)
print("(2) shifted weights (theta grid of 200 points)")
def W(phi, b, grid=200):
    tot = 0.0
    for j in range(b):
        s = 0.0
        for g in range(grid + 1):
            t = g / grid
            s = max(s, abs(sum(phi[d] * e(-(j + t) * d / b) for d in range(b))) / b)
        tot += s
    return tot
for b in (7, 13, 32, 49):
    one = [1] * b
    q = [e(d * d / b) for d in range(b)]
    l1 = sum(abs(sum(q[d] * e(-h * d / b) for d in range(b))) / b for h in range(b))
    print(f"  b={b}: W(1)={W(one,b):.3f} <= 4+ln b={4+math.log(b):.3f};  W(quad)={W(q,b):.3f} <= (4+ln b)*l1={(4+math.log(b))*l1:.3f}; sqrt(b)={math.sqrt(b):.3f}")

# (3) Lemma A.1 factorisation: DFT of a digit product on Z/b^w equals prod_s phi_s_hat(h b^s / b^w), exactly.
print("(3) digit-product DFT factorisation")
random.seed(1)
maxerr = 0.0
for b, w in ((5, 3), (7, 2), (4, 3)):
    phis = [[e(random.random()) * random.random() for _ in range(b)] for _ in range(w)]
    B = b ** w
    G = []
    for v in range(B):
        x, val = v, 1
        for s in range(w):
            val *= phis[s][x % b]
            x //= b
        G.append(val)
    for h in range(B):
        lhs = sum(G[v] * e(-h * v / B) for v in range(B)) / B
        rhs = 1
        for s in range(w):
            rhs *= sum(phis[s][d] * e(-h * b ** s * d / B) for d in range(b)) / b
        maxerr = max(maxerr, abs(lhs - rhs))
print("  max |lhs - rhs| =", f"{maxerr:.2e}")

# (4) sum over h = h' mod b^w of |kappa(h)| <= 3 + a ln b
print("(4) Dirichlet-kernel sums")
worst = 0.0
for b, a, w in ((5, 2, 1), (5, 3, 2), (7, 2, 2), (8, 2, 1), (9, 2, 1)):
    B = b ** (a + w)
    for hp in range(b ** w):
        s = 0.0
        for j in range(b ** a):
            h = hp + j * b ** w
            s += abs(sum(e(-h * u / B) for u in range(b ** a))) / b ** a
        worst = max(worst, s / (3 + a * math.log(b)))
print("  max ratio to 3 + a ln b =", round(worst, 4), "(<= 1 claimed)")

# (5) digit-sum relation on A_b and interval structure of I_b
print("(5) digit-sum relation on A_b")
def digits(x, b):
    out = []
    while x:
        out.append(x % b)
        x //= b
    return out
for b in (8, 9, 12, 13, 16, 17, 24, 25):
    L = (b + 3) // 5
    target = (b * (b - 1) // 2) % (b - 1)
    I = [n for n in range(1, b ** L) if len(digits(n * n, b)) + len(digits(n ** 3, b)) == b]
    contiguous = I == list(range(I[0], I[-1] + 1)) if I else None
    A = [n for n in I if (n * n * (n + 1)) % (b - 1) == target]
    bad = sum(1 for n in A if (sum(digits(n * n, b)) + sum(digits(n ** 3, b))) % (b - 1) != target)
    print(f"  b={b}: |I_b|={len(I)} contiguous={contiguous} b^(L-1)={b**(L-1)} |A_b|={len(A)} violations={bad}")

# (6) Weyl bound (cubic, divisor-free form (i)) against exact sums, small cases
print("(6) cubic Weyl bound (form ii, tau* computed exactly) vs exact sums")
def tau(n):
    c, d = 0, 1
    while d * d <= n:
        if n % d == 0:
            c += 1 if d * d == n else 2
        d += 1
    return c
TAU = [0] * (400 * 400 + 1)
for d in range(1, 400 * 400 + 1):
    for k in range(d, 400 * 400 + 1, d):
        TAU[k] += 1
worst = 0.0
random.seed(2)
for trial in range(60):
    p = random.choice([2, 3, 5, 7])
    sig = random.randint(3, 12)
    q = p ** sig
    a = random.randrange(1, q)
    while a % p == 0:
        a = random.randrange(1, q)
    X = random.randint(20, 400)
    beta, gam = random.random(), random.random()
    m0 = random.randint(0, 1000)
    S = abs(sum(e(a * m ** 3 / q + beta * m * m + gam * m) for m in range(m0, m0 + X))) / X
    q6 = q // math.gcd(q, 6)
    taus = max(TAU[1:X * X])
    bound = (8 * taus * (1 + math.log(q6)) * (1 / q6 + 3 / X + q6 / X ** 3)) ** 0.25
    worst = max(worst, S / bound)
print("  max exact/bound =", round(worst, 4), "(<= 1 claimed)")
