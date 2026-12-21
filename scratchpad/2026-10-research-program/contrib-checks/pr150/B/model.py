"""Referee B, PR 150: the uniform-word model, recomputed from its ingredients.
Part 1: brute force over all words for b = 5, 6, 7 (each fixed T; one union).
Part 2: exponents at finite b (exact log-gamma) and the limit.
Part 3: exact P(E) for scaled families T_{c,r} at b = 10, 12, 14 against the union bound."""
import math, cmath, itertools
from fractions import Fraction as F
from math import comb, lgamma, log


def Lof(b):
    return (b + 3) // 5


# ---------- Part 1: brute force ----------
print("Part 1: brute force over all b^b words")
for b in (5, 6, 7):
    L = Lof(b)
    nX = b - L
    words = itertools.product(range(b), repeat=b)
    # count per (exterior set, middle set) pair
    from collections import Counter
    cnt = Counter()
    for wd in words:
        X = wd[:nX]
        if len(set(X)) != nX:
            continue
        cnt[(frozenset(X), frozenset(wd[nX:]))] += 1
    total = b ** b
    C = sum(v for (X, M), v in cnt.items() if not (X & M))
    PC = F(C, total)
    PCf = F(math.factorial(b) * L ** L, math.factorial(L) * b ** b)
    ok = PC == PCf
    worst = True
    for t in range(0, L + 1):
        for T in itertools.combinations(range(b), t):
            T = frozenset(T)
            n = sum(v for (X, M), v in cnt.items() if not (X & T) and M <= T)
            pred = PCf * F(comb(L, t), comb(b, t)) * (F(t, L) ** L if t else F(0 if L else 1))
            if F(n, total) != pred:
                worst = False
    # one union: all T of size t*, and the family {T : |T| <= L}
    print(f" b={b} L={L}: P(C) formula {ok}; every fixed-T formula exact: {worst}")
    for t in range(1, L + 1):
        fam = [frozenset(T) for T in itertools.combinations(range(b), t)]
        n = sum(v for (X, M), v in cnt.items()
                if any(not (X & T) and M <= T for T in fam))
        ub = len(fam) * PCf * F(comb(L, t), comb(b, t)) * F(t, L) ** L
        print(f"   union over all {len(fam)} sets of size {t}: exact {float(F(n,total)):.4e}, union bound {float(ub):.4e}")

# ---------- Part 2: exponents ----------
print("\nPart 2: exponents (per b)")
c0 = (1 + log(log(5))) / 5
print(f" (1+ln ln 5)/5 = {c0:.6f};  -0.8 - that + 0.213 = {-0.8 - c0 + 0.213:.6f};  -0.8 - that = {-0.8-c0:.6f}")


def lnC(n, k):
    return lgamma(n + 1) - lgamma(k + 1) - lgamma(n - k + 1)


def code_exp(kappa):
    # min over x of kappa ln(1/x) + 5 ln(1/(1-x)) at x = kappa/(5+kappa)
    x = kappa / (5 + kappa)
    return -kappa * log(x) - 5 * log(1 - x)


k_written = 1 / 28
k_sharp = 2 * math.sqrt(2) / 100 + 1 / 200
print(f" code exponent at K/b = 1/28, x = 1/141: {log(141)/28 + 5*log(141/140):.6f}; optimal x: {code_exp(k_written):.6f};"
      f" at K/b = 2sqrt2/100+1/200 = {k_sharp:.6f}: {code_exp(k_sharp):.6f}")
print(" b  L  lnP(C)/b  max_t ln(exact per-T)/b  [t*/b]  relaxed(-1-ln a)L/b  claim_exp  exact_exp_with_0.213  exact_with_min(C(b,t),e^0.2002b)")
for b in (100, 1000, 10000, 10**5, 10**6, 10**7):
    L = Lof(b)
    lnPC = lgamma(b + 1) + L * log(L) - lgamma(L + 1) - b * log(b)
    best, tb = -1e300, 0
    best2 = -1e300
    for t in range(1, L + 1, max(1, L // 20000)):
        v = lnC(L, t) - lnC(b, t) + L * log(t / L)
        if v > best:
            best, tb = v, t
        v2 = v + min(lnC(b, t), 0.2002 * b)
        best2 = max(best2, v2)
    a = log(b / L)
    relaxed = L * (-1 - log(a))
    print(f" {b} {L} {lnPC/b:.5f} {best/b:.5f} [{tb/b:.4f}] {relaxed/b:.5f} {(lnPC+relaxed)/b+0.213:.5f} "
          f"{(lnPC+best)/b+0.213:.5f} {(lnPC+best2+log(L))/b:.5f}")

# limit: g(tau) = lambda H(tau/lambda) - H(tau) + lambda ln(tau/lambda), lambda = 1/5


def H(p):
    return 0.0 if p <= 0 or p >= 1 else -p * log(p) - (1 - p) * log(1 - p)


lam = 0.2
gbest = max((lam * H(t / lam) - H(t) + lam * log(t / lam), t) for t in [i / 10**6 for i in range(1, 200000)])
print(f" limit: max_tau [lam H(tau/lam) - H(tau) + lam ln(tau/lam)] = {gbest[0]:.6f} at tau = {gbest[1]:.6f}")
print(f" limit exponent: -0.8 + that = {-0.8+gbest[0]:.6f}; +0.213 -> {-0.8+gbest[0]+0.213:.6f}; +0.2002 -> {-0.8+gbest[0]+0.2002:.6f}")
lbH = H(0.0051)
print(f" rigorous lower bound exponent of |T_b| (all sets of size <= b/1e4 + b/200): H(0.0051) = {lbH:.5f}")

# ---------- Part 3: exact P(E) for scaled families ----------
print("\nPart 3: exact P(E) for T_{c,r} at small b vs union bound")


def surj(n, k):
    return sum((-1) ** i * comb(k, i) * (k - i) ** n for i in range(k + 1))


for b in (10, 12, 14):
    L = Lof(b)
    w = [cmath.exp(-2j * math.pi * k / b) for k in range(b)]
    Avals = bytearray(0)
    Alist = [0.0] * (1 << b)
    for m in range(1 << b):
        s = [0j] * b
        for a in range(b):
            if m >> a & 1:
                for j in range(b):
                    s[j] += w[(a * j) % b]
        Alist[m] = sum(abs(z) for z in s) / b
    PC = math.factorial(b) * L ** L / (math.factorial(L) * b ** b)
    for c in (0.3, 0.4, 0.5):
        for r in (0, 1):
            mem = bytearray(1 << b)
            for m in range(1 << b):
                if Alist[m] <= c * math.sqrt(b) + 1e-9:
                    mem[m] = 1
            for _ in range(r):
                nx = bytearray(mem)
                for m in range(1 << b):
                    if mem[m]:
                        for a in range(b):
                            nx[m ^ (1 << a)] = 1
                mem = nx
            # exact: average over L-subsets U of P_M(set(M) within some T in fam, T subset U)
            tot = 0.0
            nU = 0
            for U in itertools.combinations(range(b), L):
                nU += 1
                Ts = []
                for k in range(L + 1):
                    for sub in itertools.combinations(U, k):
                        mm = sum(1 << a for a in sub)
                        if mem[mm]:
                            Ts.append(mm)
                # down-closure: R allowed iff R subset of some T in Ts
                good = 0
                for k in range(1, L + 1):
                    for sub in itertools.combinations(U, k):
                        mm = sum(1 << a for a in sub)
                        if any(mm & T == mm for T in Ts):
                            good += surj(L, k)
                tot += good / L ** L
            exact = PC * tot / nU
            ub = 0.0
            for m in range(1 << b):
                if mem[m]:
                    t = bin(m).count("1")
                    if 1 <= t <= L:
                        ub += PC * comb(L, t) / comb(b, t) * (t / L) ** L
            fam = sum(mem)
            print(f" b={b} L={L} c={c} r={r}: |T|={fam}  P(C)={PC:.3e}  exact P(E)={exact:.3e}  union bound={ub:.3e}  ratio={ub/exact if exact else float('inf'):.2f}")

# ---------- Part 4: how far the threshold c (A <= c sqrt b, radius d b) can go before the gap closes ----------
print("\nPart 4: largest c (radius b/200) for which code exponent + per-T exponent < -0.85")
for label, perT in (("written relaxation -0.8-0.29518", -0.8 - c0), ("exact per-T limit", -0.8 + gbest[0])):
    lo, hi = 0.0, 1.0
    for _ in range(60):
        mid = (lo + hi) / 2
        if perT + code_exp(2 * math.sqrt(2) * mid + 0.005) < -0.85:
            lo = mid
        else:
            hi = mid
    print(f"  {label}: c_max = {lo:.5f}  (i.e. A(S) <= {lo:.4f} sqrt(b))")
