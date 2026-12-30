"""Referee B, pull request 264: own checks of (7), the averaged charge, (6)=>(8), the delayed
iteration, the error condition and the sizes. Written from the recorded text (C4.36 6.1-6.2,
C4.44 3.3, C4.63-C4.65); not from the contributed check.py. Standard library only.
Every comparison involving exp or log uses rigorous interval bounds (ivl.py); a case is
'holds' if the upper bound of LHS-RHS is <= 0, 'fails' if its lower bound is > 0,
'undecided' otherwise (only exact equalities are expected there and are handled exactly)."""
import random
import sys
import resource
from fractions import Fraction as F
from itertools import product

try:
    resource.setrlimit(resource.RLIMIT_CPU, (1500, 1500))
except Exception:
    pass

sys.path.insert(0, ".")
from ivl import I, exp, log, LOG2  # noqa: E402

MAXCASES = 200000
random.seed(264)


def V(devs, pad, t):
    """Paired potential: sum over tests (devs + pad zero tests) and both signs."""
    t = I.c(t)
    tot = I(2 * pad)
    for d in devs:
        tot = tot + exp(t * d) + exp(-(t * d))
    return tot


def V1(devs, pad, t):
    """One sign only (mutant)."""
    t = I.c(t)
    tot = I(pad)
    for d in devs:
        tot = tot + exp(t * d)
    return tot


def verdict(diff):
    if diff.hi <= 0:
        return "holds"
    if diff.lo > 0:
        return "fails"
    return "undecided"


def tally(dct, key, v):
    dct.setdefault(key, {"holds": 0, "fails": 0, "undecided": 0})
    dct[key][v] += 1


def seven_diff(devs, pad, t, q, L, one_sign=False, plus=1):
    """LHS - RHS of q (tD) V(t) <= q(L+plus) V(t) + V((1+q)t) - V(t)."""
    D = max([abs(x) for x in devs] + [F(0)]) if (devs or pad) else F(0)
    Vf = V1 if one_sign else V
    vt = Vf(devs, pad, t)
    vu = Vf(devs, pad, (1 + q) * I.c(t))
    lhs = q * (I.c(t) * D) * vt
    rhs = q * (L + plus) * vt + (vu - vt)
    return lhs - rhs


def part_seven(out):
    rows = [(F(0),), (F(-1),), (F(-1, 2), F(1, 3)), (F(1, 5), F(-1, 5), F(1, 5)),
            (F(-1), F(0), F(0), F(1, 2)), (F(-7, 10),), (F(2, 3), F(-2, 3), F(0))]
    pads = [0, 1, 5, 1000, 2 ** 20]
    ts = [F(0), F(1, 3), F(1), F(5, 2), F(7), F(20), F(-3, 2), F(-6)]
    qs = [F(0), F(1, 50), F(1, 2), F(1), F(3)]
    res, mut = {}, {}
    n = 0
    for devs, pad, t, q in product(rows, pads, ts, qs):
        n += 1
        H = len(devs) + pad
        Nst = 2 * H
        L = log(Nst)
        if q == 0:
            tally(res, "seven", "holds")  # both sides are exactly 0 when q = 0
        else:
            tally(res, "seven", verdict(seven_diff(devs, pad, t, q, L)))
        if q == 0 or t == 0:
            continue
        mts = {
            "L without padding": log(2 * len(devs)),
            "L = log(unsigned count)": log(H) if H > 1 else I(0),
            "L = log 2": LOG2,
        }
        for name, Lm in mts.items():
            tally(mut, name, verdict(seven_diff(devs, pad, t, q, Lm)))
        tally(mut, "L+1 replaced by L", verdict(seven_diff(devs, pad, t, q, L, plus=0)))
        tally(mut, "one sign only, L = log(list length)",
              verdict(seven_diff(devs, pad, t, q, log(H) if H > 1 else I(0), one_sign=True)))
    # one-sign monotonicity: V1(t) <= V1(u) for 0 <= t <= u
    mono = {"paired": {"holds": 0, "fails": 0, "undecided": 0},
            "one sign": {"holds": 0, "fails": 0, "undecided": 0}}
    for devs, pad in product(rows, [0, 3]):
        for t, u in [(F(0), F(1)), (F(1, 2), F(2)), (F(1), F(5)), (F(2), F(2))]:
            for name, f in (("paired", V), ("one sign", V1)):
                if t == u:
                    mono[name]["holds"] += 1
                    continue
                mono[name][verdict(f(devs, pad, t) - f(devs, pad, u))] += 1
    # the contributed padding control, recomputed: one deviation -10, 2^20 signed slots,
    # t = log 2, q = 1, L replaced by log 2
    t = LOG2
    devs, pad = (F(-10),), 2 ** 19 - 1
    d_true = seven_diff(devs, pad, t, F(1), log(2 ** 20))
    d_mut = seven_diff(devs, pad, t, F(1), LOG2)
    out.append("## (7) on deviation lists (%d cases)" % n)
    out.append("  (7) with L = log N_* (padding and both signs counted): %s" % res["seven"])
    for k, v in mut.items():
        out.append("  mutant %-38s %s" % (k + ":", v))
    out.append("  monotonicity 0<=t<=u: %s" % mono)
    out.append("  control -10 / 2^20 / t=log2 / q=1: true L: LHS-RHS in %r (%s); L=log 2: %r (%s)"
               % (d_true, verdict(d_true), d_mut, verdict(d_mut)))


def rand_family(npaths, ntests, pad, zero_frac=F(1, 4)):
    fam = []
    for _ in range(npaths):
        w = random.choice([F(0), F(1, 3), F(1), F(5, 2)]) if random.random() > 0.25 else F(0)
        devs = tuple(F(random.randint(-12, 12), random.choice([4, 6, 12])) for _ in range(ntests))
        fam.append((w, devs, pad))
    return fam


def nu(fam, f):
    tot = I(0)
    for w, devs, pad in fam:
        if w == 0:
            continue
        tot = tot + w * f(devs, pad)
    return tot / len(fam)


def Dmax(devs):
    return max([abs(x) for x in devs] + [F(0)])


def part_average(out):
    res, mut, conv = {}, {}, {}
    n = 0
    for trial in range(60):
        ntests = random.choice([1, 2, 3])
        pad = random.choice([0, 2, 50])
        fam = rand_family(random.choice([1, 3, 5]), ntests, pad)
        Nst = 2 * (ntests + pad)
        L = log(Nst)
        for t, u in [(F(0), F(0)), (F(1, 2), F(1, 2)), (F(1, 2), F(2)), (F(1), F(4)), (F(3), F(3))]:
            for q in [F(1, 10), F(1), F(2)]:
                vu = nu(fam, lambda dv, pd: V(dv, pd, u))
                vqu = nu(fam, lambda dv, pd: V(dv, pd, (1 + q) * u))
                integ = nu(fam, lambda dv, pd: (1 + abs(t) * Dmax(dv)) * V(dv, pd, t))
                for g in [q, q / 2, F(0), F(-1)]:
                    n += 1
                    lhs = g * integ
                    for name, plus in (("average", 2), ("mutant +2 -> +1", 1), ("mutant +2 -> +0", 0)):
                        diff = lhs - (q * (L + plus) * vqu + (vqu - vu))
                        if all(w == 0 for w, _, _ in fam):
                            tally(res if name == "average" else mut, name, "holds")
                        else:
                            tally(res if name == "average" else mut, name, verdict(diff))
                vt = nu(fam, lambda dv, pd: V(dv, pd, t))
                vqt = nu(fam, lambda dv, pd: V(dv, pd, (1 + q) * t))
                if t == u:
                    tally(conv, "refund at t <= refund at u", "holds")
                else:
                    tally(conv, "refund at t <= refund at u", verdict((vqt - vt) - (vqu - vu)))
    out.append("## Averaged charge on weighted families with zero-mass paths (%d cases)" % n)
    out.append("  average: %s" % res)
    for k, v in mut.items():
        out.append("  %s: %s" % (k, v))
    out.append("  charge at t instead of u (refund comparison): %s" % conv)


def schedule(T0, q, s, k):
    return T0 * (1 + q) ** max(s - k, 0)


def part_eight(out):
    """(6) at its extreme (LHS equal to its RHS, 2E = 1/b) against (8)."""
    res, mut = {}, {}
    n = 0
    for trial in range(40):
        nn = random.choice([1, 2])
        s = random.choice([5, 6, 8])
        b = random.choice([8, 16, 40])
        K = random.choice([F(1), F(3, 2), F(4)])
        C = random.choice([K, K / 2, F(0)])
        q = K / b
        T0 = random.choice([F(1, 2), F(1), F(2)])
        ntests, pad = random.choice([1, 2]), random.choice([0, 3])
        fams = [None] + [rand_family(3, ntests, pad) for _ in range(s + 1)]
        L = log(2 * (ntests + pad))
        c = q * (L + 2)
        tt = [schedule(T0, q, s, k) for k in range(s + 2)]

        def A(k):
            return I(0) if k == 0 else nu(fams[k], lambda dv, pd: V(dv, pd, tt[k]))

        def B(k):
            return I(0) if k == 0 else A(k) - nu(fams[k], lambda dv, pd: V(dv, pd, tt[k + 1]))
        for i in range(nn + 1, s):
            j = i - nn
            t = tt[i + 1]
            rhs6 = (nu(fams[i], lambda dv, pd: V(dv, pd, t))
                    + (C / b) * nu(fams[j], lambda dv, pd: (1 + t * Dmax(dv)) * V(dv, pd, t)) + F(1, b))
            n += 1
            tally(res, "eight", verdict(rhs6 - (A(i) - B(i) + B(j) + c * (A(j) + 1))))
            muts = {
                "c without +2": A(i) - B(i) + B(j) + q * L * (A(j) + 1),
                "c with +1 only": A(i) - B(i) + B(j) + q * (L + 1) * (A(j) + 1),
                "refund B_(j+1)": A(i) - B(i) + B(j + 1) + c * (A(j) + 1),
                "refund B_(j-1)": A(i) - B(i) + B(j - 1) + c * (A(j) + 1),
                "lag n (j'=i-n+1)": A(i) - B(i) + B(j + 1) + c * (A(j + 1) + 1),
                "payment -B_(i+1)": A(i) - B(i + 1) + B(j) + c * (A(j) + 1),
            }
            for k, v in muts.items():
                tally(mut, k, verdict(rhs6 - v))
    out.append("## (6) at its extreme => (8), synthetic families, schedule T0(1+q)^max(s-k,0) (%d steps)" % n)
    out.append("  eight: %s" % res)
    for k, v in mut.items():
        out.append("  mutant %s: %s" % (k, v))


def run_seq(n, d, s, U, c, Ainit, Binit, bchoice, refund_shift=0, B0=F(0)):
    A = [F(0)] + list(Ainit)
    Bs = [B0] + list(Binit)
    for i in range(d, s):
        bi = bchoice(i, A[i])
        if i < len(Bs):
            Bs[i] = min(Bs[i], A[i])
        else:
            Bs.append(bi)
        j = i - n
        r = j + refund_shift
        refund = Bs[r] if r >= 0 else F(0)
        A.append(A[i] - Bs[i] + refund + c * (A[j] + 1))
    return A, Bs


def part_iterate(out):
    res, mut = {}, {}
    n_cases = 0
    worst = F(0)
    for nn, extra, steps, U, c in product((1, 2, 4), (0, 1, 3), (1, 5, 20), (F(1), F(10), F(1000)),
                                          (F(0), F(1, 1000), F(1, 10))):
        d = nn + 1 + extra
        s = d + steps
        for mode in ("max", "zero", "half"):
            Ainit = [U] * d
            Binit = [U] * d  # B_k <= A_k
            Binit[-1] = U
            choose = {"max": lambda i, a: a, "zero": lambda i, a: F(0), "half": lambda i, a: a / 2}[mode]
            for shift, key in ((0, None), (-1, "refund B_(j-1)"), (1, "refund B_(j+1)")):
                A, Bs = run_seq(nn, d, s, U, c, Ainit, Binit, choose, shift)
                M = (nn + 1) * U + 1
                for m in range(0, s + 1):
                    n_cases += 1
                    lowexp = (1 + c) ** m  # exp(mc) >= (1+c)^m
                    ok = A[m] <= M * lowexp
                    if not ok:
                        ok = A[m] <= M * exp(m * c).lo
                    if key is None:
                        tally(res, "iterate", "holds" if ok else "fails")
                        if M * lowexp > 0:
                            worst = max(worst, A[m] / (M * lowexp))
                        # bank-count mutant: bound n*U + 1 instead of (n+1)U + 1
                        okm = A[m] <= (nn * U + 1) * exp(m * c).hi
                        tally(mut, "bound nU+1 (lag n)", "holds" if okm else "fails")
                    else:
                        tally(mut, key, "holds" if ok else "fails")
            # A_0 = B_0 convention: a huge depth-zero B_0 changes nothing for m >= 1
            A2, _ = run_seq(nn, d, s, U, c, Ainit, Binit, choose, 0, B0=F(10 ** 6))
            A1, _ = run_seq(nn, d, s, U, c, Ainit, Binit, choose, 0)
            tally(res, "B_0 irrelevant for m>=1", "holds" if A1[1:] == A2[1:] else "fails")
    out.append("## Delayed iteration on synthetic sequences ((8) with equality) (%d (case,m) pairs)" % n_cases)
    out.append("  %s" % res)
    out.append("  largest A_m / (((n+1)U+1)(1+c)^m): %s = %.6f" % (worst, float(worst)))
    for k, v in mut.items():
        out.append("  mutant %s: %s" % (k, v))


def part_error(out):
    lines = []
    # p=2, R=1, N=2
    p, R, N = 2, 1, 2
    b = p * R
    for i, E in ((3, F(1, 3)), (4, F(1, 4))):
        allowed = E ** N <= F(1, p ** i)
        cond = (2 * b) ** N <= p ** i
        lines.append("  p=2 R=1 N=2 i=%d E=%s: E^N<=p^-i %s, (2b)^N<=p^i %s, 2E=%s vs 1/b=%s"
                     % (i, E, allowed, cond, 2 * E, F(1, b)))
    # 'enough' on a grid, and equality cases of (2b)^N <= p^i
    viol = 0
    eq = []
    cnt = 0
    for p in range(2, 14):
        for a in range(0, 3):
            for R in range(1, min(p ** a, 40) + 1):
                for N in range(1, 4):
                    for i in range(0, (a + 2) * N + 3):
                        cnt += 1
                        if (a + 2) * N <= i and not (2 * p * R) ** N <= p ** i:
                            viol += 1
                        if (2 * p * R) ** N == p ** i and (p, R, N, i) not in eq:
                            eq.append((p, R, N, i))
    lines.append("  enough on %d grid points (p 2..13, a 0..2, R<=min(p^a,40), N 1..3): violations %d" % (cnt, viol))
    lines.append("  equality cases (2pR)^N = p^i found: %s" % eq[:6])
    # at equality, the E with E^N = p^-i is exactly 1/(2b): check rationally
    for (p, R, N, i) in eq[:3]:
        E = F(1, 2 * p * R)
        lines.append("    (p,R,N,i)=%s: E=1/(2b)=%s, E^N == p^-i: %s, 2E == 1/b: %s"
                     % ((p, R, N, i), E, E ** N == F(1, p ** i), 2 * E == F(1, p * R)))
    out.append("## The error condition")
    out.extend(lines)


def coeff(n, M):
    three = F(3) ** (2 * (n + 1))
    cost = n * n + 5 * n * n + (2 * n + 1)
    avoid = (8 * ((F(3, 2)) ** (2 * (n + 1)) - 1) * (2 * (n + 1)) + (4 + cost)) * F(4, 3) ** (2 * n + 1)
    rateK = 3 * n * (avoid + 1) + 4 * F(n) ** 2 * (three + (n + 1))
    coarse = (2 + 4 * three) * n
    constant = max(rateK, 10 * coarse)
    step = 2 * n * (M + 1)
    return constant + (4 * n + 1) * step * coarse, rateK, 10 * coarse


def digits(f):
    z = f.numerator // f.denominator
    s = str(z)
    return len(s), s[:8]


def part_sizes(out):
    out.append("## Sizes (exact)")
    for a, n in ((None, 800), (0, 13), (9, 1129)):
        C, rk, tc = coeff(n, F(4))
        C5, _, _ = coeff(n, F(5))
        nd, lead = digits(100 * C)
        out.append("  n=%d (a=%s): coeff n 4 has %d digits (%s...), 100*coeff has %d digits (%s...); "
                   "max is %s; coeff n 5 > coeff n 4: %s"
                   % (n, a, digits(C)[0], digits(C)[1], nd, lead,
                      "rateK" if rk >= tc else "10*coarse", C5 > C))
        if a is None:
            HL = 1 * 9 * (800 + 46)
        else:
            HL = (a + 1) * (a + 1) * (n + 46)
        out.append("    other thresholds: 10000*H*L = %d; 100*max(1,C) dominates: %s" % (10000 * HL, 100 * C > 10000 * HL))
    # multiplier at n = 800, a = 8, K = C, log p = X = 100 C
    C = coeff(800, F(4))[0]
    L = 9 * 846
    # log multiplier bound (K/8)(L X + 2) with X = 100 K
    import math
    lc = math.log10(C.numerator) - math.log10(C.denominator)
    lm = math.log10(1 / 8) + lc + math.log10(L * 100) + lc  # (K/8) * L * 100K dominant term
    out.append("  n=800, a=8, K=C, log p = 100C: log10 C = %.4f; log of the multiplier bound "
               "(K/8)((a+1)(n+46)log p + 2) ~ 10^%.4f (natural log)" % (lc, lm))
    out.append("    versus p^(1/4)/10 = exp(25C)/10: log10 of its natural log ~ %.4f" % (lc + math.log10(25)))
    # smallest admissible sizes: L_* at R = 1, s = floor(b/8), in units of log p
    out.append("    L_* at R = 1: log(2(s+1+1+1+p^40)) = 40 log p + O(1); at R = p^8 (n = 800): "
               "dominated by R^801 = p^6408: L_* ~ 6408 log p; the bound uses 7614 log p")


def part_targeted(out):
    """Designed families: depth j carries one test of deviation 1 on every path, the depths
    j-1 and j+1 carry deviation 0 (so B_(j-1) = B_(j+1) = 0). Refund-shift mutants and the
    '+1' mutant of c at the extreme of (6)."""
    res = {}
    n_steps = 0
    for nn, b, K, T0, pad in product((1, 2), (8, 40, 200), (F(1), F(2)), (F(2), F(8), F(20)), (0, 3)):
        s = 2 * nn + 4
        q = K / b
        C = K
        tt = [schedule(T0, q, s, k) for k in range(s + 2)]
        i = nn + 2
        j = i - nn
        fams = {}
        for k in range(0, s + 1):
            dev = F(1) if k == j else F(0)
            fams[k] = [(F(1), (dev,), pad), (F(0), (F(1, 2),), pad)]
        L = log(2 * (1 + pad))
        c = q * (L + 2)

        def A(k):
            return I(0) if k == 0 else nu(fams[k], lambda dv, pd: V(dv, pd, tt[k]))

        def B(k):
            return I(0) if k == 0 else A(k) - nu(fams[k], lambda dv, pd: V(dv, pd, tt[k + 1]))
        t = tt[i + 1]
        rhs6 = (nu(fams[i], lambda dv, pd: V(dv, pd, t))
                + (C / b) * nu(fams[j], lambda dv, pd: (1 + t * Dmax(dv)) * V(dv, pd, t)) + F(1, b))
        n_steps += 1
        cand = {
            "eight": A(i) - B(i) + B(j) + c * (A(j) + 1),
            "refund B_(j+1)": A(i) - B(i) + B(j + 1) + c * (A(j) + 1),
            "refund B_(j-1)": A(i) - B(i) + B(j - 1) + c * (A(j) + 1),
            "c with +1 only": A(i) - B(i) + B(j) + q * (L + 1) * (A(j) + 1),
            "c without +2": A(i) - B(i) + B(j) + q * L * (A(j) + 1),
        }
        for k, v in cand.items():
            tally(res, k, verdict(rhs6 - v))
    out.append("## Targeted (6)=>(8): one large deviation at depth j, none at j-1, j+1 (%d steps)" % n_steps)
    for k, v in res.items():
        out.append("  %s: %s" % (k, v))


def main():
    out = []
    part_seven(out)
    part_average(out)
    part_eight(out)
    part_targeted(out)
    part_iterate(out)
    part_error(out)
    part_sizes(out)
    print("\n".join(out))


if __name__ == "__main__":
    main()
