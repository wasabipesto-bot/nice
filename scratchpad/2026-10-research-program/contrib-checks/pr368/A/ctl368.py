"""Referee A, pull request 368: the controls that NOTES.md reports for check.py, recomputed with own code.

Sampling rule of the contributed control (read, not run): b = B = 216, m = b^2; fast units k with
m*lo^f <= k < floor(m*hi^f) (f = 2: t in [1/2, 2/3], q = 3/2; f = 3: t in [2/3, 199/200], q = 2/3);
l = floor G(k); P = k div b, Q = l div b; skip if 8*min(P, Q) < b or G(k+1) > b(Q+1);
count an integral start if G(k) = l; witness "first" if G(k + 19/25) <= l+1 (label l), else "later" if
G(k + 6/25) >= l+1 (label l+1); masks: empty, {0}, [0, b/4), multiples of 4, all; rejected = sampled
(r, t) with r not in D, t in D; missed = rejected whose slow unit [bQ+t, bQ+t+1] is not inside
[G(first sampled k of the row), G(last sampled k + 1)].  All decisions exact (integers).
"""
from fractions import Fraction as Fr
from math import ceil, floor


def control(f, lo, hi, b=216):
    m = b * b

    def ge(x, y):  # G(x) >= y, G(x) = m (x/m)^(f'/f) with slow power 3 (f=2) or 2 (f=3)
        x, y = Fr(x), Fr(y)
        if f == 2:  # G = m (x/m)^(3/2): G >= y iff x^3 >= m y^2
            return x ** 3 >= m * y ** 2
        return m * x ** 2 >= y ** 3  # G = m (x/m)^(2/3)

    def eq(x, y):
        x, y = Fr(x), Fr(y)
        return x ** 3 == m * y ** 2 if f == 2 else m * x ** 2 == y ** 3

    def le(x, y):
        return eq(x, y) or not ge(x, y)

    def flo(x):
        n = int(m * (x / m) ** (1.5 if f == 2 else 2 / 3))
        n = max(n - 2, 0)
        while ge(x, n + 1):
            n += 1
        while n > 0 and not ge(x, n):
            n -= 1
        return n

    rows = {}
    ties = first = later = 0
    k0 = ceil(m * lo ** f)
    k1 = floor(m * hi ** f)
    for k in range(k0, k1):
        l = flo(k)
        P, r = divmod(k, b)
        Q = l // b
        if 8 * min(P, Q) < b or not le(k + 1, b * (Q + 1)):
            continue
        ties += eq(k, l)
        if le(k + Fr(19, 25), l + 1):
            first += 1
            L = l
        elif ge(k + Fr(6, 25), l + 1):
            assert le(k + 1, l + 2)
            later += 1
            L = l + 1
        else:
            continue
        t = L - b * Q
        assert 0 <= t < b
        rows.setdefault((P, Q), []).append((r, t))
    checks = rejected = missed = dup = 0
    for (P, Q), pr in rows.items():
        for (r, t), (r2, t2) in zip(pr, pr[1:]):
            assert r < r2 and t < t2
        D_list = [set(), {0}, set(range(b // 4)), set(range(0, b, 4)), set(range(b))]
        for D in D_list:
            checks += 1
            lost = [(r, t) for r, t in pr if r not in D and t in D]
            dup += len(lost) - len({t for _, t in lost})
            rejected += len(lost)
            ka, kb = b * P + pr[0][0], b * P + pr[-1][0]
            for r, t in lost:
                inside = le(ka, b * Q + t) and ge(kb + 1, b * Q + t + 1)
                missed += not inside
    return dict(units=k1 - k0, first=first, later=later, witnesses=first + later, ties=ties,
                rows=len(rows), checks=checks, rejected=rejected, duplicates=dup, missed=missed)


if __name__ == "__main__":
    a = control(2, Fr(1, 2), Fr(2, 3))
    c = control(3, Fr(2, 3), Fr(199, 200))
    print("square-fast (q = 3/2):", a)
    print("cube-fast   (q = 2/3):", c)
    print("totals: witnesses %d + %d, integral starts %d, combinations %d, rejected %d, missed %d and %d"
          % (a["witnesses"], c["witnesses"], a["ties"] + c["ties"], a["checks"] + c["checks"],
             a["rejected"] + c["rejected"], a["missed"], c["missed"]))
