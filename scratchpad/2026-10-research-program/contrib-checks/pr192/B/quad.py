"""Referee B, PR 192: the step (8) of section 5 on exact quadratics, and the gap selection (6).

f(z) = N(z)/(b T^2), N(z) = A z^2 + Bc z + C (integers), alpha = A/(b T^2), eps = 1/b, domain z in [0, T).
Genuine instances: A = 3d, N(z) = 3d(xT+z)^2 + 3d^2 T(xT+z) + d^3 T^2 (the increment of P_y over a gap d, y/b = z/T).
Adversarial instances: A = 3d with arbitrary Bc, C, and arbitrary sub-lists of the selected points.
The step, as the text describes it: per component of the cover, two endpoints; consecutive triples (in the full list)
inside a component are nonflat or flat; flat middles grouped by line; keep the line of largest slope, cover its first
and last selected points with intervals of length R; loss = points of the old cover outside the new one.
Checked: loss <= 4 + 2^(2/3) V alpha^(1/3) + 8V/b + 10T/b (8); nonflat middles <= 2^(2/3) V alpha^(1/3) + 8V/b;
flat middles on the other lines <= 10T/b (and <= sum 2R/v); one line per slope; kept middles inside the two intervals.
Mutants (must fail somewhere): kept intervals of length R/4; bound (8) without the curvature term.
usage: python3 quad.py SEED NCASES
"""
import random
import sys
from fractions import Fraction as Fr
from math import gcd, sqrt


def nearest(Nz, M):
    q, r = divmod(Nz, M)
    return q + (1 if 2 * r >= M else 0)


def run_step(b, T, A, Bc, C, Z, cover, shrink=1.0):
    M = b * T * T
    alpha = A / M
    R = sqrt(2.0 / b / alpha)
    Nint = {z: nearest(A * z * z + Bc * z + C, M) for z in Z}
    comps = []
    for (lo, hi) in sorted(cover):
        if comps and lo <= comps[-1][1]:
            comps[-1] = (comps[-1][0], max(comps[-1][1], hi))
        else:
            comps.append((lo, hi))
    V = sum(hi - lo for lo, hi in comps)
    inside = [z for z in Z if any(lo <= z <= hi for lo, hi in comps)]
    nonflat = 0
    lines = {}
    for lo, hi in comps:
        pts = [z for z in Z if lo <= z <= hi]
        for i in range(1, len(pts) - 1):
            z1, z2, z3 = pts[i - 1], pts[i], pts[i + 1]
            n1, n2, n3 = Nint[z1], Nint[z2], Nint[z3]
            if (z2 - z1) * (n3 - n2) != (z3 - z2) * (n2 - n1):
                nonflat += 1
            else:
                num, den = n2 - n1, z2 - z1
                g = gcd(num, den)
                num, den = num // g, den // g
                icpt = Fr(n1 * den - num * z1, den)  # line: N = (num/den) z + icpt
                lines.setdefault((Fr(num, den), icpt), []).append(z2)
    slopes = {}
    for (sl, ic) in lines:
        slopes.setdefault(sl, set()).add(ic)
    multi = sum(1 for s in slopes if len(slopes[s]) > 1)
    newcover = []
    flat_other = 0
    kept_bad = 0
    sum2Rv = 0.0
    if lines:
        last = max(lines, key=lambda L: (L[0], L[1]))
        sl, ic = last
        onl = [z for z in Z if Nint[z] * sl.denominator == sl.numerator * z + ic * sl.denominator]
        f0, f1 = min(onl), max(onl)
        Rk = R * shrink
        newcover = [(max(0, f0), min(T - 1, f0 + Rk)), (max(0, f1 - Rk), min(T - 1, f1))]
        for z in lines[last]:
            if not any(lo <= z <= hi for lo, hi in newcover):
                kept_bad += 1
        for L, mids in lines.items():
            if L != last:
                flat_other += len(mids)
        for s in slopes:
            if s != sl:
                sum2Rv += 2 * R / s.denominator
    kept = [z for z in inside if any(lo <= z <= hi for lo, hi in newcover)]
    loss = len(inside) - len(kept)
    curv = 2 ** (2 / 3) * V * alpha ** (1 / 3)
    bound = 4 + curv + 8 * V / b + 10 * T / b
    return dict(loss=loss, bound=bound, nonflat=nonflat, nfb=curv + 8 * V / b, flat_other=flat_other,
                fob=10 * T / b, sum2Rv=sum2Rv, multi=multi, kept_bad=kept_bad, newcover=newcover, R=R,
                n_in=len(inside), mut_nocurv=(loss > 4 + 8 * V / b + 10 * T / b))


def selected(b, T, A, Bc, C):
    M = b * T * T
    out = []
    for z in range(T):
        r = (A * z * z + Bc * z + C) % M
        if min(r, M - r) * b < M:  # ||f|| < 1/b
            out.append(z)
    return out


def main():
    seed = int(sys.argv[1]); ncases = int(sys.argv[2])
    rnd = random.Random(seed)
    stats = dict(cases=0, steps=0, fail8=0, failnf=0, failfo=0, multi=0, kept_bad=0, mutR=0, mutcurv=0)
    worst = 0.0
    bases = [1260, 2520, 5040, 7560, 10080, 20160, 25200, 27720, 4096, 6561, 15625, 30030, 36000]
    for case in range(ncases):
        b = rnd.choice(bases)
        divs = [t for t in range(1, b + 1) if b % t == 0 and t >= 50]
        T = b if rnd.random() < 0.5 else rnd.choice(divs)
        genuine = rnd.random() < 0.5
        # scales: d_i >= 400*64^i, small d near the bottom of the allowed range, or larger
        Z = None
        cover = [(0, T - 1)]
        for i in range(4):
            k = 400 * 64 ** i
            d = k + (rnd.randrange(0, k) if rnd.random() < 0.7 else rnd.randrange(0, 50 * k))
            M = b * T * T
            if genuine:
                x = rnd.randrange(b, b * b)
                A = 3 * d
                Bc = 6 * d * x * T + 3 * d * d * T
                C = 3 * d * x * x * T * T + 3 * d * d * T * x * T + d ** 3 * T * T
            else:
                A = 3 * d
                Bc = rnd.randrange(M)
                C = rnd.randrange(M)
                if rnd.random() < 0.3:  # vertex inside the domain, value near an integer: long flat run
                    c0 = rnd.randrange(T)
                    Bc = (-2 * A * c0) % M
                    C = (A * c0 * c0 + rnd.randrange(-T * T, T * T)) % M
            S = selected(b, T, A, Bc, C)
            if Z is None:
                Z = S
            else:
                Zs = set(S)
                # adversarial lists: keep only points selected at every scale so far, or (half the time) the new
                # scale's full list (the step must hold for ANY list of points selected at this scale)
                Z = [z for z in Z if z in Zs] if rnd.random() < 0.5 else S
            if rnd.random() < 0.2 and len(Z) > 5:
                Z = sorted(rnd.sample(Z, max(3, len(Z) * 2 // 3)))
            if len(Z) < 3:
                break
            res = run_step(b, T, A, Bc, C, Z, cover)
            resm = run_step(b, T, A, Bc, C, Z, cover, shrink=0.25)
            stats['steps'] += 1
            if res['loss'] > res['bound']:
                stats['fail8'] += 1
                print("FAIL (8)", b, T, d, genuine, res['loss'], res['bound'])
            worst = max(worst, res['loss'] / res['bound'])
            if res['nonflat'] > res['nfb']:
                stats['failnf'] += 1
                print("FAIL nonflat", b, T, d, res['nonflat'], res['nfb'])
            if res['flat_other'] > res['fob'] + 1e-9 or res['flat_other'] > res['sum2Rv'] + 1e-9:
                stats['failfo'] += 1
                print("FAIL flat-other", b, T, d, res['flat_other'], res['fob'], res['sum2Rv'])
            stats['multi'] += 1 if res['multi'] else 0
            stats['kept_bad'] += res['kept_bad']
            if resm['loss'] > resm['bound']:
                stats['mutR'] += 1
            if res['mut_nocurv']:
                stats['mutcurv'] += 1
            cover = res['newcover'] if res['newcover'] else []
            if not cover:
                break
        stats['cases'] += 1
    print(stats, "largest loss/bound(8): %.4f" % worst)


def gaps(seed):
    rnd = random.Random(seed)
    fails = mut = tests = 0
    for _ in range(3000):
        b = rnd.choice([256, 1000, 5040])
        m = rnd.randrange(2, 3000)
        kind = rnd.random()
        if kind < 0.3:
            X = sorted(rnd.sample(range(b, b * b), min(m, b * b - b)))
        elif kind < 0.6:  # clustered
            c0 = rnd.randrange(b, b * b - 5 * m)
            X = sorted(set(rnd.randrange(c0, c0 + 3 * m) for _ in range(m)))
        else:  # two clusters at the ends plus outliers
            X = sorted(set([b + i for i in range(m // 2)] + [b * b - 1 - i for i in range(m // 2)] +
                           [rnd.randrange(b, b * b) for _ in range(3)]))
        m = len(X)
        for k in [400, 400 * 64, 1, 2, 7, m // 2 + 1]:
            if k < 1:
                continue
            tests += 1
            if m > 2 * k:
                d = min(X[i + k] - X[i] for i in range(m - k))
            elif X[-1] - X[0] >= k:
                d = X[-1] - X[0]
            else:
                continue
            if not (k <= d <= 2 * k * b * b / m):
                fails += 1
            if d > k * b * b / m:
                mut += 1
    print(f"(6): {tests} tests, failures {fails}; mutant k b^2/m violated {mut} times")


if __name__ == "__main__":
    main()
    gaps(int(sys.argv[1]))
