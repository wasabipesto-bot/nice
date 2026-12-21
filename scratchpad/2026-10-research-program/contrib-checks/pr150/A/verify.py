"""PR 150 referee A: own checks of the constants and the two written arguments (standard library only).
Run on eventeo: nice -n 15 timeout 500 python3 -I verify.py
Parts:
  1. rigorous rational enclosures of ln 141, ln(141/140), ln 5, ln ln 5 and of the constants
     0.2123.. < 0.213, (1 + ln ln 5)/5 > 0.295, and the exponents -0.882, -1.095;
     exact check 2*sqrt2/100 + 1/200 < 1/28 and that x = 1/141 is the optimal x for K/b = 1/28, n = 5b.
  2. model: brute force over all words for b = 2..7 of P(C) and of the fixed-T counts, against the formulas;
     exact (Fraction) identity count_T / count_C = C(L,t)/C(b,t)*(t/L)^L and the inequality <= (L/b)^t (t/L)^L
     for b = 2..120, every t; finite-b exponents for b up to 10^6 (lgamma) against the limits.
  3. code: for b = 6..13, all S with A(S) <= K0 (scaled thresholds), all T within Hamming radius r; build the
     integer code of the notes (two slots per real Fourier coordinate, one flip slot per label), check
     cost <= 2*sum|u| + h, decode(code) = T, injectivity, and |U| <= x^-floor(K) (1-x)^-(5b).
"""
from fractions import Fraction as F
import math, cmath, itertools


def ln_enclose(q, terms=60):
    """rigorous [lo, hi] for ln q, q > 0 rational: ln q = 2 atanh(y), y = (q-1)/(q+1)."""
    q = F(q)
    assert q >= 1
    k2 = 0
    while q >= 2:          # argument reduction q = 2^k2 * r, 1 <= r < 2, so |y| <= 1/3 below
        q /= 2
        k2 += 1

    def atanh2(y):
        s = F(0)
        p = y
        for k in range(terms):
            s += p / (2 * k + 1)
            p *= y * y
        # tail: sum_{k>=terms} y^(2k+1)/(2k+1) has absolute value <= |y|^(2 terms+1)/((2 terms+1)(1-y^2))
        tail = abs(y) ** (2 * terms + 1) / ((2 * terms + 1) * (1 - y * y))
        return 2 * (s - tail), 2 * (s + tail)

    r_lo, r_hi = atanh2((q - 1) / (q + 1))
    t_lo, t_hi = atanh2(F(1, 3))       # ln 2
    return k2 * t_lo + r_lo, k2 * t_hi + r_hi


def part1():
    print("== part 1: constants (rational enclosures, width shown)")
    l141 = ln_enclose(141)
    lr = ln_enclose(F(141, 140))
    c_hi = l141[1] / 28 + 5 * lr[1]
    c_lo = l141[0] / 28 + 5 * lr[0]
    print("ln141 in [%.15f, %.15f]" % (float(l141[0]), float(l141[1])))
    print("code exponent c = ln141/28 + 5 ln(141/140) in [%.12f, %.12f]; c < 0.213: %s" % (
        float(c_lo), float(c_hi), c_hi < F(213, 1000)))
    # K/b: 2 sqrt2/100 + 1/200 < 1/28  <=>  2 sqrt2/100 < 172/5600  <=> 8/10^4 < (172/5600)^2
    gap = F(172, 5600)
    print("2*sqrt2/100 + 1/200 < 1/28 (exact, squared form): %s ; values %.6f + %.6f = %.6f vs %.6f" % (
        F(8, 10 ** 4) < gap * gap, 2 * math.sqrt(2) / 100, 1 / 200, 2 * math.sqrt(2) / 100 + 1 / 200, 1 / 28))
    # optimal x for k ln(1/x) + n ln(1/(1-x)) with k = 1/28, n = 5: x = k/(k+n)
    k, n = F(1, 28), F(5)
    print("optimal x = k/(k+n) =", k / (k + n))
    # best exponent if instead K/b = 2 sqrt2/100 + 1/200 exactly (not rounded to 1/28), x optimal: float only
    kk = 2 * math.sqrt(2) / 100 + 1 / 200
    xo = kk / (kk + 5)
    print("unrounded K/b = %.6f: optimal exponent %.6f (vs 0.2123 with 1/28)" % (
        kk, kk * math.log(1 / xo) + 5 * math.log(1 / (1 - xo))))
    l5 = ln_enclose(5)
    lnl5_lo = ln_enclose(l5[0])[0]
    lnl5_hi = ln_enclose(l5[1])[1]
    d_lo = (1 + lnl5_lo) / 5
    d_hi = (1 + lnl5_hi) / 5
    print("ln5 in [%.15f, %.15f]; lnln5 in [%.15f, %.15f]" % (float(l5[0]), float(l5[1]), float(lnl5_lo),
                                                             float(lnl5_hi)))
    print("d = (1 + ln ln 5)/5 in [%.12f, %.12f]; d > 0.295: %s" % (float(d_lo), float(d_hi), d_lo > F(295, 1000)))
    e1 = -F(8, 10) + c_hi - d_lo
    e2 = -F(8, 10) - d_lo
    print("exponent with code family: -0.8 + c - d <= %.12f ; <= -0.882: %s" % (float(e1), e1 <= F(-882, 1000)))
    print("exponent, exp(o(b)) family: -0.8 - d <= %.12f ; <= -1.095: %s" % (float(e2), e2 <= F(-1095, 1000)))
    # the elementary inequality ln z - a z <= -1 - ln a: maximiser z = 1/a; z = t/L must be <= 1 (a > 1 here)
    print("maximiser z* = 1/ln5 = %.6f (inside (0,1]: the sup is attained at an allowed t ~ 0.621 L)" % (1 / math.log(5)))


def part2():
    print("== part 2: model")
    # brute force b = 2..7, middle = positions 0..L-1, exterior = L..b-1
    for b in range(2, 8):
        L = (b + 3) // 5
        cntC = 0
        cntT = {}
        for w in itertools.product(range(b), repeat=b):
            ext = w[L:]
            if len(set(ext)) != len(ext):
                continue
            mid = set(w[:L])
            E = set(ext)
            if mid & E:
                continue
            cntC += 1
            U = [a for a in range(b) if a not in E]   # the unused set, size L
            # every T within U containing mid works; record by T
            rest = [a for a in U if a not in mid]
            for r in range(len(rest) + 1):
                for extra in itertools.combinations(rest, r):
                    T = frozenset(mid) | frozenset(extra)
                    cntT[T] = cntT.get(T, 0) + 1
        # P(C) b^b = b!/L! * L^L  (exterior: b!/L! injective tuples; middle: L^L)
        exactC = math.factorial(b) // math.factorial(L) * L ** L
        ok = cntC == exactC
        okT = all(c == math.factorial(b - len(T)) // math.factorial(L - len(T)) * len(T) ** L
                  for T, c in cntT.items())
        # also every T of size t <= L appears (by symmetry) with that count; T of size > L never
        nT = sum(math.comb(b, t) for t in range(1, L + 1))
        print("b=%d L=%d: count(C)=%d formula=%d %s; fixed-T counts (%d sets, expect %d) match: %s" % (
            b, L, cntC, exactC, ok, len(cntT), nT, okT))
    bad = 0
    for b in range(2, 121):
        L = (b + 3) // 5
        cC = F(math.factorial(b) // math.factorial(L) * L ** L)
        for t in range(1, L + 1):
            cT = F(math.factorial(b - t) // math.factorial(L - t) * t ** L)
            ratio = cT / cC
            f = F(math.comb(L, t), math.comb(b, t)) * F(t, L) ** L
            g = F(L, b) ** t * F(t, L) ** L
            if ratio != f or not f <= g:
                bad += 1
    print("b=2..120, all t: ratio == C(L,t)/C(b,t)(t/L)^L and <= (L/b)^t (t/L)^L : failures", bad)
    print(" b        L   (lnP(C))/b+0.8   (1/b)ln max_t ratio   bound -L(1+ln ln(b/L))/b   total/b")
    for b in [10, 32, 128, 512, 2048, 2 ** 13, 2 ** 15, 2 ** 17, 2 ** 19, 10 ** 6 + 2]:
        L = (b + 3) // 5
        lnC = math.lgamma(b + 1) - math.lgamma(L + 1) + L * math.log(L) - b * math.log(b)
        best = -1e300
        for t in range(1, L + 1):
            v = (math.lgamma(L + 1) - math.lgamma(t + 1) - math.lgamma(L - t + 1)
                 - (math.lgamma(b + 1) - math.lgamma(t + 1) - math.lgamma(b - t + 1)) + L * math.log(t / L))
            best = max(best, v)
        a = math.log(b / L)
        bd = -L * (1 + math.log(a)) / b
        print("%8d %7d   %+.6f          %+.6f              %+.6f               %+.6f" % (
            b, L, lnC / b + 0.8, best / b, bd, (lnC + best) / b))


def part3():
    print("== part 3: the code, small b, scaled thresholds")
    for b, K0, r in [(6, 1.6, 1), (8, 1.6, 1), (9, 1.8, 1), (10, 1.8, 1), (12, 1.8, 1), (12, 2.2, 2), (13, 2.0, 1)]:
        sb = math.sqrt(b)
        W = [[cmath.exp(-2j * math.pi * a * j / b) for a in range(b)] for j in range(b)]
        good = {}
        for m in range(1 << b):
            S = [a for a in range(b) if m >> a & 1]
            hat = [sum(W[j][a] for a in S) / b for j in range(b)]
            A = sum(abs(z) for z in hat)
            if A <= K0 + 1e-12:
                good[m] = hat
        U = {}
        for m, hat in good.items():
            for rr in range(r + 1):
                for flip in itertools.combinations(range(b), rr):
                    T = m
                    for a in flip:
                        T ^= 1 << a
                    if T not in U:
                        U[T] = (m, hat)
        maxcost = 0.0
        codes = set()
        okdec = True
        okcost = True
        for T, (m, hat) in U.items():
            uc = [sb * z for z in hat]                     # unitary transform of 1_S
            u = [z.real for z in uc] + [z.imag for z in uc]  # 2b real coordinates
            slots = []
            v = []
            for x in u:
                p = math.floor(2 * max(x, 0.0))
                n = math.floor(2 * max(-x, 0.0))
                slots += [p, n]
                v.append((p - n) / 2)
            vc = [complex(v[j], v[b + j]) for j in range(b)]
            score = [sum(vc[j] * cmath.exp(2j * math.pi * a * j / b) for j in range(b)).real / sb for a in range(b)]
            bits = [1 if s >= 0.5 else 0 for s in score]
            Tb = [T >> a & 1 for a in range(b)]
            fl = [bits[a] ^ Tb[a] for a in range(b)]
            code = tuple(slots + fl)
            cost = sum(code)
            h = bin(T ^ m).count("1")
            bound = 2 * sum(abs(x) for x in u) + h
            if cost > bound + 1e-9:
                okcost = False
            dec = sum(((bits[a] ^ fl[a]) << a) for a in range(b))
            if dec != T:
                okdec = False
            codes.add(code)
            maxcost = max(maxcost, bound)
        K = math.floor(maxcost + 1e-9)
        n = 5 * b
        bestbound = min((1 / x) ** K * (1 / (1 - x)) ** n for x in [i / 1000 for i in range(1, 1000)])
        print("b=%2d K0=%.1f r=%d: |S-family|=%4d |U|=%5d injective=%s decode ok=%s cost<=2sum|u|+h: %s;"
              " floor K=%d, bound min_x x^-K (1-x)^-5b = %.3g" % (
                  b, K0, r, len(good), len(U), len(codes) == len(U), okdec, okcost, K, bestbound))


part1()
part2()
part3()
