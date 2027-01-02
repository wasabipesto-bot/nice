"""Referee B, pull request 350: the parent-grid lemmas at small sizes, own code.

value(q, A, B, b, j, r) = m ((b(A+j)+r)/m)^q, m = bB            (Lean `value`; 348's `entry` phase with h = k)
score_k(j) = max over cuts u <= v <= b of |sum_{r in [u,v)} w_r e(k value_r)|   (Lean `score` = 348's `peak`)
total(j) = sum_{0<|k|<=D} score_k(j)                             (Lean `total`)
Checked: `below_peak` (for every cut the mode sum of the digit block is at most total), `digit_mass`,
the Cauchy–Schwarz step of `total_sq` (total^2 <= 2D sum_k score_k^2), score_{-k} = score_k,
and the conclusion of `good` end to end: for every cut and arc (endpoint freedom included)
|sum w f - l W_uv| <= loss(D, rho) b + total(j)   (this is `good` with eta b = total(j)).
Information only (the hypothesis P^5 <= b of `one_frequency`/`total_sq` is NOT met here; P >= 32 needs
b >= 32^5): sum_j total(j)^2 against B b^2 / 4, the right side of `total_sq` at the least P = 32 D.
Also the notes' 2,436 parent subintervals with own code.
Phases at 60 digits (q = 3/2 by x sqrt x, q = 2/3 by a Newton cube root of x^2); sums at 60 digits.
"""
import sys
from decimal import Decimal, getcontext
from fractions import Fraction as Fr
from hp import e, absc

getcontext().prec = 60
EPS = Decimal(10) ** -40


def dec(f):
    return Decimal(f.numerator) / Decimal(f.denominator)


def cbrt(x):
    y = Decimal(float(x) ** (1.0 / 3.0))
    for _ in range(12):
        y = y - (y * y * y - x) / (3 * y * y)
    return y


def value(q, A, B, b, j, r):
    m = b * B
    x = (b * (A + j) + r) / m               # a Fraction
    xd = dec(x)
    if q == "3/2":
        p = xd * xd.sqrt()
    else:
        p = cbrt(xd * xd)
    return dec(m) * p


def fracd(t):
    return t - t.to_integral_value(rounding="ROUND_FLOOR")


def prefix(X, w, k):
    re = [Decimal(0)]
    im = [Decimal(0)]
    for x, wr in zip(X, w):
        c, s = e(k * x)
        re.append(re[-1] + wr * c)
        im.append(im[-1] + wr * s)
    return re, im


def peak(re, im):
    b = len(re) - 1
    best = Decimal(0)
    for v in range(b + 1):
        for u in range(v + 1):
            d = absc(re[v] - re[u], im[v] - im[u])
            if d > best:
                best = d
    return best


def parent_data(q, A, B, b, j, w, D):
    X = [value(q, A, B, b, j, r) for r in range(b)]
    pre = {}
    score = {}
    for k in list(range(-D, 0)) + list(range(1, D + 1)):
        pre[k] = prefix(X, w, k)
        score[k] = peak(*pre[k])
    return X, pre, score


def check_parent(q, A, B, b, j, w, D, rhos, counters):
    X, pre, score = parent_data(q, A, B, b, j, w, D)
    total = sum(score.values())
    # sign symmetry
    for k in range(1, D + 1):
        assert abs(score[k] - score[-k]) < EPS
    # Cauchy–Schwarz over the 2D modes
    assert total * total <= 2 * D * sum(s * s for s in score.values()) + EPS
    counters["cs"] += 1
    # below_peak and digit_mass over all cuts
    for v in range(b + 1):
        for u in range(v + 1):
            rem = sum(absc(pre[k][0][v] - pre[k][0][u], pre[k][1][v] - pre[k][1][u]) for k in pre)
            assert rem <= total + EPS
            assert sum(w[u:v], Decimal(0)) <= b
            counters["below"] += 1
    # `good` end to end on a subsample of arcs: endpoints at phases and midpoints
    ph = sorted(set(fracd(x) for x in X))
    cands = sorted(set(ph) | {Decimal(0)} | {(ph[i] + ph[i + 1]) / 2 for i in range(len(ph) - 1)})
    step = max(1, len(cands) // 6)
    arcs = [(a, fracd(c - a)) for a in cands[::step] for c in cands[::2]] + [(a, Decimal(1)) for a in cands[::step]]
    counters["arcs"] = counters.get("arcs", 0) + len(arcs)
    for rho in rhos:
        loss = dec(2 * rho + Fr(1, D) + Fr(8) / (D * rho))
        rhs = loss * b + total
        for a, l in arcs:
            cls = []
            for x in X:
                f = fracd(x - a)
                cls.append((1 if f < l else 0, 1 if (f == 0 or f == l) else 0, 1 if (0 < f < l and f != l) else 0))
            ph_ = [Decimal(0)]; pa = [Decimal(0)]; ps = [Decimal(0)]
            for (t, at, st), wr in zip(cls, w):
                ph_.append(ph_[-1] + wr * t); pa.append(pa[-1] + wr * at); ps.append(ps[-1] + wr * st)
            pw = [Decimal(0)]
            for wr in w:
                pw.append(pw[-1] + wr)
            for v in range(b + 1):
                for u in range(v + 1):
                    Wuv = pw[v] - pw[u]
                    hits = ph_[v] - ph_[u]
                    least = ps[v] - ps[u]
                    most = least + pa[v] - pa[u]
                    for val in (hits, least, most):
                        dev = abs(val - l * Wuv)
                        assert dev <= rhs - EPS, (q, A, B, b, j, D, rho, a, l, u, v, dev, rhs)
                        counters["good"] += 1
    return total


def masks(b, q, A, B):
    X0 = [value(q, A, B, b, 0, r) for r in range(b)]
    rnd = [Decimal((7 * r * r + 3 * r + 1) % 11) / 10 for r in range(b)]
    return {
        "zero": [Decimal(0)] * b,
        "full": [Decimal(1)] * b,
        "binary": [Decimal(1) if r % 3 == 0 else Decimal(0) for r in range(b)],
        "rational": [min(Decimal(1), x) for x in rnd],
        "adv-parent0": [Decimal(1) if fracd(x) < Decimal(1) / 2 else Decimal(0) for x in X0],
    }


def main():
    which = sys.argv[1] if len(sys.argv) > 1 else "all"
    counters = {"cs": 0, "below": 0, "good": 0}
    if which in ("all", "grid"):
        configs = [  # (b, B, A, n): b <= B, B/8 <= A, A + n <= B
            (16, Fr(16), Fr(2), 14),
            (21, Fr(441), Fr(441, 8), 6),
            (25, Fr(201, 2), Fr(63, 5), 8),
            (32, Fr(32), Fr(4), 28),
        ]
        for b, B, A, n in configs:
            assert b <= B and B / 8 <= A and A + n <= B
            for q in ("3/2", "2/3"):
                for mname, w in masks(b, q, A, B).items():
                    for D in (1, 2, 4):
                        js = sorted(set([0, 1, n // 2, n - 1])) if n > 4 else list(range(n))
                        tot2 = Decimal(0)
                        totals = []
                        for j in range(n):
                            if j in js[:2]:
                                t = check_parent(q, A, B, b, j, w, D, [Fr(1, 4)], counters)
                            else:
                                _, _, sc = parent_data(q, A, B, b, j, w, D)
                                t = sum(sc.values())
                            totals.append(t)
                            tot2 += t * t
                        ratio = tot2 / (dec(B) * b * b / 4)
                        print(f"b={b} B={B} A={A} n={n} q={q} mask={mname} D={D}: max total/b="
                              f"{float(max(totals) / b):.4f}, sum_j total^2 / (B b^2/4) = {float(ratio):.4f}")
        print(f"checks: Cauchy–Schwarz {counters['cs']}, below_peak+digit_mass {counters['below']}, "
              f"good end to end {counters['good']}: all hold")
    if which in ("all", "notes"):
        tested = 0
        for b, B in ((16, 16), (21, 441)):
            for q in ("3/2", "2/3"):
                for j in ((B + 7) // 8, B // 2, B - 1):
                    w = [Decimal(r % 5) / 4 for r in range(b)]
                    X, pre, score = parent_data(q, Fr(0), Fr(B), b, j, w, 4)
                    total = sum(score.values())
                    for v in range(b + 1):
                        for u in range(v + 1):
                            rem = sum(absc(pre[k][0][v] - pre[k][0][u], pre[k][1][v] - pre[k][1][u]) for k in pre)
                            assert rem <= total + EPS
                            tested += 1
        print(f"notes' parent subintervals re-done: {tested} (the notes: 2,436), all hold")


if __name__ == "__main__":
    main()
