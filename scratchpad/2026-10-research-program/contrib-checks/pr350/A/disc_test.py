"""Referee A, PR 350: tests of `discrepancy`, `cover`, `node_upper`, `brackets` and the mutants.

Phases and weights are exact rationals; every interval decision (hits, least, most) is exact.
Fourier sums F_k use floating point; each term has error below 1e-15 * |w|, so a margin is trusted
only if it exceeds TOL = 1e-9 * (1 + W). Standard library only.
"""
from fractions import Fraction as Fr
from bisect import bisect_left, bisect_right
from math import cos, sin, pi, floor, ceil
import sys

TOL_REL = Fr(1, 10**9)


def frac(x):
    return x - floor(x)


def fourier_abs(pts, k):
    re = im = 0.0
    for x, w in pts:
        t = 2 * pi * float(frac(k * x))
        re += float(w) * cos(t)
        im += float(w) * sin(t)
    return (re * re + im * im) ** 0.5


class Sample:
    def __init__(self, pts):
        self.pts = pts
        self.W = sum((w for _, w in pts), Fr(0))
        ys = sorted((frac(x), w) for x, w in pts)
        self.y = [y for y, _ in ys]
        self.pre = [Fr(0)]
        for _, w in ys:
            self.pre.append(self.pre[-1] + w)

    def mass(self, lo, hi, closed_lo, closed_hi):
        """weight of y in [lo,hi] within [0,1), closedness per end; 0 <= lo <= hi <= 1."""
        i = bisect_left(self.y, lo) if closed_lo else bisect_right(self.y, lo)
        j = bisect_right(self.y, hi) if closed_hi else bisect_left(self.y, hi)
        return self.pre[j] - self.pre[i] if j > i else Fr(0)

    def arc(self, a, l, closed_lo=True, closed_hi=False):
        """weight of points with fract(y - a) in [0,l) (default), other ends per flags; 0 <= l <= 1."""
        s = frac(a)
        if l >= 1:  # fract(y - a) < 1 always; only the point class at s is in question
            at_s = self_at = self.mass(s, s, True, True)
            return self.W if closed_lo else self.W - at_s
        if s + l < 1:
            return self.mass(s, s + l, closed_lo, closed_hi)
        return self.mass(s, Fr(1), closed_lo, False) + self.mass(Fr(0), s + l - 1, True, closed_hi)

    def hits(self, a, l):
        if l > 1:  # Lean's test: fract < l holds for every point
            return self.W
        return self.arc(a, l)


def brute_hits(pts, a, l):
    return sum((w for x, w in pts if frac(x - a) < l), Fr(0))


def brute_least(pts, a, l):
    return sum((w for x, w in pts if 0 < frac(x - a) < l), Fr(0))


def brute_most(pts, a, l):
    return sum((w for x, w in pts if frac(x - a) <= l), Fr(0))


def loss(D, rho):
    return 2 * rho + Fr(1, D) + Fr(8) / (D * rho)


def intervals(S, extra_shift=True):
    ys = sorted(set(S.y))
    cand = set(ys)
    for i in range(len(ys)):
        nxt = ys[i + 1] if i + 1 < len(ys) else ys[0] + 1
        cand.add(frac((ys[i] + nxt) / 2))
    cand.add(Fr(0))
    cand = sorted(cand)
    out = []
    for a in cand:
        for e in cand:
            l = frac(e - a)
            out.append((a, l))
        out.append((a, Fr(0)))
        out.append((a, Fr(1)))
    if extra_shift:
        out += [(a - 1, l) for a, l in out[:: 7]] + [(a + 2, l) for a, l in out[:: 11]]
    return out


def run_set(name, pts, Ds, rhos, log, brute_every=0):
    S = Sample(pts)
    W = S.W
    ivs = intervals(S)
    Dmax = max(Ds)
    Fa = [None] + [fourier_abs(pts, k) for k in range(1, Dmax + 1)]
    worst = {}
    n_checked = 0
    # exactness check of the bisect implementation against the definition
    if brute_every:
        for a, l in ivs[::brute_every]:
            assert S.hits(a, l) == brute_hits(pts, a, l)
            assert S.arc(a, l, False, False) == brute_least(pts, a, l) or l == 0
            assert S.arc(a, l, True, True) == brute_most(pts, a, l)
    disc = []
    for a, l in ivs:
        h = S.hits(a, l)
        lo = S.arc(a, l, False, False) if l > 0 else Fr(0)
        hi = S.arc(a, l, True, True)
        # Arc values at endpoints are free in [0,1]: the extremes are lo and hi (and h lies between)
        assert lo <= h <= hi
        disc.append((a, l, max(abs(h - l * W), abs(lo - l * W), abs(hi - l * W)), abs(h - l * W)))
    dmax = max(d for _, _, d, _ in disc)
    dmax_half = max(d for _, _, _, d in disc)
    for D in Ds:
        rem = 2 * sum(Fa[1:D + 1])
        tol = float(TOL_REL * (1 + W))
        # Vaaler-type bound (mutant without 8/(D rho) is weaker than this): per-interval coefficient
        for rho in rhos:
            bound = float(loss(D, rho) * W) + rem
            margin = bound - float(dmax)
            assert margin > -tol, (name, D, rho, margin)
            n_checked += len(ivs)
            log.append(f"{name}: D={D} rho={rho} W={W} #intervals={len(ivs)} max|err|={float(dmax):.6f} "
                       f"(half-open only {float(dmax_half):.6f}) rem={rem:.3e} bound={bound:.6f} "
                       f"bound/W={bound/float(W) if W else float('nan'):.6f} margin={margin:.6f}")
        # mutant M2: loss without 8/(D rho), rho -> 0: W/D + rem
        m2 = float(Fr(W, 1) / D) + rem
        # Vaaler: W/(D+1) + sum_k 2(1/(D+1)+min(l,1/(pi k)))|F_k|, evaluated at each interval's l
        vaal_ok = True
        vaal_worst = 1e99
        for a, l, d, _ in disc:
            lf = float(l)
            v = float(W) / (D + 1) + sum(2 * (1 / (D + 1) + min(lf, 1 / (pi * k))) * Fa[k]
                                         for k in range(1, D + 1))
            vaal_worst = min(vaal_worst, v - float(d))
            if v - float(d) < -tol:
                vaal_ok = False
        # mutant M2b: neither 1/D nor 8/(D rho): rem only
        log.append(f"  mutant no-8/(D rho) [W/D+rem={m2:.6f}]: {'holds' if float(dmax) <= m2 + tol else 'FAILS'};"
                   f" Vaaler-form bound holds on every interval: {vaal_ok} (least margin {vaal_worst:.6f});"
                   f" mutant rem-only [{rem:.3e}]: {'holds' if float(dmax) <= rem + tol else 'FAILS'}")
        # mutant: l > 1 allowed (l = 3/2)
        if W > 0:
            err = abs(S.hits(Fr(0), Fr(3, 2)) - Fr(3, 2) * W)
            rho = rhos[0]
            bound = float(loss(D, rho) * W) + rem
            log.append(f"  mutant l=3/2 allowed: |err|={float(err):.4f} vs bound(rho={rho})={bound:.4f}: "
                       f"{'FAILS' if float(err) > bound + tol else 'holds'}")
    return n_checked


def kernel(D, y):
    t = float(frac(y))
    if t == 0.0:
        return float(D)
    s = sin(pi * t)
    return sin(pi * D * t) ** 2 / (D * s * s)


def weight(D, x, j):  # weight D D x j = kernel D (x - j/D) / D
    return kernel(D, x - Fr(j, D)) / D


def cover_tests(log):
    n = 0
    worst = 1e9
    for D in (1, 2, 3, 5, 8, 13, 64, 257):
        for rho in (Fr(1, 100), Fr(1, 12), Fr(1, 5), Fr(1, 2), Fr(3)):
            for ia in range(-3, 4):
                a = Fr(ia, 7)
                for iy in range(-20, 41):
                    y = Fr(iy, 20) + Fr(1, 997)
                    xs = y - a + rho
                    tot = sum(weight(D, xs, j) for j in range(D))
                    assert abs(tot - 1) < 1e-9  # mass_one
                    for il in range(0, 21):
                        l = Fr(il, 20)
                        kept = [j for j in range(D) if Fr(j, D) < l + 2 * rho]
                        assert len(kept) <= (l + 2 * rho) * D + 1  # few_nodes
                        t = 1 if frac(y - a) < l else 0
                        rhs = sum(weight(D, xs, j) for j in kept) + 8 / (D * float(rho))
                        worst = min(worst, rhs - t)
                        assert t <= rhs + 1e-9, (D, rho, a, y, l)
                        n += 1
    log.append(f"cover: {n} pointwise majorants checked (mass_one, few_nodes, cover); least margin {worst:.6f}")


def node_upper_tests(log):
    n = 0
    samples = [
        [(Fr(i, 17), Fr(1)) for i in range(17)],
        [(Fr(0), Fr(5)), (Fr(1, 3), Fr(2)), (Fr(-2, 3), Fr(1)), (Fr(1, 2), Fr(0))],
        [(Fr(i * i, 101), Fr(i % 3)) for i in range(40)],
    ]
    for pts in samples:
        W = float(sum(w for _, w in pts))
        for D in (1, 3, 7, 16):
            rem = 2 * sum(fourier_abs(pts, k) for k in range(1, D + 1))
            for ia in range(-5, 6):
                a = Fr(ia, 11)
                for j in range(D):
                    node = sum(float(w) * weight(D, x + a, j) for x, w in pts)
                    assert D * node <= W + rem + 1e-9
                    n += 1
    log.append(f"node_upper: {n} inequalities D*node <= W + rem checked")


def signed_controls(log):
    for D in list(range(1, 13)) + [40]:
        N = 2 * (D + 1)
        pts = [(Fr(i, N), Fr((-1) ** i)) for i in range(N)]
        W = sum(w for _, w in pts)
        rem = 2 * sum(fourier_abs(pts, k) for k in range(1, D + 1))
        h = brute_hits(pts, Fr(0), Fr(1, N))
        assert W == 0 and rem < 1e-9 and h == 1
        if D in (1, 12, 40):
            log.append(f"signed control D={D}, N={N}: W={W}, rem={rem:.2e}, hits[0,1/N)={h}, "
                       f"bound=loss*W+rem={rem:.2e}: the statement without nonnegativity FAILS")
    log.append("signed control: also checked for every D = 1..12")


def main():
    log = []
    which = sys.argv[1] if len(sys.argv) > 1 else "all"
    total = 0
    if which in ("all", "small"):
        own = [(Fr(-3, 2), Fr(2)), (Fr(1, 2), Fr(1, 2)), (Fr(0), Fr(0)), (Fr(1), Fr(3)),
               (Fr(5, 4), Fr(1)), (Fr(-1, 8), Fr(4)), (Fr(1, 3), Fr(1)), (Fr(-2, 3), Fr(7, 3))]
        total += run_set("ties+repeats+zero weight", own, [1, 2, 4, 19], [Fr(1, 8), Fr(1, 3)], log, brute_every=1)
        total += run_set("single point", [(Fr(2, 5), Fr(1))], [1, 3], [Fr(1, 8)], log, brute_every=1)
        total += run_set("empty", [], [1], [Fr(1, 8)], log)
        total += run_set("grid N=D+1=8", [(Fr(i, 8), Fr(1)) for i in range(8)], [7], [Fr(1, 8), Fr(1, 100)], log,
                         brute_every=3)
        clustered = [(Fr(i, 1000), Fr(1)) for i in range(30)] + [(Fr(1, 2) + Fr(i, 97), Fr(i % 4)) for i in range(10)]
        total += run_set("clustered 40", clustered, [1, 4, 16, 64], [Fr(1, 12), Fr(1, 40)], log, brute_every=5)
        cover_tests(log)
        node_upper_tests(log)
        signed_controls(log)
    if which in ("all", "grid"):
        mesh = [(Fr(i, 521), Fr(1)) for i in range(521)]
        total += run_set("grid 521", mesh, [512], [Fr(1, 12), Fr(1, 8)], log, brute_every=997)
        log.append(f"grid 521, D=512, rho=1/12: loss exactly {loss(512, Fr(1, 12))} = {float(loss(512, Fr(1, 12))):.6f}")
    log.append(f"total interval-bound checks: {total}")
    print("\n".join(log))


if __name__ == "__main__":
    main()
