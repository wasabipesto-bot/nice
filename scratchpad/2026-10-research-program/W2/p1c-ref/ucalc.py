"""Referee's own evaluation of U_k(b) of Theorem 5 (W2/P1-COMPOSITE.md 5.2), exact rationals.
Written from the report's definitions only (not from W2/p1c/ubound.py).
  naive(b,k):  sum over every class v = (v_p) explicitly.
  fact(b,k):   same quantity via cumulative products over primes (fast), used for the scan.
Commands:
  python3 ucalc.py cmp B1 B2          naive == fact for B1<=b<=B2, 2<=k<=b//2 (small b only)
  python3 ucalc.py scan B1 B2 OUT     exact max of U_k/(T1*prod(b-2i)) over 2<=k<=L, writes OUT
  python3 ucalc.py at b k             prints U_k exactly and the ratio
"""
import sys
from fractions import Fraction as Fr
from itertools import product


def factor(n):
    f = {}
    p = 2
    while p * p <= n:
        while n % p == 0:
            f[p] = f.get(p, 0) + 1
            n //= p
        p += 1
    if n > 1:
        f[n] = f.get(n, 0) + 1
    return f


def T1(b):
    return sum(1 for r in range(b) if (r * r * (r - 1)) % b != 0)


def local(p, a, k):
    """per value w of v_p: (mu, d, t_p)."""
    dl = 1 if p == 2 else 0
    out = []
    for w in range(a * k + 1):
        mu = (Fr(1) - Fr(1, p)) * Fr(1, p ** w) if w < a * k else Fr(1, p ** (a * k))
        if w == 0:
            d = Fr(1, p ** a) / (Fr(1) - Fr(1, p))
        else:
            d = Fr(1) if 2 * w >= a else Fr(0)
        tp = -(-(2 * w + 1 + 2 * dl) // a)  # ceil
        out.append((w, mu, d, tp))
    return out


_pic = {}


def Pi(b, k, s, sg):
    key = (b, k, sg)
    if key not in _pic:
        # suffix products: L[s] = prod_{i=s}^{k-1} (b-(2i-sg))/b as (numerator int, b^(k-s))
        nums = [1] * (k + 2)
        for i in range(k - 1, 0, -1):
            nums[i] = nums[i + 1] * (b - (2 * i - sg))
        _pic.clear()
        _pic[key] = nums
    nums = _pic[key]
    if s >= k:
        return Fr(1)
    return Fr(nums[s], b ** (k - s))


def special_unit(b):
    return (b % 2 == 1) or (b % 3 != 0)


def naive(b, k):
    f = factor(b)
    ps = sorted(f)
    locs = [local(p, f[p], k) for p in ps]
    U = Fr(0)
    for combo in product(*locs):
        mu = Fr(1); dprod = Fr(1); t = 0
        v = {}
        for p, (w, m, d, tp) in zip(ps, combo):
            mu *= m; dprod *= d; t = max(t, tp); v[p] = w
        P1 = 1 - dprod
        if all(w == 0 for w in v.values()) and special_unit(b):
            s, sg = 1, 0
        else:
            sg = 1 if (b % 2 == 0 and v[2] == 0) else 0
            s = t if sg == 0 else max(t, 2)
        U += mu * P1 * Pi(b, k, s, sg)
    return U * b ** k


def fact(b, k):
    """U_k/b^k = sum_v mu*(1-prod d)*Pi(s(v),sigma(v)).
    Split on sigma (v_2 = 0 or not, b even); within a split, s = max over p of t_p (and >=2 if sigma=1).
    Cum(m) = prod_p sum_{w: t_p(w) <= m} mu_p(w)*x_p(w), x = 1 or d. Mass at max exactly m = Cum(m)-Cum(m-1).
    The special unit class v=0 is removed from its group and added back with s=1, sigma=0."""
    f = factor(b)
    ps = sorted(f)
    locs = {p: local(p, f[p], k) for p in ps}
    even = b % 2 == 0
    groups = []  # list of (sigma, restricted local lists)
    if even:
        g0 = {p: (locs[p] if p != 2 else [x for x in locs[2] if x[0] == 0]) for p in ps}
        g1 = {p: (locs[p] if p != 2 else [x for x in locs[2] if x[0] >= 1]) for p in ps}
        groups = [(1, g0), (0, g1)]
    else:
        groups = [(0, locs)]
    maxt = max(x[3] for p in ps for x in locs[p])
    U = Fr(0)
    for sg, g in groups:
        def cum(m, use_d):
            r = Fr(1)
            for p in ps:
                r *= sum((x[1] * (x[2] if use_d else 1) for x in g[p] if x[3] <= m), Fr(0))
            return r
        prev_a = Fr(0); prev_d = Fr(0)
        for m in range(0, maxt + 1):
            ca, cd = cum(m, False), cum(m, True)
            mass = (ca - prev_a) - (cd - prev_d)  # sum mu*(1-prod d) over classes with max t_p == m
            prev_a, prev_d = ca, cd
            if mass == 0:
                continue
            s = m if sg == 0 else max(m, 2)
            s = min(s, k) if s >= k else s
            U += mass * Pi(b, k, s, sg)
    if special_unit(b):
        # the class v=0: it was counted above with its formula s; replace by s=1, sigma=0
        mu0 = Fr(1); d0 = Fr(1); t0 = 0
        for p in ps:
            w, m, d, tp = locs[p][0]
            mu0 *= m; d0 *= d; t0 = max(t0, tp)
        sg0 = 1 if even else 0
        s0 = t0 if sg0 == 0 else max(t0, 2)
        U += mu0 * (1 - d0) * (Pi(b, k, 1, 0) - Pi(b, k, s0, sg0))
    return U * b ** k


def ratio(b, k, U=None):
    if U is None:
        U = fact(b, k)
    den = T1(b)
    for i in range(1, k):
        den *= b - 2 * i
    return U / den


if __name__ == "__main__":
    cmd = sys.argv[1]
    if cmd == "cmp":
        B1, B2 = int(sys.argv[2]), int(sys.argv[3])
        bad = 0; n = 0
        for b in range(B1, B2 + 1):
            for k in range(2, b // 2 + 1):
                a, c = naive(b, k), fact(b, k)
                n += 1
                if a != c:
                    bad += 1
                    print("MISMATCH", b, k, a, c)
        print("cmp pairs", n, "mismatches", bad)
    elif cmd == "at":
        b, k = int(sys.argv[2]), int(sys.argv[3])
        U = fact(b, k)
        print("U", b, k, U, float(U), "ratio", float(ratio(b, k, U)))
    elif cmd == "scan":
        B1, B2, out = int(sys.argv[2]), int(sys.argv[3]), sys.argv[4]
        best = (Fr(0), 0, 0)
        with open(out, "w") as fh:
            for b in range(B1, B2 + 1):
                L = (b + 3) // 5
                mb = (Fr(0), 0)
                for k in range(2, L + 1):
                    r = ratio(b, k)
                    if r > mb[0]:
                        mb = (r, k)
                    if r > best[0]:
                        best = (r, b, k)
                if L >= 2:
                    fh.write("%d %d %.9f\n" % (b, mb[1], float(mb[0])))
            fh.write("MAX %s at b=%d k=%d ; exact = %s\n" % (float(best[0]), best[1], best[2], best[0]))
        print("MAX", float(best[0]), best[1], best[2])


def fact2(b, k):
    """Integer version of fact(): weights scaled by p^(a k) per prime, so class masses are integers / b^k."""
    f = factor(b)
    ps = sorted(f)
    even = b % 2 == 0
    loc = {}
    for p in ps:
        a = f[p]; dl = 1 if p == 2 else 0
        rows = []
        for w in range(a * k + 1):
            M = (p - 1) * p ** (a * k - w - 1) if w < a * k else 1
            Md = p ** (a * k - a) if w == 0 else (M if 2 * w >= a else 0)
            tp = -(-(2 * w + 1 + 2 * dl) // a)
            rows.append((w, M, Md, tp))
        loc[p] = rows
    maxt = max(r[3] for p in ps for r in loc[p])
    nums = {}
    for sg in (0, 1):
        n = [1] * (k + 2)
        for i in range(k - 1, 0, -1):
            n[i] = n[i + 1] * (b - (2 * i - sg))
        nums[sg] = n

    def PiI(s, sg):  # returns numerator scaled to denominator b^(k-1)
        if s >= k:
            return b ** (k - 1)
        return nums[sg][s] * b ** (s - 1)
    total = 0  # sum of mass_int * Pi * b^(k-1)
    groups = []
    if even:
        groups = [(1, lambda p, w: p != 2 or w == 0), (0, lambda p, w: p != 2 or w >= 1)]
    else:
        groups = [(0, lambda p, w: True)]
    for sg, keep in groups:
        # cumulative per prime indexed by m
        cumA = {}; cumD = {}
        for p in ps:
            A = [0] * (maxt + 1); D = [0] * (maxt + 1)
            for (w, M, Md, tp) in loc[p]:
                if keep(p, w):
                    A[tp] += M; D[tp] += Md
            for m in range(1, maxt + 1):
                A[m] += A[m - 1]; D[m] += D[m - 1]
            cumA[p] = A; cumD[p] = D
        pa = pd = 0
        for m in range(0, maxt + 1):
            ca = 1; cd = 1
            for p in ps:
                ca *= cumA[p][m]; cd *= cumD[p][m]
            mass = (ca - pa) - (cd - pd)
            pa, pd = ca, cd
            if mass:
                s = m if sg == 0 else max(m, 2)
                total += mass * PiI(s, sg)
    if special_unit(b):
        mu0 = 1; d0 = 1; t0 = 0
        for p in ps:
            w, M, Md, tp = loc[p][0]
            mu0 *= M; d0 *= Md; t0 = max(t0, tp)
        sg0 = 1 if even else 0
        s0 = t0 if sg0 == 0 else max(t0, 2)
        total += (mu0 - d0) * (PiI(1, 0) - PiI(s0, sg0))
    # U_k = b^k * sum mass/b^k * Pi = total / b^(k-1)
    return Fr(total, b ** (k - 1))


def scan2(B1, B2, out):
    best = (Fr(0), 0, 0)
    with open(out, "w") as fh:
        for b in range(B1, B2 + 1):
            L = (b + 3) // 5
            t1 = T1(b)
            mb = (Fr(0), 0)
            den = t1
            for k in range(2, L + 1):
                den *= b - 2 * (k - 1)
                r = fact2(b, k) / den
                if r > mb[0]:
                    mb = (r, k)
                if r > best[0]:
                    best = (r, b, k)
            if L >= 2:
                fh.write("%d %d %.9f\n" % (b, mb[1], float(mb[0])))
        fh.write("MAX %.12f at b=%d k=%d ; exact = %s\n" % (float(best[0]), best[1], best[2], best[0]))
    print("MAX", float(best[0]), best[1], best[2])


if __name__ == "__main__" and sys.argv[1] == "cmp2":
    B1, B2 = int(sys.argv[2]), int(sys.argv[3]); bad = 0; n = 0
    for b in range(B1, B2 + 1):
        for k in range(2, b // 2 + 1):
            n += 1
            if fact(b, k) != fact2(b, k):
                bad += 1; print("MISMATCH", b, k)
    print("cmp2 pairs", n, "mismatches", bad)
if __name__ == "__main__" and sys.argv[1] == "scan2":
    scan2(int(sys.argv[2]), int(sys.argv[3]), sys.argv[4])
