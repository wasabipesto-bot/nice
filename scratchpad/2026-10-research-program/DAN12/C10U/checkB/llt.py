import math, random

def counts(b, N):
    c = [1]
    for _ in range(N):
        L = len(c) + b - 1
        pre = [0]
        for v in c:
            pre.append(pre[-1] + v)
        out = []
        for x in range(L):
            hi = min(x, len(c) - 1)
            lo = max(0, x - b + 1)
            out.append(pre[hi + 1] - pre[lo])
        c = out
    return c

def epsU(N):
    return 0.2001 / N + (1 + 0.7237 * math.sqrt(N)) * math.exp(-0.4111 * N) + 0.7237 * math.sqrt(N) * 2 ** (1 - N) / (N - 1)

cache = {}
def U(b, N):
    if (b, N) not in cache:
        c = counts(b, N)
        tot = b ** N
        cache[(b, N)] = [v / tot for v in c]
    return cache[(b, N)]

worst = 0
for b, Ns in ((64, list(range(4, 25)) + [64]), (65, [4, 5, 9, 30]), (100, [4, 6, 12]), (127, [4, 7]), (128, [4, 5, 10]), (1000, [4, 5]), (4096, [4])):
    for N in Ns:
        u = U(b, N)
        cN = N * (b - 1) / 2
        s2 = N * (b * b - 1) / 12
        sig = math.sqrt(s2)
        m = 0
        for x, p in enumerate(u):
            y = x - cN
            err = abs(sig * math.sqrt(2 * math.pi) * p - math.exp(-y * y / (2 * s2)))
            m = max(m, err)
        ratio = m / epsU(N)
        worst = max(worst, ratio)
        print(f"b={b} N={N} maxerr={m:.3e} eps*={epsU(N):.3e} N*err={N*m:.4f} ratio={ratio:.3f}")
print("worst ratio", worst)

# edge average lemma 8.2 on random instances
random.seed(1)
viol = 0
for trial in range(400):
    b = random.choice([64, 65, 70, 100])
    N = random.choice([4, 6, 10, 20])
    E = random.choice([1, 2, 3])
    uN = U(b, N)
    X = E * (b - 1) / 2
    cNE = (N + E) * (b - 1) / 2
    s2 = N * (b * b - 1) / 12
    sig = math.sqrt(s2)
    eps = epsU(N)
    def make_w():
        kind = random.random()
        w = [0.0] * (E * (b - 1) + 1)
        if kind < 0.3:
            w[random.randrange(len(w))] = 1.0
        elif kind < 0.5:
            w[0] = 0.5; w[-1] = 0.5
        else:
            for i in range(len(w)):
                w[i] = random.random() ** 4
        t = sum(w)
        return [v / t for v in w]
    s = int(cNE + random.uniform(-2, 2) * sig)
    y0 = s - cNE
    u = y0 * y0 / (2 * s2); nup = abs(y0) * X / s2; num = (2 * abs(y0) * X + X * X) / (2 * s2)
    g0 = math.exp(-u)
    def avg(w):
        return sum(w[v] * (uN[s - v] if 0 <= s - v < len(uN) else 0.0) for v in range(len(w)))
    w1, w2 = make_w(), make_w()
    a1, a2 = sig * math.sqrt(2 * math.pi) * avg(w1), sig * math.sqrt(2 * math.pi) * avg(w2)
    lo, hi = g0 * math.exp(-num) - eps, g0 * math.exp(nup) + eps
    for a in (a1, a2):
        if not (lo - 1e-12 <= a <= hi + 1e-12):
            viol += 1; print("bracket viol", b, N, E, s, a, lo, hi)
    if math.exp(-num) > eps * math.exp(u):
        R = a1 / a2
        bnd = (math.exp(nup) - math.exp(-num) + 2 * eps * math.exp(u)) / (math.exp(-num) - eps * math.exp(u))
        if abs(R - 1) > bnd + 1e-12:
            viol += 1; print("ratio viol", b, N, E, s, R, bnd)
print("edge-average violations", viol)
