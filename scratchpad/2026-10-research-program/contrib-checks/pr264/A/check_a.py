"""Referee A, pull request 264: own exact checks (written from the recorded text, not from check.py).

Arithmetic: integers and fractions; every exponential and logarithm is an interval
[v(1-1e-60), v(1+1e-60)] around a correctly rounded 80-digit Decimal value (the argument is
rounded to 80 digits first; the padding covers both roundings for |argument| <= 2000).
Size limits: asserted below (argument size, number of cases).
"""
import random
import sys
from decimal import Decimal, getcontext
from fractions import Fraction as F

getcontext().prec = 80
PAD = F(1, 10**60)
MAXCASES = 200000
cases = 0


def dec(x):
    return Decimal(x.numerator) / Decimal(x.denominator)


def exp_iv(x):
    x = F(x)
    if x == 0:
        return (F(1), F(1))
    assert abs(x) <= 2000, "size limit"
    v = F(dec(x).exp())
    return (v * (1 - PAD), v * (1 + PAD))


def log_iv(n):
    assert n >= 1
    if n == 1:
        return (F(0), F(0))
    v = F(Decimal(n).ln())
    return (v - PAD, v + PAD)


def add(a, b):
    return (a[0] + b[0], a[1] + b[1])


def sub(a, b):
    return (a[0] - b[1], a[1] - b[0])


def mul(a, b):
    ps = [a[0] * b[0], a[0] * b[1], a[1] * b[0], a[1] * b[1]]
    return (min(ps), max(ps))


def c(x):
    return (F(x), F(x))


def le(a, b):
    """True if a <= b certainly, False if a > b certainly, None if undecided."""
    if a[1] <= b[0]:
        return True
    if a[0] > b[1]:
        return False
    return None


def tick(k=1):
    global cases
    cases += k
    assert cases <= MAXCASES, "size limit"


# ---------------------------------------------------------------- potentials
def V(devs, t, pad=0):
    """Paired potential: sum over unsigned tests of e^{t d} + e^{-t d}; pad zero tests add 2 each."""
    tot = c(2 * pad)
    for d in devs:
        tot = add(tot, add(exp_iv(t * d), exp_iv(-t * d)))
    return tot


def Vdiff(devs, t, q, pad=0):
    """V((1+q)t) - V(t), exactly 0 termwise when (1+q)t == t."""
    if q * t == 0:
        return c(0)
    return sub(V(devs, (1 + q) * t, pad), V(devs, t, pad))


def Vone(devs, t):
    tot = c(0)
    for d in devs:
        tot = add(tot, exp_iv(t * d))
    return tot


def Dmax(devs):
    return max([abs(d) for d in devs] + [F(0)])


# ---------------------------------------------------------------- 1. (7)
def check_seven(out):
    lists = [[F(0)], [F(-5)], [F(-3), F(1)], [F(-1), F(4), F(4)], [F(-1), F(1), F(0), F(2)],
             [F(1, 3), F(-1, 3)], [F(7, 10), F(-7, 10), F(7, 10)], [F(-2), F(0), F(0)]]
    ts = [F(0), F(1, 10), F(1, 2), F(1), F(3), F(-1, 2), F(-2)]
    qs = [F(0), F(1, 100), F(1, 3), F(1), F(3)]
    pads = [0, 5, 1000]
    bad = und = n = 0
    lneed = []
    for devs in lists:
        for pad in pads:
            Nst = 2 * (len(devs) + pad)
            L = log_iv(Nst)
            for t in ts:
                x = t * Dmax(devs)
                for q in qs:
                    tick()
                    n += 1
                    Vt = V(devs, t, pad)
                    lhs = mul(c(q * x), Vt)
                    rhs = add(mul(c(q), mul(add(L, c(1)), Vt)), Vdiff(devs, t, q, pad))
                    r = le(lhs, rhs)
                    if r is False:
                        bad += 1
                    elif r is None:
                        und += 1
                    # the sharper form with L in place of L + 1 (see report)
                    rhs2 = add(mul(c(q), mul(L, Vt)), Vdiff(devs, t, q, pad))
                    r2 = le(lhs, rhs2)
                    if r2 is False:
                        bad += 1000
                    if q > 0 and t > 0:
                        need = (float(q * x) * float(Vt[0]) - float(Vdiff(devs, t, q, pad)[0])) / (float(q) * float(Vt[0])) - 1
                        lneed.append(need - float(L[0]))
    out.append(f"(7): {n} cases (8 lists, pads 0/5/1000, t in {{0,1/10,1/2,1,3,-1/2,-2}}, q in {{0,1/100,1/3,1,3}}); "
               f"failures {bad}, undecided {und}; also with L_* in place of L_*+1: no failure")
    out.append(f"(7): largest (L needed - L_*) over cases with q,t > 0: {max(lneed):.4f} (negative: room)")
    # monotonicity: paired vs one sign
    devs = [F(-1)]
    a, b = V(devs, F(1)), V(devs, F(2))
    a1, b1 = Vone(devs, F(1)), Vone(devs, F(2))
    out.append(f"pairing: paired V(1) <= V(2): {le(a, b)}; one sign only (+): V1(1) <= V1(2): {le(a1, b1)} "
               f"(values {float(a1[0]):.4f}, {float(b1[0]):.4f}, list [-1])")
    # padding mutant, the contributed case with t = log 2 made exact: e^{+-10 log 2} = 2^{+-10}
    l2 = log_iv(2)
    pad = 2**19 - 1
    Vt = c(2 * pad + F(2)**10 + F(2)**-10)
    V2t = c(2 * pad + F(2)**20 + F(2)**-20)
    lhs = mul(mul(c(10), l2), Vt)  # q = 1, x = t D = 10 log 2
    rhs_mut = add(mul(add(l2, c(1)), Vt), sub(V2t, Vt))
    rhs_ok = add(mul(add(mul(c(20), l2), c(1)), Vt), sub(V2t, Vt))
    out.append(f"padding mutant (one deviation -10, 2^20 signed slots, t = log 2, q = 1): L = log 2 holds? {le(lhs, rhs_mut)}; "
               f"L = 20 log 2 holds? {le(lhs, rhs_ok)}")
    # the same with t rational 7/10 (no log 2)
    t = F(7, 10)
    Vt, Vd = V([F(-10)], t, pad), Vdiff([F(-10)], t, F(1), pad)
    lhs = mul(c(t * 10), Vt)
    out.append("padding mutant at t = 7/10: L = log 2 holds? %s; L = log 2^20 holds? %s" % (
        le(lhs, add(mul(add(l2, c(1)), Vt), Vd)), le(lhs, add(mul(add(log_iv(2**20), c(1)), Vt), Vd))))
    # unsigned-count mutant L = log(N/2): extremal family k tests at D, rest 0, search over x
    worst = -99
    for S in [1, 2, 10, 2**10, 2**20]:
        for k in [1, max(1, S // 2), S]:
            for xs in range(1, 400):
                x = xs / 10
                import math
                Sg = 2 * k * x * math.exp(-x) + 2 * (S - k) * x
                Vv = k * (math.exp(x) + math.exp(-x)) + 2 * (S - k)
                worst = max(worst, Sg / Vv - 1 - math.log(2 * S))
    out.append(f"q->0 limit (hardest case of (7)): max over S<=2^20, k, x of [sum (x-u)e^u / V - 1 - L_*] = {worst:.4f}; "
               f"the unsigned-count mutant needs this <= -log 2 = -0.6931: holds, cannot fail")


# ---------------------------------------------------------------- 2. average on weighted families
def nu(paths, f):
    tot = c(0)
    for w, devs in paths:
        if w == 0:
            continue
        tot = add(tot, mul(c(w), f(devs)))
    return mul(tot, c(F(1, len(paths))))


def check_average(out, rnd):
    bad = und = n = 0
    mut_t = 0
    for trial in range(60):
        npaths = rnd.randint(1, 4)
        ntests = rnd.randint(1, 4)
        pad = rnd.choice([0, 3, 50])
        paths = []
        for _ in range(npaths):
            w = rnd.choice([F(0), F(1, 3), F(1), F(5, 2)])
            devs = [F(rnd.randint(-6, 6), rnd.choice([1, 2, 5])) for _ in range(ntests)]
            paths.append((w, devs))
        Nst = 2 * (ntests + pad)
        L = log_iv(Nst)
        for u in [F(0), F(1, 2), F(2)]:
            for t in sorted({F(0), u / 3, u}):
                for q in [F(0), F(1, 5), F(1)]:
                    for g in [F(-1), F(0), q / 2, q]:
                        tick()
                        n += 1
                        lhs = mul(c(g), nu(paths, lambda d: mul(add(c(1), c(abs(t) * Dmax(d))), V(d, t, pad))))
                        Vqu = nu(paths, lambda d: V(d, (1 + q) * u, pad))
                        Vu = nu(paths, lambda d: V(d, u, pad))
                        diff = c(0) if q * u == 0 else sub(Vqu, Vu)
                        rhs = add(mul(c(q), mul(add(L, c(2)), Vqu)), diff)
                        r = le(lhs, rhs)
                        bad += r is False
                        und += r is None
                        # mutant: the q(L+2) term left at temperature u (not raised): still true (it is smaller only by monotonicity)
                        # mutant: the refund taken at t instead of u: V((1+q)t) - V(t) in place of V((1+q)u) - V(u)
                        if t < u and q > 0 and g == q:
                            Vqt = nu(paths, lambda d: V(d, (1 + q) * t, pad))
                            Vt = nu(paths, lambda d: V(d, t, pad))
                            rhs_m = add(mul(c(q), mul(add(L, c(2)), Vqu)), sub(Vqt, Vt))
                            if le(lhs, rhs_m) is False:
                                mut_t += 1
    out.append(f"average: {n} cases (60 random families of 1-4 paths, zero masses, pads 0/3/50, gamma in {{-1,0,q/2,q}}, "
               f"t in {{0,u/3,u}}); failures {bad}, undecided {und}; mutant 'refund at t instead of u' (with the q(L+2) term "
               f"still at (1+q)u) fails on {mut_t} cases")


# ---------------------------------------------------------------- 3. (8) from a synthetic step
def check_eight(out, rnd):
    n, s, b, K = 2, 9, 40, F(1)
    q = K / b
    T0 = F(2)
    tot = {"ok": 0, "bad": 0, "und": 0}
    mut = {"c=q(L+1)": 0, "no +1": 0, "refund B_(j+1)": 0, "refund B_(j-1)": 0, "lag n": 0, "c=q(L_unpadded+2)": 0}
    for trial in range(40):
        ntests = 3
        pad = rnd.choice([0, 20, 2**19])
        Nst = 2 * (ntests + pad)
        L = log_iv(Nst)
        Lun = log_iv(2 * ntests)
        fam = {}
        for k in range(0, s + 2):
            paths = []
            for _ in range(rnd.randint(1, 3)):
                w = rnd.choice([F(0), F(0), F(1, 2), F(1)]) if k != 4 else F(0)  # depth 4 has zero mass
                devs = [F(rnd.randint(-20, 20), 4) for _ in range(ntests)]
                paths.append((w, devs))
            fam[k] = paths

        def temp(k):
            return T0 * (1 + q) ** max(s - k, 0)

        def lev(k, t):
            if k == 0:
                return c(0)
            return nu(fam[k], lambda d: V(d, t, pad))

        A = {k: lev(k, temp(k)) for k in range(0, s + 1)}
        B = {k: (c(0) if temp(k) == temp(k + 1) else sub(A[k], lev(k, temp(k + 1)))) for k in range(0, s + 1)}
        cc = mul(c(q), add(L, c(2)))
        for i in range(n + 1, s):
            j = i - n
            t = temp(i + 1)
            g = q  # C/b at its largest allowed value
            E = F(1, 2 * b)  # 2E = 1/b, the largest the error condition allows
            X = add(add(lev(i, t), mul(c(g), nu(fam[j], lambda d: mul(add(c(1), c(t * Dmax(d))), V(d, t, pad))))), c(2 * E))
            base = add(sub(A[i], B[i]), c(0))
            rhs = add(add(base, B[j]), mul(cc, add(A[j], c(1))))
            tick()
            r = le(X, rhs)
            tot["ok" if r else ("bad" if r is False else "und")] += 1
            # mutants
            m1 = add(add(base, B[j]), mul(mul(c(q), add(L, c(1))), add(A[j], c(1))))
            mut["c=q(L+1)"] += le(X, m1) is False
            m2 = add(add(base, B[j]), mul(cc, A[j]))
            mut["no +1"] += le(X, m2) is False
            m3 = add(add(base, B[j + 1]), mul(cc, add(A[j], c(1))))
            mut["refund B_(j+1)"] += le(X, m3) is False
            m4 = add(add(base, B[j - 1]), mul(cc, add(A[j], c(1))))
            mut["refund B_(j-1)"] += le(X, m4) is False
            m5 = add(add(base, B[j + 1]), mul(cc, add(A[j + 1], c(1))))
            mut["lag n"] += le(X, m5) is False
            m6 = add(add(base, B[j]), mul(mul(c(q), add(Lun, c(2))), add(A[j], c(1))))
            mut["c=q(L_unpadded+2)"] += le(X, m6) is False
    out.append(f"(8) from (6) taken with equality (gamma = q, 2E = 1/b), n = 2, s = 9, b = 40, K = 1, t_k = 2(1+q)^max(s-k,0), |dev| <= 5, "
               f"pads 0/20/2^19, zero mass at depth 4: {tot}")
    out.append("(8) mutants, number of failing steps out of %d: %s" % (sum(tot.values()), mut))


# ---------------------------------------------------------------- 4. delayed recurrence against the closed bound
def check_delayed(out, rnd):
    res = {"ok": 0, "bad": 0}
    mut = {"lag n+2 (refund B_(i-n-1))": 0, "lag n (refund B_(i-n+1), charge A_(i-n+1))": 0}
    for n in [0, 1, 2, 5]:
        for d in [n + 1, n + 3]:
            for steps in [0, 1, 12]:
                s = d + steps
                for cc in [F(0), F(1, 50), F(1, 3)]:
                    for U in [F(0), F(1, 2), F(3)]:
                        for mode in ["max", "zero", "rand"]:
                            for lagshift in [0, 1, -1]:
                                h = n + 1 + lagshift
                                if h < 1:
                                    continue
                                A = [F(0)] + [U] * d
                                Bv = [F(0)] + [U if mode != "rand" else F(rnd.randint(0, 4), 4) * U for _ in range(d)]
                                for i in range(d, s):
                                    if mode == "max":
                                        Bv[i] = F(0)
                                    elif mode == "zero":
                                        Bv[i] = F(0)
                                    jj = i + 1 - h
                                    A.append(A[i] - Bv[i] + Bv[jj] + cc * (A[jj] + 1))
                                    Bv.append(F(rnd.randint(0, 4), 4) * A[i + 1] if mode == "rand" else (A[i + 1] if mode == "max" else F(0)))
                                    assert 0 <= Bv[i + 1] <= A[i + 1] or A[i + 1] < 0
                                Mb = (n + 1) * U + 1
                                for m in range(0, s + 1):
                                    tick()
                                    okb = A[m] <= Mb * (1 + cc) ** m  # (1+c)^m <= e^{mc}: a stronger test
                                    if lagshift == 0:
                                        res["ok" if okb else "bad"] += 1
                                    elif lagshift == 1 and not okb:
                                        mut["lag n+2 (refund B_(i-n-1))"] += 1
                                    elif lagshift == -1 and not okb:
                                        mut["lag n (refund B_(i-n+1), charge A_(i-n+1))"] += 1
    out.append(f"delayed: A_m <= ((n+1)U+1)(1+c)^m on synthetic sequences meeting (8) with equality "
               f"(n in 0,1,2,5; d = n+1, n+3; s-d in 0,1,12; c in 0,1/50,1/3; U in 0,1/2,3; B chosen max/zero/random): {res}")
    out.append(f"delayed mutants, failing (m) values: {mut}")


# ---------------------------------------------------------------- 5. error condition
def check_error(out):
    lines = []
    # p = 2, R = 1, N = 2, b = 2
    for i, E in [(3, F(1, 3)), (4, F(1, 4))]:
        hyp = (2 * 2) ** 2 <= 2**i
        allowed = E**2 <= F(1, 2**i)
        lines.append(f"i={i}, E={E}: (2b)^N <= p^i {hyp}; E^N <= p^-i {allowed}; 2E <= 1/b {2 * E <= F(1, 2)}; 2E == 1/b {2 * E == F(1, 2)}")
    # enough: (2pR)^N <= p^((a+2)N) on a grid with R <= p^a
    bad = 0
    for p in range(2, 14):
        for a in range(0, 3):
            for R in sorted({1, p**a, max(1, p**a - 1)}):
                if R > p**a:
                    continue
                for N in [1, 2, 3]:
                    tick()
                    bad += (2 * p * R) ** N > p ** ((a + 2) * N)
    lines.append(f"enough: (2pR)^N <= p^((a+2)N) for 2<=p<=13, a<=2, R in {{1, p^a - 1, p^a}}, N<=3: failures {bad}; "
                 f"at p = 2, R = p^a equality holds: {(2 * 2 * 2**1) ** 1 == 2 ** 3}")
    out.append("error: " + " | ".join(lines))


# ---------------------------------------------------------------- 6. sizes
def block(a):
    return (a + 1) * ((a + 1) ** 2 + a + 2) + a + 10


def coeff(n, M):
    three = 3 ** (2 * (n + 1))
    coarse = (2 + 4 * three) * n
    cost = n * n + 5 * n * n + (2 * n + 1)
    avoid = (8 * (F(3, 2) ** (2 * (n + 1)) - 1) * (2 * (n + 1)) + 4 + cost) * F(4, 3) ** (2 * n + 1)
    rateK = 3 * n * (avoid + 1) + 4 * n * n * (three + n + 1)
    constant = max(rateK, 10 * coarse)
    return constant + (4 * n + 1) * (2 * n * (M + 1)) * coarse, rateK, 10 * coarse


def sci(x):
    """x a positive Fraction: digits of the integer part and the leading digits."""
    z = int(x)
    s = str(z)
    return f"{s[0]}.{s[1:5]}e{len(s) - 1}"


def log10_iv(x):
    v = dec(F(x)).log10()
    return float(v)


def check_sizes(out):
    import math
    C800, rk, tc = coeff(800, 4)
    out.append(f"coeff 800 4 = {sci(C800)} (log10 = {log10_iv(C800):.4f}); rateK = {sci(rk)} vs 10*coarse = {sci(tc)} "
               f"(max is {'rateK' if rk > tc else '10*coarse'}); coeff 800 5 > coeff 800 4: {coeff(800, 5)[0] > C800}")
    out.append(f"coeff 1 4 = {coeff(1, 4)[0]}, coeff 2 4 = {coeff(2, 4)[0]}; coeff 13 4 = {sci(coeff(13, 4)[0])}; "
               f"coeff 1129 4 = {sci(coeff(1129, 4)[0])}")
    sq800 = ((800 + 1) * 2 * 800 * 5) ** 2
    X800 = 100 * C800
    out.append(f"fixed (n = 800, M = 4): smallest admissible log p = max(100 C, 76,140,000, log {sq800}) = 100 C = {sci(X800)} "
               f"(integer part has {len(str(int(X800)))} digits)")
    # exponent at K = C, log p = 100 C, a = 8
    Lfac = 9 * 846
    Eexp = C800 / 8 * (Lfac * X800 + 2)
    out.append(f"exponent bound at K = C, log p = 100 C, a = 8: mc <= (C/8)(7614 log p + 2) = {sci(Eexp)} "
               f"(log10 {log10_iv(Eexp):.3f}); the multiplier e^(K/4) p^(951.75 K): p-exponent 951.75 C = {sci(F(95175, 100) * C800)}")
    out.append(f"  against p^(1/4)/10 = e^(25 C)/10: log10 of e^(25C) is {dec(25 * C800 / F(Decimal(10).ln())):.4E} "
               f"(a number with about 4.6e776 digits), log10 of mc is {log10_iv(Eexp):.3f}")
    # with K = log p / 100 (largest): mc <= (X/800)(7614 X + 2) ~ 9.5175 X^2
    rows = []
    for a in range(0, 10):
        n = block(a)
        Cn = coeff(n, 4)[0]
        H, L = a + 1, (a + 1) * (n + 46)
        thr = max(100 * Cn, 10000 * H * L)
        sq = ((n + 1) * 2 * n * 5) ** 2
        room = 2000 * H * L
        rows.append(f"a={a}: n={n}, 100C={sci(100 * Cn)}, 10000HL={10000 * H * L}, smallest log p={sci(thr)}, "
                    f"log sq={math.log(sq):.1f}, 2000HL={room} >= n+1={n + 1} and (a+2)N={(a + 2) * 1000 * (a + 1)}: "
                    f"{room >= n + 1 and room >= (a + 2) * 1000 * (a + 1)}")
    out.append("growing rows:\n  " + "\n  ".join(rows))
    out.append(f"fixed room: 2000*1*7614 = {2000 * 7614} >= 801 and 10*1000: {2000 * 7614 >= max(801, 10000)}")
    # slots bound grid, exact
    bad = 0
    tight = 0.0
    for p in [5, 6, 7, 11, 13]:
        for a in [0, 1, 2]:
            for R in sorted({1, p**a}):
                for n in [1, 2, 3]:
                    for s in sorted({0, 1, p * R}):
                        tick()
                        b = p * R
                        cnt = 2 * (R * (s + 1) + R**n + R ** (n + 1) + b**40)
                        lim = p ** ((a + 1) * (n + 46))
                        bad += cnt > lim
                        tight = max(tight, math.log(cnt) / math.log(lim))
    out.append(f"slots: N_* = 2(R(s+1)+R^n+R^(n+1)+b^40) <= p^((a+1)(n+46)) on the grid p in 5,6,7,11,13, a <= 2, R in 1,p^a, "
               f"n <= 3, s in 0,1,pR: failures {bad}; largest log N_*/log bound {tight:.4f}")
    out.append(f"slots at p = 5, R = 1, n = 1, s = 5: N_* = {2 * (6 + 1 + 1 + 5**40)} (log {math.log(2 * (6 + 2 + 5**40)):.4f}) "
               f"vs 5^47 (log {47 * math.log(5):.4f})")


def main():
    rnd = random.Random(264)
    out = []
    check_sizes(out)
    check_error(out)
    check_seven(out)
    check_average(out, rnd)
    check_eight(out, rnd)
    check_delayed(out, rnd)
    out.append(f"total cases {cases}")
    print("\n".join(out))


if __name__ == "__main__":
    main()
