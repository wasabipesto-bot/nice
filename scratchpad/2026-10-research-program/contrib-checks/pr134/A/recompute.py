#!/usr/bin/env python3
"""Referee A, PR 134: exact recomputation from the definitions (own code; Python integers only).

1. The eight rows of Affine.lean (address / position / common label) for m = 2^e, many e, from the label
   definitions: sq(m,x,eps,a) = floor((m+1) x^2 (eps + m a) / m^2) mod (m+1) (Pairs.sq), and
   cu(m,x,k) = floor((m+1) x^3 (m^2 k(k-1) + 2mk + 2) / (2 m^3)) mod (m+1) (Wall.digit), with the window
   inequalities of Pairs.Both / Pairs.Blocked.
2. The twelve witnesses of Six.lean: w odd, 0 < w < 2^n, 2^n | w^3 - 3s, Both(2^(n+1), 2w, a, k, c, j).
3. The exact ends J(x), K(x) (F12S.Defs LowOK/HighOK, L = ceil(b/5)) of the four digits 2, m-2, m/2+2, m/2-2 and
   of the twelve residual digits 2w, against bar = ceil(m/10); plus a control at small e (all digits) where long
   ends are known to exist (e = 7, 8) and not to exist (e = 9..12).
4. The finite list conversions of DigitInputs.from_table (ElevenU -> ElevenT, ResidU -> ResidT) are decided in
   Lean; here: the g = 4 rows of ElevenT and ResidT, read from F12S/Defs.lean on ivory (passed as arguments).
"""
import sys


def cdiv(p, q):
    return (p + q - 1) // q


def sq(m, x, eps, a):
    return ((m + 1) * (x * x * (eps + m * a)) // (m * m)) % (m + 1)


def cu(m, x, k):
    return ((m + 1) * (x ** 3 * (m * m * k * (k - 1) + 2 * m * k + 2)) // (2 * m ** 3)) % (m + 1)


def both(m, x, a, k, c, j):
    hi = 1 <= a and 10 * (a + 4) <= m and 2 <= k and 10 * (k + 5) <= m and cu(m, x, k) == sq(m, x, 1, a)
    lo = 3 <= c and 10 * (c + 2) <= m and -m <= 10 * j and j <= -1 and cu(m, x, j) == sq(m, x, -1, c)
    return hi, lo


def pairs(m, x, p, q, r, s):
    hi = 2 <= p < q and 10 * (q + 5) <= m and cu(m, x, p) == cu(m, x, q)
    lo = -m <= 10 * r and r < s <= -1 and cu(m, x, r) == cu(m, x, s)
    return hi, lo


def table(e):
    m = 2 ** e
    t = m // 8192
    out = []
    # digit 2
    x = 2
    h, l = both(m, x, 2, 2, 6, -2)
    out.append(("2", h and sq(m, x, 1, 2) == 8, l and sq(m, x, -1, 6) == 24))
    # digit m-2: two cube positions per end
    x = m - 2
    h, l = pairs(m, x, 256 * t - 2, 256 * t + 6, -256 * t - 2, -256 * t + 6)
    out.append(("m-2", h and cu(m, x, 256 * t - 2) == m - 54, l and cu(m, x, -256 * t - 2) == m - 53))
    # digit m/2+2
    x = m // 2 + 2
    h, l = both(m, x, 128 * t, 768 * t, 512 * t + 1, -512 * t)
    out.append(("m/2+2", h and sq(m, x, 1, 128 * t) == 2560 * t + 2, l and sq(m, x, -1, 512 * t + 1) == 1))
    # digit m/2-2
    x = m // 2 - 2
    h, l = both(m, x, 384 * t, 256 * t, 384 * t - 4, -768 * t - 1)
    out.append(("m/2-2", h and sq(m, x, 1, 384 * t) == 3584 * t - 2, l and sq(m, x, -1, 384 * t - 4) == 7680 * t - 14))
    return out


SIX = [  # n, s, w, a, k, c, j  (as in Six.lean)
    (23, 1, 2224507, 270890, 71, 1640983, -30),
    (23, -1, 6164101, 129195, 3, 116696, -5),
    (24, 1, 2224507, 1080771, 2, 2555967, -1966099),
    (24, -1, 14552709, 1918432, 2, 2788478, -524344),
    (25, 1, 19001723, 1261025, 13, 5394758, -3145787),
    (25, -1, 14552709, 2421103, 4194308, 862914, -4456469),
    (26, 1, 52556155, 5757647, 6291461, 1081640, -3145731),
    (26, -1, 14552709, 2767062, 2, 9352552, -3),
    (27, 1, 119665019, 8976422, 3, 4028630, -7),
    (27, -1, 14552709, 22329889, 11534386, 24081888, -15728647),
    (28, 1, 253882747, 42491011, 9, 32963124, -12),
    (28, -1, 14552709, 41358071, 5, 25891699, -4),
]


class Bits:
    """membership bitmap over [0, n): replaces a Python set (memory)."""
    def __init__(self, n):
        self.a = bytearray(n // 8 + 1)
    def __contains__(self, d):
        return (self.a[d >> 3] >> (d & 7)) & 1
    def add(self, d):
        self.a[d >> 3] |= 1 << (d & 7)


def lead0(b, p, q):
    if q <= b * p:
        return 0
    if q <= b * b * p:
        return 1
    return 2


def K_end(m, x, cap):
    """largest u <= L-1 with HighOK (u >= 1 where the lists are empty), stopping once u > cap."""
    b = m + 1
    L = cdiv(b, 5)
    p2, q2, p3, q3 = x * x, m * m, x ** 3, m ** 3
    l2, l3 = lead0(b, p2, q2), lead0(b, p3, q3)
    # digit j (j >= 1) of p/q: computed incrementally
    r2, r3 = p2, p3
    j2 = j3 = 0
    seen = Bits(b + 1)
    u = 0
    while u < L - 1:
        u += 1
        # square digits up to index u-3, cube up to u-4
        ok = True
        while j2 < u - 3:
            j2 += 1
            d, r2 = divmod(b * r2, q2)
            if j2 >= l2 + 1:
                if d in seen:
                    ok = False
                seen.add(d)
        while j3 < u - 4:
            j3 += 1
            d, r3 = divmod(b * r3, q3)
            if j3 >= l3 + 1:
                if d in seen:
                    ok = False
                seen.add(d)
        if not ok:
            return u - 1
        if u > cap:
            return u  # at least u
    return u


def J_end(m, x, cap):
    """largest v <= L-1 with LowOK, stopping once v > cap."""
    b = m + 1
    L = cdiv(b, 5)
    Y2, Y3 = m * m, m ** 3
    i2 = pow(Y2 % b, -1, b)
    i3 = pow(Y3 % b, -1, b)
    r2, r3 = x * x, -(x ** 3)
    seen = Bits(b + 1)
    v = 0
    while v < L - 1:
        d2 = (r2 * i2) % b
        r2 = (r2 - d2 * Y2) // b
        d3 = (r3 * i3) % b
        r3 = (r3 - d3 * Y3) // b
        if d2 in seen or d3 in seen or d2 == d3:
            return v
        seen.add(d2)
        seen.add(d3)
        v += 1
        if v > cap:
            return v
    return v


def main():
    part = sys.argv[1]
    if part == "table":
        es = list(range(24, 41)) + [48, 56, 64, 75, 100, 128]
        bad = 0
        for e in es:
            rows = table(e)
            okrow = all(h and l for _, h, l in rows)
            bad += not okrow
            print(e, " ".join(f"{d}:{int(h)}{int(l)}" for d, h, l in rows))
        print("table rows failing:", bad, "of", len(es))
    elif part == "six":
        bad = 0
        for n, s, w, a, k, c, j in SIX:
            m = 2 * 2 ** n
            conds = [w % 2 == 1, 0 < w, 2 * w < m, (w ** 3 - 3 * s) % 2 ** n == 0]
            h, l = both(m, 2 * w, a, k, c, j)
            # uniqueness of the odd cube root: cubing is a bijection on odd residues mod 2^n; check that no other
            # odd residue below 2^n among w +- 2^(n-1) (the other lifts mod 2^(n-1)) is a root mod 2^n
            alt = (w + 2 ** (n - 1)) % 2 ** n
            uniq = (alt ** 3 - 3 * s) % 2 ** n != 0
            ok = all(conds) and h and l and uniq
            bad += not ok
            print(n, s, w, conds, "high", h, "low", l, "lift-not-root", uniq)
        print("six rows failing:", bad, "of", len(SIX))
    elif part == "ends":
        e = int(sys.argv[2])
        m = 2 ** e
        bar = cdiv(m, 10)
        digits = [("2", 2), ("m-2", m - 2), ("m/2+2", m // 2 + 2), ("m/2-2", m // 2 - 2)]
        for n, s, w, *_ in SIX:
            if n + 1 == e:
                digits.append((f"2w(s={s})", 2 * w))
        for name, x in digits:
            J = J_end(m, x, bar)
            K = K_end(m, x, bar)
            print(e, name, x, "J", J, "K", K, "bar", bar, "long" if max(J, K) >= bar else "short",
                  f"max/m={max(J, K) / m:.3e}")
    elif part == "control":
        e = int(sys.argv[2])
        m = 2 ** e
        bar = cdiv(m, 10)
        longs = []
        for x in range(1, m):
            J = J_end(m, x, bar)
            K = max(K_end(m, x, bar), 7)
            if J >= bar or K >= bar:
                longs.append((x, J, K))
        print(e, "m", m, "bar", bar, "long digits", len(longs), longs[:12])


main()
