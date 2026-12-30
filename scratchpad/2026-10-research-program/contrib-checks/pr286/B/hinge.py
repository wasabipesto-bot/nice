"""Referee B, PR 286: the hinge. Three predicates coded independently, all exact.

E286(K, beta, u, v): exceptional of SEShell: Vertex(u,v) and Resonance(beta, min(beta, 1/D), u, v), D^3 = K.
   Coded with Fractions: centre -u/(3v) as a Fraction, nearest-integer distance of beta*u^2/(3v) as a Fraction,
   radius test by cubing when the minimum is 1/D.
R75(K, beta, u, v): Resonant of C4.75 as compile-2026-12-30c prints it: K <= max(|u|,|v|) < 2K, v != 0,
   1/4 <= -u/(3v) <= 1, some integer within 2*min(beta, 1/R) of beta*u^2/(3v), R^3 = K.
   Coded with integers only (beta = p/q), cross-multiplied, checking two candidate integers floor and floor+1.
OFF77(K, beta, u, v): the frequency hypothesis of mode_off of C4.77: Shell K u v and not (Vertex u v and
   Resonance beta delta u v), delta = min(beta, 1/D). Coded with integers through the derivative at the vertex
   (speed = beta*(2ut + 3vt^2) at t = c equals -X), different arithmetic path.

For every pair of the box [-2K, 2K]^2: band membership two ways, and
  gap1 = in band, not E286, not OFF77  (a frequency neither counted nor covered by mode_off)
  gap2 = in band, E286, not R75        (counted as exceptional but not countable by shell_bound)
  gap3 = R75 and not (band and E286)   (exception_iff failing the other way)
Also mutants of E286 (vertex interval open, (3) strict, radius delta, sign flipped): their gap1/gap2 counts.
"""
import sys
from fractions import Fraction as F
from math import floor

MAX_PAIRS = 60_000_000  # size limit: total pair evaluations


def band_by_boxes(K):
    def box(k):  # Icc(-(k-1), k-1)^2
        return {(a, b) for a in range(-(k - 1), k) for b in range(-(k - 1), k)}
    return box(2 * K) - box(K)


def in_band(K, u, v):
    h = max(abs(u), abs(v))
    return K <= h < 2 * K


def beta_le_invroot(K, beta):  # beta <= K^(-1/3)  <=>  beta^3 K <= 1  (beta > 0)
    return beta ** 3 * K <= 1


# ---------- E286 (Fractions) ----------
def E286(K, beta, u, v, mut=None):
    if v == 0:
        return False
    c = F(-u, 3 * v)
    if mut == "flip":
        c = F(u, 3 * v)
    if mut == "open":
        if not (F(1, 4) < c < 1):
            return False
    else:
        if not (F(1, 4) <= c <= 1):
            return False
    X = beta * u * u / (3 * v)
    d = X - floor(X)
    d = min(d, 1 - d)  # distance to nearest integer
    fac = 1 if mut == "radius" else 2
    if beta_le_invroot(K, beta):
        r = fac * beta
        return d < r if mut == "strict" else d <= r
    # radius fac / K^(1/3): d <= fac K^(-1/3)  <=>  d^3 K <= fac^3
    lhs, rhs = d ** 3 * K, F(fac ** 3)
    return lhs < rhs if mut == "strict" else lhs <= rhs


# ---------- R75 (integers) ----------
def R75(K, p, q, u, v):
    h = abs(u) if abs(u) > abs(v) else abs(v)
    if not (K <= h and h < 2 * K):
        return False
    if v == 0:
        return False
    # 1/4 <= -u/(3v) <= 1 ; multiply by 12 v^2 > 0: 3v^2 <= -4uv <= 12 v^2 ... careful: -u/(3v) = -u v/(3 v^2)
    s = -u * v  # sign-correct numerator over 3 v^2
    if not (3 * v * v <= 4 * s and s <= 3 * v * v):
        return False
    # X = p u^2 / (3 q v) = A / Bd with Bd > 0
    A, Bd = p * u * u, 3 * q * v
    if Bd < 0:
        A, Bd = -A, -Bd
    z0 = A // Bd
    small = p ** 3 * K <= q ** 3  # beta <= K^(-1/3)
    for z in (z0, z0 + 1):
        e = abs(A - z * Bd)  # |X - z| = e / Bd
        if small:
            if e * q <= 2 * p * Bd:  # e/Bd <= 2 p/q
                return True
        else:
            if e ** 3 * K <= 8 * Bd ** 3:  # (e/Bd)^3 K <= 8
                return True
    return False


# ---------- OFF77 hypothesis (integers via the vertex derivative) ----------
def OFF77(K, p, q, u, v):
    # Shell (real abs test is the integer test for integers)
    if not (K <= max(abs(u), abs(v)) < 2 * K):
        return False
    vertex = False
    if v != 0:
        # c = -u/(3v); c in [1/4,1]  <=> u*v < 0 and 3|v| <= 4|u| and |u| <= 3|v|  (u = 0 gives c = 0)
        vertex = (u * v < 0) and (3 * abs(v) <= 4 * abs(u)) and (abs(u) <= 3 * abs(v))
    if not vertex:
        return True
    # speed at vertex: beta(2u c + 3 v c^2) with c = -u/(3v) -> -beta u^2/(3v); compute as rational ints
    # numerator/denominator: beta = p/q ; 2u c + 3v c^2 = (-2u^2/(3v)) + (u^2/(3v)) = -u^2/(3v)
    num, den = -p * u * u, 3 * q * v
    if den < 0:
        num, den = -num, -den
    # distance of num/den to nearest integer: r = num mod den, dist = min(r, den - r)/den
    r = num % den
    dist_num = min(r, den - r)
    if p ** 3 * K <= q ** 3:
        res = dist_num * q <= 2 * p * den
    else:
        res = dist_num ** 3 * K <= 8 * den ** 3
    return not res


def run(K, betas, out, totals):
    B1 = band_by_boxes(K) if K <= 64 else None
    cnt = 0
    for (p, q) in betas:
        beta = F(p, q)
        n_band = n_E = n_R = n_off = g1 = g2 = g3 = 0
        mut = {"open": [0, 0], "strict": [0, 0], "radius": [0, 0], "flip": [0, 0]}
        v0 = ends = ties = 0
        for u in range(-2 * K, 2 * K + 1):
            for v in range(-2 * K, 2 * K + 1):
                cnt += 1
                b = in_band(K, u, v)
                if B1 is not None and (b != ((u, v) in B1)):
                    out.write(f"BAND MISMATCH K={K} {(u, v)}\n")
                r = R75(K, p, q, u, v)
                if not b:
                    if r:
                        g3 += 1
                    continue
                n_band += 1
                e = E286(K, beta, u, v)
                o = OFF77(K, p, q, u, v)
                n_E += e
                n_R += r
                n_off += o
                if v == 0:
                    v0 += 1
                    assert not e and o
                if v != 0 and F(-u, 3 * v) in (F(1, 4), F(1)):
                    ends += 1
                if (not e) and (not o):
                    g1 += 1
                if e and not r:
                    g2 += 1
                if r and not e:
                    g3 += 1
                if e:  # tie at the radius
                    X = beta * u * u / (3 * v)
                    d = min(X - floor(X), 1 - (X - floor(X)))
                    if (beta_le_invroot(K, beta) and d == 2 * beta) or (not beta_le_invroot(K, beta) and d ** 3 * K == 8):
                        ties += 1
                for mname in mut:
                    em = E286(K, beta, u, v, mname)
                    if (not em) and (not o):
                        mut[mname][0] += 1  # uncovered
                    if em and not r:
                        mut[mname][1] += 1  # miscounted
        side = "below" if p ** 3 * K < q ** 3 else ("equal" if p ** 3 * K == q ** 3 else "above")
        out.write(f"K={K} beta={p}/{q} side={side} band={n_band} E={n_E} R75={n_R} off={n_off} "
                  f"v0={v0} endpoints={ends} radius_ties={ties} gap1={g1} gap2={g2} gap3={g3} "
                  + " ".join(f"{k}:unc={a},mis={c}" for k, (a, c) in mut.items()) + "\n")
        assert n_band == 12 * K * K - 4 * K
        assert n_E + n_off == n_band  # complement
        totals["cases"] += 1
        totals["band"] += n_band
        totals["E"] += n_E
        totals["gaps"] += g1 + g2 + g3
        totals["v0"] += v0
        totals["ends"] += ends
        totals["ties"] += ties
        totals[side] += 1
        for k, (a, c) in mut.items():
            totals["mut_" + k + "_unc"] += a
            totals["mut_" + k + "_mis"] += c
    return cnt


def main():
    which = sys.argv[1]
    base_betas = [(1, 1), (3, 4), (2, 3), (1, 2), (1, 3), (1, 4), (3, 8), (1, 5), (1, 6), (1, 8), (1, 12),
                  (1, 16), (1, 64), (7, 100), (1, 1000), (5, 7)]
    from collections import Counter
    totals = Counter()
    work = 0
    with open(f"hinge_{which}.txt", "w") as out:
        if which == "small":
            for K in range(1, 61):
                bs = list(base_betas)
                # around K^(-1/3): beta = 1/c exactly when K = c^3; just below and above in any case
                c3 = round(K ** (1 / 3))
                if c3 ** 3 == K:
                    bs += [(1, c3), (100, 100 * c3 + 1), (100, 100 * c3 - 1)]
                else:
                    # rationals bracketing K^(-1/3)
                    lo = F(1, 1)
                    import math
                    x = K ** (-1 / 3)
                    a = F(x).limit_denominator(50)
                    bs += [(a.numerator, a.denominator), ((a * F(101, 100)).numerator, (a * F(101, 100)).denominator),
                           ((a * F(99, 100)).numerator, (a * F(99, 100)).denominator)]
                work += (4 * K + 1) ** 2 * len(bs)
                if work > MAX_PAIRS:
                    out.write("SIZE LIMIT\n")
                    break
                run(K, bs, out, totals)
        else:  # large
            for K, bs in [(125, [(1, 5), (1, 6), (1, 4), (1, 1), (3, 4)]),
                          (216, [(1, 6), (100, 601), (100, 599), (1, 1)]),
                          (343, [(1, 7), (1, 8), (1, 6), (3, 4)]),
                          (512, [(1, 8), (1, 9), (1, 7), (1, 1)])]:
                work += (4 * K + 1) ** 2 * len(bs)
                if work > MAX_PAIRS:
                    out.write("SIZE LIMIT\n")
                    break
                run(K, bs, out, totals)
        out.write("TOTALS " + " ".join(f"{k}={v}" for k, v in sorted(totals.items())) + "\n")
    open(f"done_hinge_{which}", "w").write("done\n")


main()
