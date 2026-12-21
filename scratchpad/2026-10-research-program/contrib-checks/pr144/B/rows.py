"""Referee B, PR 144. Exact tests at real rows (own code, standard library only).

For random real (m, x, Z, eps) of the ordinary kind (16e6 <= m < 1e9, unit x, h = m/gcd(m, x-Z) in the
ordinary caps, h not dividing x+Z), from the definitions in unit-residuals/PROOF.md section 2:
  T1  the identities delta, sigma, (7) exactly (Fractions), and the error bounds E/M, F/M;
  T2  the increments of V/h^3 and Y/(D h^3) along k -> k + eps*h against A/h, B/h (mod 1);
  T3  arc soundness: for every valid start r and carry i, every n < 160, and a band (lo, T, start, stop)
      containing the row, "q in good arc and p not in bad arc" must imply condition (1) at k_n exactly;
  T4  direct collision: does some n < 160 satisfy (1) at k_n with the chosen (r, i)?  Recorded per row.
Output: one line per (row, eps, r, i) with the key and the T4 result, and a summary.
Usage: python3 rows.py SEED COUNT [mode]   mode: rand | edge
"""
import sys
from fractions import Fraction as Fr
from math import gcd
from random import Random

M = 16_000_000
TOP = 10**9


def frac(q):
    return q - (q.numerator // q.denominator)


def in_arc(x, start, length):
    """x, start real (Fractions) mod 1; half-open arc [start, start+length)."""
    return frac(x - start) < length


def in_closed_arc(x, start, width):
    return frac(x - start) <= width


class Row:
    def __init__(s, Z, h, a, N):
        s.Z, s.h, s.a, s.N = Z, h, a, N
        s.m = m = h * N
        s.b = m + 1
        s.x = x = Z + a * N
        s.z = abs(Z)
        s.D = D = Z * Z
        s.X = X = x ** 3
        assert gcd(x, m) == 1 and 1 <= x < m
        assert m // gcd(m, x - Z) == h and gcd(a, h) == 1
        s.R = pow(x * x, -1, m)
        u, rem = divmod(D * s.R - 1, N)
        assert rem == 0
        s.u = u
        s.c, r1 = divmod(x * x - D, N)
        s.e, r2 = divmod(X - Z ** 3, N)
        s.psi, r3 = divmod(s.e - 3 * D * a, N)
        assert r1 == r2 == r3 == 0
        assert s.c == a * (x + Z) and s.psi == a * a * (x + 2 * Z) and s.e == a * (x * x + Z * x + Z * Z)
        assert (s.c + u * x * x) % (D * h) == 0
        G = h * (h - 1) // 2
        s.G = G
        s.g = gcd(s.e, h)
        s.Arow = (a * a * (x + 2 * Z) + G * s.e) % h
        s.Brow = (-a * a * (2 * x + Z) * pow(x * x, -1, h) + G * a) % h
        s.sgn = 1 if Z > 0 else -1
        s.key = (h, s.z, (s.sgn * s.Arow) % h, (s.sgn * s.Brow) % h, s.g)

    def quantities(s, k, eps, i):
        h, a, X, c, e, psi, u = s.h, s.a, s.X, s.c, s.e, s.psi, s.u
        C = k * (k - 1) // 2
        P = h * e * k + psi - eps * c * h
        V = h * h * e * C + h * psi * k + a ** 3 + eps * c * h * h
        j = X * C + P // (h * h) + i
        Y = V - eps * (c * h * h + a * a * h) + u * j * h * h
        tau = Fr(P % (h * h), h * h)
        return C, P, V, j, Y, tau

    def cond1(s, k, eps, j):
        """Condition (1) of unit-residuals exactly; returns (ok, margins)."""
        m, X, x = s.m, s.X, s.x
        C = k * (k - 1) // 2
        m3 = m ** 3
        num = X * (C * m * m + k * m + 1)              # F * m^2
        zN = (num + eps * x * x * m * m) % m3          # z = zN/m^3
        tN = num - eps * x * x * m - j * m * m         # t = tN/m^2
        addr = (s.R * j) % m
        c_ok = zN * s.b > m3 and (m3 - zN) * s.b > m3
        t_ok = 0 < zN + m * tN < m3
        a_ok = 7 <= addr and 10 * (addr + 7) <= m
        return c_ok and t_ok and a_ok, (zN, tN, addr)

    def exact_identities(s, k, eps, i):
        """T1: delta, sigma and (7) as exact reals; error bounds."""
        h, a, Z, D, m, X, x = s.h, s.a, s.Z, s.D, s.m, s.X, s.x
        C, P, V, j, Y, tau = s.quantities(k, eps, i)
        lam = Fr(1, m)
        F = X * (C + lam * k + lam * lam)
        A = F - eps * Fr(x * x, m)
        zreal = F / m + eps * Fr(x * x, m)
        t = A - j
        delta = zreal - Fr(V, h ** 3)
        dform = ((Z ** 3 * C + Fr(3 * D * a * k, h) + Fr(3 * Z * a * a, h * h) + eps * D) * lam
                 + (Z ** 3 * k + Fr(3 * D * a, h)) * lam ** 2 + Z ** 3 * lam ** 3)
        sigma = t - (tau - i)
        sform = (Z ** 3 * k + Fr(3 * D * a, h) - eps * D) * lam + Z ** 3 * lam * lam
        lhs = Fr(s.R * j, m)
        rhs = (Fr(Y, h ** 3) + delta - eps * D * lam - eps * (Fr(2 * Z * a, h) + D * lam) * lam - t * lam) / D
        bk = abs(k)
        Eb = 3 * D * bk + 3 * s.z + D + 1
        Fb = s.z ** 3 * bk + 4 * D + 1
        ok = (delta == dform and sigma == sform and lhs == rhs
              and abs(delta - Z ** 3 * C * lam) <= Fr(Eb, M) and abs(sigma) <= Fr(Fb, M))
        # address error beyond delta when |t| < 1
        if abs(t) < 1:
            extra = abs(lhs * D - Fr(Y, h ** 3) - delta)
            ok = ok and extra <= Fr(D + 2 * s.z + 2, M)
        return ok


def make_row(rng, mode):
    while True:
        Z = rng.choice([1, -1, 2, -2])
        z = abs(Z)
        h = rng.randint(10, 100) if z == 1 else rng.randint(2, 64)
        lo_N, hi_N = -(-M // h), (TOP - 1) // h
        if mode == "edge":
            r = rng.random()
            if r < 0.3:
                N = lo_N + rng.randrange(50)
            elif r < 0.6:
                N = hi_N - rng.randrange(50)
            else:
                N = rng.randint(lo_N, hi_N)
        else:
            N = rng.randint(lo_N, hi_N)
        a = rng.randrange(1, h)
        if gcd(a, h) != 1:
            continue
        x = Z + a * N
        if gcd(x, h * N) != 1:
            continue
        if h > 1 and (x + Z) % h == 0:
            continue     # old program's skipped rows (C12.65 (a)), not claimed here
        return Row(Z, h, a, N)


def starts(row, eps):
    """All (r, i) with r in [2, h/g+1] and |tau - i| <= g/(2h)."""
    out = []
    h, g = row.h, row.g
    for r in range(2, h // g + 2):
        tau = row.quantities(eps * r, eps, 0)[5]
        for i in (0, 1):
            if abs(tau - i) <= Fr(g, 2 * h):
                out.append((r, i))
    return out


def arcs(row, d, n, lo, T, start, stop):
    """Own derivation of the two arcs for term n (reflected coordinates)."""
    h, z, D, g = row.h, row.z, row.D, row.g
    an, bn = n * h + start, n * h + stop
    l = Fr(z ** 3 * an * (an - 1) * lo, 2 * M * T)
    up = Fr(z ** 3 * bn * (bn + 1) * (lo + 1), 2 * M * T)
    Eb = 3 * D * bn + 3 * z + D + 1
    Fb = z ** 3 * bn + 4 * D + 1
    H = Fr(Eb + 50, D * M)
    K = Fr(Eb + Fb + 2, M)
    Bk = row.Brow   # the row's own increments; reflected phase law q_n = q + d*n*B/h (verified in T2)
    Ak = row.Arow
    gstart = -Fr(d * n * Bk, h) - l / D + H
    glen = Fr(1, 10) - (up - l) / D - 2 * H
    bstart = -Fr(d * n * Ak, h) - up - K
    bwidth = Fr(g, 2 * h) + (up - l) + 2 * K
    return gstart, glen, bstart, bwidth, l, up


def main():
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    mode = sys.argv[3] if len(sys.argv) > 3 else "rand"
    rng = Random(seed)
    st = dict(rows=0, ident=0, ident_fail=0, incr=0, incr_fail=0, starts=0, arc_terms=0, arc_safe=0,
              arc_unsound=0, direct_hit=0, direct_miss=0, nostart=0, drift_fail=0)
    minmarg = None
    for _ in range(count):
        row = make_row(rng, mode)
        st["rows"] += 1
        for eps in (1, -1):
            d = row.sgn * eps
            # T1 at a few k
            for k in (eps * 2, eps * rng.randint(2, 16001), eps * 16001):
                for i in (0, 1):
                    st["ident"] += 1
                    if not row.exact_identities(k, eps, i):
                        st["ident_fail"] += 1
                        print("IDENT-FAIL", row.Z, row.h, row.a, row.N, eps, k, i)
            sts = starts(row, eps)
            if not sts:
                st["nostart"] += 1
                print("NOSTART", row.Z, row.h, row.a, row.N, eps)
            for (r, i) in sts:
                st["starts"] += 1
                k0 = eps * r
                _, P0, V0, j0, Y0, tau = row.quantities(k0, eps, i)
                w = row.sgn * (tau - i)
                p = frac(row.sgn * Fr(V0, row.h ** 3) + max(w, 0))
                q = frac(row.sgn * Fr(Y0, row.D * row.h ** 3) + (Fr(1, 10) if row.sgn < 0 else 0))
                # band containing the row
                T = rng.choice([1, 2, 4, 8, 16, 32, 64, 128])
                lo = (T * M) // row.m
                hg = row.h // row.g + 1
                if rng.random() < 0.5:
                    start, stop = 2, hg
                else:
                    start, stop = rng.randint(2, r), rng.randint(r, hg)
                hit = None
                for n in range(160):
                    k = eps * (r + n * row.h)
                    C, P, V, j, Y, tau_n = row.quantities(k, eps, i)
                    # T2: phase law, exact
                    st["incr"] += 1
                    ok2 = (P - P0) % (row.h ** 2) == 0
                    pn_true = frac(row.sgn * Fr(V, row.h ** 3) + max(w, 0))
                    qn_true = frac(row.sgn * Fr(Y, row.D * row.h ** 3) + (Fr(1, 10) if row.sgn < 0 else 0))
                    gs, gl, bs, bw, l, up = arcs(row, d, n, lo, T, start, stop)
                    Ak, Bk = row.Arow, row.Brow
                    ok2 = ok2 and frac(pn_true - p - Fr(d * n * Ak, row.h)) == 0
                    ok2 = ok2 and frac(qn_true - q - Fr(d * n * Bk, row.h)) == 0
                    if not ok2:
                        st["incr_fail"] += 1
                        print("INCR-FAIL", row.Z, row.h, row.a, row.N, eps, r, i, n)
                    # drift inside [l, up]
                    drift = row.z ** 3 * Fr(C, row.m)
                    if not (l <= drift <= up):
                        st["drift_fail"] += 1
                        print("DRIFT-FAIL", row.Z, row.h, row.a, row.N, eps, r, n, lo, T, start, stop)
                    ok1, (zN, tN, addr) = row.cond1(k, eps, j)
                    if ok1 and hit is None:
                        hit = n
                    # T3: arc soundness
                    st["arc_terms"] += 1
                    if gl > 0 and bw < 1:
                        safe = in_arc(q, gs, gl) and not in_closed_arc(p, bs, bw)
                        if safe:
                            st["arc_safe"] += 1
                            if not ok1:
                                st["arc_unsound"] += 1
                                print("ARC-UNSOUND", row.Z, row.h, row.a, row.N, eps, r, i, n, lo, T, start, stop)
                            else:
                                m3 = row.m ** 3
                                mg = min(Fr(min(zN, m3 - zN), m3), Fr(min(zN + row.m * tN, m3 - zN - row.m * tN), m3),
                                         Fr(min(addr - 7, row.m // 10 - 7 - addr), row.m))
                                if minmarg is None or mg < minmarg[0]:
                                    minmarg = (mg, row.Z, row.h, row.a, row.N, eps, r, i, n)
                if hit is None:
                    st["direct_miss"] += 1
                else:
                    st["direct_hit"] += 1
                print("ROW", *row.key, row.Z, row.h, row.a, row.N, eps, d, r, i, -1 if hit is None else hit)
    print("SUMMARY", st)
    if minmarg:
        print("MINMARGIN", float(minmarg[0]), "m*margin", float(minmarg[0] * row.m), minmarg[1:])


if __name__ == "__main__":
    main()
