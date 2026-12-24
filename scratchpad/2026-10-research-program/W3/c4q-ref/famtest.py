"""Referee: Lemma S, Theorem P, Proposition F, Proposition PP, the twin remark, and two mutations.

Everything from the record's definitions (pinned_ref.py); no code of the author's is used.
Usage:
  python3 famtest.py propf BMAX           valuation inequalities and exact sizes of Proposition F, 7 <= b <= BMAX
  python3 famtest.py pp BMAX              Proposition PP for prime powers b <= BMAX (all exponent pairs)
  python3 famtest.py pairs b CAP          Theorem P / Lemma S on families at base b (every pair if |Fx||Fy| <= CAP)
"""
import sys, random
from itertools import product
from pinned_ref import join_passes, join_window, params, in_A, E, D, win, ln, digits


def factor(n):
    f = {}
    p = 2
    while p * p <= n:
        while n % p == 0:
            f[p] = f.get(p, 0) + 1
            n //= p
        p += 1
    if n > 1:
        f[n] = f.get(n, 0) + 1
    return f


def vp(n, p):
    if n == 0:
        return 10 ** 9
    k = 0
    while n % p == 0:
        n //= p
        k += 1
    return k


def se(b):
    L, s, B = params(b)
    return L, s, L - 2 * s, B


def ineq_ok(a, al, ga, s, e, three=False):
    t = 1 if three else 0
    return 3 * al >= a * e and t + 2 * al + ga >= a * (s + e) and t + al + 2 * ga >= a * (2 * s + e)


def family_ok(b, Mx, My):
    L, s, e, B = se(b)
    return all(ineq_ok(a, vp(Mx, p), vp(My, p), s, e) for p, a in factor(b).items())


def count_mult(M, lo, hi):  # multiples of M in [lo, hi)
    return (hi - 1) // M - (lo - 1) // M if hi > lo else 0


def splits(b):
    f = factor(b)
    pp = [p ** a for p, a in f.items()]
    out = []
    for mask in range(1, 2 ** len(pp) - 1):
        P = 1
        for i, q in enumerate(pp):
            if mask >> i & 1:
                P *= q
        out.append((P, b // P))
    return out


def propF(b, P, Q):
    L, s, e, B = se(b)
    g = (s + e) // 2
    h = s + e - g
    ga = -(-(2 * s + e - g) // 2)
    return P ** (2 * s + e) * Q ** g, Q ** ga, g, h, ga


def cmd_propf(bmax):
    nb = nsplit = bad = 0
    for b in range(7, bmax + 1):
        L, s, e, B = se(b)
        U = b ** (s + e)
        sp = splits(b)
        if not sp:
            continue
        nb += 1
        for P, Q in sp:
            nsplit += 1
            Mx, My, g, h, ga = propF(b, P, Q)
            msgs = []
            if not family_ok(b, Mx, My):
                msgs.append("inequalities")
            fx = count_mult(Mx, U // b, U)
            fy = count_mult(My, 0, B)
            # bound |Fx| >= (1-1/b) Q^h / P^s - 1, exact: b*P^s*(fx+1) >= (b-1) Q^h
            if b * P ** s * (fx + 1) < (b - 1) * Q ** h:
                msgs.append(f"Fx bound fx={fx}")
            if fy != P ** s * Q ** (s - ga) if ga <= s else True:
                msgs.append(f"Fy size fy={fy}")
            if not 4 * ga <= 3 * s + e + 3:
                msgs.append("gamma bound")
            if not 2 * h >= s:
                msgs.append("h bound")
            if msgs:
                bad += 1
                print("FAIL", b, P, Q, msgs)
    print(f"propf: bases with a coprime split {nb}, splits {nsplit}, failures {bad} (7 <= b <= {bmax})")


def cmd_pp(bmax):
    checked = bad = 0
    for b in range(7, bmax + 1):
        f = factor(b)
        if len(f) != 1:
            continue
        (p, a), = f.items()
        L, s, e, B = se(b)
        U = b ** (s + e)
        top = a * (2 * s + e) + 2
        for three in (False, True):
            if three and p != 3:
                continue
            for al in range(top + 1):
                for ga in range(top + 1):
                    if not ineq_ok(a, al, ga, s, e, three):
                        continue
                    checked += 1
                    Mx, My = p ** al, p ** ga
                    fx = count_mult(Mx, U // b, U)
                    if fx == 0:
                        continue
                    # every y in Fy must have dig0(y^2) == dig0(y^3)
                    if 2 * ga < a:
                        bad += 1
                        print("FAIL structure", b, al, ga, three)
                    if B // My <= 5000:
                        for y in range(0, B, My):
                            if (y * y) % b != (y ** 3) % b:
                                bad += 1
                                print("FAIL digit", b, al, ga, y)
                                break
    print(f"pp: exponent pairs satisfying the conditions {checked}, failures {bad} (prime powers 7 <= b <= {bmax}; "
          f"for p = 3 also with the factor 3 kept)")


def n_lo_hi(b):
    L, s, B = params(b)
    lam = lambda n: ln(b, n * n) + ln(b, n ** 3)
    def least(t):  # least n <= b^L with lam(n) >= t
        lo, hi = 0, b ** L
        if lam(hi) < t:
            return b ** L
        while lo < hi:
            m = (lo + hi) // 2
            if lam(m) >= t:
                hi = m
            else:
                lo = m + 1
        return lo
    return least(b), least(b + 1)


def reduced(b, x, y, nlo, nhi, R, drop_window=False):
    L, s, B = params(b)
    n = x * B + y
    Dx, Ey, Wy = D(b, x), E(b, y), win(b, y)
    if len(set(Dx)) != len(Dx) or len(set(Ey)) != len(Ey):
        return False
    S = set(Ey) if drop_window else set(Ey) | set(Wy)
    if not drop_window and set(Wy) & set(Ey):
        return False
    if set(Dx) & S:
        return False
    return nlo <= n < nhi and (x + y) % (b - 1) in R


def all_families(b):
    """Exponent vectors: for every prime and every alpha, the least gamma satisfying the inequalities."""
    L, s, e, B = se(b)
    f = factor(b)
    per = []
    for p, a in f.items():
        opts = []
        for al in range(a * (2 * s + e) + 1):
            for ga in range(a * (2 * s + e) + 1):
                if ineq_ok(a, al, ga, s, e):
                    opts.append((p, al, ga))
                    break
        per.append(opts)
    fams = []
    for combo in product(*per):
        Mx = My = 1
        for p, al, ga in combo:
            Mx *= p ** al
            My *= p ** ga
        fams.append((Mx, My, combo))
    return fams


def test_pairs(b, Mx, My, cap, nlo, nhi, R, rng, label):
    L, s, e, B = se(b)
    U = b ** (s + e)
    Fx = list(range(-(-(U // b) // Mx) * Mx, U, Mx))
    Fy = list(range(0, B, My))
    pairs = len(Fx) * len(Fy)
    if pairs <= cap:
        it = ((x, y) for x in Fx for y in Fy)
        mode = "every pair"
    else:
        it = ((rng.choice(Fx), rng.choice(Fy)) for _ in range(cap))
        mode = f"{cap} random pairs"
    nS = nW = nP = npass = nM1 = nwin_fail = 0
    tot = 0
    NB = b ** (L + s)
    for x, y in it:
        tot += 1
        n = x * B + y
        if (n ** 3 - y ** 3) % NB:
            nS += 1
        jw = join_window(b, x, y)
        if jw != win(b, y):
            nW += 1
        jp = join_passes(b, x, y)
        npass += jp
        f = E(b, y) + D(b, x)
        nwin_fail += any(d in jw for d in f)
        if jp != reduced(b, x, y, nlo, nhi, R):
            nP += 1
        if jp != reduced(b, x, y, nlo, nhi, R, drop_window=True):
            nM1 += 1
    print(f"  {label} Mx={Mx} My={My} |Fx|={len(Fx)} |Fy|={len(Fy)} ({mode}, {tot}): "
          f"LemmaS cube fails {nS}, window!=win(y) {nW}, pinned passes {npass}, window clause hits {nwin_fail}, "
          f"JoinPasses!=reduced {nP}, mutation M1 (window dropped) mismatches {nM1}")
    sys.stdout.flush()
    return nS, nW, nP, nM1


def cmd_pairs(b, cap):
    rng = random.Random(b)
    L, s, e, B = se(b)
    U = b ** (s + e)
    nlo, nhi = n_lo_hi(b)
    R = {r for r in range(b - 1) if (r * r + r ** 3) % (b - 1) == (b * (b - 1) // 2) % (b - 1)}
    # check (i),(ii) against in_A on a sample, as a self-test of the reduced form
    for _ in range(2000):
        n = rng.randrange(b ** (L - 1), b ** L)
        assert in_A(b, n) == (nlo <= n < nhi and n % (b - 1) in R)
    print(f"b={b} factors={factor(b)} L={L} s={s} e={e}")
    # Proposition F families
    for P, Q in splits(b):
        Mx, My, g, h, ga = propF(b, P, Q)
        assert family_ok(b, Mx, My)
        if count_mult(Mx, U // b, U) >= 1:
            test_pairs(b, Mx, My, cap, nlo, nhi, R, rng, f"PropF P={P} Q={Q}")
        else:
            print(f"  PropF P={P} Q={Q}: Fx empty")
    # general families: the four with the most pairs among those with both sides >= 2
    fams = []
    for Mx, My, combo in all_families(b):
        fx, fy = count_mult(Mx, U // b, U), count_mult(My, 0, B)
        if fx >= 2 and fy >= 2:
            fams.append((min(fx, fy), fx * fy, Mx, My, combo))
    fams.sort(reverse=True)
    for _, _, Mx, My, combo in fams[:4]:
        test_pairs(b, Mx, My, cap, nlo, nhi, R, rng, f"general {combo}")
    # mutation M2: break one inequality of the best general family by lowering one exponent by one
    if fams:
        _, _, Mx, My, combo = fams[0]
        for p, al, ga in combo:
            for which in ("alpha", "gamma"):
                if which == "gamma" and ga > 0:
                    Mx2, My2 = Mx, My // p
                elif which == "alpha" and al > 0:
                    Mx2, My2 = Mx // p, My
                else:
                    continue
                if family_ok(b, Mx2, My2):
                    continue
                test_pairs(b, Mx2, My2, cap, nlo, nhi, R, rng, f"M2 ({which} of p={p} lowered)")
    # twin remark for Proposition F: E(y) depends only on eta mod P^s
    for P, Q in splits(b):
        Mx, My, g, h, ga = propF(b, P, Q)
        seen = {}
        bad = 0
        if B // My > 200000:
            print(f"  twins P={P} Q={Q}: skipped (|Fy| = {B // My} > 200000)")
            continue
        for y in range(0, B, My):
            eta = y // My
            k = eta % P ** s
            ey = tuple(E(b, y))
            if seen.setdefault(k, ey) != ey:
                bad += 1
        print(f"  twins P={P} Q={Q}: classes {len(seen)} (P^s = {P ** s}), violations {bad}")


if __name__ == "__main__":
    c = sys.argv[1]
    if c == "propf":
        cmd_propf(int(sys.argv[2]))
    elif c == "pp":
        cmd_pp(int(sys.argv[2]))
    elif c == "pairs":
        for b in sys.argv[3:]:
            cmd_pairs(int(b), int(sys.argv[2]))


def cmd_live(b, nside, tries):
    """Theorem P on pairs of LIVE entries (single-entry conditions hold) of the best general family,
    restricted to residue classes r1, r2 with r1 + r2 in R_b, so that passing pairs are frequent."""
    rng = random.Random(1000 + b)
    L, s, e, B = se(b)
    U = b ** (s + e)
    nlo, nhi = n_lo_hi(b)
    R = {r for r in range(b - 1) if (r * r + r ** 3) % (b - 1) == (b * (b - 1) // 2) % (b - 1)}
    fams = []
    for Mx, My, combo in all_families(b):
        fx, fy = count_mult(Mx, U // b, U), count_mult(My, 0, B)
        if fx >= 2 and fy >= 2 and not all(2 * vp(My, p) >= a for p, a in factor(b).items()):
            fams.append((min(fx, fy), Mx, My, combo))
    fams.sort(reverse=True)
    for _, Mx, My, combo in fams[:2]:
        x0 = -(-(U // b) // Mx)
        fx, fy = count_mult(Mx, U // b, U), count_mult(My, 0, B)
        g = b - 1
        # residue classes: the class of x mod g is (Mx*j) mod g; pick r1, r2 most common achievable
        xs, ys = [], []
        for _ in range(tries):
            x = (x0 + rng.randrange(fx)) * Mx
            Dx = D(b, x)
            if len(set(Dx)) == len(Dx) and nlo <= x * B and x * B + B - 1 < nhi:
                xs.append(x)
            y = rng.randrange(fy) * My
            Ey, Wy = E(b, y), win(b, y)
            if len(set(Ey)) == len(Ey) and not set(Wy) & set(Ey):
                ys.append(y)
        xs, ys = sorted(set(xs)), sorted(set(ys))
        best = None
        for r1 in {x % g for x in xs}:
            for r2 in {y % g for y in ys}:
                if (r1 + r2) % g in R:
                    c = min(sum(1 for x in xs if x % g == r1), sum(1 for y in ys if y % g == r2))
                    if best is None or c > best[0]:
                        best = (c, r1, r2)
        if best is None:
            print(f"  b={b} {combo}: no admissible residue pair among {len(xs)} x {len(ys)} live entries")
            continue
        _, r1, r2 = best
        X = [x for x in xs if x % g == r1][:nside]
        Y = [y for y in ys if y % g == r2][:nside]
        npass = mism = m1 = 0
        for x in X:
            for y in Y:
                jp = join_passes(b, x, y)
                npass += jp
                mism += jp != reduced(b, x, y, nlo, nhi, R)
                m1 += jp != reduced(b, x, y, nlo, nhi, R, drop_window=True)
        print(f"  b={b} live test {combo} Mx={Mx} My={My}: {len(X)} x {len(Y)} live entries (classes {r1},{r2}), "
              f"every pair: pinned passes {npass}, JoinPasses!=reduced {mism}, mutation M1 mismatches {m1}")
        sys.stdout.flush()


if __name__ == "__main__" and sys.argv[1] == "live":
    for b in sys.argv[4:]:
        cmd_live(int(b), int(sys.argv[2]), int(sys.argv[3]))


def cmd_livefull(b, Mx, My):
    """Every entry of F_x and F_y classified; then EVERY pair of (live x) x (live y) tested, all residues."""
    L, s, e, B = se(b)
    U = b ** (s + e)
    sep = all(ineq_ok(a, vp(Mx, p), vp(My, p), s, e, three=(p == 3)) for p, a in factor(b).items())
    print(f"  (Lemma S hypotheses hold for every pair: {sep})")
    plain = family_ok(b, Mx, My)
    nlo, nhi = n_lo_hi(b)
    R = {r for r in range(b - 1) if (r * r + r ** 3) % (b - 1) == (b * (b - 1) // 2) % (b - 1)}
    Fx = list(range(-(-(U // b) // Mx) * Mx, U, Mx))
    Fy = list(range(0, B, My))
    X = [x for x in Fx if len(set(D(b, x))) == len(D(b, x))]
    Y = [y for y in Fy if len(set(E(b, y))) == len(E(b, y)) and not set(win(b, y)) & set(E(b, y))]
    npass = mism = m1 = nW = 0
    for x in X:
        for y in Y:
            if join_window(b, x, y) != win(b, y):
                nW += 1
            jp = join_passes(b, x, y)
            npass += jp
            mism += jp != reduced(b, x, y, nlo, nhi, R)
            m1 += jp != reduced(b, x, y, nlo, nhi, R, drop_window=True)
    print(f"b={b} Mx={Mx} My={My} (family conditions without the factor 3: {plain}) |Fx|={len(Fx)} |Fy|={len(Fy)} "
          f"live {len(X)} x {len(Y)}; every live pair ({len(X) * len(Y)}): window!=win(y) {nW}, pinned passes {npass}, "
          f"JoinPasses!=reduced {mism}, mutation M1 mismatches {m1}")
    sys.stdout.flush()


if __name__ == "__main__" and sys.argv[1] == "livefull":
    a = sys.argv[2:]
    for i in range(0, len(a), 3):
        cmd_livefull(int(a[i]), int(a[i + 1]), int(a[i + 2]))
