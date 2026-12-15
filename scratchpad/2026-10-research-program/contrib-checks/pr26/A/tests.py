"""Referee A, PR 26: own exact tests (stdlib only). Written from the mathematics, not from the contribution's code."""
import itertools, math, random, sys
from fractions import Fraction as F

random.seed(26)
fails = 0
def check(cond, msg):
    global fails
    if not cond:
        fails += 1
        print("FAIL", msg)

# ---------- 1. transfer inequality on dependent laws ----------
def stats(words_w, b, W, C):
    """words_w: list of (word, weight) with weights summing to 1."""
    return words_w

def missing(word, pos, b):
    s = set(word[i] for i in pos)
    return b - len(s)

def law_sum_mod(b, n, r=0):
    ws = [w for w in itertools.product(range(b), repeat=n) if sum(w) % b == r]
    return [(w, F(1, len(ws))) for w in ws]

def law_sum_exact(b, n, s):
    ws = [w for w in itertools.product(range(b), repeat=n) if sum(w) == s]
    return [(w, F(1, len(ws))) for w in ws]

def law_random(b, n):
    ws = list(itertools.product(range(b), repeat=n))
    wt = [random.randint(1, 5) for _ in ws]
    T = sum(wt)
    return [(w, F(x, T)) for w, x in zip(ws, wt)]

def law_model(b, n):
    ws = list(itertools.product(range(b), repeat=n))
    return [(w, F(1, len(ws))) for w in ws]

def E(law, f):
    return sum(p * f(w) for w, p in law)

def transfer_test(b, n, Cset, p, law, name):
    model = law_model(b, n)
    W = list(range(n))
    g, h = len(Cset), n - len(Cset)
    # d = model mean of X (any d >= 0 allowed by the inequality; use the true one, and also d=0 and d=h)
    d_true = F(b) * (F(b - 1, b) ** g - F(b - 1, b) ** n)
    # eps = max over position-dependent forbidden sets |A_w| <= p
    subsets = [frozenset(c) for k in range(min(p, b) + 1) for c in itertools.combinations(range(b), k)]
    eps = F(0)
    for A in itertools.product(subsets, repeat=n):
        f = lambda w: 1 if all(w[i] not in A[i] for i in W) else 0
        eps = max(eps, abs(E(law, f) - E(model, f)))
    for d in (d_true, F(0), F(h)):
        X = lambda w: missing(w, Cset, b) - missing(w, W, b) - d
        diff = abs(E(law, lambda w: X(w) ** p) - E(model, lambda w: X(w) ** p))
        bound = (2 * b + d) ** p * eps
        check(diff <= bound, f"transfer {name} b={b} n={n} C={Cset} p={p} d={d}: {diff} > {bound}")
    return eps, diff, bound

print("== 1. transfer inequality (exact, all A with |A_w|<=p) ==")
cases = []
for b, n in ((3, 3), (3, 4), (4, 3)):
    for Cset in ([0], [0, 1], list(range(n - 1)), []):
        for p in (1, 2, 3, 4):
            if b ** n * (sum(math.comb(b, k) for k in range(min(p, b) + 1)) ** n) > 3_000_000:
                continue
            for name, law in (("sum%b=0", law_sum_mod(b, n)), ("sum%b=1", law_sum_mod(b, n, 1)),
                              ("sum=exact", law_sum_exact(b, n, (b - 1) * n // 2)),
                              ("random", law_random(b, n))):
                e, dif, bd = transfer_test(b, n, Cset, p, law, name)
                cases.append((b, n, len(Cset), p, name, float(e), float(dif), float(bd)))
print(len(cases), "cases; worst ratio diff/bound:",
      max((c[6] / c[7] if c[7] else 0.0) for c in cases))
for c in cases[:: max(1, len(cases) // 12)]:
    print("  b=%d n=%d |C|=%d p=%d %-9s eps=%.4g diff=%.4g bound=%.4g" % c)

# ---------- 2. model facts for X = N(C) - N(W) ----------
print("== 2. model law of X: mean, conditional mean, tail, even moments ==")
def occ_law(b, g):
    """law of number of absent labels after g uniform draws"""
    dist = {b: F(1)}
    for _ in range(g):
        nd = {}
        for k, pr in dist.items():
            # absent count k: hit absent w.p. k/b
            if k:
                nd[k - 1] = nd.get(k - 1, 0) + pr * F(k, b)
            nd[k] = nd.get(k, 0) + pr * F(b - k, b)
        dist = nd
    return dist

def X_law(b, g, h):
    out = {}
    for k, pk in occ_law(b, g).items():
        # X = number of the k absent labels hit in h draws
        dist = {0: F(1)}
        for _ in range(h):
            nd = {}
            for x, pr in dist.items():
                nd[x + 1] = nd.get(x + 1, 0) + pr * F(k - x, b)
                nd[x] = nd.get(x, 0) + pr * F(b - k + x, b)
            dist = nd
        # conditional mean check
        cm = sum(x * pr for x, pr in dist.items())
        check(cm == k * (1 - F(b - 1, b) ** h), f"cond mean b={b} g={g} h={h} k={k}")
        for x, pr in dist.items():
            out[x] = out.get(x, 0) + pk * pr
    return out

worst_tail = 0.0; worst_mom = 0.0; nlaw = 0
for b in (5, 10, 20, 40):
    for g in (1, b // 2, b, 2 * b):
        for h in (1, 2, 5, b // 2, b):
            law = X_law(b, g, h); nlaw += 1
            d = F(b) * (F(b - 1, b) ** g - F(b - 1, b) ** (g + h))
            check(sum(x * p for x, p in law.items()) == d, f"mean b={b} g={g} h={h}")
            check(0 <= d <= h, "0<=d<=h")
            # tail at a grid of y
            for yy in [0.5 * i for i in range(1, 4 * h + 4)]:
                tail = float(sum(p for x, p in law.items() if abs(x - d) > yy))
                bd = 2 * math.exp(-yy * yy / h)
                check(tail <= bd + 1e-15, f"tail b={b} g={g} h={h} y={yy}: {tail} > {bd}")
                worst_tail = max(worst_tail, tail / bd)
            for r in range(1, 8):
                m = sum(p * (x - d) ** (2 * r) for x, p in law.items())
                bd = 2 * math.factorial(r) * h ** r
                check(m <= bd, f"moment b={b} g={g} h={h} r={r}")
                worst_mom = max(worst_mom, float(m) / bd)
print(nlaw, "laws; worst tail/bound", round(worst_tail, 4), "worst moment/bound", round(worst_mom, 4))

# ---------- 3. Bonferroni step (5) as a deterministic implication on toy laws ----------
print("== 3. mixed avoidance from per-pattern relative error (toy laws) ==")
def bonf_test(b, n, j, p, law):
    model = law_model(b, n)
    # delta = max relative error of patterns on <= j positions
    delta = F(0)
    for k in range(1, j + 1):
        for S in itertools.combinations(range(n), k):
            for v in itertools.product(range(b), repeat=k):
                pr = E(law, lambda w: 1 if all(w[S[i]] == v[i] for i in range(k)) else 0)
                delta = max(delta, abs(pr * b ** k - 1))
    subsets = [frozenset(c) for k in range(min(p, b) + 1) for c in itertools.combinations(range(b), k)]
    worst = 0.0
    for A in itertools.product(subsets, repeat=n):
        f = lambda w: 1 if all(w[i] not in A[i] for i in range(n)) else 0
        err = abs(E(law, f) - E(model, f))
        bd = delta * (1 + F(p, b)) ** n + (2 + delta) * math.comb(n, j) * F(p, b) ** j
        check(err <= bd, f"bonf b={b} n={n} j={j} p={p} A={A}")
        if bd:
            worst = max(worst, float(err / bd))
    return float(delta), worst

for b, n, j, p in ((3, 4, 2, 1), (3, 4, 3, 1), (4, 3, 2, 1), (4, 3, 2, 2), (3, 3, 2, 2)):
    for name, law in (("sum%b=0", law_sum_mod(b, n)), ("random", law_random(b, n))):
        dl, w = bonf_test(b, n, j, p, law)
        print(f"  b={b} n={n} j={j} p={p} {name}: delta={dl:.4g} worst err/bound={w:.4g}")

print("FAILS:", fails)
sys.exit(1 if fails else 0)
