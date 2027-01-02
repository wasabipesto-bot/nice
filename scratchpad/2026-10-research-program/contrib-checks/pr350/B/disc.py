"""Referee B, pull request 350: the generic discrepancy statements, own code, exact endpoints.

Objects (from the statements, rebuilt here):
  test(a, l, y) = 1 if frac(y - a) < l else 0             (Lean `test`)
  hits = sum_i w_i test(a, l, x_i)                          (Lean `hits`)
  F_k = sum_i w_i e(k x_i), R = sum_{0<|k|<=D} |F_k|        (Lean `fourier`, `remainder`, `modes` = [-D, D] minus 0)
  loss = 2 rho + 1/D + 8/(D rho)                            (Lean `loss`)
  `discrepancy`: w >= 0, D >= 1, rho > 0, 0 <= l <= 1  =>  |hits - l W| <= loss W + R.
  `brackets`/`all_arcs` endpoint freedom: any value in [0,1] at frac(y-a) = 0 and at frac(y-a) = l; the
  deviation is affine in each free value, so the two extremes (least, most) decide.
  kernel(D, z) = |sum_{c<D} e(c z)|^2 / D; weight(D, D, y, j) = kernel(D, y - j/D)/D   (C4.74, C4.84)
  `node_upper`: D * node(a, j) = sum_i w_i kernel(D, x_i + a - j/D) <= W + R.
  `cover`: test(a, l, y) <= sum_{j<D, j/D < l + 2 rho} weight(D, D, y - a + rho, j) + 8/(D rho).
Sums in Decimal at 60 digits; the error of every R is below 10^-50 (at most 2*513 modes times at most 521
terms, each term within 10^-55). A comparison counts as passed only with slack above 10^-40.
"""
import random
import sys
from decimal import Decimal
from fractions import Fraction as Fr
from hp import e, absc, PI

EPS = Decimal(10) ** -40


def frac(t):
    return t - (t.numerator // t.denominator)


def dec(f):
    return Decimal(f.numerator) / Decimal(f.denominator)


_rcache = {}


def remainder(pts, D):
    key = (tuple(pts), D)
    if key in _rcache:
        return _rcache[key]
    tot = Decimal(0)
    for k in list(range(-D, 0)) + list(range(1, D + 1)):
        re = Decimal(0)
        im = Decimal(0)
        for x, w in pts:
            if w == 0:
                continue
            c, s = e(k * x)
            wd = dec(w)
            re += wd * c
            im += wd * s
        tot += absc(re, im)
    _rcache[key] = tot
    return tot


def arc_values(pts, a, l):
    """(hits, least, most) exactly."""
    hits = Fr(0)
    least = Fr(0)
    most = Fr(0)
    for x, w in pts:
        f = frac(x - a)
        if f < l:
            hits += w
        # free classes: f == 0 and f == l
        if f == 0 or f == l:
            most += w
        elif f < l:
            least += w
            most += w
    return hits, least, most


def arcs_for(pts, extra_shift=True):
    cands = sorted(set(frac(x) for x, _ in pts) | {Fr(0), Fr(1, 3)})
    mids = [(cands[i] + cands[i + 1]) / 2 for i in range(len(cands) - 1)] + [(cands[-1] + 1) / 2]
    C = sorted(set(cands) | set(mids))
    out = []
    for a in C:
        for b in C:
            l = frac(b - a)
            out.append((a, l))
        out.append((a, Fr(1)))
        if extra_shift:
            out.append((a - 3, frac(Fr(1, 7))))   # a outside [0, 1)
            out.append((a + 2, Fr(1)))
    return out


stats = {"arc_checks": 0, "max_ratio": Decimal(0), "violations": 0}


def check_discrepancy(pts, D, rho, arcs, label):
    W = sum((w for _, w in pts), Fr(0))
    loss = 2 * rho + Fr(1, D) + Fr(8) / (D * rho)
    R = remainder(pts, D)
    rhs = dec(loss * W) + R
    worst = Decimal(0)
    for a, l in arcs:
        h, lo, hi = arc_values(pts, a, l)
        for val in (h, lo, hi):
            dev = abs(val - l * W)
            d = dec(dev)
            stats["arc_checks"] += 1
            if d > rhs - EPS and not (dev == 0 and rhs == 0):
                stats["violations"] += 1
                print("VIOLATION", label, D, rho, a, l, val, d, rhs)
            if rhs > 0:
                worst = max(worst, d / rhs)
    stats["max_ratio"] = max(stats["max_ratio"], worst)
    return rhs, R, worst


def kernel(D, z):
    re = Decimal(0)
    im = Decimal(0)
    for c in range(D):
        cc, ss = e(c * z)
        re += cc
        im += ss
    return (re * re + im * im) / D


def kernel_closed(D, z):
    """sin^2(pi D z) / (D sin^2(pi z)), = D at integers; z a Fraction."""
    if frac(z) == 0:
        return Decimal(D)
    _, s1 = e(D * z / 2)
    _, s0 = e(z / 2)
    return s1 * s1 / (D * s0 * s0)


def test(a, l, y):
    return 1 if frac(y - a) < l else 0


def node_lemmas(rng):
    n_upper = 0
    n_cover = 0
    n_mass = 0
    n_few = 0
    for trial in range(12):
        N = rng.randint(1, 7)
        pts = [(Fr(rng.randint(-40, 80), rng.choice([7, 12, 30])), Fr(rng.randint(0, 6), 6)) for _ in range(N)]
        W = sum((w for _, w in pts), Fr(0))
        for D in (1, 2, 3, 5, 8):
            R = remainder(pts, D)
            for a in (Fr(0), Fr(1, 9), Fr(-5, 4), Fr(7, 3)):
                for j in range(D):
                    val = sum((dec(w) * kernel(D, x + a - Fr(j, D)) for x, w in pts), Decimal(0))
                    assert val <= dec(W) + R + EPS, ("node_upper", pts, D, a, j)
                    n_upper += 1
    for D in (1, 2, 3, 5, 8, 16):
        for rho in (Fr(1, 100), Fr(1, 8), Fr(1, 3), Fr(1, 2), Fr(2)):
            for y in [Fr(i, 24) for i in range(-3, 27)]:
                z = y + rho
                ws = [kernel(D, z - Fr(j, D)) / D for j in range(D)]
                assert abs(sum(ws) - 1) < EPS, ("mass_one", D, z)
                n_mass += 1
                for l in [Fr(i, 12) for i in range(13)]:
                    kept = [j for j in range(D) if Fr(j, D) < l + 2 * rho]
                    assert len(kept) <= (l + 2 * rho) * D + 1
                    n_few += 1
                    rhs = sum((ws[j] for j in kept), Decimal(0)) + dec(Fr(8) / (D * rho))
                    assert test(0, l, y) <= rhs + EPS, ("cover", D, rho, y, l)
                    n_cover += 1
    return n_upper, n_cover, n_mass, n_few


def complement_checks():
    n = 0
    vals = [Fr(i, 12) for i in range(-14, 30)]
    for a in vals[::3]:
        for l in [Fr(i, 12) for i in range(0, 13)]:
            for y in vals:
                assert 1 - test(a, l, y) <= test(a + l, 1 - l, y)
                n += 1
    return n


def notes_kernel_majorants():
    """The notes' 3,400 kernel majorants, re-done with own code (closed-form Fejér, 60 digits)."""
    n = 0
    worst = None
    for D in (1, 4, 13, 256):
        for rho in (Fr(1, 8), Fr(1, 4)):
            for i in range(-4, 21):
                y = Fr(i, 16)
                z = y + rho
                ws = [kernel_closed(D, z - Fr(j, D)) / D for j in range(D)]
                assert abs(sum(ws) - 1) < EPS
                for li in range(17):
                    l = Fr(li, 16)
                    kept = [j for j in range(D) if Fr(j, D) < l + 2 * rho]
                    rhs = sum((ws[j] for j in kept), Decimal(0)) + dec(Fr(8) / (D * rho))
                    t = test(0, l, y)
                    assert t <= rhs + EPS
                    gap = rhs - t
                    if worst is None or gap < worst[0]:
                        worst = (gap, D, rho, y, l)
                    n += 1
    return n, worst


def signed_control():
    rows = []
    for D in (1, 2, 3, 5, 12, 40):
        N = 2 * (D + 1)
        pts = [(Fr(i, N), Fr((-1) ** i)) for i in range(N)]
        W = sum((w for _, w in pts), Fr(0))
        R = remainder(pts, D)
        h, _, _ = arc_values(pts, Fr(0), Fr(1, N))
        rho = Fr(1, 12)
        loss = 2 * rho + Fr(1, D) + Fr(8) / (D * rho)
        rhs = dec(loss * W) + R
        rows.append((D, N, W, R, h, rhs))
        assert W == 0 and R < Decimal(10) ** -45 and h == 1 and abs(h - 0) > rhs
    return rows


def max_dev(pts, W):
    """sup over arcs (endpoint freedom) of |sum w f - l W|, exactly, floats not used."""
    best = Fr(0)
    xs = sorted(set(frac(x) for x, _ in pts))
    for a in xs:
        for b in xs:
            l = frac(b - a)
            h, lo, hi = arc_values(pts, a, l)
            best = max(best, abs(hi - l * W), abs(lo - l * W))
            # open arc from a to the next point going round: also the whole circle minus nothing
        h, lo, hi = arc_values(pts, a, Fr(1))
        best = max(best, abs(hi - W), abs(lo - W))
    return best


def mutant_no_tail(rng, rounds):
    """Mutant: loss without 8/(D rho). The strongest form (rho -> 0): max dev <= W/D + R.
    Returns the largest ratio (maxdev - R) / (W/D) found (a value above 1 would be a failing instance)."""
    best = (Decimal(-1), None)
    Q = 997
    for rd in range(rounds):
        D = rng.choice([1, 2, 3, 4, 6])
        N = rng.randint(D + 1, 3 * D + 2)
        # start: equally spaced (extremal for Erdős–Turán type bounds), perturbed
        pts = []
        for i in range(N):
            x = Fr(round(Q * i / N) + rng.randint(-3, 3), Q)
            w = Fr(rng.randint(1, 8), 8)
            pts.append((x, w))
        def score(p):
            W = sum((w for _, w in p), Fr(0))
            if W == 0:
                return Decimal(-1)
            md = max_dev(p, W)
            R = remainder(p, D)
            return (dec(md) - R) / (dec(W) / D)
        s = score(pts)
        for step in range(25):
            q = list(pts)
            i = rng.randrange(N)
            x, w = q[i]
            if rng.random() < 0.5:
                q[i] = (x + Fr(rng.randint(-5, 5), Q), w)
            else:
                q[i] = (x, Fr(rng.randint(0, 8), 8))
            t = score(q)
            if t >= s:
                pts, s = q, t
        if s > best[0]:
            best = (s, (D, pts))
    return best


def main():
    rng = random.Random(350)
    which = sys.argv[1] if len(sys.argv) > 1 else "all"
    if which in ("all", "disc"):
        rhos = [Fr(1, 1000), Fr(1, 12), Fr(1, 8), Fr(1, 2), Fr(3)]
        sets = []
        for N in (1, 2, 3, 5, 8, 13):
            sets.append((f"grid{N}", [(Fr(i, N), Fr(1)) for i in range(N)]))
        sets.append(("cluster10", [(Fr(k, 1000), Fr(1)) for k in range(10)]))
        sets.append(("empty", []))
        sets.append(("ties", [(Fr(1, 3), Fr(1)), (Fr(4, 3), Fr(1, 2)), (Fr(-2, 3), Fr(1, 4)), (Fr(0), Fr(0)),
                              (Fr(1, 2), Fr(1))]))
        for t in range(14):
            N = rng.randint(1, 12)
            sets.append((f"rand{t}", [(Fr(rng.randint(-60, 120), rng.choice([5, 12, 31, 60])),
                                       Fr(rng.randint(0, 7), 7)) for _ in range(N)]))
        table = []
        for label, pts in sets:
            arcs = arcs_for(pts) if pts else [(Fr(0), Fr(1, 2)), (Fr(1, 3), Fr(1))]
            for D in (1, 2, 3, 5, 8, 13, 20):
                for rho in rhos:
                    rhs, R, worst = check_discrepancy(pts, D, rho, arcs, label)
                    table.append((label, D, str(rho), float(worst)))
        print(f"discrepancy: {len(sets)} point sets x 7 D x 5 rho, {stats['arc_checks']} arc-value checks, "
              f"violations {stats['violations']}, largest deviation/bound {float(stats['max_ratio']):.6f}")
        worst = sorted(table, key=lambda r: -r[3])[:5]
        print("  five largest deviation/bound:", worst)
        # the notes' 521-point grid, D = 512, rho = 1/12
        mesh = [(Fr(i, 521), Fr(1)) for i in range(521)]
        W = Fr(521)
        loss = 2 * Fr(1, 12) + Fr(1, 512) + Fr(8) / (512 * Fr(1, 12))
        R = remainder(mesh, 512)
        print(f"521-grid D=512 rho=1/12: loss = {loss} = {float(loss):.6f}; R = {float(R):.3e}; "
              f"bound/mass = {float((dec(loss * W) + R) / dec(W)):.6f}")
        # its arcs: endpoints at points and midpoints, a subsample of 4,000 arcs, exact
        Q = 1042
        pos = [2 * i for i in range(521)]
        bound = dec(loss * W) + R
        cnt = 0
        worst = Fr(0)
        for ai in range(0, Q, 13):
            for bi in range(0, Q, 21):
                Lq = (bi - ai) % Q
                inside = sum(1 for p in pos if (p - ai) % Q < Lq)
                at = sum(1 for p in pos if (p - ai) % Q == 0 or (p - ai) % Q == Lq)
                strict = sum(1 for p in pos if 0 < (p - ai) % Q < Lq)
                for val in (inside, strict, strict + at):
                    dev = abs(Fr(val) - Fr(Lq, Q) * W)
                    worst = max(worst, dev)
                    assert dec(dev) <= bound - EPS
                    cnt += 1
        print(f"  521-grid arcs: {cnt} arc-value checks, largest deviation {worst} = {float(worst):.4f} "
              f"against bound {float(bound):.4f}")
    if which in ("all", "nontrivial"):
        # the regime where loss < 1, so that the bound can be below the mass: D >= 66
        sets = []
        N = 300
        sets.append(("grid300-cosweights", [(Fr(i, N), 1 + Fr(1, 2) * Fr(round(1000 * __import__('math').cos(
            2 * 3.141592653589793 * 3 * i / N)), 1000)) for i in range(N)]))
        sets.append(("fib233/377-first300", [(frac(Fr(233 * i, 377)), Fr(1)) for i in range(300)]))
        sets.append(("grid257-mask", [(Fr(i, 257), Fr(1) if (i % 7) else Fr(0)) for i in range(257)]))
        sets.append(("grid400-jitter", [(Fr(2 * i, 800) + Fr(random.Random(i).choice([-1, 0, 1]), 800), Fr(1))
                                        for i in range(400)]))
        for label, pts in sets:
            W = sum((w for _, w in pts), Fr(0))
            xs = sorted(set(frac(x) for x, _ in pts))
            arcs = [(xs[i], frac(xs[k] - xs[i])) for i in range(0, len(xs), 11) for k in range(0, len(xs), 7)]
            arcs += [(xs[i], Fr(1)) for i in range(0, len(xs), 29)]
            for D, rho in ((66, Fr(1, 4)), (100, Fr(1, 5)), (256, Fr(1, 8))):
                rhs, R, worst = check_discrepancy(pts, D, rho, arcs, label)
                md = Fr(0)
                for a, l in arcs:
                    h, lo, hi = arc_values(pts, a, l)
                    md = max(md, abs(hi - l * W), abs(lo - l * W))
                print(f"{label} D={D} rho={rho}: W={float(W):.1f} R={float(R):.3f} bound={float(rhs):.2f} "
                      f"bound/W={float(rhs / dec(W)):.4f} max deviation on {3 * len(arcs)} arc values={float(md):.3f} "
                      f"ratio={float(worst):.4f}")
        print(f"  violations so far {stats['violations']}")
    if which in ("all", "node"):
        nu, nc, nm, nf = node_lemmas(rng)
        print(f"node_upper {nu} checks, cover {nc}, mass_one {nm}, few_nodes {nf}: all hold")
        print(f"complement_le {complement_checks()} checks: all hold")
        n, worst = notes_kernel_majorants()
        print(f"notes' kernel majorants re-done: {n} checks, all hold; smallest slack {float(worst[0]):.3e} at "
              f"D={worst[1]} rho={worst[2]} y={worst[3]} l={worst[4]}")
    if which in ("all", "signed"):
        for D, N, W, R, h, rhs in signed_control():
            print(f"signed control D={D} N={N}: W={W} R={float(R):.1e} hits[0,1/N)={h} bound={float(rhs):.1e}: "
                  f"bound exceeded (nonnegativity needed)")
    if which in ("all", "mutant"):
        rounds = int(sys.argv[2]) if len(sys.argv) > 2 else 40
        s, (D, pts) = mutant_no_tail(rng, rounds)
        print(f"mutant loss without 8/(D rho), strongest form maxdev <= W/D + R: {rounds} hill-climbs, "
              f"largest (maxdev - R)/(W/D) = {float(s):.6f} at D={D}, N={len(pts)}")


if __name__ == "__main__":
    main()
