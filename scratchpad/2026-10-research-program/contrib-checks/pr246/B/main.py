#!/usr/bin/env python3
# Referee B, pull request 246: the estimate and its intermediate statements on exact cases.
# Usage: main.py FAMILY SEED   (families below). Prints one line per case and a summary.
import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
from math import gcd
from own import legal_case, grouped, tests, Dof, windows, block_classes, word_count, bounds

fam, seed = sys.argv[1], int(sys.argv[2])
rng = random.Random(seed)

FAMILIES = {
    # (p, R, n, j0 list)
    'r1n1': [(p, 1, 1, j) for p in (29, 31, 53, 101, 211, 401, 1009) for j in (0, 1, 3)],
    'r1n2': [(p, 1, 2, j) for p in (41, 101, 1009, 10007) for j in (0, 2)],
    'r2n3': [(p, 2, 3, j) for p in (55, 61, 101, 1001, 10001) for j in (0, 1)],
    'r3n3': [(p, 3, 3, j) for p in (55, 101, 1001) for j in (0, 1)],
    'ulow': [(1009, 1, 1, 100), (10007, 1, 1, 1000), (10007, 1, 2, 1000), (20011, 1, 3, 2000)],
    'r4n3': [(67, 4, 3, 0)],
    'big':  [(10000001, 2, 3, 0), (10000001, 2, 3, 1), (1000003, 3, 3, 0), (10 ** 9 + 7, 1, 2, 0)],
    # outside the hypotheses
    'out':  [(p, 2, 1, 0) for p in (101, 1001)] + [(29, 1, 1, 5), (101, 1, 1, 15)] + [(21, 1, 1, 0)],
}

maxratio = {}          # statement -> max lhs/rhs over cases where the hypotheses hold
viol = {}


def note(name, lhs, rhs, hyp):
    if not hyp:
        return
    r = (lhs / rhs) if rhs != 0 else (Fr(0) if lhs == 0 else Fr(10 ** 9))
    if name not in maxratio or r > maxratio[name]:
        maxratio[name] = r
    if lhs > rhs:
        viol[name] = viol.get(name, 0) + 1


def run_case(p, R, n, j0, Fkind, zkind):
    cs = legal_case(p, R, n, j0, rng)
    b, T = p * R, 2 * (n + 1)
    N = T - 1
    S_small = (b < 5000)
    bins, words = tests(cs)
    lam = 1 - Fr(2 * j0, b)
    cands = {lam, sum(bins) / R, (min(bins) + max(bins)) / 2}
    best = min(cands, key=lambda u: Dof(u, bins, words, n))
    lo, hi = best - Fr(1, 20), best + Fr(1, 20)
    for i in range(41):
        u = lo + (hi - lo) * i / 40
        if Dof(u, bins, words, n) < Dof(best, bins, words, n):
            best = u
    win = windows(p, R, n)
    blk = block_classes(cs)
    out = []
    for slot in (0, 1):
        # z: a letter of S, in the slot's possible last bins; F per kind
        if zkind == 'frozen' and cs.frozen:
            z = min(cs.frozen)
        else:
            if S_small:
                S = [d for d in range(1, b) if cs.inS(d)]
                z = rng.choice(S)
            else:
                while True:
                    z = rng.randrange(1, b)
                    if cs.inS(z):
                        break
        f = {'one': 1, 'n': n, 'big': n + 2, 'nz': n}[Fkind]
        F = {z} if zkind != 'notinF' else set()
        tries = 0
        while len(F) < f and tries < 10000:
            tries += 1
            # half of the time a letter in z's bin (so the other last letter can be in F)
            d = (z % R) + R * rng.randrange(p) if rng.random() < 0.5 else rng.randrange(1, b)
            if cs.inS(d) and d != z:
                F.add(d)
        P = grouped(cs, slot, z, F, 'draw')
        M = grouped(cs, slot, z, F, 'prop')
        Pm = grouped(cs, slot, z, F, 'draw', avoid_last=True)
        H = M * p ** T
        for uname, u in (('lam', lam), ('opt', best)):
            D = Dof(u, bins, words, n)
            hyp_core = (gcd(p, R) == 1 and D <= Fr(1, 10) and Fr(3, 4) <= u <= 1 and 20 * T <= 3 * p
                        and win is not None and cs.inS(z) and z in F)
            hyp = hyp_core and len(F) <= n
            hyp_any = hyp_core  # with_rounding / precise: any |F|
            B = bounds(p, R, n, u, D, len(F))
            lhs = abs(b * u * P - 1)
            # intermediate statements
            A_ = blk[slot]
            Xa = (A_ - b ** n * z) % R ** (n + 1)
            Ya = blk[1 - slot] % R ** n
            x, Xs = word_count(cs, Xa, n + 1)
            y, Ys = word_count(cs, Ya, n)
            a = x * y
            spares = [bb * p for bb in bins]
            Lb, Ub = min(spares), max(spares)
            V = Fr(R * Xs, p ** n)
            q = b * M / V
            note('transfer', abs(u ** T * P - M), B['E'] * M, hyp_any)
            note('rounded |V-1|<=R/p^n', abs(V - 1), Fr(R, p ** n), hyp_any)
            note('V<=2', V, 2, hyp_any)
            note('full_hit lower', a * Lb - H, B['c'] * Xs * Ys, hyp_any)
            note('full_hit upper', H, a * Ub, hyp_any)
            note('prefix |q-u^N|', abs(q - u ** N), 3 * D + Fr(B['c'], p), hyp_any)
            note('reference |bM-u^N|', abs(b * M - u ** N), B['delta'], hyp_any)
            note('reference bM<=2', b * M, 2, hyp_any)
            note('combine', u ** N * lhs, b * M * B['E'] + B['delta'], hyp_any)
            note('with_rounding', lhs, B['rounding'], hyp_any)
            note('precise', lhs, B['precise'], hyp_any)
            note('estimate_five', lhs, B['uniform'], hyp)
            note('extra_width R*p<=p^n', R * p, p ** n, hyp_any)
            # mutants (must fail somewhere to be caught)
            note('MUT last pair avoids F (precise)', abs(b * u * Pm - 1), B['precise'], hyp_any)
            note('MUT last pair avoids F (identity M)', abs(grouped(cs, slot, z, F, 'prop', True) - M), Fr(0), hyp_any)
            note('MUT u^T for u^N (reference)', abs(b * M - u ** T), B['delta'], hyp_any)
            note('MUT b for b*u (precise)', abs(b * P - 1), B['precise'], hyp_any)
            note('MUT b for b*u (uniform)', abs(b * P - 1), B['uniform'], hyp)
            note('MUT delta without R/p^n (reference)', abs(b * M - u ** N), 3 * D + Fr(B['c'], p), hyp_any)
            note('MUT delta with 2D (reference)', abs(b * M - u ** N), Fr(R, p ** n) + 2 * D + Fr(B['c'], p), hyp_any)
            cm = n * n + 5 * n * len(F)
            note('MUT c without 2n+1 (full_hit lower)', a * Lb - H, cm * Xs * Ys, hyp_any)
            note('MUT c without 2n+1 (reference)', abs(b * M - u ** N), Fr(R, p ** n) + 3 * D + Fr(cm, p), hyp_any)
            Em = 4 * (Fr(3, 2) ** (T - 2) - 1) * (D + Fr(T - 2, p))
            note('MUT E at t=T-2 (transfer)', abs(u ** T * P - M), Em * M, hyp_any)
            note('MUT E at t=T-2 (precise)', lhs, Em + (1 + Em) * B['delta'] / u ** N, hyp_any)
            note('MUT K without (4/3)^N', lhs, B['uniform'] / Fr(4, 3) ** N, hyp)
            out.append((slot, uname, float(u), float(D), hyp, hyp_any, len(F), float(lhs), float(B['precise']),
                        float(B['rounding']), float(B['uniform'])))
    return cs, win, out


cases = FAMILIES[fam]
for (p, R, n, j0) in cases:
    for Fkind in (('one', 'n', 'big') if fam != 'out' else ('n',)):
        zk = 'ok'
        try:
            cs, win, out = run_case(p, R, n, j0, Fkind, zk)
        except RuntimeError as e:
            print("skip", p, R, n, j0, e)
            continue
        for o in out:
            print(f"p={p} R={R} n={n} j0={j0} F={Fkind} win={win} slot={o[0]} u={o[1]}:{o[2]:.5f} D={o[3]:.3e} "
                  f"hyp={o[4]} hypAnyF={o[5]} |F|={o[6]} |buP-1|={o[7]:.4e} precise={o[8]:.4e} "
                  f"rounding={o[9]:.4e} uniform={o[10]:.4e}", flush=True)
    if fam == 'out':
        for zk in ('notinF', 'frozen'):
            try:
                cs, win, out = run_case(p, R, n, j0, 'n', zk)
            except RuntimeError:
                continue
            for o in out:
                print(f"OUT z={zk} p={p} R={R} n={n} j0={j0} win={win} slot={o[0]} u={o[1]}:{o[2]:.5f} "
                      f"D={o[3]:.3e} |buP-1|={o[7]:.4e} precise={o[8]:.4e} uniform={o[10]:.4e}", flush=True)

print("SUMMARY family", fam, "seed", seed)
for k in sorted(maxratio):
    print(f"  {k:45s} max lhs/rhs = {float(maxratio[k]):.6g}  violations = {viol.get(k, 0)}")
