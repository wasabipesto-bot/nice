# Referee B, PR 225, point (h) part 2 and point (b): the weighted difference on every root, two independent
# constructions (O's definition with the least inverse and an explicit class refresh; the Lean definitions
# low/high/step/paired transcribed with a non-least c), the notes' three table values, mutants.
import itertools, resource, sys
from fractions import Fraction as Fr

LIMIT = 2_000_000_000
try:
    resource.setrlimit(resource.RLIMIT_AS, (LIMIT, LIMIT)); print("memory bound: RLIMIT_AS set")
except Exception as e:
    print("memory bound: RLIMIT_AS refused (", type(e).__name__, "); ru_maxrss guard used")
def rss_guard():
    if resource.getrusage(resource.RUSAGE_SELF).ru_maxrss > LIMIT:
        print("ABORT: memory guard"); sys.exit(2)

def falling(m, k):
    v = 1
    for j in range(k): v *= (m - j)
    return v

def K_direct(p, R, U, path):
    if any(d == 0 or d in U for d in path): return Fr(0)
    if len(set(path)) < len(path): return Fr(0)
    cnt = {}
    for d in path: cnt[d % R] = cnt.get(d % R, 0) + 1
    w = Fr(1)
    for c, k in cnt.items():
        if k > p // 2: return Fr(0)
        w *= Fr(p ** k, falling(p - 1 if c == 0 else p, k))
    return w

def dig(v, b, n):
    return [(v // b ** j) % b for j in range(n)]

# ---------- O's construction ----------
def O_paths(p, R, r, m, l, a0, variant=None):
    """Yield (orig_path, list of refreshed paths) for every root y = a0 mod p in [0, p^i)."""
    i = r + m; b = p * R; P = p ** i
    inv = pow(R ** i, -1, P)
    roots = [y for y in range(P) if y % p == a0] if variant != "unconditioned" else [y for y in range(P) if y % p != 0]
    for y in roots:
        if variant == "noRi":
            V = [(inv * y ** e) % P for e in (2, 3)]
        else:
            V = [R ** i * ((inv * y ** e) % P) for e in (2, 3)]
        D = [dig(v, b, i) for v in V]
        if variant == "cubefirst":
            pairs = [(D[1][d], D[0][d]) for d in range(i)]
        else:
            pairs = [(D[0][d], D[1][d]) for d in range(i)]
        lower = [x for d in range(r) for x in pairs[d]]
        upper = [x for d in range(r, i) for x in pairs[d]]
        W = [v // b ** r for v in V]
        base = b ** (m - l)
        cls = []
        for e in range(2):
            opts = []
            for t in range(b ** l):
                w2 = W[e] % base + base * t
                if (w2 - W[e]) % (R ** m) == 0: opts.append(w2)
            assert len(opts) == p ** l, (len(opts), p ** l)
            cls.append(opts)
        refreshed = []
        combos = [(u, u2) for u in cls[0] for u2 in cls[1]] if variant != "tied" else \
                 [(cls[0][t], cls[1][t]) for t in range(p ** l)]
        for (w2, w3) in combos:
            D2 = dig(w2, b, m); D3 = dig(w3, b, m)
            up = []
            for d in range(m):
                up += [D3[d], D2[d]] if variant == "cubefirst" else [D2[d], D3[d]]
            refreshed.append(up)
        if variant == "dropzeros":
            # leading zeros of each word dropped: digits above the top nonzero digit are not read
            def strip(v, n):
                ds = dig(v, b, n)
                while ds and ds[-1] == 0: ds.pop()
                return ds
            lowerZ = strip(V[0] % b ** r, r) + strip(V[1] % b ** r, r)
            upperZ = strip(W[0], m) + strip(W[1], m)
            refZ = [strip(w2, m) + strip(w3, m) for (w2, w3) in combos]
            yield lowerZ, upperZ, refZ, y
        else:
            yield lower, upper, refreshed, y

def O_delta(p, R, r, m, l, a0, U, variant=None):
    tot = Fr(0); cnt = 0
    for lower, upper, refreshed, y in O_paths(p, R, r, m, l, a0, variant):
        k0 = K_direct(p, R, U, lower + upper)
        k1 = sum(K_direct(p, R, U, lower + up) for up in refreshed) / len(refreshed)
        tot += k0 - k1; cnt += 1
    return tot / cnt

# ---------- Lean transcription (Bridge.lean / Offsets.lean / Transfer.lean / Original.lean / Projection.lean) ----------
def lean_digits(b, n, u, v):
    return [(((u if j % 2 == 0 else v) // b ** (j // 2)) % b) for j in range(2 * n)]

def lean_score(p, R, U, x, y):
    U0 = set(U) | {0}
    ok = lambda s: len(set(s)) == len(s) and all(d not in U0 for d in s)
    if not (ok(x) and ok(y) and not (set(x) & set(y))): return Fr(0)
    w = Fr(1)
    for c in range(R):
        k = sum(1 for d in x if d % R == c) + sum(1 for d in y if d % R == c)
        avail = p - 1 if c == 0 else p
        w *= Fr(p ** k, falling(avail, k)) if k <= p // 2 else Fr(0)
    return w

def lean_delta(p, R, r, m, l, a0, U, c=None, check_low=True):
    i = r + m; b = p * R; P = p ** i; k = m - l
    if c is None:
        c = pow(R ** i, -1, P) + P  # deliberately not the least representative
    assert (R ** i * c) % P == 1 % P
    rep = lambda e, y: R ** i * ((c * y ** e) % P)
    low = lambda y: lean_digits(b, r, rep(2, y) % b ** r, rep(3, y) % b ** r)
    Bm = b ** m
    tot = Fr(0); lowbad = 0
    for h in range(p ** (i - 1)):
        y = a0 + p * h
        w = (rep(2, y) // b ** r % Bm, rep(3, y) // b ** r % Bm)
        a = low(y)
        if check_low and low(y % p ** r) != a: lowbad += 1
        off = lambda j: (b ** k * R ** (m - k) * j) % Bm
        s0 = lean_score(p, R, U, a, lean_digits(b, m, w[0], w[1]))
        s1 = Fr(0); nj = 0
        for j1 in range(p ** (m - k)):
            for j2 in range(p ** (m - k)):
                s1 += lean_score(p, R, U, a, lean_digits(b, m, (w[0] + off(j1)) % Bm, (w[1] + off(j2)) % Bm)); nj += 1
        tot += s0 - s1 / nj
    return tot / p ** (i - 1), lowbad

def low_mod_all(p, R, r, m):
    """Point (b): low(y mod p^r) = low(y) for EVERY y in [0, p^i) (any class), and the reason (agreement mod p^r, R^r)."""
    i = r + m; b = p * R; P = p ** i
    c = pow(R ** i, -1, P)
    rep = lambda e, y: R ** i * ((c * y ** e) % P)
    bad = 0
    for y in range(P):
        for e in (2, 3):
            if rep(e, y % p ** r) % b ** r != rep(e, y) % b ** r: bad += 1
    return bad

if __name__ == "__main__" and len(sys.argv) == 1:
    print("== table of the notes (a0 = 2) ==")
    for (p, R, r, m, l, U, claim) in [(5, 3, 1, 1, 1, set(), Fr(0)), (7, 3, 1, 1, 1, {1}, Fr(-7, 40)), (5, 4, 2, 2, 1, set(), Fr(-5, 256))]:
        dO = O_delta(p, R, r, m, l, 2, U)
        dL, lb = lean_delta(p, R, r, m, l, 2, U)
        print(f"(p,R,r,m,l)={(p,R,r,m,l)} U={sorted(U)}: O-direct {dO}, Lean-transcribed {dL}, notes {claim}, "
              f"agree {dO == dL == claim}, low(y mod p^r)!=low(y): {lb}")
    print("== every root, every unit class, several U ==")
    allok = True; n = 0
    params = [(5, 2, 1, 1, 1), (5, 2, 2, 1, 1), (5, 3, 2, 1, 1), (7, 2, 1, 1, 1), (7, 2, 2, 1, 1), (5, 4, 1, 1, 1),
              (11, 2, 1, 1, 1), (5, 2, 2, 2, 1), (5, 2, 2, 2, 2), (5, 2, 1, 2, 1), (7, 3, 2, 2, 1), (5, 6, 1, 1, 1), (13, 2, 1, 1, 1)]
    for (p, R, r, m, l) in params:
        for a0 in range(1, p):
            for U in (set(), {1}, {0}, {0, 2}):
                dO = O_delta(p, R, r, m, l, a0, U)
                dL, lb = lean_delta(p, R, r, m, l, a0, U)
                n += 1
                if dO != dL or lb: allok = False; print("MISMATCH", (p, R, r, m, l, a0, sorted(U)), dO, dL, lb)
                if a0 == 2 and U in (set(), {1}): print(f"  {(p,R,r,m,l)} a0=2 U={sorted(U)} delta={dO}")
            rss_guard()
    print(f"cases {n}, O-direct == Lean-transcribed on all: {allok}")
    print("== point (b): low(y mod p^r) vs low(y), all y in [0,p^i) ==")
    for (p, R, r, m) in [(5, 2, 2, 1), (5, 3, 2, 2), (7, 2, 3, 1), (5, 4, 3, 2), (3, 2, 3, 2)]:
        print(f"  {(p,R,r,m)}: residues with a difference: {low_mod_all(p, R, r, m)}")
    print("== mutants (must differ from the true delta on some case) ==")
    for var, lbl in [("tied", "refresh tied j2=j3"), ("unconditioned", "root not conditioned mod p (all units)"),
                     ("noRi", "word without the factor R^i"), ("dropzeros", "leading zeros dropped"),
                     ("cubefirst", "cube before square (control: symmetric kernel, must AGREE)")]:
        diff = 0; tot = 0; ex = None
        for (p, R, r, m, l) in [(5, 2, 1, 1, 1), (5, 2, 2, 1, 1), (7, 2, 1, 1, 1), (5, 3, 2, 1, 1), (5, 2, 2, 2, 1), (7, 3, 1, 1, 1), (5, 4, 2, 2, 1)]:
            for U in (set(), {1}):
                t = O_delta(p, R, r, m, l, 2, U)
                mu = O_delta(p, R, r, m, l, 2, U, variant=var)
                tot += 1
                if mu != t:
                    diff += 1
                    if ex is None: ex = ((p, R, r, m, l), sorted(U), str(t), str(mu))
        print(f"  {lbl}: differs on {diff}/{tot}; first {ex}")

def more():
    # second batch: larger p relative to the 2i letters, so that the weight is often nonzero
    import sys as _s
    nz = 0; n = 0; allok = True; nzK = 0; totK = 0
    for (p, R, r, m, l) in [(7, 3, 1, 1, 1), (11, 2, 1, 1, 1), (11, 3, 1, 1, 1), (13, 2, 1, 1, 1), (13, 3, 1, 1, 1),
                            (17, 2, 1, 1, 1), (11, 2, 2, 1, 1), (11, 3, 2, 1, 1), (7, 4, 2, 1, 1), (11, 2, 1, 2, 1),
                            (13, 2, 2, 1, 1), (7, 3, 2, 2, 1), (19, 2, 1, 1, 1)]:
        for a0 in range(1, p):
            for U in (set(), {1}, {0}, {3, 5}):
                dO = O_delta(p, R, r, m, l, a0, U)
                dL, lb = lean_delta(p, R, r, m, l, a0, U)
                n += 1; nz += (dO != 0)
                if dO != dL or lb: allok = False; print("MISMATCH", (p, R, r, m, l, a0, sorted(U)), dO, dL, lb)
                if U == set():
                    for lower, upper, refreshed, y in O_paths(p, R, r, m, l, a0):
                        for up in [upper] + refreshed:
                            totK += 1; nzK += (K_direct(p, R, U, lower + up) != 0)
            if a0 in (1, 2): print(f"  {(p,R,r,m,l)} a0={a0} U=[] delta={O_delta(p, R, r, m, l, a0, set())}")
            rss_guard()
    print(f"[more] cases {n}, nonzero delta {nz}, O-direct == Lean-transcribed on all: {allok}; paths scored (U=[]) {totK}, with K != 0: {nzK}")
    for var, lbl in [("tied", "refresh tied j2=j3"), ("unconditioned", "root not conditioned mod p"),
                     ("noRi", "word without R^i"), ("dropzeros", "leading zeros dropped"), ("cubefirst", "cube first (control)")]:
        diff = 0; tot = 0
        for (p, R, r, m, l) in [(11, 2, 1, 1, 1), (13, 2, 1, 1, 1), (11, 3, 2, 1, 1), (7, 3, 2, 2, 1), (11, 2, 1, 2, 1)]:
            for U in (set(), {1}):
                t = O_delta(p, R, r, m, l, 2, U); mu = O_delta(p, R, r, m, l, 2, U, variant=var); tot += 1; diff += (mu != t)
        print(f"  [more] mutant {lbl}: differs on {diff}/{tot}")

if __name__ == "__main__" and len(sys.argv) > 1 and sys.argv[1] == "more":
    more()
