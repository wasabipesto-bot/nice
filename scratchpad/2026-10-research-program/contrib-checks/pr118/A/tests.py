"""PR 118 referee A: float sanity tests of the lemmas of §§2-5 on small instances (own code). python3 -I tests.py"""
import cmath, math, random
random.seed(11820)
e = lambda t: cmath.exp(2j * math.pi * t)
nint = lambda t: abs(t - round(t))

def FL(L, t):
    d = nint(t)
    return L if d == 0 else min(L, 1 / (2 * d))

out = []
# ---- (4): |S|^4/L^4 <= 10/L + 16/L^3 sum_{h,k<L} F_L(hk xi), xi = 6 c3, on random cubic phases
worst = 0
for trial in range(300):
    L = random.randint(2, 40)
    c3 = random.choice([random.random(), random.randint(0, 20) / random.randint(1, 30) + random.uniform(-1e-4, 1e-4)])
    c2, c1 = random.random(), random.random()
    x0 = random.randint(0, 1000)
    P = lambda m: c3 * m**3 + c2 * m**2 + c1 * m
    S = abs(sum(e(P(x0 + m)) for m in range(L)))
    rhs = 10 / L + 16 / L**3 * sum(FL(L, h * k * 6 * c3) for h in range(1, L) for k in range(1, L))
    worst = max(worst, (S / L) ** 4 / rhs)
out.append(f"(4) max lhs/rhs over 300 random blocks = {worst:.4f} (must be <= 1)")

# ---- (6): sum_{k<L, q not | k} F_L(hk xi) <= 2(L+q)(1+log q) when xi = (a+nu)/r, gcd(a,r)=1, L^2|nu| < 1/2
worst = 0
for trial in range(400):
    r = random.randint(1, 60)
    a = random.randint(0, r - 1)
    while math.gcd(a, r) != 1:
        a = random.randint(0, r - 1)
    L = random.randint(max(2, r), 200)
    nu = random.uniform(-1, 1) / (2.0001 * L * L)
    xi = (a + nu) / r
    h = random.randint(1, L - 1)
    g = math.gcd(h, r); q = r // g
    s = sum(FL(L, h * k * xi) for k in range(1, L) if k % q)
    bound = 2 * (L + q) * (1 + math.log(q)) if q > 1 else 0.0
    if q > 1:
        worst = max(worst, s / bound)
    elif s > 0:
        worst = float("inf")
out.append(f"(6) max sum/[2(L+q)(1+log q)] over 400 = {worst:.4f} (must be <= 1)")

# ---- sum_{h<L} (h,r)/h <= tau(r)(1 + log L)
worst = 0
for r in range(1, 400):
    tau = sum(1 for d in range(1, r + 1) if r % d == 0)
    for L in (2, 10, 100, 1000):
        s = sum(math.gcd(h, r) / h for h in range(1, L))
        worst = max(worst, s / (tau * (1 + math.log(L))))
out.append(f"gcd sum: max ratio = {worst:.4f} (must be <= 1)")

# ---- (8): ||2qB|| <= q/(dM) + 12 M ||2qA||, |sum_{x<N} e(Ax^2+Bx)| = dM > 0, N <= M, 1 <= q <= M
worst = 0
for trial in range(3000):
    M = random.randint(1, 120)
    N = random.randint(1, M)
    q = random.randint(1, M)
    if random.random() < 0.5:
        A = random.randint(0, 2 * q) / (2 * q) + random.uniform(-1, 1) * 10 ** random.uniform(-6, -1)
    else:
        A = random.random()
    B = random.random() if random.random() < 0.5 else random.randint(0, 40) / random.randint(1, 40) + random.uniform(-1e-3, 1e-3)
    S = abs(sum(e(A * x * x + B * x) for x in range(N)))
    if S < 1e-9:
        continue
    lhs = nint(2 * q * B)
    rhs = q / S + 12 * M * nint(2 * q * A)
    worst = max(worst, lhs / rhs if rhs > 0 else (0 if lhs < 1e-12 else float("inf")))
out.append(f"(8) max lhs/rhs over 3000 = {worst:.4f} (must be <= 1)")

# ---- §5: envelope g(a,a'), weight P_a; column claims; J bound; envelope dominates factors
def gfun(a, a2, b):
    s = min(a, b - 1 - a)
    if s == 0:
        return 1.0
    return min(1.0, (2 / (math.pi * s) + 2 / b) * (abs(math.sin(math.pi * (a + a2 / b) / 2)) + math.pi / (2 * b)))

for k in (3, 4, 5, 6, 8, 10, 12):
    b = 2 ** k
    P = [math.sin(math.pi * a / (2 * b)) + math.cos(math.pi * a / (2 * b)) for a in range(b)]
    G = 5 + 0.64 * math.log(b)
    a2s = range(b) if b <= 256 else random.sample(range(b), 256) + [0, 1, b // 2, b - 1]
    col = max(sum(P[a] * gfun(a, a2, b) for a in range(b)) / (G * P[a2]) for a2 in a2s)
    sup = [max(gfun(a, a2, b) for a2 in (range(b) if b <= 256 else range(0, b, 7))) for a in range(b)]
    # sup over a' of |sin(pi(a+a'/b)/2)| <= 1: use analytic sup for large b
    sup_an = [1.0 if min(a, b - 1 - a) == 0 else min(1.0, (2 / (math.pi * min(a, b - 1 - a)) + 2 / b) * (1 + math.pi / (2 * b))) for a in range(b)]
    free = sum(P[a] * sup_an[a] for a in range(b)) / (2 * G)
    J = sum((2 / (math.pi * s) + 2 / b) * (1 + math.pi * (s + 1) / (2 * b)) for s in range(1, b // 2))
    Jb = 2 / math.pi * (1 + math.log(b)) + 1.5 + (1 + math.log(b)) / b + math.pi / 8 + math.pi / (4 * b)
    pairs = max(abs(abs(math.sin(math.pi * (s + a2 / b) / 2)) + abs(math.sin(math.pi * (b - 1 - s + a2 / b) / 2)) - P[a2])
                for s in range(b // 2) for a2 in list(a2s)[:64])
    out.append(f"§5 b=2^{k}: max col/(G P_a') = {col:.4f}; free/(2G) = {free:.4f}; J = {J:.4f} <= bound {Jb:.4f}: {J <= Jb}; pairing identity err {pairs:.2e}")

# envelope dominates the true factor phi_f(t) and the model mu*phi_1(t)
for b in (64, 256, 1024):
    worst = -1
    for trial in range(1500 if b < 1024 else 400):
        th = random.random()
        t = random.random() if trial % 3 else random.randint(0, b * b - 1) / (b * b) + random.uniform(-1, 1) / b ** 3
        t %= 1.0
        f = [e(th) if d < b // 2 else 1 for d in range(b)]
        phi = abs(sum(f[d] * e(-d * t) for d in range(b))) / b
        mu = abs((1 + e(th)) / 2) * abs(sum(e(-d * t) for d in range(b))) / b
        a = int(math.floor(b * t)); v = b * t - a; a2 = int(math.floor(b * v))
        a = min(a, b - 1); a2 = min(a2, b - 1)
        env = gfun(a, a2, b)
        worst = max(worst, phi - env, mu - env)
    out.append(f"envelope b={b}: max(|factor| - envelope) = {worst:.2e} (must be <= ~0)")

print("\n".join(out))
