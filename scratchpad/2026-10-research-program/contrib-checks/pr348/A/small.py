"""Referee A, PR 348: exhaustive tests of the inner statements at small sizes where Data holds.
Floating point (double) with a stated error bound; every hypothesis checked in exact rationals.
Usage: python3 small.py part1|part2|counts"""
import sys
from fractions import Fraction as F
from math import cos, sin, pi, sqrt

EPS = 2.0**-52


def wave(x):
    t = 2 * pi * (x - round(x))
    return complex(cos(t), sin(t))


def phases(q, A, B, h, b, n):
    m = b * B
    return [[h * m * ((b * (A + j) + r) / m) ** q for r in range(b)] for j in range(n)]


def err_term(h, b, B):
    # absolute error of one computed term: phase magnitude <= |h| m (1 + 1/B)^q <= 2|h| m, relative error of
    # the power and products <= 8 ulp; error of e() <= 2 pi * (phase error) + 4 ulp
    m = b * B
    return 2 * pi * 2 * abs(h) * m * 8 * EPS + 4 * EPS


def data_ok(q, A, B, h, n, b, L):
    A, B, h = F(A), F(B), F(h)
    return (q in (F(3, 2), F(2, 3)) and b > 0 and B > 0 and abs(h) >= 1 and L > 0
            and 32 * abs(h) * L * L <= B and B / 8 <= A and A + n <= B)


def diameter(pts):
    """max |p - p'| over a planar point set: convex hull (monotone chain) then all hull pairs."""
    P = sorted(set((z.real, z.imag) for z in pts))
    if len(P) <= 2:
        return max((abs(complex(*a) - complex(*c)) for a in P for c in P), default=0.0)

    def cross(o, a, c):
        return (a[0] - o[0]) * (c[1] - o[1]) - (a[1] - o[1]) * (c[0] - o[0])
    lo, up = [], []
    for p in P:
        while len(lo) >= 2 and cross(lo[-2], lo[-1], p) <= 0:
            lo.pop()
        lo.append(p)
    for p in reversed(P):
        while len(up) >= 2 and cross(up[-2], up[-1], p) <= 0:
            up.pop()
        up.append(p)
    hull = lo[:-1] + up[:-1]
    return max(abs(complex(*a) - complex(*c)) for a in hull for c in hull)


def masks(b, ph0, phmid):
    return {
        "zero": [0j] * b,
        "full": [1 + 0j] * b,
        "binary": [1 + 0j if r % 3 == 1 else 0j for r in range(b)],
        "complex": [wave(r * r / 7 + r * sqrt(2)) for r in range(b)],
        "adv0": [wave(-x) for x in ph0],        # conjugates parent 0, fixed for all parents
        "advmid": [wave(-x) for x in phmid],    # conjugates the middle parent
    }


worst = {}


def note(key, lhs, rhs, err):
    # record the largest lhs/rhs and the smallest margin rhs - lhs together with the float error bound
    r = lhs / rhs if rhs > 0 else (0.0 if lhs <= err else float("inf"))
    k = worst.setdefault(key, [0.0, float("inf"), 0.0, 0])
    k[0] = max(k[0], r)
    k[1] = min(k[1], rhs - lhs)
    k[2] = max(k[2], err)
    k[3] += 1
    if lhs > rhs + err:
        print("VIOLATION", key, lhs, rhs, err)


def run_case(q, A, B, h, n, b, L, full_gram=True):
    assert data_ok(q, A, B, h, n, b, L), (q, A, B, h, n, b, L)
    qf, Af, Bf, hf = float(q), float(A), float(B), float(h)
    ph = phases(qf, Af, Bf, hf, b, n)
    y = [[wave(x) for x in row] for row in ph]
    et = err_term(hf, b, Bf)
    H = L * L
    K = b // H
    # dot products of the unweighted waves (mask enters only as w_s conj(w_r), |.| <= 1)
    if full_gram:
        cols = [[y[j][r] for j in range(n)] for r in range(b)]
        for u in range(0, K * H, H):
            rowsum = {}
            for r in range(u, u + H):
                for s in range(u, u + H):
                    dv = abs(sum(a * c.conjugate() for a, c in zip(cols[s], cols[r])))
                    de = n * 3 * et
                    d = s - r if s >= r else r - s
                    if L <= d:   # far pair (d <= L^2 - 1 inside a block)
                        note("far |dot| <= 5B/L", dv, 5 * Bf / L, de)
                        note("pair (346, given) |dot| <= 10B/(pi|h|d)", dv, 10 * Bf / (pi * abs(hf) * d), de)
                    band = 5 * Bf / L + (Bf if (max(r + 1 - L, 0) <= s < r + L) else 0.0)
                    note("band", dv, band, de)
                    rowsum[r] = rowsum.get(r, 0.0) + dv
            for r in range(u, u + H):
                note("row <= 7BL", rowsum[r], 7 * Bf * L, H * n * 3 * et)
    out = []
    for name, w in masks(b, ph[0], ph[n // 2]).items():
        x = [[w[r] * y[j][r] for r in range(b)] for j in range(n)]
        blocks = [0.0] * K
        peaks = []
        for j in range(n):
            pref = [0j]
            for v in x[j]:
                pref.append(pref[-1] + v)
            for k in range(K):
                blocks[k] += abs(pref[(k + 1) * H] - pref[k * H]) ** 2
            P = diameter(pref)
            peaks.append(P)
            budget = H + sum(abs(pref[(k + 1) * H] - pref[k * H]) for k in range(K))
            note("interval_le: P <= 2*budget", P, 2 * budget, 4 * b * et)
        for k in range(K):
            note("whole/segment <= 7BL^3", blocks[k], 7 * Bf * L**3, n * 2 * H * H * et + 1e-9)
        E = sum(P * P for P in peaks)
        Eerr = n * 2 * b * b * 2 * et
        note("weighted <= 8nL^4 + 56K^2BL^3", E, 8 * n * L**4 + 56 * K * K * Bf * L**3, Eerr)
        if L**5 <= b * b:
            note("saving: L*sum <= 64Bb^2", L * E, 64 * Bf * b * b, L * Eerr)
            for eps in (0.01, 0.05, 0.1, 0.2, 0.5, 1.0):
                c = sum(1 for P in peaks if P >= eps * b)
                note(f"exceptional eps={eps}", L * c * eps * eps, 64 * Bf, 0.0)
        out.append((name, E / (Bf * b * b), max(peaks) / b))
    return out


def part1():
    # (b, B, L, |h|): shortness ties, b > B, b not a multiple of L^2, K = 0, real h, real non-integer A
    sizes = [(5, 32, 1, F(1)), (40, 32, 1, F(1)), (9, 128, 2, F(1)), (3, 128, 2, F(1)),
             (20, 192, 2, F(3, 2)), (11, 200, 2, F(3, 2)), (36, 300, 3, F(1)), (17, 100, 1, F(3))]
    for b, B, L, hh in sizes:
        for q in (F(3, 2), F(2, 3)):
            for sg in (1, -1):
                for A in (F(B, 8), F(B, 8) + F(37, 100)):
                    n = int(F(B) - A)  # largest n with A + n <= B
                    res = run_case(q, A, F(B), sg * hh, n, b, L)
                    print(b, B, L, float(sg * hh), float(q), float(A), n,
                          " ".join(f"{nm}:{e:.3g}/{p:.3g}" for nm, e, p in res))


def part2():
    # sizes where row/segment/whole are below their trivial bounds (L >= 9, B = 32 L^2, n = floor(7B/8))
    for L, b in ((9, 81), (9, 167), (10, 100), (12, 144)):
        B = 32 * L * L
        A = F(B, 8)
        n = (7 * B) // 8
        for q in (F(3, 2), F(2, 3)):
            for sg in (1, -1):
                res = run_case(q, A, F(B), F(sg), n, b, L, full_gram=(L <= 10 or sg == 1))
                print(b, B, L, sg, float(q), n, " ".join(f"{nm}:{e:.3g}/{p:.3g}" for nm, e, p in res))


def counts(variant="cossin"):
    # the contributed script's cases (its sizes, its masks, its tie rule), with my own code
    from cmath import exp as cexp
    percase = []
    tot_cases = tot_par = 0
    most = 0
    for b, B, L, fr in ((7, 224, 1, 1), (128, 128, 2, 1), (29, 576, 3, 2), (35, 1225, 4, 2)):
        A = (B + 7) // 8
        n = B - A
        for q in (1.5, 2 / 3):
            for h in (-fr, fr):
                for name in ("zero", "full", "binary", "i^r"):
                    w = {"zero": [0] * b, "full": [1] * b, "binary": [1 if r % 3 == 1 else 0 for r in range(b)],
                         "i^r": [1j ** r for r in range(b)]}[name]
                    m = b * B
                    ch = set()
                    for j in range(n):
                        pref = [0j]
                        for r in range(b):
                            ph = h * m * ((b * (A + j) + r) / m) ** q
                            if variant == "cexp":
                                z = cexp(2j * pi * ph)
                            else:
                                t = 2 * pi * ph
                                z = complex(cos(t), sin(t))
                            pref.append(pref[-1] + w[r] * z)
                        best = None
                        for v in range(b + 1):
                            for u in range(v + 1):
                                key = (abs(pref[v] - pref[u]), u, v)
                                if best is None or key > best:
                                    best = key
                        ch.add(best[1:])
                    tot_cases += 1
                    tot_par += n
                    most = max(most, len(ch))
                    percase.append((len(ch), b, B, L, h, round(q, 3), name))
    print(variant, sorted(percase)[-4:])
    print(f"cases {tot_cases}, parent maxima {tot_par}, most distinct maximizing cuts in one case {most}")


if __name__ == "__main__":
    {"part1": part1, "part2": part2, "counts": counts,
     "counts_cexp": lambda: counts("cexp")}[sys.argv[1]]()
    for k, (r, mg, e, c) in sorted(worst.items()):
        print(f"{k:45s} checks {c:8d}  max lhs/rhs {r:.6g}  min margin {mg:.6g}  max float error {e:.3g}")
