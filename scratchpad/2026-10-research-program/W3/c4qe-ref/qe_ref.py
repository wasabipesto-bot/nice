"""Referee checks for W3/C4-QE.md from the pinned definitions (pinned_ref.py); no author code.
Usage: python3 qe_ref.py params | T BMAX | T0 BMAX
"""
import sys, math, random
from itertools import product
from pinned_ref import params, ln, D, E, valid_x_range


def factor(n):
    f, p = {}, 2
    while p * p <= n:
        while n % p == 0:
            f[p] = f.get(p, 0) + 1
            n //= p
        p += 1
    if n > 1:
        f[n] = f.get(n, 0) + 1
    return f


def ok(a, al, ga, s, e, t):
    return 3 * al >= a * e and 2 * al + ga + t >= a * (s + e) and al + 2 * ga + t >= a * (2 * s + e)


def cnt(M, lo, hi):
    return (hi - 1) // M - (lo - 1) // M


def cmd_params():
    rng = random.Random(3)
    bases = list(range(30, 61)) + [64, 81, 100, 125, 128, 150, 200, 243, 256, 300, 343, 400]
    bad = 0
    for b in bases:
        L, s, B = params(b)
        e = L - 2 * s
        lo, hi = valid_x_range(b)
        msgs = []
        if not (e in (0, 1) and 10 * s >= b - 6 and 10 * s <= b + 3):
            msgs.append("s range")
        # every valid prefix has exactly s+e digits: check the two ends and random ones
        for x in [lo, hi - 1] + [rng.randrange(lo, hi) for _ in range(50)]:
            if ln(b, x) != s + e:
                msgs.append(f"x digits {x}")
            if len(D(b, x)) > 2 * s:
                msgs.append("D length")
        for y in [0, 1, b ** s - 1] + [rng.randrange(b ** s) for _ in range(50)]:
            if ln(b, y) > s or len(E(b, y)) != 2 * s:
                msgs.append(f"y {y}")
        if ln(b, b ** s - 1) != s:
            msgs.append("max y digits")
        fb = s + e / 3 + math.log(4 * 3 ** (2 / 3), b)
        print(f"b={b} L={L} s={s} e={e} x digits {s + e} y digits <= {s} (max {ln(b, b ** s - 1)}, y=1 has 1) "
              f"freedom {fb:.2f} {'FAIL ' + str(msgs[:3]) if msgs else ''}")
        bad += bool(msgs)
    print(f"params: {len(bases)} bases, failures {bad}")


def cmd_T(bmax):
    """every exponent pair per prime (with v_p(3)); per-prime inequality; then every combination of Pareto pairs:
    the product bound and the size bound; report the largest ratio |Fx||Fy| / bound."""
    bad = pairs = combos = 0
    worst = (0, None)
    for b in range(7, bmax + 1):
        L, s, B = params(b)
        e = L - 2 * s
        U = b ** (s + e)
        f = factor(b)
        per = []
        for p, a in f.items():
            t = 1 if p == 3 else 0
            top = a * (2 * s + e) + 1
            par = []
            for al in range(top + 1):
                gmin = None
                for ga in range(top + 1):
                    if ok(a, al, ga, s, e, t):
                        pairs += 1
                        # per-prime inequality: 3(al+ga) + 2t >= (3s+2e)a
                        if 3 * (al + ga) + 2 * t < (3 * s + 2 * e) * a:
                            bad += 1
                            print("FAIL prime ineq", b, p, al, ga)
                        if gmin is None:
                            gmin = ga
                if gmin is not None:
                    par.append((p, al, gmin))
            per.append(par)
        if math.prod(len(x) for x in per) > 200000:
            print(f"b={b}: {math.prod(len(x) for x in per)} combinations, skipped")
            continue
        bound3 = 4 ** 3 * 9 * b ** (3 * s + e)      # (|Fx||Fy|)^3 <= 4^3 * 3^2 * b^(3s+e)
        for combo in product(*per):
            Mx = My = 1
            for p, al, ga in combo:
                Mx *= p ** al
                My *= p ** ga
            combos += 1
            t9 = 9 if 3 in f else 1
            if (Mx * My) ** 3 * t9 < b ** (3 * s + 2 * e):
                bad += 1
                print("FAIL product", b, combo)
            fx, fy = cnt(Mx, U // b, U), cnt(My, 0, B)
            if fx >= 2 and fy >= 2:
                if (fx * fy) ** 3 > bound3:
                    bad += 1
                    print("FAIL size", b, combo, fx, fy)
                r = fx * fy / (4 * 3 ** (2 / 3) * b ** (s + e / 3))
                if r > worst[0]:
                    worst = (r, (b, Mx, My, fx, fy))
    print(f"T: 7 <= b <= {bmax}: {pairs} exponent pairs satisfying the conditions (v_p(3) included), "
          f"{combos} Pareto combinations; failures {bad}; largest |Fx||Fy|/bound {worst[0]:.3f} at {worst[1]}")


def cmd_T0(bmax):
    """Lemma T0: random small sets X, Y of multiples; if (S1)-(S3) hold for all pairs, the minimal valuations
    satisfy the family conditions with v_p(3); report also how often they fail WITHOUT v_p(3)."""
    rng = random.Random(5)
    tests = with3_fail = without3_fail = 0
    for b in range(7, bmax + 1):
        L, s, B = params(b)
        e = L - 2 * s
        f = factor(b)
        if 3 not in f:
            continue
        U = b ** (s + e)
        for _ in range(40):
            # random moduli, then random members
            Mx = math.prod(p ** rng.randint(0, a * (2 * s + e)) for p, a in f.items())
            My = math.prod(p ** rng.randint(0, a * (2 * s + e)) for p, a in f.items())
            if cnt(Mx, U // b, U) < 1 or cnt(My, 1, B) < 1:
                continue
            X = [Mx * rng.randint(-(-(U // b) // Mx), (U - 1) // Mx) for _ in range(3)]
            Y = [My * rng.randint(1, (B - 1) // My) for _ in range(3)]
            Ls = b ** (L + s)
            allS = all(x ** 3 % b ** e == 0 and 3 * x * x * y % b ** (s + e) == 0 and 3 * x * y * y % b ** (2 * s + e) == 0
                       for x in X for y in Y)
            if not allS:
                continue
            tests += 1
            for p, a in f.items():
                al = min(_vp(x, p) for x in X)
                ga = min(_vp(y, p) for y in Y)
                t = 1 if p == 3 else 0
                if not ok(a, al, ga, s, e, t):
                    with3_fail += 1
                if not ok(a, al, ga, s, e, 0):
                    without3_fail += 1
    print(f"T0 (bases 7..{bmax} divisible by 3): {tests} rectangles with (S1)-(S3) on all pairs; minimal valuations "
          f"fail the conditions with v_p(3): {with3_fail}; fail them without v_p(3): {without3_fail}")


def _vp(n, p):
    k = 0
    while n % p == 0:
        n //= p
        k += 1
    return k


if __name__ == "__main__":
    c = sys.argv[1]
    if c == "params":
        cmd_params()
    elif c == "T":
        cmd_T(int(sys.argv[2]))
    elif c == "T0":
        cmd_T0(int(sys.argv[2]))
