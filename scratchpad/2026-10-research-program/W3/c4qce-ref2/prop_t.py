# Tests of Proposition T of C4-QE (my own program, from the definitions).
# Family conditions at a prime p (a = v_p(b), t = v_p(3), alpha = v_p(Mx), gamma = v_p(My)):
#   3 alpha >= a e,  2 alpha + gamma + t >= a (s + e),  alpha + 2 gamma + t >= a (2 s + e).
# Part V: valuation inequality alpha + gamma >= (s + 2e/3) a - 2t/3, exhaustive over a <= 8, s <= 40,
#   e, t in {0,1}, all integer alpha, gamma in [0, a(2s+e)+3]; mutant without -2t/3.
# Part F: for every b in [7, Bmax], Pareto-minimal exponent vectors over the primes of b (full enumeration
#   of all vectors with Mx < U, My < B for b <= Bfull); exact |F_x|, |F_y|; checks
#   (Mx My)^3 * 9^[3|b] >= b^(3s+2e)   and, if |F_x|, |F_y| >= 2, (|F_x||F_y|)^3 <= 64 * 9 * b^(3s+e),
#   and the mutants (Mx My)^3 >= b^(3s+2e) and (|F_x||F_y|)^3 <= 64 b^(3s+e).
import os, sys, itertools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from pinned import params, prime_factors

def feasible(al, ga, a, s, e, t):
    return 3 * al >= a * e and 2 * al + ga + t >= a * (s + e) and al + 2 * ga + t >= a * (2 * s + e)

def part_v():
    fails = 0; mut = []; checked = 0
    for a in range(1, 9):
        for s in range(1, 41):
            for e in (0, 1):
                for t in (0, 1):
                    top = a * (2 * s + e) + 3
                    best = None
                    for al in range(top + 1):
                        for ga in range(top + 1):
                            if feasible(al, ga, a, s, e, t):
                                checked += 1
                                if 3 * (al + ga) < (3 * s + 2 * e) * a - 2 * t:
                                    fails += 1
                                if best is None or al + ga < best[0]:
                                    best = (al + ga, al, ga)
                    if 3 * best[0] < (3 * s + 2 * e) * a:
                        mut.append((a, s, e, t, best))
    print('Part V: feasible (alpha,gamma) checked=%d, failures of the claim=%d' % (checked, fails))
    print('Part V: mutant (no -2t/3) fails in %d (a,s,e,t) cells; t values among them: %s; (a mod 3, e) among them: %s'
          % (len(mut), sorted(set(m[3] for m in mut)), sorted(set((m[0] % 3, m[2]) for m in mut))))
    print('Part V: first mutant failures:', mut[:6])
    # where is the integer optimum strictly below the mutant bound, i.e. where -2t/3 is really used
    return mut

def count_fx(Mx, U, b):
    lo = -(-(U // b) // Mx)
    hi = (U - 1) // Mx
    return max(0, hi - lo + 1)

def pareto(a, s, e, t, cap):
    out = []
    for al in range(cap + 1):
        ga_min = None
        for ga in range(cap + 1):
            if feasible(al, ga, a, s, e, t):
                ga_min = ga
                break
        if ga_min is not None:
            out.append((al, ga_min))
    # keep only Pareto-minimal
    res = [(al, ga) for (al, ga) in out if not any((al2 <= al and ga2 <= ga and (al2, ga2) != (al, ga)) for (al2, ga2) in out)]
    return res

def part_f(Bmax, Bfull):
    tot = 0; f1 = 0; f2 = 0; m1 = []; m2 = []; worst = (0, None)
    for b in range(7, Bmax + 1):
        L, s, e = params(b)
        if s < 1:
            continue
        U, B = b ** (s + e), b ** s
        fac = prime_factors(b)
        ps = sorted(fac)
        per = []
        for p in ps:
            a = fac[p]; t = 1 if p == 3 else 0
            cap = a * (2 * s + e) + 1
            if b <= Bfull:
                opts = [(al, ga) for al in range(cap + 1) for ga in range(cap + 1) if feasible(al, ga, a, s, e, t)]
            else:
                opts = pareto(a, s, e, t, cap)
            per.append(opts)
        three = 3 in fac
        for combo in itertools.product(*per):
            Mx = 1; My = 1
            for p, (al, ga) in zip(ps, combo):
                Mx *= p ** al; My *= p ** ga
            tot += 1
            lhs = (Mx * My) ** 3
            if lhs * (9 if three else 1) < b ** (3 * s + 2 * e):
                f1 += 1
            if lhs < b ** (3 * s + 2 * e):
                m1.append((b, Mx, My))
            fx = count_fx(Mx, U, b); fy = (B - 1) // My + 1
            if fx >= 2 and fy >= 2:
                prod3 = (fx * fy) ** 3
                if prod3 > 64 * 9 * b ** (3 * s + e):
                    f2 += 1
                    print('FAIL product', b, Mx, My, fx, fy)
                if prod3 > 64 * b ** (3 * s + e):
                    m2.append((b, Mx, My, fx, fy))
                r = (fx * fy) / b ** (s + e / 3)
                if r > worst[0]:
                    worst = (r, (b, s, e, Mx, My, fx, fy))
        print('b=%d s=%d e=%d vectors so far=%d' % (b, s, e, tot), flush=True)
    print('Part F: vectors=%d, failures of Mx*My bound=%d, failures of |Fx||Fy| bound=%d' % (tot, f1, f2))
    print('Part F: mutant Mx*My >= b^(s+2e/3) fails at %d vectors; smallest b: %s; first: %s'
          % (len(m1), min((m[0] for m in m1), default=None), m1[:3]))
    print('Part F: mutant |Fx||Fy| <= 4 b^(s+e/3) fails at %d vectors; first: %s' % (len(m2), m2[:3]))
    print('Part F: largest |Fx||Fy| / b^(s+e/3) = %.4f (bound 4*3^(2/3) = %.4f) at %s' % (worst[0], 4 * 3 ** (2 / 3), worst[1]))

if __name__ == '__main__':
    part_v()
    part_f(int(sys.argv[1]), int(sys.argv[2]))
