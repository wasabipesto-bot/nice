# Referee B, PR 225, points (e) and (h) part 3: deadline events against a direct construction of the remaining
# alphabets S_e (C4.44 §2 "Notation for simultaneous tests", R4 A1), and the exponential factorisation on the
# actual paths of the application, as exact Laurent polynomials in X = exp(t/N0); mutants.
import itertools, random, resource, sys
from fractions import Fraction as Fr

LIMIT = 2_000_000_000
try:
    resource.setrlimit(resource.RLIMIT_AS, (LIMIT, LIMIT)); print("memory bound: RLIMIT_AS set")
except Exception as e:
    print("memory bound: RLIMIT_AS refused (", type(e).__name__, "); ru_maxrss guard used")
def rss_guard():
    if resource.getrusage(resource.RUSAGE_SELF).ru_maxrss > LIMIT:
        print("ABORT: memory guard"); sys.exit(2)

# direct: coordinate q counts at depth i iff its letter lies in S_{min(i, j_q)},
# S_e = nonzero letters of the alphabet not used in pairs 0..e-1 of the path.
def direct(path, tup, due):
    i = len(path) // 2
    for q, x in enumerate(tup):
        e = min(i, due[q])
        used = set(path[:2 * e])
        if x == 0 or x in used: return False
    return True

# Lean: respects tuple due d v := ∀ q, tuple q ≠ 0 ∧ ∀ j, d + j/2 < due q → v j ≠ tuple q
def respects(tup, due, d, v, offset_override=None):
    dd = d if offset_override is None else offset_override
    for q, x in enumerate(tup):
        if x == 0: return False
        for j, letter in enumerate(v):
            if dd + j // 2 < due[q] and letter == x: return False
    return True

def lean_event(path, r, tup, due, mutant=None):
    lo, hi = path[:2 * r], path[2 * r:]
    if mutant == "upper_offset0":
        return respects(tup, due, 0, lo) and respects(tup, due, 0, hi, offset_override=0)
    if mutant == "lower_only":
        return respects(tup, due, 0, lo) and all(x != 0 for x in tup)
    if mutant == "shift1":
        return respects(tup, [d + 1 for d in due], 0, lo) and respects(tup, [d + 1 for d in due], r, hi)
    return respects(tup, due, 0, lo) and respects(tup, due, r, hi)

def exhaustive(q=4, i=3, kmax=2, dmax=None):
    dmax = i + 1 if dmax is None else dmax
    res = {None: 0, "upper_offset0": 0, "lower_only": 0, "shift1": 0}; tot = 0; passing = 0
    for path in itertools.product(range(q), repeat=2 * i):
        for r in range(0, i + 1):
            for k in range(1, kmax + 1):
                for tup in itertools.product(range(q), repeat=k):
                    for due in itertools.product(range(dmax + 1), repeat=k):
                        dv = direct(path, tup, due); tot += 1; passing += dv
                        for mu in res:
                            if lean_event(path, r, tup, due, mu) != dv: res[mu] += 1
    return tot, passing, res

# ---------- exponential tilt on the application's paths ----------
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

def dig(v, b, n): return [(v // b ** j) % b for j in range(n)]

def app_paths(p, R, r, m, l, a0):
    i = r + m; b = p * R; P = p ** i; inv = pow(R ** i, -1, P)
    for y in range(a0, P, p):
        V = [R ** i * ((inv * y ** e) % P) for e in (2, 3)]
        D = [dig(v, b, i) for v in V]
        path = [x for d in range(i) for x in (D[0][d], D[1][d])]
        W = [v // b ** r for v in V]; base = b ** (m - l)
        cls = [[w2 for t in range(b ** l) for w2 in [W[e] % base + base * t] if (w2 - W[e]) % R ** m == 0] for e in range(2)]
        refr = []
        for w2 in cls[0]:
            for w3 in cls[1]:
                D2, D3 = dig(w2, b, m), dig(w3, b, m)
                refr.append(path[:2 * r] + [x for d in range(m) for x in (D2[d], D3[d])])
        yield path, refr

def padd(P, Q, s=Fr(1)):
    out = dict(P)
    for e, c in Q.items(): out[e] = out.get(e, Fr(0)) + s * c
    return {e: c for e, c in out.items() if c != 0}
def pmul(P, Q):
    out = {}
    for e1, c1 in P.items():
        for e2, c2 in Q.items(): out[e1 + e2] = out.get(e1 + e2, Fr(0)) + c1 * c2
    return {e: c for e, c in out.items() if c != 0}
def peval(P, X): return sum(c * X ** e for e, c in P.items())

def tilt_check(p, R, r, m, l, a0, U, tests, Avalue=1):
    """tests: list of (n_j, tuple, due). Direct: K * X^{sum n_j A_j} with A_j from direct alphabets.
       Factorised: K * prod_j (1 + (X^{n_j} - 1) * A_j) with A_j from the Lean split predicates."""
    i = r + m
    def direct_poly(path):
        K = K_direct(p, R, U, path)
        if K == 0: return {}
        e = sum(nj for (nj, tup, due) in tests if direct(path, tup, due))
        return {e: K}
    def fact_poly(path):
        K = K_direct(p, R, U, path)
        if K == 0: return {}
        P = {0: K}
        for (nj, tup, due) in tests:
            A = Avalue if lean_event(path, r, tup, due) else 0
            corr = {e: c * A for e, c in padd({nj: Fr(1)}, {0: Fr(1)}, Fr(-1)).items()}  # (X^nj - 1) * A_j
            P = pmul(P, padd({0: Fr(1)}, corr))
        return P
    D1 = {}; D2 = {}; nroot = 0
    sub = {}
    S = range(len(tests))
    subsets = [s for k in range(len(tests) + 1) for s in itertools.combinations(S, k)]
    for path, refr in app_paths(p, R, r, m, l, a0):
        nroot += 1
        D1 = padd(D1, direct_poly(path)); D2 = padd(D2, fact_poly(path))
        for ref in refr:
            D1 = padd(D1, {e: c / len(refr) for e, c in direct_poly(ref).items()}, Fr(-1))
            D2 = padd(D2, {e: c / len(refr) for e, c in fact_poly(ref).items()}, Fr(-1))
        for s in subsets:
            v = K_direct(p, R, U, path) * all(lean_event(path, r, tests[j][1], tests[j][2]) for j in s)
            v -= sum(K_direct(p, R, U, rf) * all(lean_event(rf, r, tests[j][1], tests[j][2]) for j in s) for rf in refr) / len(refr)
            sub[s] = sub.get(s, Fr(0)) + v
    D1 = {e: c / nroot for e, c in D1.items()}; D2 = {e: c / nroot for e, c in D2.items()}
    mxS = max(abs(v) / nroot for v in sub.values())
    # mixture bound at rational X of both kinds (t > 0: X > 1; t < 0: X < 1)
    worst = None
    for X in (Fr(1, 3), Fr(1, 2), Fr(9, 10), Fr(11, 10), Fr(2), Fr(3)):
        lhs = abs(peval(D1, X))
        mult = Fr(1)
        for (nj, _, _) in tests: mult *= 1 + abs(X ** nj - 1)
        tot_n = sum(nj for (nj, _, _) in tests)
        cap = (X if X > 1 else 1 / X) ** tot_n  # = exp(|t| * sum w_j)
        ok = lhs <= mult * mxS and mult <= cap
        if worst is None or not ok: worst = (str(X), ok, float(lhs), float(mult * mxS), float(mult), float(cap))
    return D1 == D2, D1, worst, mxS

def more():
    random.seed(226)
    for (p, R, r, m, l) in [(11, 2, 1, 1, 1), (13, 2, 1, 1, 1), (7, 3, 1, 1, 1), (11, 3, 2, 1, 1), (7, 3, 2, 2, 1), (11, 2, 1, 2, 1)]:
        b = p * R; i = r + m
        for trial in range(3):
            tests = []
            for j in range(4):
                k = random.choice((1, 2))
                tup = tuple(random.randrange(1, b) for _ in range(k))
                due = tuple(random.randrange(0, i + 2) for _ in range(k))
                tests.append((random.randint(1, 3), tup, due))
            for U in (set(), {1}):
                same, D1, worst, mxS = tilt_check(p, R, r, m, l, 2, U, tests)
                bad, _, _, _ = tilt_check(p, R, r, m, l, 2, U, tests, Avalue=2)
                print(f"[tilt-more] {(p,R,r,m,l)} U={sorted(U)} tests={tests}: factorised == direct: {same}; nonzero coefficients {len(D1)}; "
                      f"max_S|Delta_S|={float(mxS):.5f}; bound check {worst}; mutant A in {{0,2}} equal: {bad}")
            rss_guard()

if __name__ == "__main__" and len(sys.argv) > 1 and sys.argv[1] == "more":
    more()
elif __name__ == "__main__":
    tot, passing, res = exhaustive()
    print(f"[deadlines] alphabet {{0,1,2,3}}, every path of 3 pairs, every cut r=0..3, every tuple of length 1-2 "
          f"(zero and repeated letters included), deadlines 0..4: comparisons {tot}, passing events {passing}")
    print(f"[deadlines] disagreements: Lean split predicates {res[None]}; mutant upper offset 0 {res['upper_offset0']}; "
          f"mutant deadline kept on the lower side only {res['lower_only']}; mutant deadline +1 {res['shift1']}")
    rss_guard()
    random.seed(225)
    for (p, R, r, m, l) in [(5, 2, 1, 1, 1), (5, 2, 2, 1, 1), (7, 2, 1, 1, 1), (5, 3, 2, 1, 1), (5, 2, 1, 2, 1), (5, 4, 2, 2, 1)]:
        b = p * R; i = r + m
        for trial in range(3):
            tests = []
            for j in range(4):
                k = random.choice((1, 2))
                tup = tuple(random.randrange(b) for _ in range(k))
                due = tuple(random.randrange(0, i + 2) for _ in range(k))
                tests.append((random.randint(1, 3), tup, due))  # masses n_j/N0 with N0 >= 12: total <= 1
            for U in (set(), {1}):
                same, D1, worst, mxS = tilt_check(p, R, r, m, l, 2, U, tests)
                print(f"[tilt] {(p,R,r,m,l)} U={sorted(U)} tests={tests}: factorised == direct: {same}; "
                      f"max_S|Delta_S|={float(mxS):.5f}; mixture bound check (X, ok, lhs, bound, mult, cap) {worst}")
                bad, _, _, _ = tilt_check(p, R, r, m, l, 2, U, tests, Avalue=2)
                print(f"        mutant A_j in {{0,2}}: factorised == direct: {bad}")
        rss_guard()
