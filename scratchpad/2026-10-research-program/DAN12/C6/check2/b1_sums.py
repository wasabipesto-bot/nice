"""Part B1: exact exponential sums sum_x e(h.u(x)) for single positions and pairs of positions,
against (i) the exact-rational phase of Lemma 4.1 / Prop 6.2, (ii) the bound of each of the three
routes of Prop 6.2 (cubic Weyl = Lemma 3.5, quadratic after x = q3*y + r = Lemma 3.4, linear after
x = Q*z + rho = Lemma 3.6), (iii) the denominator inequalities (iii)-(v) of Prop 6.2, and
(iv) a hunt for large sums ("resonances") with their explanation.

Falsifying outcomes: any |S| exceeding a route bound that applies; any mismatch of the phase identity;
any violation of (iii)-(v); a large sum (|S|/X >= 0.5) with q1 = den(alpha1*Q) >= 2 and Q small (that
would mean the reduction to a linear sum is wrong)."""
import cmath, math, sys, itertools, random
from fractions import Fraction
import os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *

TWO_PI_I = 2j * math.pi


def tau_star(N):
    # max number of divisors of m <= N, by enumerating products of primes with non-increasing exponents
    primes = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47]
    best = 1
    def rec(i, m, t, emax):
        nonlocal best
        best = max(best, t)
        if i >= len(primes):
            return
        p = primes[i]; mm = m
        for e in range(1, emax + 1):
            mm *= p
            if mm > N:
                break
            rec(i + 1, mm, t * (e + 1), e)
    rec(0, 1, 1, 64)
    return best


def route_bounds(alpha3, alpha2, alpha1, X, x0, taus):
    """Return dict of route -> upper bound for |sum_{x0<=x<x0+X} e(f(x))|, where applicable."""
    out = {}
    q3 = den(alpha3)
    # cubic route (Lemma 3.5), needs alpha3 not integer to be non-trivial (always valid though)
    q2 = den(6 * alpha3)
    lnq = math.log(q2)
    rhs = 2 / X**2 + 8 / X + 16 * taus * (1 / q2 + 1 / X**2) * (1 + q2 * (1 + lnq) / X)
    out['cubic'] = X * min(1.0, rhs) ** 0.25
    # quadratic route: split by q3
    tot = 0.0
    alpha = alpha2 * q3 * q3
    qp = den(2 * alpha)
    # an interval of X integers meets X mod q3 classes in floor(X/q3)+1 points and the rest in floor(X/q3)
    fl, rem = divmod(X, q3)
    for Y, cnt in ((fl + 1, rem), (fl, min(q3, 10**18) - rem)):
        if Y == 0 or cnt == 0:
            continue
        rr = 1 / Y + 2 * (1 / qp + 1 / Y) * (1 + qp * (1 + math.log(qp)) / Y)
        tot += cnt * Y * min(1.0, rr) ** 0.5
    out['quad'] = tot
    # linear route: split by Q = lcm(den a3, den a2)
    Q = math.lcm(q3, den(alpha2))
    q1 = den(alpha1 * Q)
    if q1 >= 2:
        out['lin'] = Q * q1 / 2
    out['_Q'] = Q; out['_q1'] = q1; out['_q3'] = q3; out['_q2den'] = den(alpha2)
    return out


def run(b, s, T, n_a=3, seed=1, hmax_single=None, hmax_pair=3, log=print):
    rng = random.Random(seed * 1000 + b)
    X = b**T
    x0 = b**T + 7  # any interval of X consecutive integers
    taus = tau_star(X * X)
    res = dict(b=b, s=s, T=T, X=X, checked=0, route_viol=0, phase_bad=0, den_viol=0, large=[], maxratio_generic=0.0)
    alist = []
    for k in range(n_a):
        a, _ = greedy_a(b, s, rng=rng, first=(k == 0))
        if a is not None and a not in alist:
            alist.append(a)
    tmax2 = 2 * (s + T) + 1
    tmax3 = 3 * (s + T) + 2
    positions = [(2, t) for t in range(s, tmax2)] + [(3, t) for t in range(s, tmax3)]
    for a in alist:
        xs = range(x0, x0 + X)
        ns = [x * b**s + a for x in xs]
        sq = [n * n for n in ns]; cu = [n**3 for n in ns]
        U = {}
        for (e, t) in positions:
            M = b ** (t + 1)
            src = sq if e == 2 else cu
            U[(e, t)] = [(v % M) / M for v in src]
        configs = []
        hs1 = range(1, (hmax_single or b) + 1)
        for p in positions:
            for h in hs1:
                configs.append(((p,), (h,)))
        for p1, p2 in itertools.combinations(positions, 2):
            for h1 in range(1, hmax_pair + 1):
                for h2 in list(range(-hmax_pair, 0)) + list(range(1, hmax_pair + 1)):
                    configs.append(((p1, p2), (h1, h2)))
        for (ps, hv) in configs:
            # exact sum
            arrs = [U[p] for p in ps]
            S = 0j
            if len(ps) == 1:
                h = hv[0]; A = arrs[0]
                for i in range(X):
                    S += cmath.exp(TWO_PI_I * h * A[i])
            else:
                h1, h2 = hv; A1, A2 = arrs
                for i in range(X):
                    S += cmath.exp(TWO_PI_I * (h1 * A1[i] + h2 * A2[i]))
            ratio = abs(S) / X
            # exact rational coefficients
            E = {2: Fraction(0), 3: Fraction(0)}
            for (e, t), h in zip(ps, hv):
                E[e] += Fraction(h, b ** (t + 1))
            a3 = b ** (3 * s) * E[3]
            a2 = b ** (2 * s) * (E[2] + 3 * a * E[3])
            a1 = b**s * (2 * a * E[2] + 3 * a * a * E[3])
            a0 = a * a * E[2] + a**3 * E[3]
            # phase identity at two x
            for x in (x0, x0 + X // 3):
                n = x * b**s + a
                lhs = sum(Fraction(h * ((n**e) % b ** (t + 1)), b ** (t + 1)) for (e, t), h in zip(ps, hv))
                rhs = a3 * x**3 + a2 * x**2 + a1 * x + a0
                if (lhs - rhs).denominator != 1:
                    res['phase_bad'] += 1
            rb = route_bounds(a3, a2, a1, X, x0, taus)
            for key in ('cubic', 'quad', 'lin'):
                if key in rb and abs(S) > rb[key] * (1 + 1e-9) + 1e-6:
                    res['route_viol'] += 1
                    log(f"ROUTE VIOLATION b={b} a={a} {ps} {hv} {key} |S|={abs(S):.3f} bound={rb[key]:.3f}")
            # den inequalities (iii)-(v) with N_e, mu_e computed from E_e
            mu = {}
            N = {}
            for e in (2, 3):
                if E[e] != 0:
                    tops = [t for (ee, t), h in zip(ps, hv) if ee == e and h != 0]
                    mu[e] = max(tops) + 1
                    N[e] = E[e] * b ** mu[e]
                    assert N[e].denominator == 1
                    N[e] = int(N[e])
            if mu:
                m = max(mu.values())
                F = {}
                for c in (1, 2):
                    F[c] = (c * N[2] * b ** (m - mu[2]) if 2 in N else 0) + (3 * a * N[3] * b ** (m - mu[3]) if 3 in N else 0)
                ok = True
                if 3 in N and mu[3] > 3 * s:
                    ok &= den(a3) >= Fraction(b ** (mu[3] - 3 * s), gcd_binf(N[3], b))
                    ok &= den(a3) <= b ** (mu[3] - 3 * s)
                if F[1] != 0 and m >= 2 * s:
                    ok &= den(a2) >= Fraction(b ** (m - 2 * s), gcd_binf(F[1], b))
                ok &= den(a2) <= b ** max(0, m - 2 * s)
                if F[2] != 0 and m > s:
                    ok &= den(a1) >= Fraction(b ** (m - s), gcd_binf(F[2], b))
                    ok &= den(a1) <= b ** (m - s)
                if not ok:
                    res['den_viol'] += 1
                    log(f"DEN VIOLATION b={b} a={a} {ps} {hv}")
                if ratio >= 0.5:
                    g1 = gcd_binf(F[2], b) if F[2] else None
                    g2 = gcd_binf(F[1], b) if F[1] else None
                    res['large'].append(dict(a=a, ps=ps, hv=hv, ratio=round(ratio, 4), mu=m, Q=rb['_Q'], q1=rb['_q1'],
                                             gF1=g1, gF2=g2, F1zero=(F[2] == 0), F2zero=(F[1] == 0)))
            res['checked'] += 1
    return res


if __name__ == '__main__':
    out = []
    plan = [(6, 2, 3), (7, 2, 3), (10, 2, 3), (12, 2, 2), (15, 2, 2), (30, 2, 2), (10, 3, 2), (6, 3, 3)]
    for (b, s, T) in plan:
        r = run(b, s, T, n_a=2, hmax_single=min(b, 12), hmax_pair=2)
        lg = r['large']
        # classify large sums: explained if b^(mu-s) <= gF1 * Q  (i.e. the proof's lower bound on q1 is < 2)
        unexplained = [L for L in lg if L['q1'] >= 2]
        lowpos = [L for L in lg if L['gF1'] is not None and b ** (L['mu'] - s) <= L['gF1'] * L['Q']]
        print(f"b={b} s={s} T={T} X={r['X']} sums={r['checked']} route_viol={r['route_viol']} phase_bad={r['phase_bad']} "
              f"den_viol={r['den_viol']} large(>=0.5)={len(lg)} large_with_q1>=2={len(unexplained)}")
        # summarise the large ones by (mu - s) and log_b gcd(F1)
        from collections import Counter
        c = Counter()
        for L in lg:
            lg1 = round(math.log(L['gF1'], b), 2) if L['gF1'] else 'F1=0'
            c[(L['mu'] - s, lg1, L['Q'])] += 1
        print("   large sums by (mu-s, log_b gcd(F1,b^inf), Q):", sorted(c.items(), key=lambda kv: -kv[1])[:12])
        for L in lg[:4]:
            print("   e.g.", L)
        sys.stdout.flush()
