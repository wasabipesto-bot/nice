#!/usr/bin/env python3
"""Referee A, pull request 276: exact checks of the second-derivative estimates.

Hypotheses, partitions and counts: exact rationals (fractions.Fraction).
Exponential sums: decimal arithmetic at 70 significant digits, cos/sin by Taylor
series after exact reduction of the phase modulo 1 to [-1/2, 1/2]; each term has
error below 1e-60, so a sum of n terms has error below n*1e-60, and every bound
(square roots, cotangent, pi) is evaluated at the same precision (error < 1e-60).
A comparison is counted as passed only if the margin exceeds 1e-50.
Size limit: at most MAXTERMS evaluated exponentials in total; the run aborts beyond.
Standard library only.
"""
import random
import sys
from decimal import Decimal as D, getcontext
from fractions import Fraction as Q
from math import floor

getcontext().prec = 70
MAXTERMS = 3_000_000
TERMS = 0
EPS = D("1e-50")


def pi_dec():
    # Machin: pi = 16 atan(1/5) - 4 atan(1/239)
    def atan_inv(x):
        x = D(x)
        tot, k, p = D(0), 0, 1 / x
        x2 = x * x
        while True:
            t = p / (2 * k + 1)
            if abs(t) < D("1e-75"):
                break
            tot += t if k % 2 == 0 else -t
            p /= x2
            k += 1
        return tot
    return 16 * atan_inv(5) - 4 * atan_inv(239)


PI = pi_dec()
TWO_PI = 2 * PI


def cos_sin(th):
    c, s = D(0), D(0)
    term = D(1)
    k = 0
    while True:
        if k % 4 == 0:
            c += term
        elif k % 4 == 1:
            s += term
        elif k % 4 == 2:
            c -= term
        else:
            s -= term
        k += 1
        term = term * th / k
        if abs(term) < D("1e-66"):
            break
    return c, s


def e(x):
    """e(x) = exp(2 pi i x) for rational x, as a pair of Decimals."""
    global TERMS
    TERMS += 1
    if TERMS > MAXTERMS:
        sys.exit("size limit reached")
    y = x - floor(x)
    if y > Q(1, 2):
        y -= 1
    th = TWO_PI * D(y.numerator) / D(y.denominator)
    return cos_sin(th)


def esum(vals):
    re, im = D(0), D(0)
    for x in vals:
        c, s = e(x)
        re += c
        im += s
    return re, im


def norm(z):
    return (z[0] * z[0] + z[1] * z[1]).sqrt()


def dsqrt(x):
    return (D(x.numerator) / D(x.denominator)).sqrt() if isinstance(x, Q) else D(x).sqrt()


def dec(x):
    return D(x.numerator) / D(x.denominator)


def cot(x):
    c, s = cos_sin(PI * x)
    return c / s


stats = {}
worst = {}


def bump(key, k=1):
    stats[key] = stats.get(key, 0) + k


def note_ratio(key, val):
    if key not in worst or val > worst[key][0]:
        worst[key] = (val, None)


def gaps_ok(d, mu):
    g = [y - x for x, y in zip(d, d[1:])]
    up = all(t >= mu for t in g)
    dn = all(-t >= mu for t in g)
    return up or dn


def partition(d, delta):
    """Lean's partition: fibre a = floor(d_j); lower d < a+delta; else upper d > a+1-delta; else middle."""
    pieces = {}
    for j, x in enumerate(d):
        a = floor(x)
        if x < a + delta:
            side = 0
        elif x > a + 1 - delta:
            side = 2
        else:
            side = 1
        pieces.setdefault(a, [[], [], []])[side].append(j)
        if x == a + delta or x == a + 1 - delta:
            bump("boundary hits (all to middle)")
            assert side == 1
    return pieces


def discrete_check(f, delta, tag, mutants=True):
    """Check SDDiscrete.discrete on samples f (rationals) with mu = delta^2, delta <= 1/2."""
    n = len(f)
    mu = delta * delta
    d = [y - x for x, y in zip(f, f[1:])]
    assert gaps_ok(d, mu), tag
    V = (max(d) - min(d)) if d else Q(0)
    S = esum(f)
    nS = norm(S)
    bound = 1 + dec(V + 2) * 4 / dsqrt(mu)
    assert nS <= bound - EPS, (tag, nS, bound)
    bump("discrete sums")
    note_ratio("|S| / (1+(V+2)4/sqrt mu)", nS / bound)
    pieces = partition(d, delta)
    # floors
    assert len(pieces) <= V + 2
    if len(pieces) > V + 1:
        bump("MUTANT V+1 floors fails (floors > V+1)")
    total = [D(0), D(0)]
    used = []
    for a, (lo, mid, hi) in pieces.items():
        assert len(lo) <= 1 + delta / mu and len(hi) <= 1 + delta / mu
        if mid:
            assert mid == list(range(mid[0], mid[-1] + 1)), (tag, a, mid)
            for j in mid:
                assert a + delta <= d[j] <= a + 1 - delta
            # differences used by first_difference: mid[0] .. mid[-1]-1, all in the strip
            Ms = esum(f[j] for j in mid)
            nM = norm(Ms)
            qb = cot(dec(delta) / 2)
            assert nM <= qb + EPS, (tag, nM, qb)
            if abs(nM - qb) < EPS:
                bump("middle equal to q(delta/2) within 1e-50 (single term at delta=1/2: 1 = cot(pi/4))" if len(mid) == 1 else "middle equality, longer run")
            assert qb <= 2 / (PI * dec(delta)) and 2 / (PI * dec(delta)) <= 1 / dec(delta)
            note_ratio("|middle| * delta", nM * dec(delta))
            bump("middle runs")
        else:
            Ms = (D(0), D(0))
        Ls = esum(f[j] for j in lo)
        Hs = esum(f[j] for j in hi)
        band = (Ls[0] + Ms[0] + Hs[0], Ls[1] + Ms[1] + Hs[1])
        nb = norm(band)
        assert nb <= 4 / dec(delta) - EPS
        note_ratio("|band| * delta (band bound 4)", nb * dec(delta))
        if mutants and nb > 3 / dec(delta):
            bump("MUTANT 3/delta band fails")
        total[0] += band[0]
        total[1] += band[1]
        used.extend(lo + mid + hi)
        bump("bands")
    if n:
        c, s = e(f[-1])
        total[0] += c
        total[1] += s
        used.append(n - 1)
    assert sorted(used) == list(range(n)), tag
    assert abs(total[0] - S[0]) < EPS and abs(total[1] - S[1]) < EPS
    if mutants:
        if n >= 1:
            bump("MUTANT last term not charged: coverage misses index n-1")
        if n >= 1 and nS > dec(V + 2) * 4 / dsqrt(mu):
            bump("MUTANT last term not charged: bound fails")
        if nS > 1 + dec(V + 2) * 3 / dsqrt(mu):
            bump("MUTANT 3/delta total bound fails")
        # non-strict outer pieces: a boundary increment lies in an outer piece and in the middle
        dbl = sum(1 for x in d if x - floor(x) in (delta, 1 - delta))
        if dbl:
            bump("MUTANT non-strict outer pieces: terms counted twice", dbl)
    return nS, V


def quad(n, mu_num, sign, r0, beta, gamma, c=Q(1)):
    """f_j = sign*c*mu*(r0+j)^2/2 + beta*(r0+j) + gamma; gaps exactly c*mu."""
    a = sign * c * mu_num
    return [a * (r0 + j) ** 2 / 2 + beta * (r0 + j) + gamma for j in range(n)]


def main():
    quick = "quick" in sys.argv
    deltas = [Q(1, 2), Q(1, 3), Q(1, 4), Q(1, 8), Q(1, 16), Q(1, 32)]
    lengths = [0, 1, 2, 3, 5, 17] if quick else [0, 1, 2, 3, 5, 17, 64, 150, 300]
    # A. quadratic phases (gaps exactly mu and larger), both signs, origin shifts,
    #    integer linear perturbations, boundary-hitting offsets.
    for delta in deltas:
        mu = delta * delta
        for n in lengths:
            for sign in (1, -1):
                for c in (Q(1), Q(5, 2)):
                    for r0 in (Q(0), Q(-37), Q(11, 3)):
                        # beta chosen so d_0 = delta exactly (a boundary), and others
                        b0 = delta - sign * c * mu * (2 * r0 + 1) / 2
                        for beta in (Q(0), Q(-7, 5), b0, b0 - 3, Q(1, 2)):
                            for gamma in (Q(2, 7),):
                                f = quad(n, mu, sign, r0, beta, gamma, c)
                                nS, _ = discrete_check(f, delta, ("quad", delta, n, sign, c, r0, beta))
                                # integer linear perturbation: same modulus
                                g = [x - 4 * j for j, x in enumerate(f)]
                                nT, _ = discrete_check(g, delta, ("quadpert",), mutants=False)
                                assert abs(nS - nT) < EPS
    # B. random monotone increments with jumps over empty fibres, negative values, both directions
    rng = random.Random(276)
    for trial in range(20 if quick else 400):
        delta = rng.choice(deltas)
        mu = delta * delta
        n = rng.choice([2, 3, 4, 10, 40, 120, 300])
        d = [Q(rng.randint(-2000, 2000), 97)]
        for _ in range(n - 2):
            kind = rng.random()
            if kind < 0.6:
                step = mu
            elif kind < 0.9:
                step = mu + Q(rng.randint(0, 50), 400)
            else:
                step = Q(rng.randint(100, 600), 100)  # jump over empty fibres
            d.append(d[-1] + step)
        if rng.random() < 0.5:
            d = [-x for x in d]
        # force some boundary values
        if len(d) > 3 and rng.random() < 0.5:
            a = floor(d[1])
            cand = a + 1 - delta
            if (d[0] < cand < d[2] or d[0] > cand > d[2]) and min(abs(cand - d[0]), abs(cand - d[2])) >= mu:
                d[1] = cand
        f = [Q(rng.randint(0, 99), 100)]
        for x in d:
            f.append(f[-1] + x)
        if not gaps_ok(d, mu):
            continue
        discrete_check(f, delta, ("random", trial))
    # C. second_derivative: F(x) = A x^3/6 + a x^2/2 + b x on samples r+j, with
    #    h(x) = A x + a between mu and C mu on [r, r+n-1] (checked on the closed span).
    sd_cases = 0
    for mu in [Q(1, 1024), Q(1, 64), Q(1, 16), Q(1, 4), Q(9, 25), Q(1), Q(4)]:
        for n in ([0, 1, 2, 3, 9] if quick else [0, 1, 2, 3, 9, 40, 160, 300]):
            for C in [Q(1), Q(3)]:
                for sign in (1, -1):
                    for r in [Q(0), Q(-25, 2)]:
                        m = max(n - 1, 0)
                        # h runs linearly from mu to C mu across [r, r+m]
                        A = (C - 1) * mu / m if m > 0 else Q(0)
                        a0 = mu - A * r
                        A, a0 = sign * A, sign * a0
                        F = lambda x: A * x ** 3 / 6 + a0 * x ** 2 / 2 + Q(1, 3) * x
                        f = [F(r + j) for j in range(n)]
                        if m > 0:
                            hs = [A * (r) + a0, A * (r + m) + a0]
                            assert all(mu <= abs(x) <= C * mu for x in hs)
                        M = max(1, m)
                        S = esum(f)
                        nS = norm(S)
                        smu = dsqrt(mu)
                        bound = 4 * dec(C) * M * smu + 9 / smu
                        assert nS <= bound - EPS
                        note_ratio("second_derivative |S|/(4CM sqrt mu + 9/sqrt mu), mu<=1/4" if mu <= Q(1, 4)
                                   else "second_derivative ratio, mu>1/4", nS / bound)
                        # mutant: drop the trivial regime, use 1+(V+2)4/sqrt(mu) with V = M C mu at mu > 1/4
                        if mu > Q(1, 4):
                            mb = 1 + dec(M * C * mu + 2) * 4 / smu
                            if nS > mb:
                                bump("MUTANT no mu<=1/4 condition fails")
                            note_ratio("mu>1/4: |S| / (1+(MCmu+2)4/sqrt mu)", nS / mb)
                        sd_cases += 1
                        if mu <= Q(1, 4) and m >= 1:
                            d = [y - x for x, y in zip(f, f[1:])]
                            if mu in (Q(1, 64), Q(1, 16), Q(1, 4), Q(1, 1024)):
                                delta = {Q(1, 64): Q(1, 8), Q(1, 16): Q(1, 4), Q(1, 4): Q(1, 2), Q(1, 1024): Q(1, 32)}[mu]
                                discrete_check(f, delta, ("sd", mu, n, C, sign, r))
    stats["second_derivative cases"] = sd_cases
    # D. grids: t_j = (k+j+xi)/N, f_j = R(u t^2 + v t^3); B, U from the closed span; w = (n-1)/N.
    grid_hold, grid_total = 0, 0
    for N in [Q(64), Q(201, 2), Q(4096)]:
        for (u, v) in [(-2, 1), (2, -1), (3, 0), (-3, 1), (5, -7), (0, 1)]:
            for k in [-50, 0, 37, 2732]:
                for xi in [Q(0), Q(1, 3)]:
                    for R in [Q(1), Q(16), Q(300), Q(2 ** 12)]:
                        for n in ([0, 1, 2, 5] if quick else [0, 1, 2, 5, 30, 128]):
                            grid_total += 1
                            t = [(k + j + xi) / N for j in range(n)]
                            if n >= 2:
                                ends = [2 * u + 6 * v * t[0], 2 * u + 6 * v * t[-1]]
                                if ends[0] * ends[1] <= 0:
                                    continue
                                B = min(abs(x) for x in ends)
                                U = max(abs(x) for x in ends)
                            else:
                                B, U = Q(1), Q(1)
                            w = Q(max(n - 1, 0)) / N
                            if not (R * B / N ** 2 <= Q(1, 4) and R / N * w * U <= 1):
                                continue
                            f = [R * (u * z ** 2 + v * z ** 3) for z in t]
                            # exact second difference = (R/N^2) bend at the middle sample (cubic: exact)
                            for j in range(n - 2):
                                assert f[j + 2] - 2 * f[j + 1] + f[j] == R / N ** 2 * (2 * u + 6 * v * t[j + 1])
                            nS = norm(esum(f))
                            bound = 13 * dec(N) / dsqrt(R * B)
                            assert nS <= bound - EPS
                            note_ratio("grid |S| / (13N/sqrt(RB))", nS / bound)
                            grid_hold += 1
    stats["grids tested (hypotheses hold)"] = grid_hold
    stats["grids generated"] = grid_total
    # E. mutant: gaps that change direction (alternating increments 1/4, 3/4; mu = 1/4)
    for n in [10, 40, 100, 300]:
        f = [Q(0)]
        for j in range(n - 1):
            f.append(f[-1] + (Q(1, 4) if j % 2 == 0 else Q(3, 4)))
        d = [y - x for x, y in zip(f, f[1:])]
        V = max(d) - min(d)
        nS = norm(esum(f))
        bound = 1 + dec(V + 2) * 4 / dsqrt(Q(1, 4))
        if nS > bound:
            bump("MUTANT direction change fails")
        note_ratio("direction-change family |S|/bound", nS / bound)
    # F. search for large band sums (room in the constant 4): increments in one fibre [0,1)
    for delta in [Q(1, 2), Q(1, 3), Q(1, 4), Q(1, 5), Q(1, 8)]:
        mu = delta * delta
        best = D(0)
        for trial in range(10 if quick else 300):
            # increasing increments in [0,1) with gaps >= mu, chosen to cluster near 0 and near 1
            cuts = []
            x = Q(rng.randint(0, 20), 1000)
            while x < 1:
                cuts.append(x)
                x += mu + Q(rng.choice([0, 0, 0, 1, 2]), 1000)
            if rng.random() < 0.5:
                # keep only the ends of the fibre
                cuts = [y for y in cuts if y < delta or y > 1 - delta] + [y for y in cuts if delta <= y <= 1 - delta][:rng.randint(0, 3)]
                cuts.sort()
                ok = all(b - a >= mu for a, b in zip(cuts, cuts[1:]))
                if not ok:
                    continue
            f = [Q(0)]
            for y in cuts:
                f.append(f[-1] + y)
            terms = f[:-1]  # the terms charged to this fibre
            nb = norm(esum(terms))
            if nb * dec(delta) > best:
                best = nb * dec(delta)
        worst["band search: max |band|*delta, delta=%s" % delta] = (best, None)
    print("terms evaluated", TERMS)
    for k in sorted(stats):
        print("count", k, stats[k])
    for k in sorted(worst):
        print("max  ", k, format(worst[k][0], ".12f"))
    print("all exact assertions passed")


if __name__ == "__main__":
    main()
