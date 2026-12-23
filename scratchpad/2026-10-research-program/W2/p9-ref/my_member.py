#!/usr/bin/env python3
"""Referee's own construction of the even-k three-lane member of W2/P9-EVEN.md section 4.1, written from the
report's text and the record (C6A/PROOF.md section 1-2, C6B/PROOF-PART1.md Lemmas 3-5), not from the author's code.

Modes:
  member K J S A C            build n (gamma 3, l0 = -2, J = 1, e0 least >= s + 3V with e0 = -p mod 9), check n in I_b,
                              exact D(n), exterior distinct, Lemma P against exact prefixes, formula digits (C6B Lemma 5
                              with the Lemma P residues, and C6B Lemma 4's floor(b x / p^3) from exact W) against the
                              true digits at every used position, formula-set count G.
  lemmap K NMEMBERS SEED      Lemma P on random members: gamma in {3, 6, 9}, J in {1, 2}, l0 = J mod 3, random s, e0,
                              kappa0, kappa2, phases; prefixes only (no big n).
  lemmapfull K NMEMBERS SEED  as lemmap, plus big-integer n, lengths and digit formulas at every used position.
Pure Python (no numpy, no gmpy2).
"""
import random, sys, time


def iroot(x, e):
    """floor(x**(1/e)) for integer x >= 0."""
    if x < 2:
        return x
    r = 1 << ((x.bit_length() + e - 1) // e)
    while True:
        y = ((e - 1) * r + x // r ** (e - 1)) // e
        if y >= r:
            break
        r = y
    while r ** e > x:
        r -= 1
    while (r + 1) ** e <= x:
        r += 1
    return r


def ndigits(x, b):
    n = 0
    while x:
        x //= b
        n += 1
    return n


def digit_list(N, k):
    """Base-2^k digits of N, least significant first."""
    if N == 0:
        return []
    s = format(N, 'b')
    nb = len(s)
    nd = (nb + k - 1) // k
    s = s.zfill(nd * k)
    out = [int(s[len(s) - (i + 1) * k: len(s) - i * k], 2) for i in range(nd)]
    return out


def setup(k, j, s, a, c, gam=3, l0=-2, J=1, e0=None, kap0=0, kap2=1):
    b = 1 << k
    p = b - 1
    assert k % 2 == 0 and p % 3 == 0
    L = (b + 3) // 5
    m = 15 * (1 << j)
    assert (p - gam * (1 << (k - j))) % 5 == 0, "j not admissible for gamma"
    F = (p - gam * (1 << (k - j))) // 5
    E = s * m
    V = F - E
    assert V % 3 == 0
    Dst = (J * p - m) // 3
    assert 3 * Dst == J * p - m
    if e0 is None:
        e0 = s + 3 * V
        while (p + e0) % 9:
            e0 += 1
    assert (p + e0) % 9 == 0
    v0 = (p + e0) // 3
    v2 = v0 - V
    e2 = 3 * v2 - p
    h = (v0 + kap0 * p) // 3
    assert 3 * h == v0 + kap0 * p
    z3 = kap2 * p - v2 - m
    assert z3 % 3 == 0
    z = z3 // 3
    assert 0 <= h < p and 0 <= z < p, (h, z)
    beta = m * (m - 1) // 2
    lam = (l0, -gam - 2 * l0, l0 + gam)
    v1c = p - 1 - v0 - v2
    assert 0 <= v1c < p and 0 < v0 < p and 0 < v2 < p

    def div3(num):
        r = num % p
        assert r % 3 == 0, "numerator not divisible by 3"
        return r // 3
    T = [0] * (s + 1)
    T[0] = div3(a - kap0 - 3 * h * h)
    T[s] = div3(-kap2 - m * v2 - beta - c - lam[2] * (s - 1) + 3 * z * z)
    for i in range(1, s):
        T[i] = div3(l0 - m * v0 - beta - J - 6 * h * Dst - 3 * (i - 1) * Dst * Dst)
    H = [h] + [Dst] * (s - 1) + [z]
    d = (V * V // 3 - gam * s - 1 - a - c) % p
    o = L - 3 - E
    cst = iroot(b ** 3, 5)  # floor(b^(3/5))
    return dict(k=k, b=b, p=p, L=L, m=m, j=j, F=F, s=s, E=E, V=V, J=J, Dst=Dst, e0=e0, e2=e2, v0=v0, v2=v2, v1c=v1c,
                h=h, z=z, beta=beta, lam=lam, T=T, H=H, a=a, c=c, d=d, o=o, cst=cst, gam=gam, l0=l0,
                kap0=kap0, kap2=kap2)


def prefixes(P):
    p, s, m, b = P['p'], P['s'], P['m'], P['b']
    A = [p * P['H'][i] + p * p * P['T'][i] for i in range(s + 1)]
    A[0] += 1
    A[s] -= 1
    assert all(x > 0 for x in A)
    # Kronecker substitution
    slot = 9 * P['k'] + 2 * (s + 1).bit_length() + 8
    Ax = 0
    for i in reversed(range(s + 1)):
        Ax = (Ax << slot) | A[i]
    A2x = Ax * Ax
    A3x = A2x * Ax
    mask = (1 << slot) - 1
    A3 = [(A3x >> (slot * t)) & mask for t in range(3 * s + 1)]
    A2 = [(A2x >> (slot * t)) & mask for t in range(2 * s + 1)]
    P3, P2 = p ** 3, p ** 2
    Bm3, Bm2 = pow(b, m, P3), pow(b, m, P2)
    W, Wq = [], []
    w = 0
    for t in range(3 * s + 1):
        w = (w * Bm3 + A3[t]) % P3
        W.append(w)
    w = 0
    for t in range(2 * s + 1):
        w = (w * Bm2 + A2[t]) % P2
        Wq.append(w)
    return A, W, Wq


def lemma_p_pred(P):
    """Predicted W_t (mod p^3) and W'_t (mod p^2) from Lemma P / C6B Lemma 3 (square)."""
    p, s, m, J = P['p'], P['s'], P['m'], P['J']
    lam = P['lam']
    U = [1 + p * P['v0'], (p - 2) + p * P['v1c'], 1 + p * P['v2']]
    w0 = [P['a'], P['d'], P['c']]
    Wp = []
    for a in range(3):
        for i in range(s):
            Wp.append(U[a] + p * p * ((w0[a] + lam[a] * i) % p))
    Wp.append(0)
    st = (m + 2 * J * p) // 3
    y10 = (2 * P['z'] + (s - 1) * st + m - 1) % p
    Wqp = [1 + p * ((2 * P['h'] + i * st) % p) for i in range(s)]
    Wqp += [(p - 1) + p * ((y10 - i * st) % p) for i in range(s)]
    Wqp.append(0)
    return Wp, Wqp


def used_rows(P):
    m, o = P['m'], P['o']
    rho, rho2 = o % m, (2 * o) % m
    X2 = set(range(m - 9, m))
    X1 = X2 | {(m - 1 - rho - dd) % m for dd in range(9)}
    X0 = X1 | {(m - 1 - rho2 - dd) % m for dd in range(9)}
    Y1 = set(range(m - 6, m))
    Y0 = Y1 | {(m - 1 - rho - dd) % m for dd in range(6)}
    return [X0, X1, X2], [Y0, Y1]


def formula_digits(P, W):
    """Yield (kind, family, position, formula digit (Lemma 5 + Lemma P), orbit digit (Lemma 4 from exact W))."""
    p, s, m, b, E = P['p'], P['s'], P['m'], P['b'], P['E']
    v0, v2, v1c = P['v0'], P['v2'], P['v1c']
    w1 = v1c + 1
    lam = P['lam']
    w0 = [P['a'], P['d'], P['c']]
    X, _ = used_rows(P)
    P3 = p ** 3
    for a in range(3):
        for i in range(s):
            t = a * s + i
            for r in range(m):
                if r in X[a]:
                    continue
                C2 = r * (r - 1) // 2
                if a == 0:
                    phi, th = r * v0 + C2, p - v0 - r
                elif a == 2:
                    phi, th = r * v2 + C2, p - v2 - r
                else:
                    phi, th = r * w1 - 2 * C2, p - 1 - v1c + 2 * r
                Y = (w0[a] + phi + lam[a] * i) % p
                dig = Y + (1 if Y >= th else 0)
                x = (W[t] * pow(b, r, P3)) % P3
                orb = (b * x) // P3
                yield ('c', a, 3 * E - t * m - 1 - r, dig, orb)


def square_digits(P, Wq):
    p, s, m, b, E, J = P['p'], P['s'], P['m'], P['b'], P['E'], P['J']
    _, Y = used_rows(P)
    st = (m + 2 * J * p) // 3
    y10 = (2 * P['z'] + (s - 1) * st + m - 1) % p
    P2 = p * p
    for hh in range(2):
        for i in range(s):
            t = hh * s + i
            yi = (2 * P['h'] + i * st) % p if hh == 0 else (y10 - i * st) % p
            for r in range(m):
                if r in Y[hh]:
                    continue
                if hh == 0:
                    Xv = (yi + r) % p
                    dig = Xv + (1 if Xv == p - 1 else 0)
                else:
                    Xv = (yi - r) % p
                    if Xv == 0:
                        continue
                    dig = Xv + 1
                x = (Wq[t] * pow(b, r, P2)) % P2
                orb = (b * x) // P2
                yield ('q', hh, 2 * E - t * m - 1 - r, dig, orb)


def build_n(P):
    p, b, s, m, E, L = P['p'], P['b'], P['s'], P['m'], P['E'], P['L']
    n = P['cst'] * p * p * b ** (L - 3) + (b ** E - 1) // p
    for i in range(s + 1):
        n += (P['H'][i] + p * P['T'][i]) * b ** (E - i * m)
    return n


def full_check(P, out, want_counts=True):
    t0 = time.time()
    k, b, p, L = P['k'], P['b'], P['p'], P['L']
    A, W, Wq = prefixes(P)
    Wp, Wqp = lemma_p_pred(P)
    lp_bad = sum(1 for t in range(len(W)) if W[t] != Wp[t]) + sum(1 for t in range(len(Wq)) if Wq[t] != Wqp[t])
    n = build_n(P)
    n2 = n * n
    n3 = n2 * n
    d1, d2, d3 = digit_list(n, k), digit_list(n2, k), digit_list(n3, k)
    inI = (len(d2) + len(d3) == b)
    out(f"  len(n)={len(d1)} L={L} len(n^2)={len(d2)} len(n^3)={len(d3)} sum={len(d2)+len(d3)} b={b} n_in_I_b={inI}"
        f"  ({time.time()-t0:.1f}s)")
    out(f"  Lemma P: {len(W)}+{len(Wq)} prefixes compared with exact A^3 mod p^3, A^2 mod p^2: mismatches {lp_bad}")
    mis_f = mis_o = 0
    nc = nq = 0
    fam = [set(), set(), set(), set(), set()]
    for kind, a, y, dig, orb in formula_digits(P, W):
        nc += 1
        tr = d3[y]
        mis_f += (dig != tr)
        mis_o += (orb != tr)
        fam[a].add(dig)
    for kind, hh, y, dig, orb in square_digits(P, Wq):
        nq += 1
        tr = d2[y]
        mis_f += (dig != tr)
        mis_o += (orb != tr)
        fam[3 + hh].add(dig)
    G = len(set().union(*fam))
    out(f"  used positions cube {nc} square {nq}; formula (Lemma 5 + P) mismatches {mis_f}; orbit (Lemma 4) mismatches {mis_o}")
    if want_counts:
        D = len(set(d2) | set(d3))
        ext = len(set(d2) | set(d3[:L]) | set(d3[2 * L:]))
        out(f"  D={D} D/b={D/b:.6f}  exterior distinct={ext} ext/b={ext/b:.6f}  G={G} G/b={G/b:.6f} G/used={G/(nc+nq):.6f}"
            f"  families {[len(f) for f in fam]}  ({time.time()-t0:.1f}s)")
    return inI, lp_bad, mis_f, mis_o


def main():
    mode = sys.argv[1]
    out = lambda s: print(s, flush=True)
    if mode == 'member':
        k, j, s, a, c = map(int, sys.argv[2:7])
        P = setup(k, j, s, a, c)
        out(f"k={k} j={j} m={P['m']} s={s} E={P['E']} V={P['V']} o={P['o']} e0={P['e0']} e2={P['e2']} lam={P['lam']} "
            f"L={P['L']} a={a} c={c} d={P['d']} c*={P['cst']}")
        out(f"  anchor check: (a+c+d - (V^2/3 - 3s - 1)) mod p = {(a + c + P['d'] - (P['V']**2//3 - 3*s - 1)) % P['p']}")
        out(f"  injectivity side conditions (report 4.2): V <= -s-2m-6: {P['V'] <= -s - 2*P['m'] - 6}; "
            f"e0+3m <= -2s: {P['e0'] + 3*P['m'] <= -2*s}; -(e0+e2)-6m >= s: {-(P['e0']+P['e2']) - 6*P['m'] >= s}")
        full_check(P, out)
    elif mode in ('lemmap', 'lemmapfull'):
        k, N, seed = map(int, sys.argv[2:5])
        rng = random.Random(seed)
        b = 1 << k
        p = b - 1
        done = 0
        tot_bad = [0, 0, 0, 0]
        tries = 0
        while done < N and tries < 100000:
            tries += 1
            gam = rng.choice((3, 6, 9))
            J = rng.choice((1, 2))
            l0 = rng.choice([x for x in range(-8, 9) if (x - J) % 3 == 0])
            js = [jj for jj in range(1, k - 1) if (p - gam * (1 << (k - jj))) % 5 == 0 and p > gam * (1 << (k - jj))]
            if not js:
                continue
            j = rng.choice(js)
            m = 15 * (1 << j)
            if m >= p // 8:
                continue
            F = (p - gam * (1 << (k - j))) // 5
            s0 = F // m
            s = max(2, s0 + rng.randrange(-s0 // 2 if s0 > 3 else 0, s0 // 2 + 4))
            V = F - s * m
            e0 = s + 3 * V + rng.randrange(-3 * m, 3 * m)
            while (p + e0) % 9:
                e0 += 1
            kap0 = rng.choice((0, 1, 2))
            kap2 = rng.choice((1, 2))
            lam2 = l0 + gam
            a = rng.randrange(p)
            while (a - kap0) % 3:
                a = (a + 1) % p
            c = rng.randrange(p)
            while (c + kap2 + lam2 * (s - 1)) % 3:
                c = (c + 1) % p
            try:
                P = setup(k, j, s, a, c, gam=gam, l0=l0, J=J, e0=e0, kap0=kap0, kap2=kap2)
            except AssertionError:
                continue
            if mode == 'lemmap':
                A, W, Wq = prefixes(P)
                Wp, Wqp = lemma_p_pred(P)
                bad = sum(1 for t in range(len(W)) if W[t] != Wp[t]) + sum(1 for t in range(len(Wq)) if Wq[t] != Wqp[t])
                tot_bad[0] += bad
                out(f"k={k} gam={gam} J={J} l0={l0} lam={P['lam']} j={j} m={m} s={s} V={V} e0={P['e0']} "
                    f"kap=({kap0},{kap2}) prefixes {len(W)+len(Wq)} mismatches {bad}")
            else:
                if P['o'] < 0:
                    continue
                out(f"k={k} gam={gam} J={J} l0={l0} lam={P['lam']} j={j} m={m} s={s} V={V} e0={P['e0']} kap=({kap0},{kap2})")
                inI, lpb, mf, mo = full_check(P, out, want_counts=False)
                tot_bad[0] += lpb
                tot_bad[1] += mf
                tot_bad[2] += mo
                tot_bad[3] += (not inI)
            done += 1
        out(f"TOTAL members {done}: Lemma P mismatches {tot_bad[0]}; formula mismatches {tot_bad[1]}; "
            f"orbit mismatches {tot_bad[2]}; members not in I_b {tot_bad[3]}")


if __name__ == '__main__':
    main()
