"""Referee B, pull request 268: the checks. Usage: python3 run_checks.py PART  (PART in lemmas, weight,
hyp, sizes). Exact fractions throughout except the potential in part hyp (decimal, 60 digits, error
accounted). Writes to stdout only."""
import sys
from fractions import Fraction as F
from itertools import product
from math import gcd, perm
from decimal import Decimal, getcontext
import lemmas as L


def fmt(x):
    return f"{x} (~{float(x):.4g})"


def units(p):
    return [a for a in range(1, p) if gcd(a, p) == 1]


# ------------------------------------------------------------------ part 1: deviation lemmas
def deviation_case(p, R, n, s, D, arbitrary_depth, root_depth, a0s, M4=True):
    b = p * R
    extras = [L.vacant(), L.weighted_extra(p, R, s), L.ordinary_extra(p, R, n, s)]
    tests = L.family(p, R, n, s, extras)
    empty = L.empty_ordinary()
    win = L.has_windows(p, R, n)
    info = []
    for z in tests:
        info.append((z, L.deficit(z, b), L.charge_M(z, p)))
    # word deficits against n^2 c/p, n(n-1)/(2p), 2n(n-1)/p
    wd = {"ordinary": [F(0), F(0), F(0)], "narrow": [F(0), F(0), F(0)]}
    for z, dfc, M in info:
        if z["name"].startswith("word"):
            frac = F(z["repeats"], z["population"])
            assert dfc == frac, (z["name"], dfc, frac)  # deficit = repeat fraction at original denominator
            c = 1 if z["kind"] == "ordinary" else 4
            ref = F(n * (n - 1), 2 * p) if c == 1 else F(2 * n * (n - 1), p)
            r = wd[z["kind"]]
            r[0] = max(r[0], frac / F(n * n * c, p))
            r[1] = max(r[1], frac / ref if ref else F(0))
            r[2] = max(r[2], frac)
    paths = []
    for i in range(0, arbitrary_depth + 1):
        for path in product(range(b), repeat=2 * i):
            paths.append((i, path, "any"))
    for i in range(1, root_depth + 1):
        for a0 in a0s:
            for a in range(p**(i - 1)):
                paths.append((i, L.root_path(p, R, i, a0, a), "root"))
    stats = dict(evals=0, worst_later_min=F(0), worst_later_4=F(0), worst_zero=F(0),
                 fail_later=0, fail_zero=0, fail_zero_identity=0,
                 m_nodeficit=0, m_nozero=0, m_nodef_words=0, worst_uniform=F(0), fail_uniform=0,
                 uniform_evals=0, empty_dev=set())
    K = L.stepsize(n, 4)  # sharpest K the proof uses: stepSize n M <= coeff n M <= K
    for i, path, kind in paths:
        if 2 * i > b:
            continue
        stats["empty_dev"].add(L.dev(empty, i, path, b))
        for z, dfc, Mz in info:
            a = z["arity"]
            dv = L.dev(z, i, path, b)
            stats["evals"] += 1
            if i == 0:
                zl = L.total(z) - L.value(z, 0, path)
                ch = sum((w * sum(1 for x in xs if x == 0) for w, xs in z["atoms"]), F(0))
                if not (0 <= zl <= ch):
                    stats["fail_zero_identity"] += 1
                if dv != -dfc - zl:
                    stats["fail_zero_identity"] += 1
                bz = dfc + a * Mz / p
                if abs(dv) > bz:
                    stats["fail_zero"] += 1
                if bz:
                    stats["worst_zero"] = max(stats["worst_zero"], abs(dv) / bz)
            for M, key in ((Mz, "worst_later_min"), (F(4), "worst_later_4")):
                if key == "worst_later_4" and Mz > 4:
                    continue
                bl = dfc + a * M / p + i * F(L.stepsize(a, M), p)
                if abs(dv) > bl:
                    stats["fail_later"] += 1
                if bl:
                    stats[key] = max(stats[key], abs(dv) / bl)
            # mutants at the minimal charge constant
            if abs(dv) > a * Mz / p + i * F(L.stepsize(a, Mz), p):
                stats["m_nodeficit"] += 1
                if z["name"].startswith("word"):
                    stats["m_nodef_words"] += 1
            if abs(dv) > dfc + i * F(L.stepsize(a, Mz), p):
                stats["m_nozero"] += 1
            # uniform_dev: |dev| <= 2 d K / p under n+1 <= d, i <= d, M = 4 for every member
            if n + 1 <= D and i <= D and D <= s and win and Mz <= 4:
                stats["uniform_evals"] += 1
                bu = 2 * D * F(K, p)
                stats["worst_uniform"] = max(stats["worst_uniform"], abs(dv) / bu)
                if abs(dv) > bu:
                    stats["fail_uniform"] += 1
    print(f"case p={p} R={R} n={n} s={s} d={D} Windows={win} paths={len(paths)} "
          f"(any to depth {arbitrary_depth}, roots to depth {root_depth}, a0 in {a0s})")
    print(f"  tests={len(tests)}+empty  evaluations={stats['evals']}")
    print(f"  at_zero: failures {stats['fail_zero']}, identity dev0=-deficit-zeroloss failures "
          f"{stats['fail_zero_identity']}, worst |dev0|/bound {fmt(stats['worst_zero'])}")
    print(f"  later: failures {stats['fail_later']}, worst ratio minimal M {fmt(stats['worst_later_min'])}, "
          f"M=4 {fmt(stats['worst_later_4'])}")
    print(f"  uniform_dev (K=stepSize n 4={K}): evaluations {stats['uniform_evals']}, failures "
          f"{stats['fail_uniform']}, worst {fmt(stats['worst_uniform'])}")
    for k in ("ordinary", "narrow"):
        r = wd[k]
        print(f"  word deficit {k}: max frac/(n^2 c/p) {fmt(r[0])}, max frac/(record bound) {fmt(r[1])}, "
              f"max frac {fmt(r[2])}")
    print(f"  MUTANT deficit left out: violations {stats['m_nodeficit']} (word tests {stats['m_nodef_words']})")
    print(f"  MUTANT zero letter not charged: violations {stats['m_nozero']}")
    print(f"  empty ordinary extra: dev values {sorted(stats['empty_dev'])}; uniform bound at d={D}: "
          f"{fmt(2 * D * F(K, p))}; empty extra Compatible (1 <= 4n^2/p = {fmt(F(4*n*n, p))}): {1 <= F(4*n*n, p)}; "
          f"its |dev| = 1 exceeds 2dK/p: {1 > 2 * D * F(K, p)}")
    # renormalised-denominator mutant: how many word values change, and the deficit-0 bound
    ch = tot = fails = 0
    renorm = {}
    for z, dfc, Mz in info:
        if z["name"].startswith("word"):
            C = int(z["name"].split("C=")[1])
            E = 1 if z["kind"] == "ordinary" else R
            renorm[z["name"]] = L.word_test(p, R, n, E, C, s, renormalise=True)
    for i, path, kind in paths:
        if 2 * i > b:
            continue
        for z, dfc, Mz in info:
            if not z["name"].startswith("word"):
                continue
            zr = renorm[z["name"]]
            vr, v = L.value(zr, i, path), L.value(z, i, path)
            L.tick(len(z["atoms"]))
            tot += 1
            ch += vr != v
            # the bound with the deficit computed at the renormalised denominator (0), for the family's test
            if abs(v - L.centre(z, i, b)) > n * L.charge_M(zr, p) / p + i * F(L.stepsize(n, L.charge_M(zr, p)), p):
                fails += 1
        if kind == "root":
            break  # one root path suffices for this count
    print(f"  MUTANT renormalised denominator: {ch} of {tot} word values change; deficit-0 bound fails {fails}")


def part_lemmas():
    # (p, R, n, s, d, arbitrary depth, root depth, a0s)
    cases = [
        (5, 1, 2, 3, 3, 2, 3, [2, 3]),
        (3, 2, 2, 3, 3, 2, 3, [2]),
        (7, 1, 3, 4, 4, 2, 3, [2, 3]),
        (5, 2, 3, 3, 3, 2, 2, [2]),
        (11, 2, 2, 4, 3, 1, 3, [2, 3]),
        (13, 2, 3, 4, 4, 0, 3, [2]),
        (17, 1, 3, 4, 4, 0, 3, [2]),
        (17, 2, 3, 4, 4, 0, 2, [2, 3]),
    ]
    for c in cases:
        deviation_case(*c)
        sys.stdout.flush()


# ------------------------------------------------------------------ part 2: path weight
def part_weight():
    tally = {}
    for p, R, i in [(5, 2, 2), (7, 2, 2), (17, 1, 1)]:
        live = cap = ill = 0
        for path in product(range(p * R), repeat=2 * i):
            w, facs, kind = L.mass_and_factors(p, R, path)
            if kind == "live":
                live += 1
                # closed form: prod_c p^k_c / (m_c)_k_c
                cnt = {}
                for x in path:
                    cnt[x % R] = cnt.get(x % R, 0) + 1
                den = 1
                for c, k in cnt.items():
                    den *= perm(p - (1 if c == 0 else 0), k)
                assert w == F(p**(2 * i), den)
            elif kind == "cap":
                cap += 1
            else:
                ill += 1
        tally[(p, R, i)] = (live, cap, ill)
    tot = [sum(v[j] for v in tally.values()) for j in range(3)]
    print("weight enumeration (5,2,2),(7,2,2),(17,1,1):", tally, "totals live/cap/illegal", tot, "all", sum(tot))
    # factor and product bounds over all paths of length 2i at 4d <= p, i <= d
    fails = mut_f = mut_p = evals = 0
    worst = F(0)
    for p, R, maxi in [(13, 1, 3), (17, 1, 2), (8, 2, 2), (11, 2, 2), (16, 1, 2), (20, 1, 2)]:
        b = p * R
        for D in range(1, p // 4 + 1):
            for i in range(1, min(D, maxi) + 1):
                for path in product(range(b), repeat=2 * i):
                    w, facs, kind = L.mass_and_factors(p, R, path)
                    evals += 1
                    bound = (1 + F(4 * D, p)) ** (2 * i)
                    if w > bound:
                        fails += 1
                    worst = max(worst, w / bound)
                    for k, f in facs:
                        if f > 1 + F(4 * D, p):
                            fails += 1
                        if k < 2 * D and f > 1 + F(2 * D, p):
                            mut_f += 1
                    if w > (1 + F(2 * D, p)) ** (2 * i):
                        mut_p += 1
    print(f"weight bound mass <= (1+4d/p)^(2i) (and each factor <= 1+4d/p) at 4d <= p, i <= d: evaluations {evals}, "
          f"failures {fails}, worst ratio {fmt(worst)}")
    print(f"MUTANT factor 1+2d/p: factor violations {mut_f}, product violations {mut_p}")
    # the worst single factor p/(p-2d) against 1+4d/p and 1+2d/p for all d <= p/4 (and the boundary 4d = p)
    bad = bad2 = 0
    for p in range(4, 400):
        for D in range(1, p // 4 + 1):
            f = F(p, p - 2 * D)
            bad += f > 1 + F(4 * D, p)
            bad2 += f > 1 + F(2 * D, p)
    print(f"worst factor p/(p-2d), 4 <= p < 400, 1 <= d <= p/4: exceeds 1+4d/p {bad} times; exceeds 1+2d/p {bad2} times")
    # depth-1 mass at the root (obstruction's nu_i 1 >= 1 at i = 1)
    out = []
    for p, R in [(5, 1), (7, 2), (11, 3), (13, 2)]:
        for a0 in units(p):
            w, _, kind = L.mass_and_factors(p, R, L.root_path(p, R, 1, a0, 0))
            out.append((p, R, a0, str(w)))
    print("nu_1 1 (one root) by (p,R,a0):", out)


# ------------------------------------------------------------------ part 3: hypothesis case and A_i
getcontext().prec = 60


def dexp(x):
    return (Decimal(x.numerator) / Decimal(x.denominator)).exp()


def potential_case(p, R, n, s, D, root_depth, a0s, Kpar, maxroots=10**9):
    """Every pathwise hypothesis of `uniform_dev` and `signed`: R = 1 windows, n+1 <= d <= s, 8s <= b,
    M = 4, 4d <= p, 8d^2 <= p, ((n+1) 2n(M+1))^2 <= p. Temperature t_i <= q4 (1+K/b)^(s-i), q4 >= p^(1/4)."""
    b = p * R
    assert 8 * s <= b and n + 1 <= D <= s and 4 * D <= p and 8 * D * D <= p
    assert ((n + 1) * L.stepsize(n, 4)) ** 2 <= p and L.has_windows(p, R, n)
    q4 = F(int(p ** 0.25 * 10**6) + 1, 10**6)
    assert q4**4 >= p
    extras_real = [L.weighted_extra(p, R, s), L.ordinary_extra(p, R, n, s)]
    tests = L.family(p, R, n, s, extras_real)
    for z in tests:
        assert L.charge_M(z, p) <= 4 and L.deficit(z, b) <= F(n * n * 4, p)
    N_real = 2 * len(tests)
    nvac = (R * (s + 1) + R**n + R**(n + 1) + b**40) - len(tests)
    Nstar = 2 * (R * (s + 1) + R**n + R**(n + 1) + b**40)
    e2 = Decimal(2).exp()
    for i in range(1, root_depth + 1):
        t = q4 * (1 + F(Kpar, b)) ** (s - i)
        hyp = t * 2 * D * F(L.stepsize(n, 4), p)
        # unpadded potential and mass, averaged over roots (nu: average over p^(i-1) roots)
        for a0 in a0s:
            S = Decimal(0)
            mass_sum = F(0)
            maxw = F(0)
            maxtd = F(0)
            cnt = 0
            for a in range(min(p**(i - 1), maxroots)):
                path = L.root_path(p, R, i, a0, a)
                w, _, _ = L.mass_and_factors(p, R, path)
                maxw = max(maxw, w)
                cnt += 1
                mass_sum += w
                if w == 0:
                    continue
                v = Decimal(0)
                for z in tests:
                    dv = L.dev(z, i, path, b)
                    maxtd = max(maxtd, t * abs(dv))
                    v += dexp(t * dv) + dexp(-t * dv)
                S += Decimal(w.numerator) / Decimal(w.denominator) * v
            nu1 = mass_sum / cnt
            A_real = S / cnt
            A_full = A_real + 2 * nvac * Decimal(nu1.numerator) / Decimal(nu1.denominator)
            print(f"  p={p} n={n} s={s} d={D} K={Kpar} i={i} a0={a0} roots={cnt} of {p**(i-1)}: t_i<={float(t):.6f}, t*2dK/p={float(hyp):.4f}, "
                  f"max t|dev|={float(maxtd):.4g}, max weight={float(maxw):.6f} (e={float(Decimal(1).exp()):.6f}), nu_i1={float(nu1):.6f}")
            # the empty ordinary extra in place of one vacant slot: its two signed terms, averaged
            E1 = 2 * Decimal(nu1.numerator) / Decimal(nu1.denominator) * ((Decimal(t.numerator) / Decimal(t.denominator)).exp() + (-(Decimal(t.numerator) / Decimal(t.denominator))).exp()) / 2
            print(f"     empty ordinary extra: Compatible {1 <= F(4*n*n, p)}; |dev|=1 vs 2dK/p={float(2*D*F(L.stepsize(n,4),p)):.4f}; "
                  f"t|dev|={float(t):.4f} > 1; its slot pair adds nu_i1*(e^t+e^-t) = {E1:.6f} vs 2*nu_i1 for a vacant slot")
            print(f"     A_i/N_* = {A_full / Nstar:.12E} (e^2 = {e2:.6f}); unpadded A_i/(2*#tests) = "
                  f"{A_real / N_real:.12f}")
            # how far t must rise for the unpadded average to exceed e^2
            tt = t
            first = None
            for k in range(0, 40):
                tk = t * 2**k
                v = Decimal(0)
                for a in range(min(p**(i - 1), 2000)):
                    path = L.root_path(p, R, i, a0, a)
                    w, _, _ = L.mass_and_factors(p, R, path)
                    if w == 0:
                        continue
                    s2 = Decimal(0)
                    for z in tests:
                        dv = L.dev(z, i, path, b)
                        s2 += dexp(tk * dv) + dexp(-tk * dv)
                    v += Decimal(w.numerator) / Decimal(w.denominator) * s2
                v /= min(p**(i - 1), 2000)
                if v > e2 * N_real:
                    first = (k, float(tk), float(v / N_real))
                    break
            print(f"     unpadded bound e^2*(2*#tests) first exceeded at t = t_i*2^{first[0] if first else '>39'}"
                  f" = {first[1] if first else 'n/a'} (ratio {first[2] if first else 'n/a'}; roots used <= 2000)")
            sys.stdout.flush()


def part_hyp():
    potential_case(401, 1, 1, 8, 3, 3, [2], 10, maxroots=20000)
    potential_case(401, 1, 1, 8, 3, 2, [2, 3, 5], 0)
    potential_case(409, 1, 1, 50, 7, 2, [2], 10)


# ------------------------------------------------------------------ part 4: sizes
def coeff(n, M):
    M = F(M)
    u = F(3) ** (2 * (n + 1))
    coarse = (2 + 4 * u) * n
    cost = n * n + 5 * n * n + (2 * n + 1)
    avoid = (8 * (F(3, 2) ** (2 * (n + 1)) - 1) * (2 * (n + 1)) + (4 + cost)) * F(4, 3) ** (2 * n + 1)
    rateK = 3 * n * (avoid + 1) + 4 * F(n) ** 2 * (u + (n + 1))
    constant = max(rateK, 10 * coarse)
    return constant + (4 * n + 1) * (2 * n * (M + 1)) * coarse


def part_sizes():
    for n in (1, 13, 800, 1129):
        C = coeff(n, 4)
        X = 100 * C
        ip = X.numerator // X.denominator
        print(f"n={n}: integer part of 100*coeff(n,4) has {len(str(ip))} digits; leading {str(ip)[:12]}; "
              f"coeff >= 640 n^3: {C >= 640 * n**3}; coeff >= 1: {C >= 1}; stepSize n 4 = {L.stepsize(n, 4)} <= coeff: {L.stepsize(n, 4) <= C}")
    for a in (0, 8, 9):
        n = (a + 1) * ((a + 1) ** 2 + a + 2) + a + 10
        C = coeff(n, 4)
        HL = (a + 1) * ((a + 1) * (n + 46))
        print(f"growing a={a}: n={n}; 10000*H*L={10000*HL}; <= 100*coeff: {10000*HL <= 100*C}; "
              f"H*L <= n^2(n+46): {HL <= n*n*(n+46)}; (n+1)*stepSize <= 100*coeff: {(n+1)*L.stepsize(n,4) <= 100*C}")
    print(f"fixed: 10000*1*9*846={10000*9*846} <= 100*coeff(800,4): {10000*9*846 <= 100*coeff(800,4)}")
    # ready: 10000 H L <= 100*640 n^3 needs n >= 10 when HL = n^2(n+46)
    print("ready arithmetic 100(n+46) <= 640 n first holds at n =",
          min(n for n in range(1, 100) if 100 * (n + 46) <= 640 * n))
    # d0 = ceil(p^(2/5)) by integer comparisons, its range and n+1 <= d0 at the smallest admissible sizes
    for p in (2**61 - 1, 2**127 - 1, 401, 3607):
        lo, hi = 0, p
        while hi - lo > 1:
            mid = (lo + hi) // 2
            if mid**5 >= p * p:
                hi = mid
            else:
                lo = mid
        d0 = hi
        print(f"p={p}: d0=ceil(p^(2/5))={d0}; (d0-1)^5 < p^2 <= d0^5 <= 32 p^2: {(d0-1)**5 < p*p <= d0**5 <= 32*p*p}; "
              f"8 d0^2 <= p: {8*d0*d0 <= p}; s=floor(pR/8) at R=1 >= d0: {p//8 >= d0}")
    # at log p >= 100 coeff(800,4): log d0 >= (2/5) log p, so d0 >= n+1 and (a+3)N etc hold by orders of magnitude
    print("log10 of the smallest admissible log p (n=800):", f"{len(str(coeff(800,4).numerator // coeff(800,4).denominator)) + 1}+")


if __name__ == "__main__":
    {"lemmas": part_lemmas, "weight": part_weight, "hyp": part_hyp, "sizes": part_sizes}[sys.argv[1]]()
    print("work", L.work)
