"""Referee A, PR 298: own checks of the finite Fejer weights (standard library only).

Exact: node/offset/distance arithmetic in Fractions (counts of the contributed control set re-derived with
own enumeration).  Weights and blocks: Decimal at PREC digits through the closed forms
|B_a(t)|^2 = sin^2(pi a t)/sin^2(pi t) (= a^2 at integer t) and, as a cross-check on the small set, through
the Fejer cosine sum (1/q)[1 + 2 sum_{k<D} (1-k/D) cos(2 pi k t)].  Error of each evaluated sum: below
1e-40 (sin/cos to ~PREC-5 digits, at most a few thousand terms each of size <= D^2; stated bound is generous).
Size limits: D <= 256, q <= 2048, at most WORK_MAX trigonometric evaluations.
"""
from decimal import Decimal as Dm, getcontext
from fractions import Fraction as F
import math, sys

PREC = 60
getcontext().prec = PREC
WORK_MAX = 3_000_000
work = 0
TOLC = Dm(10) ** -40


def pi_dec():
    getcontext().prec = PREC + 10
    def atan_inv(n):
        x = Dm(1) / n; x2 = x * x; s = Dm(0); t = x; k = 1; sg = 1
        while abs(t) > Dm(10) ** -(PREC + 8):
            s += sg * t / k; t *= x2; k += 2; sg = -sg
        return s
    p = 16 * atan_inv(5) - 4 * atan_inv(239)
    getcontext().prec = PREC
    return +p


PI = pi_dec()
_sin = {}


def sin_pi(r):
    """sin(pi r) for a Fraction r, Decimal."""
    global work
    r = F(r)
    n = math.floor(r)
    fr = r - n
    sign = -1 if n % 2 else 1          # sin(pi(n+fr)) = (-1)^n sin(pi fr)
    if fr in _sin:
        return sign * _sin[fr]
    work += 1
    if work > WORK_MAX:
        sys.exit("work limit")
    g = fr if fr <= F(1, 2) else 1 - fr   # sin(pi fr) = sin(pi (1-fr)), fr in [0,1)
    th = PI * Dm(g.numerator) / Dm(g.denominator)
    s = Dm(0); t = th; k = 1
    while abs(t) > Dm(10) ** -(PREC + 2):
        s += t; t = -t * th * th / ((k + 1) * (k + 2)); k += 2
    _sin[fr] = s
    return sign * s


def cos2pi(r):
    return sin_pi(2 * F(r) + F(1, 2))   # cos(2 pi r) = sin(pi(2r + 1/2))


def bsq(a, t):
    """|B_a(t)|^2, B_a(t) = sum_{r<a} e(rt)."""
    t = F(t)
    if a == 0:
        return Dm(0)
    if t.denominator == 1:
        return Dm(a * a)
    s1 = sin_pi(a * t); s0 = sin_pi(t)
    return (s1 * s1) / (s0 * s0)


def weights(D, q, x):
    assert 1 <= D <= 256 and 1 <= q <= 2048
    return [bsq(D, F(x) - F(j, q)) / (D * q) for j in range(q)]


def weights_cos(D, q, x):
    out = []
    for j in range(q):
        t = F(x) - F(j, q)
        s = Dm(1) + 2 * sum((Dm(1) - Dm(k) / D) * cos2pi(k * t) for k in range(1, D))
        out.append(s / q)
    return out


def dist(t):
    t = F(t) % 1
    return min(t, 1 - t)


def far(rho, t):
    return dist(t) >= rho        # every integer z: |t - z| >= rho  <=>  circle distance >= rho


def part1_counts():
    """Re-derive the contributed control counts with an own enumeration (exact)."""
    Ds = (1, 2, 3, 5, 8, 16, 23, 32)
    offs = 0; tight = 0; tails = 0; ties = 0; nontriv = 0; alias = 0
    for D in Ds:
        if D > 1:
            alias += 1
        for q in (D, D + 1, 2 * D + 1):
            for x in (F(0), F(1, q), F(-1, 2 * q), F(1, 7), 1 - F(1, 3 * q)):
                offs += 1; tight += (q == D)
                ds = [dist(x - F(j, q)) for j in range(q)]
                rs = {F(1, 2 * D), F(1, D), F(1, 3), F(1, 2), F(2, 3), max(ds), min(ds)} - {F(0)}
                for r in rs:
                    tails += 1
                    farset = [j for j in range(q) if ds[j] >= r]
                    ties += (r in ds)
                    nontriv += (len(farset) > 0 and D * r > 8)
    print("P1 counts: offsets", offs, "q=D", tight, "translations", 5 * offs,
          "tails", tails, "ties", ties, "nonempty far sets with 8/(D rho)<1", nontriv, "aliases", alias)


def part2_small():
    """Same control grid at 60 digits: mass, positivity, translation ratio, tail ratio, comparison lemma,
    closed form against cosine form."""
    Ds = (1, 2, 3, 5, 8, 16, 23, 32)
    worst_mass = Dm(0); worst_form = Dm(0); minw = None
    max_tr = Dm(0); max_tail = Dm(0); cmp_cases = 0; cmp_fail = 0; tr_fail = 0; tail_fail = 0
    for D in Ds:
        for q in (D, D + 1, 2 * D + 1):
            for x in (F(0), F(1, q), F(-1, 2 * q), F(1, 7), 1 - F(1, 3 * q)):
                w = weights(D, q, x)
                if D <= 16:
                    wc = weights_cos(D, q, x)
                    worst_form = max(worst_form, max(abs(a - b) for a, b in zip(w, wc)))
                worst_mass = max(worst_mass, abs(sum(w) - 1))
                mw = min(w); minw = mw if minw is None else min(minw, mw)
                for h in (F(1), F(-1, 1000 * q), F(1, 2 * q), F(-1, 3), F(5, 2)):
                    v = weights(D, q, x + h)
                    lhs = sum(abs(a - b) for a, b in zip(w, v))
                    rhs = 4 * PI * D * Dm(abs(h).numerator) / Dm(abs(h).denominator)
                    if lhs > rhs + TOLC:
                        tr_fail += 1
                    r = lhs / (D * Dm(abs(h).numerator) / Dm(abs(h).denominator))
                    max_tr = max(max_tr, r)
                ds = [dist(x - F(j, q)) for j in range(q)]
                for rho in sorted(({F(1, 2 * D), F(1, D), F(1, 3), F(1, 2), F(2, 3), max(ds)} | set(ds)) - {F(0)}):
                    tl = sum(w[j] for j in range(q) if ds[j] >= rho)
                    if tl > min(Dm(1), Dm(8) * rho.denominator / (D * rho.numerator)) + TOLC:
                        tail_fail += 1
                    max_tail = max(max_tail, tl * D * Dm(rho.numerator) / Dm(rho.denominator))
                    H = math.ceil(1 / rho)
                    if H > 70 or q > 33:
                        continue
                    for j in range(q):
                        if ds[j] >= rho:
                            t = x - F(j, q)
                            cmp_cases += 1
                            if H * bsq(D, t) > 4 * sum(bsq(a, t) for a in range(H)) + TOLC:
                                cmp_fail += 1
    print("P2 max|mass-1|", f"{worst_mass:.3e}", "min weight", f"{minw:.3e}",
          "max|closed-cosine|", f"{worst_form:.3e}")
    print("P2 translation fails", tr_fail, "max sum|dw|/(D|h|)", f"{max_tr:.6f}", "(4pi =", f"{4*PI:.6f})")
    print("P2 tail fails", tail_fail, "max tail*D*rho", f"{max_tail:.6f}",
          "comparison cases", cmp_cases, "fails", cmp_fail)


def part3_alias():
    """q = D-1: mass = 1 + 2cos(2pi(D-1)x)/D (own derivation); at x = 0, 1 + 2/D."""
    worst = Dm(0); n = 0
    for D in (2, 3, 4, 5, 8, 16, 23):
        q = D - 1
        for x in (F(0), F(1, 7), F(-3, 11), F(1, 4 * q), F(5, 2)):
            m = sum(weights(D, q, x))
            pred = 1 + 2 * cos2pi((D - 1) * x) / D
            worst = max(worst, abs(m - pred)); n += 1
        m0 = sum(weights(D, q, F(0)))
        assert abs(m0 - (1 + Dm(2) / D)) < TOLC
    print("P3 alias q=D-1:", n, "cases, max|mass - (1+2cos(2pi(D-1)x)/D)|", f"{worst:.3e}",
          "; x=0 gives 1+2/D in all")


def part4_scan():
    """Larger D: largest translation ratio (small h) and tail ratio over a rational scan."""
    best_tr = (Dm(0), None); best_tail = (Dm(0), None)
    for D in (8, 32, 64):
        for q in (D, 2 * D + 1, 4 * D):
            for s in range(0, 24):
                x = F(s, 24 * q)          # offsets across one mesh cell
                w = weights(D, q, x)
                h = F(1, 10**6 * q)
                v = weights(D, q, x + h)
                r = sum(abs(a - b) for a, b in zip(w, v)) * Dm(10**6 * q) / D
                if r > best_tr[0]:
                    best_tr = (r, (D, q, str(x)))
                ds = [dist(x - F(j, q)) for j in range(q)]
                for rho in set(ds) - {F(0)}:
                    tl = sum(w[j] for j in range(q) if ds[j] >= rho)
                    rr = tl * D * Dm(rho.numerator) / Dm(rho.denominator)
                    if rr > best_tail[0]:
                        best_tail = (rr, (D, q, str(x), str(rho)))
    print("P4 max translation ratio sum|dw|/(D|h|), h=1/(1e6 q):", f"{best_tr[0]:.6f}", best_tr[1],
          "; 4pi/sqrt3 =", f"{4*PI/Dm(3).sqrt():.6f}")
    print("P4 max tail*D*rho at tie radii:", f"{best_tail[0]:.6f}", best_tail[1])


if __name__ == "__main__":
    part1_counts(); part2_small(); part3_alias(); part4_scan()
    print("trig evaluations", work)
    print("DONE")
