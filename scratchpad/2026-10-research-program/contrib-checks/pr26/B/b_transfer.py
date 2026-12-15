"""Referee B, PR 26: exact small tests of (5)-(7) combinatorics (own code, from the mathematics).
T1 per-word Bonferroni with position-dependent sets; T2 the moment transfer inequality (6) under dependent laws;
T3 model concentration E|X-d|^{2r} <= 2 r! h^r and the tail 2exp(-y^2/h)."""
from fractions import Fraction as Fr
from itertools import product, combinations
from math import comb, factorial, exp
import random
random.seed(26)

# ---------- T1 ----------
def t1(trials=20000):
    worst = 0
    for _ in range(trials):
        b = random.randint(2, 6); nw = random.randint(1, 6); j = random.randint(1, nw + 1)
        A = [set(random.sample(range(b), random.randint(0, b))) for _ in range(nw)]
        x = [random.randrange(b) for _ in range(nw)]
        hit = [x[w] in A[w] for w in range(nw)]
        avoid = 0 if any(hit) else 1
        trunc = sum((-1) ** k * sum(all(hit[w] for w in S) for S in combinations(range(nw), k)) for k in range(j))
        nxt = sum(all(hit[w] for w in S) for S in combinations(range(nw), j))
        assert abs(avoid - trunc) <= nxt, (b, A, x, j)
    return "T1 ok"

# ---------- T2 ----------
def subsets_upto(b, p):
    return [frozenset(c) for k in range(p + 1) for c in combinations(range(b), k)]

def t2(b, nw, nc, p, law_name, law):
    words = list(product(range(b), repeat=nw))
    wts = [law(w) for w in words]; Z = sum(wts)
    mu = {w: Fr(x, Z) for w, x in zip(words, wts) if x}
    star = Fr(1, b ** nw)
    C = range(nc)
    def N(w, pos):
        return sum(1 for v in range(b) if all(w[i] != v for i in pos))
    def X(w):
        return N(w, C) - N(w, range(nw))
    d = sum(Fr(X(w)) for w in words) * star  # model mean
    m_mu = sum(pr * (X(w) - d) ** p for w, pr in mu.items())
    m_st = sum((X(w) - d) ** p for w in words) * star
    lhs = abs(m_mu - m_st)
    S = subsets_upto(b, p)
    eps = 0
    for A in product(S, repeat=nw):
        pa = sum(pr for w, pr in mu.items() if all(w[i] not in A[i] for i in range(nw)))
        ps = Fr(1)
        for i in range(nw):
            ps *= Fr(b - len(A[i]), b)
        eps = max(eps, abs(pa - ps))
    rhs = (2 * b + d) ** p * eps
    assert lhs <= rhs, (b, nw, nc, p, law_name, lhs, rhs)
    return f"T2 b={b} |W|={nw} |C|={nc} p={p} law={law_name}: |dM|={float(lhs):.4g} <= (2b+d)^p eps={float(rhs):.4g} (eps={float(eps):.4g})"

# ---------- T3 ----------
def occ_law(b, g):  # law of number of missing labels after g uniform draws
    dist = {b: Fr(1)}
    for _ in range(g):
        nd = {}
        for n, pr in dist.items():
            nd[n] = nd.get(n, 0) + pr * Fr(b - n, b)
            if n:
                nd[n - 1] = nd.get(n - 1, 0) + pr * Fr(n, b)
        dist = nd
    return dist

def t3(b, g, h, rmax=4):
    dC = occ_law(b, g)
    law = {}
    for n, pr in dC.items():
        dx = {0: Fr(1)}  # x = new labels hit so far
        for _ in range(h):
            nd = {}
            for x, q in dx.items():
                nd[x] = nd.get(x, 0) + q * Fr(b - n + x, b)
                if n - x:
                    nd[x + 1] = nd.get(x + 1, 0) + q * Fr(n - x, b)
            dx = nd
        for x, q in dx.items():
            law[x] = law.get(x, 0) + pr * q
    d = sum(x * q for x, q in law.items())
    worst_m = 0; worst_t = 0
    for r in range(1, rmax + 1):
        mom = sum(q * (x - d) ** (2 * r) for x, q in law.items())
        if h:
            worst_m = max(worst_m, float(mom) / (2 * factorial(r) * h ** r))
    if h:
        for k in range(1, 4 * h + 1):
            y = Fr(k, 4)
            tail = sum(q for x, q in law.items() if abs(x - d) > y)
            worst_t = max(worst_t, float(tail) / (2 * exp(-float(y * y) / h)))
    else:
        assert all(x == 0 for x in law)
    return worst_m, worst_t

if __name__ == "__main__":
    print(t1())
    laws = {
        "uniform": lambda w: 1,
        "sum=0 mod b": lambda w: 1 if sum(w) % len(set(range(max(w) + 1))) == 0 else 0,  # placeholder replaced below
    }
    for (b, nw, nc, p) in [(2, 3, 1, 2), (3, 3, 1, 2), (3, 3, 2, 2), (3, 4, 2, 2), (2, 4, 2, 4), (3, 3, 1, 3)]:
        for name, law in [("sum=0 mod b", lambda w, b=b: 1 if sum(w) % b == 0 else 0),
                          ("sum=b exactly", lambda w, b=b: 1 if sum(w) == b else 0),
                          ("first two equal", lambda w: 1 if w[0] == w[1] else 0),
                          ("random weights", lambda w: random.randint(0, 5))]:
            print(t2(b, nw, nc, p, name, law))
    wm = wt = 0
    for b in (5, 10, 20, 40):
        for g in sorted({1, b // 2, b - 3, b}):
            for h in (0, 1, 2, 3, b // 4, b // 2):
                m, t = t3(b, g, h)
                wm = max(wm, m); wt = max(wt, t)
    print(f"T3 worst E|X-d|^(2r)/(2 r! h^r) = {wm:.4f} (claim <= 1); worst tail/(2e^(-y^2/h)) = {wt:.4f} (claim <= 1)")
