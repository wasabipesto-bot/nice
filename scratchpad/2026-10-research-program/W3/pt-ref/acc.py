#!/usr/bin/env python3
# Referee's own evaluation of the accounting inequality (4.1)-(4.2) of W3/P1T-MIDDLE.md.
# Written from the definitions in the text (sections 2 and 4.1), not from the author's code.
#
#   margin(q, k) = Savings_k + n1(q)/(q-1) - Excess_k          (6 <= k <= q)
#
# Everything is exact except the number pi: rho(i) = G(q)/G(q-i) is a rational number (i even) or a rational
# multiple of pi (i odd), G(f) = Gamma(f/2+1)/Gamma(f/2+1/2), by G(0) = 1/sqrt(pi), G(f) G(f-1) = f/2.
#
# mode "encl":  rigorous enclosure [lo, hi] of every margin (integers scaled by 2^PREC, directed rounding;
#               pi enclosed by Machin's formula with exact rational partial sums).
# mode "exact": margin = alpha + beta*pi with exact Fractions alpha, beta; the sign is decided with the same
#               enclosure of pi.  (Slow for large q.)
#
# usage: acc.py encl QLO QHI [nou]      (nou: also the margin without the Lemma U term)
#        acc.py exact QLO QHI
import sys
from fractions import Fraction as F
from math import gcd

PREC = 400
S = 1 << PREC


def pi_enclosure(terms=120):
    # Machin: pi = 16 atan(1/5) - 4 atan(1/239); alternating series, partial sums bracket the value.
    def atan_inv(x, n):  # returns (lo, hi) for atan(1/x) with n and n+1 terms
        s = F(0)
        part = []
        for j in range(n + 2):
            s += F((-1) ** j, (2 * j + 1) * x ** (2 * j + 1))
            part.append(s)
        a, b_ = part[-2], part[-1]
        return (min(a, b_), max(a, b_))
    a5 = atan_inv(5, terms)
    a239 = atan_inv(239, terms)
    lo = 16 * a5[0] - 4 * a239[1]
    hi = 16 * a5[1] - 4 * a239[0]
    return lo, hi


PI_LO, PI_HI = pi_enclosure()
assert PI_LO < PI_HI and PI_HI - PI_LO < F(1, 10 ** 150)
assert F(314159265358979323846, 10 ** 20) < PI_LO and PI_HI < F(314159265358979323847, 10 ** 20)


def is_prime(n):
    if n < 2:
        return False
    i = 2
    while i * i <= n:
        if n % i == 0:
            return False
        i += 1
    return True


def order(lam, q):
    d = 1
    x = lam % q
    while x != 1:
        x = x * lam % q
        d += 1
    return d


def order_counts(q):
    # even node residues r0 = 2 sigma, sigma mod q not in {0, 1/2}; d = ord_q(3 sigma)
    cnt = {}
    inv2 = (q + 1) // 2
    for sigma in range(1, q):
        if sigma == inv2:
            continue
        d = order(3 * sigma % q, q)
        cnt[d] = cnt.get(d, 0) + 1
    assert sum(cnt.values()) == q - 2
    assert cnt.get(1, 0) == 1
    return cnt


def n1(q):
    b = 2 * q
    c = 0
    for r0 in range(1, b, 2):
        if r0 % q in (0, 1):
            continue
        if ((r0 * r0) // b) % 2 == 1:
            c += 1
    return c


def g_table(q):
    # G(f) = g[f] * pi^(-1/2) (f even), g[f] * pi^(+1/2) (f odd)
    g = [F(1)]
    for f in range(1, q + 1):
        g.append(F(f, 2) / g[f - 1])
    return g


def rho_exact(q, g):
    # rho(i) = G(q)/G(q-i) = r[i] * pi^e[i]; q odd: e = 0 if q-i odd (i even), 1 if q-i even (i odd)
    r = [None] * (q + 1)
    e = [0] * (q + 1)
    for i in range(0, q + 1):
        r[i] = g[q] / g[q - i]
        e[i] = 1 if (q - i) % 2 == 0 else 0
    return r, e


def fl(x):  # floor of Fraction
    return x.numerator // x.denominator


def ce(x):
    return -((-x.numerator) // x.denominator)


def good(d, j):
    return d >= 2 and (2 * j) % d != 0 and (2 * j - 2) % d != 0


def run_encl(q, with_nou=False):
    b = 2 * q
    cnt = order_counts(q)
    ds = sorted(cnt)
    g = g_table(q)
    r, e = rho_exact(q, g)
    # scaled enclosures of rho(i) - 1
    rm1_lo = [0] * (q + 1)
    rm1_hi = [0] * (q + 1)
    for i in range(1, q + 1):
        if e[i]:
            lo = fl(r[i] * PI_LO * S)
            hi = ce(r[i] * PI_HI * S)
        else:
            lo = fl(r[i] * S)
            hi = ce(r[i] * S)
        assert lo >= S  # rho >= 1
        rm1_lo[i] = lo - S
        rm1_hi[i] = hi - S

    def n_le(n):
        return sum(c for d, c in cnt.items() if d <= n)

    nn1 = n1(q)
    uterm = F(nn1, q - 1)
    s_lo = {d: S for d in ds if d >= 2}
    s_hi = {d: S for d in ds if d >= 2}
    ecls_lo = F(0)  # sum over classes m <= M, scaled by S
    ecls_hi = F(0)
    Mdone = 0
    out = []
    jdone = 4  # levels 5..k-1 folded into s
    for k in range(6, q + 1):
        M = (k - 3) // 2
        while Mdone < M:
            Mdone += 1
            m = Mdone
            w = n_le(4 * m + 3)
            ecls_lo += F(w * rm1_lo[2 * m + 3], 1 << m)
            ecls_hi += F(w * rm1_hi[2 * m + 3], 1 << m)
        while jdone < k - 1:
            jdone += 1
            j = jdone
            for d in s_lo:
                if good(d, j):
                    s_lo[d] = (s_lo[d] * (b - 2 * j - 1)) // (b - 2 * j)
                    s_hi[d] = -((-s_hi[d] * (b - 2 * j - 1)) // (b - 2 * j))
        wl = n_le(2 * k - 3)
        ex_lo = ecls_lo + F(wl * rm1_lo[k], 1 << M)
        ex_hi = ecls_hi + F(wl * rm1_hi[k], 1 << M)
        sav_lo = F(sum(cnt[d] * (S - s_hi[d]) for d in s_lo), 2)
        sav_hi = F(sum(cnt[d] * (S - s_lo[d]) for d in s_lo), 2)
        mlo = uterm + (sav_lo - ex_hi) / S
        mhi = uterm + (sav_hi - ex_lo) / S
        out.append((k, mlo, mhi, sav_lo / S, ex_hi / S))
    return nn1, cnt, out


def dec(x, nd=30):
    # decimal string of a Fraction, truncated toward -infinity at nd digits
    sc = 10 ** nd
    v = fl(x * sc)
    sgn = '-' if v < 0 else ''
    v = abs(v)
    return '%s%d.%0*d' % (sgn, v // sc, nd, v % sc)


def run_exact(q):
    b = 2 * q
    cnt = order_counts(q)
    g = g_table(q)
    r, e = rho_exact(q, g)

    def n_le(n):
        return sum(c for d, c in cnt.items() if d <= n)

    nn1 = n1(q)
    uterm = F(nn1, q - 1)
    s = {d: F(1) for d in cnt if d >= 2}
    # excess = ea + eb*pi
    ca = F(0)
    cb = F(0)
    Mdone = 0
    jdone = 4
    out = []
    for k in range(6, q + 1):
        M = (k - 3) // 2
        while Mdone < M:
            Mdone += 1
            m = Mdone
            w = F(n_le(4 * m + 3), 1 << m)
            i = 2 * m + 3
            if e[i]:
                cb += w * r[i]
                ca -= w
            else:
                ca += w * (r[i] - 1)
        while jdone < k - 1:
            jdone += 1
            j = jdone
            for d in s:
                if good(d, j):
                    s[d] *= F(b - 2 * j - 1, b - 2 * j)
        w = F(n_le(2 * k - 3), 1 << M)
        ea, eb = ca, cb
        if e[k]:
            eb = eb + w * r[k]
            ea = ea - w
        else:
            ea = ea + w * (r[k] - 1)
        sav = sum(cnt[d] * (1 - s[d]) for d in s) / 2
        alpha = uterm + sav - ea
        beta = -eb
        # beta <= 0: lower bound alpha + beta*PI_HI
        assert beta <= 0
        mlo = alpha + beta * PI_HI
        mhi = alpha + beta * PI_LO
        out.append((k, alpha, beta, mlo, mhi))
    return nn1, cnt, out


def main():
    mode = sys.argv[1]
    qlo, qhi = int(sys.argv[2]), int(sys.argv[3])
    nou = len(sys.argv) > 4 and sys.argv[4] == 'nou'
    for q in range(qlo, qhi + 1):
        if q < 7 or not is_prime(q):
            continue
        if mode == 'encl':
            nn1, cnt, out = run_encl(q)
            k, mlo, mhi, sav, ex = min(out, key=lambda t: t[1])
            width = max(t[2] - t[1] for t in out)
            nneg = sum(1 for t in out if t[1] <= 0)
            line = 'q %d n1 %d kmin %d margin_lo %s margin_hi %s sav_lo %s exc_hi %s nk %d fail %d width<1e-%d' % (
                q, nn1, k, dec(mlo), dec(mhi), dec(sav, 12), dec(ex, 12), len(out), nneg,
                len(str(fl(1 / width))) - 1 if width > 0 else 999)
            if nou:
                u = F(nn1, q - 1)
                k2, m2 = min(((t[0], t[1] - u) for t in out), key=lambda t: t[1])
                line += ' | noU kmin %d margin_lo %s' % (k2, dec(m2, 12))
            print(line, flush=True)
        else:
            nn1, cnt, out = run_exact(q)
            k, alpha, beta, mlo, mhi = min(out, key=lambda t: t[3])
            nneg = sum(1 for t in out if t[3] <= 0)
            print('q %d n1 %d kmin %d margin in [%s, %s] fail %d  (alpha has %d+%d digits)' % (
                q, nn1, k, dec(mlo), dec(mhi), nneg, len(str(abs(alpha.numerator))), len(str(alpha.denominator))),
                flush=True)


if __name__ == '__main__':
    main()
