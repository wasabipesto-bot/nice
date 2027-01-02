"""Referee B, pull request 370: the Lean objects rebuilt on the actual power grids.

M = b*B, G(t) = M*(t/M)^q (CurvedUnits.height), slope q x = q*x^(q-1), depth a = 3/10(1+1/a)+1/100.
Fast unit r of parent P: x = b*P + r.  Long (CUModel): an offset s in [0,1] with s = 0 or G(x+s)
integer, s + depth(slope((x+s)/M)) <= 1, floor G constant on [x+s, x+s+depth).  The Lean offset is
Classical.choose, so EVERY valid offset is enumerated and a statement must hold for each choice.
Cover: Row (B/8 <= P, P+1 <= B), b*B >= 10000, v <= b, Block (slope in [2/3,1] on every unit),
b*Q <= G(b*P+r), G(b*P+r+1) <= b*Q+b for r in [u,v).  Maximal covered runs are enumerated.
label = floor(G(lo)) - b*Q.  repeats: label == r.  Away on [b*P+u, b*P+v]: K*slope <= K-1.
Exact integer comparisons wherever the argument is an integer; Decimal at 90 digits for the
crossing points, with the smallest decision margin printed.
Usage: python3 powers.py b B [Pstep]
"""
import sys
import random
from decimal import Decimal as Dec, getcontext

getcontext().prec = 90
TH = Dec(3) / 10
MIN_MARGIN = [Dec(10)]


def iroot(n, k):
    """floor of the k-th root of a nonnegative integer n"""
    if n < 2:
        return n
    x = int(round(float(n) ** (1.0 / k))) if n < 10**300 else 1 << ((n.bit_length() + k - 1) // k)
    while x ** k > n:
        x -= 1
    while (x + 1) ** k <= n:
        x += 1
    return x


class Grid:
    def __init__(self, q, b, B):
        self.q, self.b, self.B, self.M = q, b, B, b * B
        self.Md = Dec(self.M)

    # ---- exact at integer arguments
    def floorG_int(self, x):
        M = self.M
        if self.q == '3/2':      # G = sqrt(x^3/M)
            return iroot(x ** 3 // M, 2)
        return iroot(x * x * M, 3)  # G = cbrt(x^2 M)

    def G_le_int(self, x, n):     # G(x) <= n, x, n integers >= 0
        if self.q == '3/2':
            return x ** 3 <= n * n * self.M
        return x * x * self.M <= n ** 3

    # ---- Decimal
    def G(self, t):
        t = Dec(t)
        if self.q == '3/2':
            return (t ** 3 / self.Md).sqrt()
        return (t * t * self.Md) ** (Dec(1) / 3)

    def Ginv(self, n):
        n = Dec(n)
        if self.q == '3/2':
            return (n * n * self.Md) ** (Dec(1) / 3)
        return (n ** 3 / self.Md).sqrt()

    def slope(self, t):
        z = Dec(t) / self.Md
        if self.q == '3/2':
            return Dec(3) / 2 * z.sqrt()
        return Dec(2) / 3 / (z ** (Dec(1) / 3))

    def slope_ok_int(self, t, lo23=True):
        """2/3 <= slope(t/M) <= 1 exactly, t integer"""
        M = self.M
        if self.q == '3/2':   # slope^2 = 9 t/(4M)
            return 4 * 4 * M <= 81 * t and 9 * t <= 4 * M
        # slope^3 = 8M/(27 t)
        return 8 * M <= 27 * t and 27 * t <= 27 * M

    def K_ok(self, K, t):
        """K*slope(t/M) <= K-1 exactly (t integer, K >= 1)"""
        if K < 1:
            return False
        M = self.M
        if self.q == '3/2':
            return 9 * K * K * t <= 4 * (K - 1) ** 2 * M
        return 8 * K ** 3 * M <= 27 * (K - 1) ** 3 * t

    def Kmin(self, t):
        s = self.slope(t)
        if s >= 1:
            return None
        K = max(1, int(1 / (1 - s)) - 2)
        while not self.K_ok(K, t):
            K += 1
            if K > 10 ** 9:
                return None
        return K


def depth(a):
    return TH * (1 + 1 / a) + Dec(1) / 100


def note(m):
    if m < MIN_MARGIN[0]:
        MIN_MARGIN[0] = m


def offsets(g, x):
    """valid Long offsets of the unit at integer x: list of (lo, floor G(lo))"""
    out = []
    n0 = g.floorG_int(x)
    d = depth(g.slope(x))
    m1 = (n0 + 1) - g.G(x + d)
    note(abs(m1))
    if d <= 1 and m1 >= 0:
        out.append((Dec(x), n0))
    n = n0 + 1
    xc = g.Ginv(n)
    s = xc - x
    if 0 < s <= 1:
        dc = depth(g.slope(xc))
        m2 = 1 - (s + dc)
        m3 = (n + 1) - g.G(xc + dc)
        note(abs(m2)); note(abs(m3))
        if m2 >= 0 and m3 >= 0:
            out.append((xc, n))
    # a second crossing inside one unit is impossible when slope <= 1 except at exact ties
    assert not (g.G_le_int(x + 1, n0 + 2) is False)
    return out


def runs(g, P):
    """maximal covered cuts [u, v) of parent P: list of (Q, u, v, units) with units[r] = offsets"""
    b = g.b
    res = []
    cur = None
    for r in range(b):
        x = b * P + r
        ok = g.slope_ok_int(x) and g.slope_ok_int(x + 1)
        Q = g.floorG_int(x) // b if ok else None
        if ok and not g.G_le_int(x + 1, b * Q + b):
            ok = False
        if not ok:
            if cur:
                res.append(cur)
            cur = None
            continue
        if cur and cur[0] == Q and cur[2] == r:
            cur[2] = r + 1
            cur[3][r] = offsets(g, x)
        else:
            if cur:
                res.append(cur)
            cur = [Q, r, r + 1, {r: offsets(g, x)}]
    if cur:
        res.append(cur)
    return res


def main():
    b, B = int(sys.argv[1]), int(sys.argv[2])
    Pstep = int(sys.argv[3]) if len(sys.argv) > 3 else 1
    rng = random.Random(370 + b + B)
    assert b * B >= 10000 and b <= B
    for q in ('3/2', '2/3'):
        g = Grid(q, b, B)
        stats = dict(cuts=0, units=0, longs=0, two_choices=0, repeats=0, pairs=0, windows=0,
                     worst_ratio=Dec(0), eqK=0, m2_fail=0, m4_fail=0, loss_checks=0,
                     loss_tight=0, inj_fail=0, m6_fail=0, m6_tested=0, maxrep=0, local_applicable=0)
        worst = None
        m2_example = m4_example = m6_example = None
        P0 = -(-B // 8)
        for P in range(P0, B, Pstep):   # Row: B/8 <= P, P + 1 <= B
            for Q, u, v, units in runs(g, P):
                stats['cuts'] += 1
                stats['units'] += v - u
                labels = {}
                for r, offs in units.items():
                    if offs:
                        stats['longs'] += 1
                        if len(offs) > 1:
                            stats['two_choices'] += 1
                        labels[r] = sorted(set(n - b * Q for lo, n in offs))
                R = [r for r in sorted(labels) if r in labels[r]]
                stats['repeats'] += len(R)
                stats['maxrep'] = max(stats['maxrep'], len(R))
                # label injectivity (imported `injective`), every choice: max label of r < min label of r'
                ks = sorted(labels)
                for r1, r2 in zip(ks, ks[1:]):
                    if max(labels[r1]) >= min(labels[r2]):
                        stats['inj_fail'] += 1
                # distance and repeat_count on every sub-cut [i, j+1] with i, j repeats
                for ai, i in enumerate(R):
                    for aj in range(ai, len(R)):
                        j = R[aj]
                        cnt = aj - ai + 1
                        tmax = b * P + (j + 1 if q == '3/2' else i)   # where the slope is largest
                        tmin = b * P + (i if q == '3/2' else j + 1)   # where it is smallest
                        K = g.Kmin(tmax)
                        stats['windows'] += 1
                        # M2: Away only at the point of smallest slope (one end of the cut)
                        K2 = g.Kmin(tmin)
                        if K2 is not None and cnt > K2:
                            stats['m2_fail'] += 1
                            if m2_example is None:
                                m2_example = (P, Q, i, j, cnt, K2, K)
                        if K is None:
                            continue
                        if j > i:
                            stats['pairs'] += 1
                            assert j < i + K, (q, P, Q, i, j, K)
                        assert cnt <= K, (q, P, Q, i, j, K, cnt)
                        ratio = Dec(cnt) / K
                        if ratio > stats['worst_ratio']:
                            stats['worst_ratio'] = ratio
                            worst = (P, Q, i, j, cnt, K)
                        if cnt == K:
                            stats['eqK'] += 1
                # loss: every choice policy, random D and H; and M4 (2#H -> #H)
                Kcut = g.Kmin(b * P + (v if q == '3/2' else u))
                if Kcut is None:
                    continue
                for trial in range(6):
                    choice = {r: rng.choice(labels[r]) for r in labels}
                    if trial == 0:
                        choice = {r: labels[r][0] for r in labels}
                    if trial == 1:
                        choice = {r: labels[r][-1] for r in labels}
                    Dset = set() if trial < 2 else set(rng.sample(range(b), rng.randint(0, (3 * b) // 10)))
                    both = [r for r in sorted(choice) if r not in Dset and choice[r] not in Dset]
                    if trial == 3 and both:
                        idx = set(both)
                        H = set(choice[r] for r in both) & idx
                    elif trial == 4:
                        H = set(rng.sample(range(b), rng.randint(0, 12)))
                    else:
                        H = set(rng.sample(range(b), rng.randint(0, 3)))
                    rep = [r for r in both if choice[r] == r]
                    assert len(rep) <= Kcut
                    fresh = [r for r in both if choice[r] != r and r not in H and choice[r] not in H]
                    stats['loss_checks'] += 1
                    assert len(both) <= len(fresh) + Kcut + 2 * len(H)
                    if len(both) == len(fresh) + Kcut + 2 * len(H):
                        stats['loss_tight'] += 1
                    # local_count: 1000(K + 2#H) <= b and 6b <= 1000 #both  =>  5b <= 1000 #fresh
                    if 1000 * (Kcut + 2 * len(H)) <= b and 6 * b <= 1000 * len(both):
                        stats['local_applicable'] += 1
                        assert 5 * b <= 1000 * len(fresh)
                    if len(both) > len(fresh) + Kcut + len(H):
                        stats['m4_fail'] += 1
                        if m4_example is None:
                            m4_example = (P, Q, u, v, len(both), len(fresh), Kcut, len(H))
                # M6: away_of_anchor without the 16/B term; anchor at the segment end of least slope
                Bd = Dec(B)
                za = Dec(P) / Bd if q == '3/2' else Dec(P + 1) / Bd
                a = g.slope(za * g.Md)
                if Dec(2) / 3 <= a <= 1 and a < 1:
                    Ka = int(1 / (1 - a))          # largest K with K*a <= K-1
                    while Ka >= 1 and not (Ka * a <= Ka - 1):
                        Ka -= 1
                    if Ka >= 1:
                        stats['m6_tested'] += 1
                        if not g.K_ok(Ka, b * P + (v if q == '3/2' else u)):
                            stats['m6_fail'] += 1
                            if m6_example is None:
                                m6_example = (P, Q, u, v, str(a)[:22], Ka)
        print(f"b={b} B={B} q={q} Pstep={Pstep}")
        for k in ('cuts', 'units', 'longs', 'two_choices', 'repeats', 'maxrep', 'pairs', 'windows',
                  'eqK', 'inj_fail', 'loss_checks', 'loss_tight', 'm2_fail', 'm4_fail',
                  'm6_tested', 'm6_fail', 'local_applicable'):
            print(f"  {k} = {stats[k]}")
        print(f"  worst count/Kmin = {float(stats['worst_ratio']):.4f} at (P,Q,i,j,count,Kmin) = {worst}")
        print(f"  M2 example (P,Q,i,j,count,K_at_least_slope_end,K_true) = {m2_example}")
        print(f"  M4 example (P,Q,u,v,#both,#fresh,K,#H) = {m4_example}")
        print(f"  M6 example (P,Q,u,v,a_anchor,K) = {m6_example}")
    print(f"smallest decision margin = {MIN_MARGIN[0]:.3e}")


if __name__ == "__main__":
    main()
