# Referee's own construction of the roots of Proposition 5 (P6-TEMPLATES), exact integers, own digit routine.
# usage: python3 -I roots.py MODE b [b ...]
#   MODE = sample : per class t in {4..60} + last 15 labels + every 97th label; the five extra vectors; Phi det
#   MODE = full   : per class every t = 4..m, and the index of the span of all actual vectors in Z^m (label 0 dropped)
import sys
from collections import Counter
from fractions import Fraction

def digits(x, b):
    # divide and conquer; checked against plain repeated division below
    if x < b:
        return [x]
    pw = [b]
    while pw[-1] * pw[-1] <= x:
        pw.append(pw[-1] * pw[-1])
    # pw[k] = b^(2^k); x < pw[-1]^2
    def rec(y, k):  # exactly 2^(k+1) digits of y < b^(2^(k+1))
        if k < 0:
            return [y]
        q, r = divmod(y, pw[k])
        return rec(r, k - 1) + rec(q, k - 1)
    d = rec(x, len(pw) - 1)
    while len(d) > 1 and d[-1] == 0:
        d.pop()
    return d

def digits_plain(x, b):
    d = []
    while x:
        x, r = divmod(x, b); d.append(r)
    return d or [0]

def hist(n, b):
    d2, d3 = digits(n * n, b), digits(n ** 3, b)
    return len(d2) + len(d3), Counter(d2 + d3)

def polyval(R, y):
    return sum(a * y ** k for k, a in enumerate(R))

def diff(h1, h2):
    v = Counter(h1); v.subtract(h2)
    return {k: x for k, x in v.items() if x}

def Ht(x, b):  # H~(x): nonzero digits of x minus e_0 each
    v = Counter()
    for d in digits_plain(x, b):
        if d:
            v[d] += 1; v[0] -= 1
    return v

def mul(p, q):
    r = [0] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, c in enumerate(q):
            r[i + j] += a * c
    return r

def family(t):
    if t % 3 == 1:
        l = (t - 1) // 3; return [1, 1, 0, l], [1, 1, 0, 0, l], 1
    if t % 3 == 2:
        l = (t - 8) // 3; return [1, 2, 0, l], [1, 2, 0, 0, l], 8
    l = (t - 3) // 3; return [1, 1, 0, 0, 0, 0, 1, 0, l], [1, 1, 0, 0, 1] + [0] * 8 + [l], 3

PAIRS = {"D": ([1, 1, 1], [1, 1, 0, 1]), "E": ([1, 0, 1, 2], [1, 1, 2]), "F": ([1, 0, 1, 1, 1], [1, 1, 0, 1, 1])}

def run(b, mode):
    m = b - 1
    assert b % 5 != 1 and b % 4 != 3
    K = (b - 2) // 5
    # A: least integer with A*b^K in I_b, found by direct digit count (no closed form)
    roots = [r for r in range(m) if (r * r * (r + 1) - b * (b - 1) // 2) % m == 0]
    A = 1
    while True:
        L, _ = hist(A * b ** K, b)
        if L == b: break
        assert L < b; A += 1
    # check the whole block [A b^K, (A+1) b^K) is in I_b at both ends
    assert hist((A + 1) * b ** K - 1, b)[0] == b
    lines = [f"BASE b={b} b%5={b%5} b%3={b%3} K={K} A={A} classes={len(roots)}"]
    allok = True
    for r in roots:
        def member(Ax, P1, P2, H, R, g):
            n = Ax * b ** K + P1 * b ** H + P2 * b ** (4 * H) + polyval(R, b ** g)
            L, h = hist(n, b)
            assert L == b, ("not in I_b", b, r)
            assert n % m == r % m, ("wrong class", b, r)
            return h
        bad = 0
        # (a) cube templates
        if mode == "full":
            ts = [t for t in range(4, m + 1) if t not in (5, 8)]
        else:
            ts = sorted(set([t for t in range(4, 61) if t not in (5, 8)] + list(range(m - 14, m + 1)) + list(range(9, m + 1, 97))))
        vecs = {}
        for t in ts:
            R, Rp, c = family(t)
            R1 = sum(R)
            u = (r - A - R1) % m
            v = diff(member(A, u, 0, 160, R, 4), member(A, u, 0, 160, Rp, 4))
            pred = diff(Counter({t: 1, 0: 1}), Counter({c: 1, t - c: 1})) if c != t - c else {t: 1, 0: 1, c: -2}
            if v != pred:
                bad += 1; lines.append(f"  MISMATCH tau b={b} r={r} t={t} got={v} pred={pred}")
            vecs[t] = v
        # (b) W-type
        extra = []
        for k in "DEF":
            R, Rp = PAIRS[k]; u = (r - A - sum(R)) % m
            hs = {(RR, w): member(A, u, w, 39, PP, 3) for RR, PP in (("R", R), ("Rp", Rp)) for w in (0, m)}
            v = Counter(hs[("R", m)]); v.subtract(hs[("R", 0)]); v.subtract(hs[("Rp", m)]); v.update(hs[("Rp", 0)])
            v = {a: x for a, x in v.items() if x}
            d = Counter(x for x in mul(R, R) if x); d.subtract(Counter(x for x in mul(Rp, Rp) if x))
            pred = Counter()
            for s, x in d.items():
                if x:
                    pred[3 * s - 1] += x; pred[b - 3 * s] += x; pred[0] -= 2 * x
            pred = {a: x for a, x in pred.items() if x}
            if v != pred:
                bad += 1; lines.append(f"  MISMATCH W{k} b={b} r={r}")
            extra.append(v)
        # (c) Q-type
        P = (b - 1) // 12
        for k in "DF":
            R, Rp = PAIRS[k]; tp = (r - A - sum(R)) % m
            X, rem = [], tp
            for i in range(13):
                xi = min(P, rem); X.append(xi); rem -= xi
            assert rem == 0
            Xv = sum(x * b ** i for i, x in enumerate(X))
            v = diff(member(A, Xv, 0, 351, R, 27), member(A, Xv, 0, 351, Rp, 27))
            d = Counter(x for x in mul(R, R) if x); d.subtract(Counter(x for x in mul(Rp, Rp) if x))
            kp = Counter(x for x in mul(mul(R, R), R) if x); kp.subtract(Counter(x for x in mul(mul(Rp, Rp), Rp) if x))
            pred = Counter()
            for s, x in d.items():
                if not x: continue
                for val in [s, 3 * A * s] + [3 * s * xi for xi in X if xi]:
                    assert val < b
                    for a, y in Ht(val, b).items(): pred[a] += x * y
            for c, x in kp.items():
                if x: pred[c] += x; pred[0] -= x
            pred = {a: x for a, x in pred.items() if x}
            if v != pred:
                bad += 1; lines.append(f"  MISMATCH Q{k} b={b} r={r} got={v} pred={pred}")
            extra.append(v)
        # Phi images, det
        def phi(v):
            s = sum(d * x for d, x in v.items())
            assert sum(v.values()) == 0 and s % m == 0
            return [v.get(2, 0), v.get(5, 0), sum(x for d, x in v.items() if d % 3 == 1),
                    sum(x for d, x in v.items() if d % 3 == 2 and d > 0), s // m]
        rows = [phi(v) for v in extra]
        dt = det(rows)
        msg = f"  r={r} labels_checked={len(ts)} mismatches={bad} phi={rows} det={dt}"
        if mode == "full":
            # index of span{actual tau_t} + 5 extra actual vectors in Z^m (coordinates 1..m)
            red = [dict(v) for v in extra]
            for t in sorted(vecs, reverse=True):
                tv = vecs[t]
                assert tv.get(t) == 1 and all(a <= t for a in tv), "tau not unitriangular"
                for w in red:
                    x = w.get(t, 0)
                    if x:
                        for a, y in tv.items():
                            w[a] = w.get(a, 0) - x * y
                            if w[a] == 0: del w[a]
            cols = [1, 2, 3, 5, 8]
            for w in red:
                assert all(a in cols or a == 0 for a in w), w
            E = [[w.get(c, 0) for c in cols] for w in red]
            idx = abs(det(E))
            msg += f" pivots={len(vecs)} index_in_Z^m={idx} (m={m}) {'INDEX=m' if idx == m else 'INDEX WRONG'}"
            if idx != m: bad += 1
        if bad or abs(dt) != 3: allok = False
        lines.append(msg)
    lines.append(f"END b={b} {'ALLOK' if allok else 'FAIL'}")
    return lines

def det(M):
    M = [[Fraction(x) for x in r] for r in M]; n = len(M); D = Fraction(1)
    for i in range(n):
        p = next((j for j in range(i, n) if M[j][i] != 0), None)
        if p is None: return 0
        if p != i: M[i], M[p] = M[p], M[i]; D = -D
        D *= M[i][i]
        for j in range(i + 1, n):
            f = M[j][i] / M[i][i]
            M[j] = [a - f * c for a, c in zip(M[j], M[i])]
    return int(D)

if __name__ == "__main__":
    import random
    rnd = random.Random(1)
    for _ in range(300):
        b = rnd.randrange(2, 9000); x = rnd.randrange(0, b ** rnd.randrange(1, 300))
        assert digits(x, b) == digits_plain(x, b)
    print("digit routine: 300 random cases agree with plain division")
    mode = sys.argv[1]
    for b in map(int, sys.argv[2:]):
        print("\n".join(run(b, mode)), flush=True)
