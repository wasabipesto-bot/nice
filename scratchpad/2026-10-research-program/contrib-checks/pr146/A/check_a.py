"""Referee A, PR 146 (joint-count). Own code, written from NOTES.md, not from count.py.

Part 1: exact arithmetic for §2 (Step constants) and the exponent recurrence of §3/§4.
Part 2: an independent implementation of the §3 recursion that checks, at every node, the invariants the
written proof uses, and compares the histogram with brute force.
Part 3: the §4 interval wrapper's 'free pass' claims, checked at every stage they are used.
Standard library only. Run: nice -n 15 python3 -I check_a.py [seed] [cases]
"""
import sys, random
from fractions import Fraction as Fr
from math import comb
from collections import Counter

# ---------------- Part 1 ----------------
def part1():
    out = []
    # (a,e,c,f) from WeylTop for d=2,3; (C,k) claimed.  K=U^2, M=C U^k, t <= K 2^a (8K)^e,
    # error t^(d-1) 2^c (8K)^f / M^d <= 1/U.  Monomials 2^x U^y: check exponents exactly.
    for d, (a, e, c, f), (logC, k) in [(2, (6, 2, 16, 6), (23, 10)), (3, (31, 10, 74, 26), (92, 33))]:
        # t bound: 2^(a+3e) U^(2+2e)
        t2, tU = a + 3 * e, 2 + 2 * e
        cap_le_M = t2 <= logC and tU <= k
        # error: 2^((d-1)t2 + c + 3f - d logC) U^((d-1)tU + 2f - d k)
        e2 = (d - 1) * t2 + c + 3 * f - d * logC
        eU = (d - 1) * tU + 2 * f - d * k
        err_ok = e2 <= 0 and eU <= -1
        fourK = 2 + 0 <= logC and 2 <= k  # 4U^2 <= C U^k
        # exact check for U = 1..60 with integers
        exact = all(
            (2**a * (8 * U * U) ** e) * U * U <= 2**logC * U**k and
            Fr((2**a * (8 * U * U) ** e * U * U) ** (d - 1) * 2**c * (8 * U * U) ** f, (2**logC * U**k) ** d) <= Fr(1, U)
            for U in range(1, 61))
        out.append(f"d={d}: cap=2^{t2}U^{tU} <= M=2^{logC}U^{k}: {cap_le_M}; error=2^{e2}U^{eU} <= 1/U: {err_ok}; "
                   f"4K<=M: {fourK}; exact U=1..60: {exact}")
    eta = {1: Fr(1, 2), 2: Fr(1, 1 + 2 * 10), 3: Fr(1, 1 + 3 * 33)}
    out.append(f"eta_d = 1/(1+d k_d): {eta}")
    per_test = {e: 1 for e in (1, 2, 3)}
    for e in (1, 2, 3):
        x = Fr(1)
        for d in range(e, 0, -1):
            x *= eta[d]
        per_test[e] = x
    out.append(f"per-test factors: {per_test}  (claimed 1/2, 1/42, 1/4200)")
    out.append(f"square+cube delta = {per_test[2]*per_test[3]} (claimed 1/176400)")
    # stage recurrence: cost(N) <= (2N/R)(1 + A R^(1-beta)), R >= c N^eta => N^(1-eta*beta) (beta<=1 so N/R term smaller)
    beta = Fr(1)
    for d in [1, 2, 1, 2, 3]:  # leaves first: any order gives the product
        assert eta[d] * beta <= 1
        beta = eta[d] * beta
    out.append(f"recurrence product over stages (sq: 2,1; cube: 3,2,1) = {beta}")
    # §4 cases
    b2 = eta[1] * eta[2] * eta[1]       # square linear, cube quadratic, cube linear
    out.append(f"§4 case (ii): beta = {b2}, chunk exponent 1/12 -> delta = {b2/12} (claimed 1/84, 1/1008)")
    b3 = min(eta[2] * eta[1], eta[1])
    out.append(f"§4 case (iii): worst beta = {b3}, chunk exponent 1/24 -> delta = {b3/24}; S*L exponent "
               f"{Fr(1,4)+Fr(1,24)}; (S L)^3 exponent {3*(Fr(1,4)+Fr(1,24))} (claimed 7/8)")
    out.append(f"§4 case (i): exponent 7/8 <= 1-1/1008: {Fr(7,8) <= 1-Fr(1,1008)}; case (ii) L^3 = H^{3*Fr(1,12)} <= min(D,E)>=H^(1/4); L^2 = H^{2*Fr(1,12)}")
    return out

# ---------------- Part 2 ----------------
def pval(P, x):
    v = 0
    for co in reversed(P):
        v = v * x + co
    return v

def subst(P, x0, t):
    """coefficients of P(x0 + t*i) in i (ascending). Own derivation via binomial expansion."""
    n = len(P)
    R = [0] * n
    for k, ck in enumerate(P):
        for m in range(k + 1):
            R[m] += ck * comb(k, m) * x0 ** (k - m) * t ** m
    return R

def centered(v, D):
    r = v % D
    return r - D if 2 * r > D else r

def best_R_for(rho, d, D, cap):
    """largest R in [1,cap] with |rho| R^d <= D (R=... at least 0)."""
    lo, hi = 0, cap
    while lo < hi:
        mid = (lo + hi + 1) // 2
        if abs(rho) * mid**d <= D:
            lo = mid
        else:
            hi = mid - 1
    return lo

def choose(c, d, D, N, stats):
    best, bt, brho = 0, None, None
    t = 1
    while t * (best + 1) <= N:
        stats['probes'] += 1
        rho = centered(c * t**d, D)
        R = best_R_for(rho, d, D, N // t)
        if R > best:
            best, bt, brho = R, t, rho
        t += 1
    return bt, best, brho

class Fail(Exception):
    pass

def run(b, a, s, H, tests, stats, forced=None, wrapper_check=None):
    """tests: list of (e, p, w). Returns histogram. Checks invariants against exact values."""
    rows = []
    for (e, p, w) in tests:
        D, Q = b ** (p + w), b**w
        rows.append({'e': e, 'D': D, 'Q': Q, 'P': subst([0] * e + [1], a, s), 'T': []})
    hist = Counter()

    def node(rows, j0, step, N, depth):
        # rows' polys are in variable i, sample j = j0 + step*i, 0 <= i < N, n = a + s*j
        stats['nodes'] += 1
        for r in rows:
            for i in sorted({0, N - 1, N // 2}):
                n = a + s * (j0 + step * i)
                tot = pval(r['P'], i) + sum(pval(T, i) for T in r['T'])
                if (n ** r['e'] - tot) % r['D']:
                    raise Fail('congruence')
            if len(r['T']) > r['e']:
                raise Fail('too many saved terms')
        if stats['full_inv'] and N <= 400:
            for r in rows:
                for T in r['T']:
                    if any(abs(pval(T, i)) > r['D'] for i in range(N)):
                        raise Fail('saved term exceeds D')
        k = next((idx for idx, r in enumerate(rows) if any(r['P'][1:])), None)
        # drop trailing zero coefficients for degree
        if k is None:
            leaf(rows, j0, step, N)
            return
        r = rows[k]
        P = r['P']
        d = max(m for m in range(len(P)) if P[m])
        t, R, rho = choose(P[d], d, r['D'], N, stats)
        if wrapper_check is not None:
            wrapper_check(depth, k, d, t, R, N, step)
        if t * R > N or abs(rho) * R**d > r['D'] or R < 1:
            raise Fail('choose')
        kids = 0
        for res in range(t):
            x = res
            while x < N:
                M = min(R, (N - 1 - x) // t + 1)
                new = []
                for idx, rr in enumerate(rows):
                    P2 = subst(rr['P'], x, t)
                    T2 = [subst(T, x, t) for T in rr['T']]
                    if idx == k:
                        lead = P2[d]
                        if (lead - rho) % rr['D']:
                            raise Fail('lead')
                        P2 = P2[:d] + [0] * (len(P2) - d)
                        T2.append([0] * d + [rho])
                    new.append({'e': rr['e'], 'D': rr['D'], 'Q': rr['Q'], 'P': P2, 'T': T2})
                kids += 1
                node(new, j0 + step * x, step * t, M, depth + 1)
                x += t * R
        if kids > 2 * N / R + 1e-9 and kids > N / R + t:
            raise Fail('children count')
        stats['maxkids_ratio'] = max(stats['maxkids_ratio'], kids * R / N)

    def leaf(rows, j0, step, N):
        stats['leaves'] += 1
        keys = []
        for r in rows:
            Pc = r['P'][0]
            vals = []
            for i in range(N):
                tot = Pc + sum(pval(T, i) for T in r['T'])
                vals.append(r['Q'] * tot // r['D'])
            lo, hi = min(vals), max(vals)
            if hi - lo + 1 > 2 * r['e'] * r['Q'] + 2:
                raise Fail('leaf range')
            ch = sum(1 for i in range(1, N) if vals[i] != vals[i - 1])
            if ch > 3 * (2 * r['e'] * r['Q'] + 2):
                raise Fail('leaf changes')
            stats['maxchanges_per_Q'] = max(stats['maxchanges_per_Q'], Fr(ch, r['Q']))
            keys.append([v % r['Q'] for v in vals])
        for i in range(N):
            hist[tuple(kk[i] for kk in keys)] += 1

    if H:
        node(rows, 0, 1, H, 0)
    return hist

def brute(b, a, s, H, tests):
    h = Counter()
    for j in range(H):
        n = a + s * j
        h[tuple((n**e // b**p) % b**w for (e, p, w) in tests)] += 1
    return h

def part2(seed, cases):
    rng = random.Random(seed)
    stats = Counter(); stats['maxkids_ratio'] = 0; stats['maxchanges_per_Q'] = 0
    fails = []
    for cnum in range(cases):
        b = rng.choice([2, 3, 5, 7, 10, 12, 16])
        kind = rng.random()
        a = rng.choice([0, 1, rng.randrange(10**6), rng.randrange(10**15)])
        s = rng.choice([0, 1, 2, b, b**2, b**3 - 1, b**4 + 1, rng.randrange(1, 10**6), b**rng.randrange(1, 6)])
        H = rng.choice([1, 2, 3, rng.randrange(1, 60), rng.randrange(60, 600)])
        ntests = rng.choice([1, 2, 2, 2, 3])
        tests = []
        for _ in range(ntests):
            e = rng.choice([1, 2, 3, 2, 3])
            p = rng.choice([0, 1, rng.randrange(0, 12)])
            w = rng.choice([1, 1, 2])
            tests.append((e, p, w))
        stats['full_inv'] = 1
        try:
            h = run(b, a, s, H, tests, stats)
            if h != brute(b, a, s, H, tests):
                fails.append(('hist', b, a, s, H, tests))
        except Fail as ex:
            fails.append((str(ex), b, a, s, H, tests))
    return stats, fails

# ---------------- Part 3 ----------------
def iroot_floor(x, k):
    r = int(round(x ** (1.0 / k))) if x > 0 else 0
    while r**k > x: r -= 1
    while (r + 1)**k <= x: r += 1
    return r

def part3(seed, cases):
    """Interval wrapper (s=1): which case, and in cases (ii)/(iii) check that every leading-term stage passes
    with t=1, R=N, and count the non-free stages per test row."""
    rng = random.Random(seed + 1)
    tally = Counter(); fails = []
    for _ in range(cases):
        b = rng.choice([2, 3, 10, 12])
        p, q = rng.randrange(0, 9), rng.randrange(0, 9)
        H = rng.randrange(1, 4000)
        a = rng.randrange(10**8)
        D, E = b**(p + 1), b**(q + 1)
        tests = [(2, p, 1), (3, q, 1)]
        Mx, S = max(D, E), min(D, E)
        if Mx**8 <= H**7:
            tally['i'] += 1
            continue
        if S**4 >= H:           # min >= H^(1/4)
            case, step, L = 'ii', 1, iroot_floor(H, 12)
        else:
            case, step, L = 'iii', S, iroot_floor(H, 24)
        tally[case] += 1
        total = Counter()
        for r0 in range(step):
            off = r0
            while off < H:
                M = min(L, (H - 1 - off) // step + 1)
                nonfree = Counter()
                def wc(depth, k, d, t, R, N, acc):
                    # leading stage of a row = first time that row is processed at its full degree
                    e = tests[k][0]
                    if d == e and not (t == 1 and R == N):
                        fails.append((case, 'leading stage not free', b, p, q, H, a, off, k, t, R, N))
                    if not (t == 1 and R == N):
                        nonfree[(k, d)] += 1
                    if acc * N > M:
                        fails.append((case, 'acc*N > chunk', b, p, q, H, a, off, acc, N, M))
                st = Counter(); st['maxkids_ratio'] = 0; st['maxchanges_per_Q'] = 0; st['full_inv'] = 0
                try:
                    hh = run(b, a + off, step, M, tests, st, wrapper_check=wc)
                except Fail as ex:
                    fails.append((case, str(ex), b, p, q, H, a, off)); break
                total.update(hh)
                tally[(case, 'nonfree stage kinds', tuple(sorted({kd for kd in nonfree})))] += 0
                for kd in nonfree:
                    tally[(case, 'nonfree', kd)] += 1
                off += step * L
        if total != brute(b, a, 1, H, tests):
            fails.append((case, 'hist', b, p, q, H, a))
    return tally, fails

def part4(seed, cases):
    """§4 free-pass lemma at chunk lengths > 1, decoupled from H (at reachable H the wrapper's chunks are 1):
    (ii) chunk of L consecutive n, L^3 <= min(D,E); (iii) S = min(D,E), progression step S, chunk L,
    (S L)^3 <= max(D,E). Claim: every leading-term stage gets t=1, R=N; accumulated step * N <= L;
    non-free stages only (cube,2),(cube,1),(square,1) in (ii) and in (iii) only those of the larger-modulus row."""
    rng = random.Random(seed + 2)
    tally = Counter(); fails = []
    for _ in range(cases):
        b = rng.choice([2, 3, 10, 12])
        case = rng.choice(['ii', 'iii'])
        p, q = rng.randrange(0, 10), rng.randrange(0, 10)
        D, E = b**(p + 1), b**(q + 1)
        S, Mx = min(D, E), max(D, E)
        if case == 'ii':
            L = iroot_floor(S, 3); step = 1
        else:
            if D == E:
                continue
            L = iroot_floor(Mx, 3) // S; step = S
        if L < 2:
            continue
        L = min(L, 300)
        a = rng.randrange(10**12)
        tests = [(2, p, 1), (3, q, 1)]
        nonfree = Counter()
        def wc(depth, k, d, t, R, N, acc):
            e = tests[k][0]
            if d == e and not (t == 1 and R == N):
                fails.append((case, 'leading not free', b, p, q, a, L))
            if not (t == 1 and R == N):
                nonfree[(e, d)] += 1
            if acc * N > L:
                fails.append((case, 'acc*N>L', b, p, q, a, L))
        st = Counter(); st['maxkids_ratio'] = 0; st['maxchanges_per_Q'] = 0; st['full_inv'] = 1
        try:
            h = run(b, a, step, L, tests, st, wrapper_check=wc)
            if h != brute(b, a, step, L, tests):
                fails.append((case, 'hist', b, p, q, a, L))
        except Fail as ex:
            fails.append((case, str(ex), b, p, q, a, L))
        tally[case] += 1
        if case == 'iii':
            small = 0 if D < E else 1
            for (e, d) in nonfree:
                if e == tests[small][0] and D != E:
                    # a non-free stage on the small row would contradict "constant modulo S"
                    if (tests[small][0], d) in nonfree and tests[0][0] != tests[1][0]:
                        fails.append((case, 'small row not free', b, p, q, a, L, dict(nonfree)))
        for kd in nonfree:
            tally[(case, 'nonfree (e,d)', kd)] += 1
    return tally, fails

if __name__ == '__main__':
    seed = int(sys.argv[1]) if len(sys.argv) > 1 else 1
    cases = int(sys.argv[2]) if len(sys.argv) > 2 else 300
    for line in part1():
        print(line)
    st, fl = part2(seed, cases)
    print('part2 cases', cases, 'nodes', st['nodes'], 'leaves', st['leaves'], 'probes', st['probes'],
          'max kids*R/N', round(st['maxkids_ratio'], 3), 'max leaf changes per Q', st['maxchanges_per_Q'])
    print('part2 failures', len(fl), fl[:5])
    tl, f3 = part3(seed, cases)
    for k in sorted(tl, key=str):
        if tl[k]:
            print('part3', k, tl[k])
    print('part3 failures', len(f3), f3[:5])
    t4, f4 = part4(seed, cases)
    for k in sorted(t4, key=str):
        print('part4', k, t4[k])
    print('part4 failures', len(f4), f4[:5])
