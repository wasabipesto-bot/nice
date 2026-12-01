#!/usr/bin/env python3
"""Numerical checks for PROOF.md (conjecture 7: Fourier structure of pandigital splits).

Standard library only.  Run:  nice -n 19 python3 check.py   (a few minutes)
Exits non-zero if any inequality that PROOF.md claims to PROVE is violated.
Informational rows (marked "info") are never failures.

Conventions (as in PROOF.md): positions k = 0..b-1; k < s is the X digit of
weight b^k, k = s+q is the Y digit of weight b^q.  Leading positions s-1, b-1.
Phase w_k = theta1*b^k (k<s) or theta2*b^q (k=s+q), mod 1.  All theta are exact
Fractions, so every phase is exact; floats enter only in e(.) and cos(.).
"""
import cmath
import itertools
import math
import random
import sys
from collections import Counter
from fractions import Fraction as Fr

FAIL = []
TOL = 1e-9


def check(cond, msg):
    if not cond:
        FAIL.append(msg)
        print("   *** VIOLATION:", msg)


def e(x):
    return cmath.exp(2j * math.pi * (float(x) % 1.0))


def dist(u, v):
    d = (u - v) % 1
    return min(d, 1 - d)


# ---------------------------------------------------------------- constants
LAM1 = math.pi / (2 * (math.pi + 1))  # Lemma 5(b)


def lam(c0, n):
    """lambda(c0, n) of Lemma 5: sup_{c0/(n+1) <= ||t|| <= 1/2} |S_D(t)|/n <= this."""
    t0 = float(c0) / (n + 1)
    main = math.sin(math.pi * n * t0) / (n * math.sin(math.pi * t0))
    return max(LAM1, main)


def rho(c0, n, eta):
    return min(1.0, (lam(c0, n) + float(eta)) / (1 - float(eta)))


def phi(c0, n, eta):
    r = rho(c0, n, eta)
    return math.sqrt((1 + r * r) / 2)


def cap(n, eta):
    return math.floor(Fr(eta) * n / 2) + 1


def main_bound(b, m, c0, eta):
    """Theorem 1 bound given a c0-far matching of size m."""
    n = b - 1
    mp = min(m, cap(n, eta))
    ph = phi(c0, n, eta)
    return ph ** mp * (1 + 2 * mp * (1 / ph - 1) / (b - 2))


def kappa_b(b, c0, eta):
    ph = phi(c0, b - 1, eta)
    return -math.log(ph) - 2 * (1 / ph - 1) / (b - 2)


def C_b(b, c0, eta):
    k = kappa_b(b, c0, eta)
    if k <= 0:
        return math.inf
    return 2 * b / (k * float(eta) * (b - 1))


ETA = {Fr(1): Fr(1, 6), Fr(1, 2): Fr(1, 20)}


def C_star(b, c0, eta):
    """Best C from Theorem 1 in the form |F| <= exp(-K/C): max over 1<=K<=b-1 of
    K / (kappa_b * min(ceil(K/2), m_cap))   (PROOF.md, Corollary 2)."""
    k = kappa_b(b, c0, eta)
    if k <= 0:
        return math.inf
    cp = cap(b - 1, eta)
    return max(K / (k * min((K + 1) // 2, cp)) for K in range(1, b))


ETA4 = Fr(1, 1000)                      # parameter of the b = 4 one-pair argument
PHI4 = phi(Fr(1, 2), 3, ETA4)           # c0 = 1/2, n = 3
B4 = (1 + PHI4) / 2                     # |F| <= B4 whenever K_1 >= 1 at b = 4
C4 = 3 / -math.log(B4)                  # K <= 3 at b = 4
C_QUOTED = 87                           # quoted: |F| <= exp(-K_1/87) for all b >= 4

print("== C. Constants of Corollary 2 (exact formulas; quoted upper bounds asserted)")
ph1 = phi(1, 10, ETA[Fr(1)])
print(f"   c0=1, eta=1/6: lambda1 = {LAM1:.10f}, rho = {rho(1, 10, ETA[Fr(1)]):.10f}, phi = {ph1:.10f},"
      f" -ln phi = {-math.log(ph1):.10f}, 1/phi-1 = {1 / ph1 - 1:.10f}")
for b in (4, 5, 6, 10, 12):
    print(f"   b={b:2d}: kappa_b = {kappa_b(b, 1, ETA[Fr(1)]):+.10f}  C_b(linear form) = {C_b(b, 1, ETA[Fr(1)]):.6f}"
          f"  C*_b = {C_star(b, 1, ETA[Fr(1)]):.6f}")
check(kappa_b(4, 1, ETA[Fr(1)]) < 0 < kappa_b(5, 1, ETA[Fr(1)]), "kappa sign at b=4,5")
cmax, bmax_ = max((C_star(b, 1, ETA[Fr(1)]), b) for b in range(5, 10001))
tail = 12 / kappa_b(10001, 1, ETA[Fr(1)])
print(f"   max_(5<=b<=10^4) C*_b = {cmax:.6f} (at b={bmax_});  b > 10^4: C*_b < 12/kappa_10001 = {tail:.6f}")
print(f"   b=4: lambda(1/2,3) = {lam(Fr(1, 2), 3):.10f}, phi = {PHI4:.10f}, (1+phi)/2 = {B4:.10f}, C_4 = {C4:.6f}")
check(cmax <= C_QUOTED and tail <= C_QUOTED and C4 <= C_QUOTED, "quoted C = 87")
for quoted, exact, name in ((Fr(3258, 10), C_b(5, 1, ETA[Fr(1)]), "C_5 linear <= 325.8"),
                            (Fr(10905, 100), C_b(10, 1, ETA[Fr(1)]), "C_10 linear <= 109.05"),
                            (Fr(7143, 100), 12 / -math.log(ph1), "C_inf <= 71.43"),
                            (Fr(869, 10), cmax, "C* <= 86.9"), (Fr(641, 10), C4, "C_4 <= 64.1"),
                            (Fr(9543, 10000), B4, "b=4 bound <= 0.9543")):
    check(exact <= quoted, f"quoted constant {name}: exact {exact}")
    print(f"   quoted {name:22s} exact {exact:.6f}  ok")
# small-c0 remark: lambda(c0,n) <= 1 - D, D = 2(n-1)c0^2/(3(n+1)); C <= 7082/c0^4 (b >= 5, c0 <= 1/2)
worst_l = -1.0
worst_C = 0.0
for c0 in [Fr(1, 2), Fr(2, 5), Fr(1, 3), Fr(1, 4), Fr(1, 6), Fr(1, 8), Fr(1, 16), Fr(1, 32)]:
    for n in list(range(4, 400)) + [1000, 10 ** 4, 10 ** 6]:
        D = 2 * (n - 1) * float(c0) ** 2 / (3 * (n + 1))
        worst_l = max(worst_l, lam(c0, n) - (1 - D))
        check(lam(c0, n) <= 1 - D + 1e-15, f"small-c0 lambda bound c0={c0} n={n}")
        eta = D / 4
        Cb = C_b(n + 1, c0, eta)        # linear-form constant (what the remark proves); C*_b <= C_b
        check(C_star(n + 1, c0, eta) <= Cb + 1e-9, "C* <= C_b") if n < 400 else None
        worst_C = max(worst_C, Cb * float(c0) ** 4)
        check(Cb * float(c0) ** 4 <= 7082, f"small-c0 C bound c0={c0} n={n}: {Cb}")
print(f"   small-c0 remark: max(lambda - (1-D)) = {worst_l:+.3e} (<= 0 needed); max C_b c0^4 (linear form, eta = D/4) = {worst_C:.1f} <= 7082")

# ---------------------------------------------------------------- phases, K, matching


def phases(b, s, t1, t2):
    c = b - s
    return [(t1 * b ** p) % 1 for p in range(s)] + [(t2 * b ** q) % 1 for q in range(c)]


def K_of(w, b, c0):
    L = Fr(c0) / b
    best = 0
    for wk in w:
        cnt = sum(1 for wj in w if (wj - wk) % 1 <= L)
        best = max(best, cnt)
    return len(w) - best


def greedy_matching(w, b, c0, avoid=()):
    L = Fr(c0) / b
    used = set(avoid)
    M = []
    idx = list(range(len(w)))
    for k in idx:
        if k in used:
            continue
        for l in idx:
            if l <= k or l in used:
                continue
            if dist(w[k], w[l]) >= L:
                M.append((k, l))
                used.add(k)
                used.add(l)
                break
    return M


# ---------------------------------------------------------------- F: brute force and DP


def enum_P(b, s):
    """All of P as arrays X, Y (position k<s weight b^k etc.)."""
    c = b - s
    X, Y = [], []
    for p in itertools.permutations(range(b)):
        if p[s - 1] == 0 or p[b - 1] == 0:
            continue
        x = 0
        for k in range(s - 1, -1, -1):
            x = x * b + p[k]
        y = 0
        for k in range(b - 1, s - 1, -1):
            y = y * b + p[k]
        X.append(x)
        Y.append(y)
    return X, Y


def F_brute(XY, t1, t2):
    X, Y = XY
    t1, t2 = Fr(t1), Fr(t2)
    Mc = t1.denominator * t2.denominator // math.gcd(t1.denominator, t2.denominator)
    A = t1.numerator * (Mc // t1.denominator)
    B = t2.numerator * (Mc // t2.denominator)
    cnt = Counter((A * x + B * y) % Mc for x, y in zip(X, Y))
    tot = sum(v * cmath.exp(2j * math.pi * r / Mc) for r, v in cnt.items())
    return tot / len(X)


def F_dp(b, s, w, max_states=400000):
    """Exact F via DP over digits, grouping positions by (phase, leading)."""
    lead = {s - 1, b - 1}
    classes = Counter((w[k], k in lead) for k in range(b))
    keys = list(classes)
    caps_ = [classes[k] for k in keys]
    nst = 1
    for m in caps_:
        nst *= m + 1
    if nst > max_states:
        return None
    ef = [[e(d * k[0]) for d in range(b)] for k in keys]
    dp = {tuple(caps_): 1 + 0j}
    for d in range(b):
        nd = {}
        for st, v in dp.items():
            for ci, k in enumerate(keys):
                if st[ci] == 0 or (d == 0 and k[1]):
                    continue
                ns = st[:ci] + (st[ci] - 1,) + st[ci + 1:]
                nd[ns] = nd.get(ns, 0) + v * ef[ci][d]
        dp = nd
    tot = dp.get(tuple(0 for _ in keys), 0)
    for m in caps_:
        tot *= math.factorial(m)
    return tot / ((b - 2) * math.factorial(b - 1))


# ---------------------------------------------------------------- section 0: |P|
print("== 0. |P| = (b-2)(b-1)!  and the b = 3 degenerate case")
XYcache = {}
for b in (6, 8):
    for s in range(1, b):
        XYcache[(b, s)] = enum_P(b, s)
        check(len(XYcache[(b, s)][0]) == (b - 2) * math.factorial(b - 1), f"|P| b={b} s={s}")
print("   b=6,8 all s: ok;  building b=10, s=4 ...", flush=True)
XYcache[(10, 4)] = enum_P(10, 4)
print(f"   b=10 s=4: |P| = {len(XYcache[(10, 4)][0])}")
check(len(XYcache[(10, 4)][0]) == 8 * math.factorial(9), "|P| b=10")
# b = 3, s = 1: P = {(1, 6), (2, 3)}; theta = (3/4, 1/4) has |F| = 1 but K = 1.
XY3 = enum_P(3, 1)
w3 = phases(3, 1, Fr(3, 4), Fr(1, 4))
print(f"   info b=3 s=1: P={list(zip(*XY3))}, |F(3/4,1/4)| = {abs(F_brute(XY3, Fr(3, 4), Fr(1, 4))):.6f},"
      f" phases {[str(x) for x in w3]}, K(c0=1) = {K_of(w3, 3, 1)}  -> counterexample to c0 = 1 at b = 3 (not to the conjecture: K_2 = 0 at b = 3)")

# ---------------------------------------------------------------- section 1: decomposition + swap
print("\n== 1. Lemma 1 (F = mean_i F_i) and Lemma 2 (swap identity / inequality), b = 6, 8")
random.seed(12345)


def theta_grid(b, s, nrand=6):
    c = b - s
    g = []
    for j in range(b - 1):
        g.append((Fr(j, b - 1), Fr(j, b - 1)))
    g += [(Fr(1, b - 1), Fr(2, b - 1)), (Fr(0), Fr(1, b - 1))]
    for k in (1, 2, 3):
        g += [(Fr(1, b ** k), Fr(0)), (Fr(0), Fr(1, b ** k)), (Fr(b ** k // 2 + 1, b ** k), Fr(3, b ** k))]
    for j in (1, 2, 3, 4):
        M = b ** j - 1
        g += [(Fr(1, M), Fr(0)), (Fr(1, M), Fr(1, M)), (Fr(0), Fr(1, M)), (Fr(M // 2, M), Fr(0))]
    g += [(Fr(1, 2), Fr(1, 2)), (Fr(1, 2), Fr(0)), (Fr(1, 3), Fr(2, 3)), (Fr(1, b + 1), Fr(0)),
          (Fr(1, b + 1), Fr(1, b + 1)), (Fr(1, b - 1) + Fr(1, b ** s), Fr(1, b - 1) + Fr(1, b ** c)),
          (Fr(1, b - 1) + Fr(3, b ** s), Fr(1, b - 1) + Fr(3, b ** c)),
          (Fr(1, b - 1) + Fr(1, 2 * b ** (s - 1)), Fr(1, b - 1))]
    for _ in range(nrand):
        D = 10 ** 9 + 7
        g.append((Fr(random.randrange(D), D), Fr(random.randrange(D), D)))
    return g


def Fi_table(b, s, w):
    """For each non-leading i: list of (sigma' as dict pos->digit) is too big; return F_i and
    a closure computing swap quantities."""
    lead = {s - 1, b - 1}
    out = {}
    n = b - 1
    w = [float(x) for x in w]
    for i in range(b):
        if i in lead:
            continue
        Q = [k for k in range(b) if k != i]
        tot = 0
        for perm in itertools.permutations(range(1, b)):
            tot += e(sum(d * w[k] for d, k in zip(perm, Q)))
        out[i] = tot / math.factorial(n)
    return out


def swap_quantities(b, w, i, M):
    """E over sigma': Q_i -> {1..n} of (a) e(rest)*prod (e(A)+e(B))/2, (b) prod |cos|."""
    Q = [k for k in range(b) if k != i]
    w = [float(x) for x in w]
    pos = {k: j for j, k in enumerate(Q)}
    inM = set(x for pr in M for x in pr)
    ident = 0
    bnd = 0.0
    cnt = 0
    for perm in itertools.permutations(range(1, b)):
        sig = {k: perm[pos[k]] for k in Q}
        rest = sum(sig[k] * w[k] for k in Q if k not in inM)
        z = e(rest)
        pr = 1.0
        for p, q in M:
            A = sig[p] * w[p] + sig[q] * w[q]
            B = sig[q] * w[p] + sig[p] * w[q]
            z *= (e(A) + e(B)) / 2
            pr *= abs(math.cos(math.pi * float(((sig[p] - sig[q]) * (w[p] - w[q])) % 1)))
        ident += z
        bnd += pr
        cnt += 1
    return ident / cnt, bnd / cnt


def author_swap_bound(XYperm, w, M):
    """E over sigma in P of prod over pairs |cos(pi (sigma(q)-sigma(p))(w_p-w_q))|."""
    tot = 0.0
    w = [float(x) for x in w]
    for perm in XYperm:
        pr = 1.0
        for p, q in M:
            pr *= abs(math.cos(math.pi * float(((perm[p] - perm[q]) * (w[p] - w[q])) % 1)))
        tot += pr
    return tot / len(XYperm)


n_id = n_sw = n_auth = 0
naive_viol = 0
naive_tot = 0
for b, slist in ((6, (1, 2, 3, 4, 5)), (8, (3,))):
    for s in slist:
        perms = [p for p in itertools.permutations(range(b)) if p[s - 1] != 0 and p[b - 1] != 0]
        thetas = theta_grid(b, s, nrand=3)
        if b == 8:
            thetas = thetas[::3]
        for (t1, t2) in thetas:
            w = phases(b, s, t1, t2)
            Fb = F_brute(XYcache[(b, s)], t1, t2)
            Fi = Fi_table(b, s, w)
            Fm = sum(Fi.values()) / (b - 2)
            check(abs(Fb - Fm) < 1e-9, f"Lemma1 b={b} s={s} th={t1},{t2}: {Fb} vs {Fm}")
            n_id += 1
            lead = {s - 1, b - 1}
            # several matchings on Q_i: greedy-far, random, all-pairs-random
            for i in list(Fi)[:3]:
                Q = [k for k in range(b) if k != i]
                Ms = [greedy_matching(w, b, 1, avoid=(i,))]
                for _ in range(2):
                    qq = Q[:]
                    random.shuffle(qq)
                    Ms.append([(qq[2 * j], qq[2 * j + 1]) for j in range(random.randint(1, len(qq) // 2))])
                for M in Ms:
                    ident, bnd = swap_quantities(b, w, i, M)
                    check(abs(ident - Fi[i]) < 1e-9, f"Lemma2 identity b={b} s={s} i={i} M={M}")
                    check(abs(Fi[i]) <= bnd + TOL, f"Lemma2 ineq b={b} s={s} i={i} M={M}")
                    n_sw += 1
                    # Lemma 3+4 composite: if every pair far and |M| <= cap: bnd <= phi^|M|
                    far = all(dist(w[p], w[q]) >= Fr(1, b) for p, q in M)
                    if far and len(M) <= cap(b - 1, ETA[Fr(1)]):
                        check(bnd <= phi(1, b - 1, ETA[Fr(1)]) ** len(M) + TOL,
                              f"Lemma3/4 per-i bound b={b} s={s} i={i} M={M}: {bnd}")
            # author's form on P with matchings avoiding the leading positions (valid)
            nonlead = [k for k in range(b) if k not in lead]
            for _ in range(2):
                qq = nonlead[:]
                random.shuffle(qq)
                M = [(qq[2 * j], qq[2 * j + 1]) for j in range(len(qq) // 2)]
                ab = author_swap_bound(perms, w, M)
                check(abs(Fb) <= ab + TOL, f"author swap ineq (no leading) b={b} s={s}")
                n_auth += 1
            # naive author's form with a pair that contains a leading position (NOT claimed)
            qq = list(range(b))
            random.shuffle(qq)
            M = [(qq[2 * j], qq[2 * j + 1]) for j in range(b // 2)]
            ab = author_swap_bound(perms, w, M)
            naive_tot += 1
            if abs(Fb) > ab + TOL:
                naive_viol += 1
print(f"   Lemma 1 identity: {n_id} theta ok; Lemma 2 identity+inequality: {n_sw} (theta,i,matching) ok;"
      f" author form (matching avoiding leading digits): {n_auth} ok")
print(f"   info: author form with matchings THROUGH leading positions (not claimed): "
      f"violated in {naive_viol}/{naive_tot} cases")

# ---------------------------------------------------------------- section 2: per-pair lemma
print("\n== 2. Lemma 5 (Dirichlet bound) and Lemma 4 (per-pair bound for dense R)")
worst = {}
for c0 in (Fr(1), Fr(1, 2)):
    wmax = 0.0
    for n in range(3, 401):
        l = lam(c0, n)
        lo = float(c0) / (n + 1)
        ts = [lo, lo + 1e-12, 1 / n, 0.5] + [lo + (0.5 - lo) * k / 4000 for k in range(4001)]
        for t in ts:
            if t < lo:
                continue
            S = abs(math.sin(math.pi * n * t) / math.sin(math.pi * t))
            wmax = max(wmax, S / n - l)
            check(S <= l * n + 1e-9, f"Lemma5 c0={c0} n={n} t={t}: {S / n} > {l}")
    print(f"   Lemma 5, c0={c0}: n=3..400, max(|S_D|/n - lambda) = {wmax:+.3e}  (lambda(c0,5)={lam(c0, 5):.4f},"
          f" lambda(c0,400)={lam(c0, 400):.4f})")

adv = []
for c0 in (Fr(1), Fr(1, 2)):
    eta = ETA[c0]
    gap_min = 1.0
    for n in range(5, 15):
        b = n + 1
        D = list(range(1, n + 1))
        ph = phi(c0, n, eta)
        dlist = [Fr(c0, b), Fr(c0, b) + Fr(1, 10 ** 9), Fr(1, 2), Fr(1, 3), Fr(1, 4), Fr(2, 5), Fr(1, b - 1),
                 Fr(2, b), Fr(1, n)]
        for q in range(2, 13):
            for a in range(1, q):
                if math.gcd(a, q) == 1:
                    dlist.append(Fr(a, q))
        dlist += [Fr(random.randrange(10 ** 9), 10 ** 9) for _ in range(150)]
        dlist.append(Fr(math.sqrt(2) - 1).limit_denominator(10 ** 12))
        dlist = [d for d in dlist if dist(d, 0) >= Fr(c0, b)]
        maxmiss = math.floor(eta * n)
        for miss in range(0, maxmiss + 1):
            for gone in itertools.combinations(D, miss):
                R = [x for x in D if x not in gone]
                r = len(R)
                for d in dlist:
                    df = float(d)
                    E = sum(abs(math.cos(math.pi * (x - y) * df)) for x in R for y in R if x != y) / (r * (r - 1))
                    gap_min = min(gap_min, ph - E)
                    check(E <= ph + TOL, f"Lemma4 c0={c0} n={n} R={R} d={d}: {E} > {ph}")
    print(f"   Lemma 4, c0={c0}, eta={eta}: n=5..14, all R with n-|R| <= eta*n, adversarial+random Delta:"
          f" min(phi - E|cos|) = {gap_min:.4f}")
# illustration of why density is needed
n = 9
R = [2, 4, 6, 8]
E = sum(abs(math.cos(math.pi * (x - y) * 0.5)) for x in R for y in R if x != y) / 12
print(f"   info: sparse R = evens {R} at Delta = 1/2 gives E|cos| = {E:.3f} (no saving): density cap is essential")

# ---------------------------------------------------------------- section 3: matching lemma
print("\n== 3. Lemma 6 (maximal far matching has >= K/2 pairs) and Lemma 7 (window lemma)")
cnt = 0
for trial in range(3000):
    b = random.randint(4, 40)
    c0 = random.choice([Fr(1), Fr(1, 2), Fr(1, 4)])
    mode = trial % 4
    D = b * 64
    if mode == 0:
        w = [Fr(random.randrange(D), D) for _ in range(b)]
    elif mode == 1:
        base = Fr(random.randrange(D), D)
        w = [(base + Fr(random.randrange(int(c0 * 64) + 1), D)) % 1 for _ in range(b)]
        for _ in range(random.randint(0, 5)):
            w[random.randrange(b)] = Fr(random.randrange(D), D)
    elif mode == 2:
        w = [Fr(random.randrange(4 * b), 4 * b) for _ in range(b)]
    else:
        w = [Fr(random.randrange(2), 2) + Fr(random.randrange(3), 3 * b) for _ in range(b)]
    w = [x % 1 for x in w]
    K = K_of(w, b, c0)
    M = greedy_matching(w, b, c0)
    check(K <= 2 * len(M), f"Lemma6 b={b} c0={c0}: K={K} > 2|M|={2 * len(M)}")
    cnt += 1
print(f"   Lemma 6: {cnt} random/clustered/lattice configurations, K <= 2|M| always")
cnt = 0
for b in (3, 5, 6, 7, 10, 12, 16):
    for M in range(2, 400):
        if math.gcd(M, b) != 1:
            continue
        Lm = 1
        while b ** Lm <= Fr(M, 2):
            Lm += 1
        for a in range(1, M):
            x = Fr(a, M)
            for p0 in range(0, 6):
                ok = any(dist(x * b ** (p0 + i), 0) > Fr(1, 2 * b) for i in range(Lm))
                check(ok, f"Lemma7 b={b} M={M} a={a} p0={p0}")
                cnt += 1
print(f"   Lemma 7: {cnt} (b, M, a, p0) windows checked")

# ---------------------------------------------------------------- section 4: main theorem vs |F|
print("\n== 4. Theorem 1 and Corollary 2 against exact |F|")
print("   b  s  theta                          |F|        K  m  bound(T1)  exp(-K/C_b)")
rows = 0
worst_ratio = math.inf  # min over K>0 of (-ln|F|)/K
for b, slist in ((6, (1, 2, 3, 4, 5)), (8, (1, 3, 4, 7)), (10, (4,))):
    for s in slist:
        thetas = theta_grid(b, s, nrand=8 if b < 10 else 10)
        for (t1, t2) in thetas:
            w = phases(b, s, t1, t2)
            if (b, s) in XYcache:
                F = F_brute(XYcache[(b, s)], t1, t2)
                Fd = F_dp(b, s, w)
                if Fd is not None:
                    check(abs(F - Fd) < 1e-9, f"DP vs brute b={b} s={s} th={t1},{t2}")
            else:
                F = F_dp(b, s, w)
                if F is None:
                    continue
            aF = abs(F)
            for c0 in (Fr(1), Fr(1, 2)):
                eta = ETA[c0]
                K = K_of(w, b, c0)
                m = len(greedy_matching(w, b, c0))
                B = main_bound(b, m, c0, eta)
                check(aF <= B + TOL, f"Theorem1 b={b} s={s} c0={c0} th=({t1},{t2}): |F|={aF} > {B}")
                Cb = C_star(b, c0, eta)
                B2 = math.exp(-K / Cb) if Cb < math.inf else 1.0
                if c0 == 1:
                    check(aF <= math.exp(-K / C_QUOTED) + TOL, f"quoted C=87 b={b} s={s} th=({t1},{t2})")
                check(aF <= B2 + TOL, f"Cor2 b={b} s={s} c0={c0} th=({t1},{t2}): |F|={aF} > {B2}")
                if K > 0:
                    if c0 == 1:
                        worst_ratio = min(worst_ratio, -math.log(max(aF, 1e-300)) / K)
                if c0 == 1 and (b == 10 or rows % 7 == 0) and (t1.denominator < 10 ** 6):
                    th = f"({t1},{t2})"
                    print(f"  {b:2d} {s:2d}  {th:30s} {aF:9.3e} {K:3d} {m:2d}  {B:8.4f}   {B2:8.4f}")
            rows += 1
print(f"   {rows} (b,s,theta) rows, each at c0=1 (eta=1/6) and c0=1/2 (eta=1/20): no violation"
      if not FAIL else "   see violations above")
print(f"   info (c0=1): min over rows with K>0 of (-ln|F|)/K = {worst_ratio:.3f}, i.e. on this grid"
      f" |F| <= exp(-K/C) already holds with C = {1 / worst_ratio:.2f}")
for c0 in (Fr(1), Fr(1, 2)):
    eta = ETA[c0]
    print(f"   constants c0={c0}, eta={eta}: phi(b=6)={phi(c0, 5, eta):.4f}, phi(b->inf)={phi(c0, 10 ** 6, eta):.4f};"
          f" linear-form C_b (exact): b=5 {C_b(5, c0, eta):.4f}, b=6 {C_b(6, c0, eta):.4f}, b=10 {C_b(10, c0, eta):.4f},"
          f" b=12 {C_b(12, c0, eta):.4f}, b=40 {C_b(40, c0, eta):.4f}, b=10^6 {C_b(10 ** 6, c0, eta):.4f};"
          f" C*_b: b=5 {C_star(5, c0, eta):.4f}, b=10 {C_star(10, c0, eta):.4f}")

# b = 4, 5: does K >= 1 force |F| < 1?  (info; theorem covers b >= 5 via C_b)
print("\n== 4b. b = 4 exhaustive (all splits; theta on the full 1/240 grid + structured frequencies)")
b = 4
n4 = 0
best4 = 0.0
for s in range(1, b):
    XY = enum_P(b, s)
    perms = [p for p in itertools.permutations(range(b)) if p[s - 1] != 0 and p[b - 1] != 0]
    th = [(Fr(i, 240), Fr(j, 240)) for i in range(240) for j in range(240)]
    th += [(t1, t2) for (t1, t2) in theta_grid(b, s, nrand=200)]
    th += [(Fr(1, M), Fr(a, M)) for M in (3, 5, 7, 9, 11, 13, 15, 17, 63, 65, 255, 257) for a in range(M)]
    for (t1, t2) in th:
        w = phases(b, s, t1, t2)
        # |P| = 12: direct sum is cheap
        F = sum(e(sum(p[k] * w[k] for k in range(b))) for p in perms) / len(perms)
        aF = abs(F)
        K = K_of(w, b, 1)
        n4 += 1
        if K >= 1:
            best4 = max(best4, aF)
            check(aF <= B4 + TOL, f"b=4 one-pair bound s={s} th=({t1},{t2}): {aF}")
        check(aF <= math.exp(-K / C_QUOTED) + TOL, f"b=4 quoted C s={s} th=({t1},{t2})")
print(f"   b=4: {n4} (s,theta); max |F| with K_1>=1 = {best4:.4f} <= (1+phi)/2 = {B4:.4f}; |F| <= exp(-K_1/87) all")
# b = 3 with c0 = 2: K_2 = 0 always (three points fit in a closed arc of length 2/3)
k3 = 0
for i in range(120):
    for j in range(120):
        w = phases(3, 1, Fr(i, 120), Fr(j, 120))
        check(K_of(w, 3, 2) == 0, "b=3 K_2 = 0")
        w = phases(3, 2, Fr(i, 120), Fr(j, 120))
        check(K_of(w, 3, 2) == 0, "b=3 K_2 = 0")
        k3 += 2
print(f"   b=3: K_2(theta) = 0 on all {k3} grid points (both splits)")
# parity example (referee): b = 5, s = 2, theta = (1/2, 0): F = -2/9
F5 = F_brute(enum_P(5, 2), Fr(1, 2), Fr(0))
print(f"   b=5 s=2 theta=(1/2,0): F = {F5.real:+.6f}{F5.imag:+.1e}i  (-2/9 = {-2 / 9:+.6f}); two phases 1/2, three 0")
check(abs(F5 + Fr(2, 9)) < 1e-12, "b=5 parity example F = -2/9")
for bb in (6, 8, 10):
    ss = 4 if bb == 10 else bb // 2
    XY = XYcache[(bb, ss)]
    Fp = F_brute(XY, Fr(1, 2), Fr(1, 2))
    print(f"   info b={bb} s={ss} theta=(1/2,1/2) (two units positions at 1/2, rest 0): F = {Fp.real:+.6f},"
          f"  -1/(b-1) = {-1 / (bb - 1):+.6f}")

# ---------------------------------------------------------------- section 5: residues mod M
print("\n== 5. Residues mod M (Corollary 3/4); b = 10, s = 4: full joint law of (X mod M, Y mod M)")
X, Y = XYcache[(10, 4)]
b, s = 10, 4
T = (b * (b - 1) // 2)
print("    M   g  max nontriv |F|  TV(P,U_H)  (M/2)max|F|  max_pt|P-U|  bound(T1 via L7)   sqrt(|H|-1)max|F|/2")
for M in (3, 7, 9, 11, 13, 21, 27):
    g = math.gcd(M, b - 1)
    P = Counter(((x % M), (y % M)) for x, y in zip(X, Y))
    N = len(X)
    H = [(x, y) for x in range(M) for y in range(M) if (x + y - T) % g == 0]
    check(all((x + y - T) % g == 0 for (x, y) in P), f"support on coset M={M}")
    U = 1 / len(H)
    tv = 0.5 * sum(abs(P.get(h, 0) / N - U) for h in H)
    mpt = max(abs(P.get(h, 0) / N - U) for h in H)
    mx = 0
    bmax = 0
    for a1 in range(M):
        for a2 in range(M):
            t1, t2 = Fr(a1, M), Fr(a2, M)
            triv = (t1 * (b - 1)) % 1 == 0 and t1 == t2
            if triv:
                continue
            z = sum(v * cmath.exp(2j * math.pi * ((a1 * x + a2 * y) % M) / M) for (x, y), v in P.items()) / N
            mx = max(mx, abs(z))
            w = phases(b, s, t1, t2)
            m = max(len(greedy_matching(w, b, Fr(1))), 0)
            Bd = min(main_bound(b, len(greedy_matching(w, b, Fr(1))), Fr(1), ETA[Fr(1)]),
                     main_bound(b, len(greedy_matching(w, b, Fr(1, 2))), Fr(1, 2), ETA[Fr(1, 2)]))
            check(abs(z) <= Bd + TOL, f"Theorem1 at character M={M} a=({a1},{a2})")
            bmax = max(bmax, Bd)
    check(mpt <= mx + TOL, f"pointwise <= max|F| M={M}")
    check(tv <= M / 2 * mx + TOL, f"TV <= (M/2)max|F| M={M}")
    check(2 * tv <= math.sqrt(len(H) - 1) * mx + TOL, f"2TV <= sqrt(|H|-1) max|F| M={M}")
    print(f"   {M:3d} {g:3d}  {mx:12.4e}  {tv:9.3e}  {M / 2 * mx:10.3e}  {mpt:10.3e}   {bmax:.4f}"
          f"          {math.sqrt(len(H) - 1) * mx / 2:.3e}")

# small-s counterexample to the corollary as worded
for (bb, ss, M) in ((10, 1, 101), (10, 2, 1001)):
    XY = enum_P(bb, ss)
    g = math.gcd(M, bb - 1)
    Tt = bb * (bb - 1) // 2
    P = Counter(((x % M), (y % M)) for x, y in zip(*XY))
    N = len(XY[0])
    H = [(x, y) for x in range(M) for y in range(M) if (x + y - Tt) % g == 0]
    tv = 0.5 * sum(abs(P.get(h, 0) / N - 1 / len(H)) for h in H)
    lb = 1 - g * len(set(XY[0])) / M
    check(tv >= lb - TOL, f"small-s TV lower bound b={bb} s={ss} M={M}")
    print(f"   counterexample to the corollary as worded: b={bb} s={ss} M={M}=b^(s+1)+1: X takes"
          f" {len(set(XY[0]))} values, TV(P_M,U_H) = {tv:.3f} >= 1 - g*#X/M = {lb:.3f}")

print("\n== 6. M = b^j - 1 at nice-like splits s = round(2b/5): exact |F| by DP vs proved bound")
print("    b  s   j   theta       |F|        -ln|F|/ln b   far pairs(c0=1/2)  window m  proved bound")
for b in (10, 12, 16, 20, 24, 30, 40):
    s = round(2 * b / 5)
    for j in range(2, 7):
        M = b ** j - 1
        for name, (t1, t2) in (("(1/M,0)", (Fr(1, M), Fr(0))), ("(0,1/M)", (Fr(0), Fr(1, M))),
                               ("(1/M,1/M)", (Fr(1, M), Fr(1, M)))):
            w = phases(b, s, t1, t2)
            F = F_dp(b, s, w, max_states=150000)
            if F is None:
                continue
            aF = abs(F)
            Lm = 1
            while b ** Lm <= Fr(M, 2):
                Lm += 1
            side = s if t1 * (b - 1) % 1 != 0 else b - s
            Wn = (side - 1) // Lm
            mwin = (Wn + 1) // 2
            mg = len(greedy_matching(w, b, Fr(1, 2)))
            check(mg >= 0, "")
            Bw = main_bound(b, mwin, Fr(1, 2), ETA[Fr(1, 2)])
            Bg = main_bound(b, mg, Fr(1, 2), ETA[Fr(1, 2)])
            check(aF <= Bg + TOL, f"Theorem1 b={b} j={j} {name}")
            check(aF <= Bw + TOL, f"Cor3 window b={b} j={j} {name}")
            r = -math.log(aF) / math.log(b) if aF > 0 else float('inf')
            print(f"   {b:3d} {s:2d} {j:3d}  {name:10s} {aF:10.3e}   {r:7.2f}        {mg:3d}             {mwin:3d}     {Bw:.4f}")

print()
if FAIL:
    print(f"FAILED: {len(FAIL)} violations of proved inequalities")
    sys.exit(1)
print("ALL PROVED INEQUALITIES HOLD NUMERICALLY")
