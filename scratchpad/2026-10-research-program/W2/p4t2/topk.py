"""P4T2 tests (T1), (T2) of PROTOCOL.md: joint J-hits of several top digits of n^2, n^3 on I_b, against (q/b)^k.
Usage: python3 topk.py b N seed.  Python integers; a test, not a proof."""
import sys, math, random

b = int(sys.argv[1]); N = int(sys.argv[2]); random.seed(int(sys.argv[3]) * 1000 + b)

def icbrt(x):
    r = 1 << ((x.bit_length() + 2) // 3)
    while True:
        y = (2 * r + x // (r * r)) // 3
        if y >= r: break
        r = y
    while r ** 3 > x: r -= 1
    while (r + 1) ** 3 <= x: r += 1
    return r

def croot(x, e):
    r = math.isqrt(x) if e == 2 else icbrt(x)
    return r if r ** e == x else r + 1

L = (b + 3) // 5; tau = (b + 3) % 5; P = b ** (L - 1)
pts = [P, croot(b ** (3 * L - 2), 3), croot(b ** (2 * L - 1), 2), croot(b ** (3 * L - 1), 3), b ** L]
A, B = pts[tau], pts[tau + 1]
def ln(x):
    k = len(str(x)) * 0
    lo, hi = 0, 4 * L + 4
    while lo < hi:
        m = (lo + hi) // 2
        if b ** m > x: hi = m
        else: lo = m + 1
    return lo
l = {2: ln(A * A), 3: ln(A ** 3)}
assert l[2] == ln((B - 1) ** 2) and l[3] == ln((B - 1) ** 3) and l[2] + l[3] == b
q = b // 4; J = set(random.sample(range(b), q))
# tests: list of (name, [(e, d), ...])  d = top-distance
tests = []
for e in (2, 3):
    for d1 in (3, 5):
        tests.append((f"T1 e{e} consec3 d{d1}", [(e, d1), (e, d1 + 1), (e, d1 + 2)]))
        tests.append((f"T1 e{e} spread3 d{d1}", [(e, d1), (e, d1 + 2), (e, d1 + 5)]))
        tests.append((f"T1 e{e} pair d{d1}", [(e, d1), (e, d1 + 1)]))
for e1 in (2, 3):
    for e in (2, 3):
        for D in (1, 2):
            tests.append((f"T2 p1=e{e1}d3 S=e{e}x2 D{D}", [(e1, 3), (e, 3 + D), (e, 4 + D)]))
need = {}
for _, ps in tests:
    for (e, d) in ps: need.setdefault(e, set()).add(d)
lo_t = {e: l[e] - max(need[e]) for e in need}
cnt = [0] * len(tests)
for _ in range(N):
    n = random.randrange(A, B)
    top = {}
    for e in need:
        v = (n ** e) // (b ** lo_t[e])          # digits from level lo_t[e] up
        top[e] = v
    hitd = {}
    for e in need:
        v = top[e]; dmax = max(need[e])
        for d in need[e]:
            t = l[e] - d
            hitd[(e, d)] = ((v // b ** (t - lo_t[e])) % b) in J
    for i, (_, ps) in enumerate(tests):
        if all(hitd[p] for p in ps): cnt[i] += 1
print(f"b={b} L={L} tau={tau} l2={l[2]} l3={l[3]} q={q} N={N}")
for i, (name, ps) in enumerate(tests):
    k = len(ps); p0 = (q / b) ** k; f = cnt[i] / N
    sd = math.sqrt(p0 * (1 - p0) / N) / p0
    print(f"{name:28s} k={k} events={cnt[i]} ratio={f / p0:.4f} sigma={sd:.4f} z={(f / p0 - 1) / sd:+.2f}")
