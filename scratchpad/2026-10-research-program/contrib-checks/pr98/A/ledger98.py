"""Referee A, PR 98: interval recomputation of the ledger of phase-box PROOF.md §§1-5 and §6.

Written from the text. rem = main - loss - base - axis - tail is taken from the interval code of the
PR 96 referee A (ivl.py = contrib-checks/pr96/A/ledger.py, unchanged), whose formulas are the same as
NB §§1,4 (checked there). New here: x_j, Y, s intervals; the input for off.c (the off-line box sum of §1);
the line cost of §§2-4 (exact Fractions with pi bracketed); §6.
Usage: python3 ledger98.py M stage   (stage = prep: write off input; final: read off output, print margins)
"""
import sys, json, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as F
from math import gcd, isqrt
import ivl
from ivl import I, PI, PI2, abssin_pi, ONE, P as PBITS

SC = 1 << 48
CAPS_AUTHOR = {
    (3, 3): {(1, 1): 222, (1, 2): 96, (1, 3): 38, (1, 4): 3, (1, 5): 3, (1, 6): 6, (1, 7): 4, (2, 1): 24, (2, 3): 3, (3, 1): 4, (3, 2): 2, (4, 1): 1},
    (4, 4): {(1, 1): 260, (1, 2): 90, (1, 3): 6, (1, 4): 10, (1, 5): 10, (1, 6): 1, (2, 1): 32, (3, 1): 6, (3, 2): 2, (4, 1): 2, (5, 1): 1},
    (4, 8): {(1, 1): 340, (1, 2): 138, (1, 3): 12, (1, 4): 20, (1, 5): 19, (1, 6): 4, (1, 7): 1, (1, 8): 2, (2, 1): 60, (2, 5): 1, (3, 1): 14, (3, 2): 4, (4, 1): 5, (5, 1): 2, (6, 1): 1},
    (7, 7): {(1, 1): 210, (1, 2): 5, (1, 3): 18, (1, 4): 1, (2, 1): 27, (2, 3): 1, (3, 1): 6, (4, 1): 2},
    (8, 8): {(1, 1): 198, (1, 2): 30, (1, 3): 5, (1, 4): 2, (2, 1): 24, (3, 1): 6, (4, 1): 2},
    (9, 9): {(1, 1): 142, (1, 2): 32, (2, 1): 16, (3, 1): 3, (4, 1): 1},
    (9, 27): {(1, 1): 276, (1, 2): 100, (1, 3): 2, (1, 4): 3, (1, 7): 1, (1, 8): 1, (2, 1): 66, (3, 1): 20, (3, 2): 4, (4, 1): 8, (5, 1): 3, (6, 1): 1, (7, 1): 1},
}
ROWS = ivl.ROWS
PIlo = F(PI.lo, ONE)
PIhi = F(PI.hi, ONE)


def fr(x, up):
    return F(x.hi if up else x.lo, ONE)


def params(g, d, M):
    M = F(M)
    a = F(1, 2) - 1 / M
    w = F(76, 1000) * g
    h = F(23999, 10**6) * g
    T0 = M / 20 - 3
    Z0 = M / d
    Y = 1 / (2 * PI2 * I.q(a * a))
    x = [I.q(w)] + [abssin_pi(w * j) * abssin_pi(h * j) / (PI2 * I.q(h * j * j)) for j in range(1, 513)]
    S = I.q(Z0).sqrt() / T0
    b0 = 1 / (4 * I.q(T0).sqrt())
    s = S - b0
    return dict(M=M, a=a, w=w, h=h, T0=T0, Z0=Z0, Y=Y, x=x, s=s)


def prep(M, out):
    data = {}
    with open(out, 'w') as f:
        for g, d in ROWS:
            pr = params(g, d, M)
            o = ivl.row(g, d, M, caps=False, verbose=False)
            rem = o['main'] - o['loss'] - o['base'] - o['axis'] - o['tail']
            data['%d,%d' % (g, d)] = [rem.lo, rem.hi]
            Y, x, s = pr['Y'], pr['x'], pr['s']
            caps = CAPS_AUTHOR[g, d]
            tmax = max(c * (L + N) * 64 for (L, N), c in caps.items())
            slo = (s.lo * SC) >> PBITS
            shi = -((-(s.hi * SC)) >> PBITS)
            chi, clo = [], []
            for t in range(tmax + 1):
                num, den = t * d * SC * SC, int(M)
                nu = -((-num) // den)
                r = isqrt(nu)
                if r * r < nu:
                    r += 1
                rd = isqrt(num // den)
                chi.append(max(0, r - slo))
                clo.append(max(0, rd - shi))
            whi, wlo = [], []
            for i in range(1, 65):
                for j in range(1, 65):
                    W = 2 * x[j] * Y / (i * i)
                    whi.append(-((-(W.hi * SC)) >> PBITS))
                    wlo.append((W.lo * SC) >> PBITS)
            f.write('%d %d %d %d\n' % (g, d, len(caps), tmax))
            f.write(' '.join(map(str, chi)) + '\n')
            f.write(' '.join(map(str, clo)) + '\n')
            f.write(' '.join(map(str, whi)) + '\n')
            f.write(' '.join(map(str, wlo)) + '\n')
            for (L, N), c in caps.items():
                f.write('%d %d %d\n' % (L, N, c))
    json.dump(data, open(out + '.rem.json', 'w'))


# ---------------- §4: the line ----------------
C = F(203, 1000)
c668 = F(668, 100)


def sqrt_inv(D, up):
    # bound for 1/sqrt(D)
    n = SC * SC // D
    r = isqrt(n)
    if up:
        return F(r + 1, SC)
    return F(r, SC) if r * r <= n else F(r - 1, SC)


def one(g, d, i, D, M, Yb, up):
    """bound (up: upper with Y upper; else same formulas with Y lower) of the cost at i before 2 x_{kN}."""
    e = d // g
    sig = 1 if D % 2 else 2
    allwt = Yb / (i * i)

    def O(t):
        assert t > 0
        return C / (i + t) ** 2 * min(1, C / (g * t * t) + C / t)

    p = F(165, 1000) if i == 1 else F(42, 1000) if i == 2 else 2 * C / (i * i)
    p0 = C / (2 * (i - F(i, M)) ** 2) if i % 2 else F(1, 10**9)

    def fB(B):
        return (c668 * max(F(1, 75), 4 * B * D / F(M))) ** 2
    f0 = (c668 * D * sig * e / 300) ** 2
    cands = [allwt]
    for J in (16, 12, 8, 5):
        t = F(J, g) - F(i, 2) - F(i, M)
        if t > 0:
            B = e * D * (J + F(g * i, 2))
            cands.append(p / g + fB(B) * allwt + 2 * O(t))
    h1 = F(64 // sig + 1, d * D) - F(i, M)
    if h1 > i:
        b = f0 * allwt + O(h1) + O(h1 - i)
        if D == 1:
            b += p0 / g if i % 2 else p0  # even i: the script's larger term (not divided by g)
        cands.append(b)
    if i <= 2 and D <= 8:
        t = F(16, g) - F(i, 2) - F(i, M)
        assert t > 0
        B = e * D * (48 + F(g * i, 2))
        pp = p
        if h1 >= i:
            pp = min(p, C / (2 * h1 * h1))
        if D == 1:
            pp = max(pp, p0)
        cands.append(max(f0, fB(B)) * allwt + 2 * O(t + F(32, g)) + (pp + 2 * C * C / (t * (i + t)) ** 2) / g)
    return min(cands) * sqrt_inv(D, up)


def line_cost(g, d, L, N, r, pr, up, memo):
    Yb = fr(pr['Y'], up)
    pil = PIlo if up else PIhi
    val = Yb / (pil * N * L * L * 64 * 64)
    for k in range(1, 65):
        D = r // gcd(k, r)
        key = (k * L, D, up)
        if key not in memo:
            memo[key] = one(g, d, k * L, D, pr['M'], Yb, up)
        val += 2 * fr(pr['x'][k * N], up) * memo[key]
    return val


def final(M, offout, inp):
    rem = json.load(open(inp + '.rem.json'))
    offs = {}
    for ln in open(offout):
        g, d, L, N, r, lo, hi = map(int, ln.split())
        offs[g, d, L, N, r] = (F(lo, SC), F(hi, SC))
    allm = []
    for g, d in ROWS:
        pr = params(g, d, M)
        rlo, rhi = (F(v, ONE) for v in rem['%d,%d' % (g, d)])
        memo = {}
        rows = []
        for (L, N), cap in CAPS_AUTHOR[g, d].items():
            for r in range(1, cap + 1):
                olo, ohi = offs[g, d, L, N, r]
                if (g, d, L, N, r) == (3, 3, 1, 1, 1):
                    continue
                lhi = line_cost(g, d, L, N, r, pr, True, memo)
                llo = line_cost(g, d, L, N, r, pr, False, memo)
                rows.append((rlo - ohi - lhi, rhi - olo - llo, L, N, r, ohi, lhi))
        rows.sort()
        mlo, mhi, L, N, r, ohi, lhi = rows[0]
        allm.extend((x[0], g, d, x[2], x[3], x[4]) for x in rows)
        print('row', g, d, 'triples', len(rows) + (1 if (g, d) == (3, 3) else 0),
              'rem_lo %.3f' % (1e6 * rlo), 'worst', (L, N, r), 'off_hi %.3f' % (1e6 * ohi),
              'line_hi %.3f' % (1e6 * lhi), 'margin [%.3f, %.3f] ppm' % (1e6 * mlo, 1e6 * mhi), flush=True)
        print('   next worst:', [(x[2], x[3], x[4], round(1e6 * float(x[0]), 3)) for x in rows[1:6]], flush=True)
        neg = [x for x in rows if x[0] <= 0]
        print('   nonpositive lower margins:', len(neg), flush=True)
    allm.sort()
    print('global min', [(round(1e6 * float(x[0]), 4),) + x[1:] for x in allm[:8]], flush=True)
    print('count', len(allm) + 1)


if __name__ == '__main__':
    M = int(sys.argv[1])
    st = sys.argv[2]
    if st == 'prep':
        prep(M, sys.argv[3])
    else:
        final(M, sys.argv[3], sys.argv[4])
