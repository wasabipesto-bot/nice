# Referee B, pull request 344: (f) least fraction over alphabets of 7s of 10s digits, H/W beside it,
# and a search for an instance of the mutant "alpha <= fraction" (in place of 2 alpha) where the
# conclusion of `start` fails.  Imports the exact piece machinery of b344.py.
import sys
from fractions import Fraction as F
from itertools import combinations
from b344 import pieces, piece_letters, letters_at, clean, volume, grid, normalizer, LAM


def least_fraction(b, T):
    s = b // 10
    pcs, _ = pieces(b, T)
    masks = []
    for A, B, l, r in pcs:
        ls = piece_letters(b, T, A, B)
        if len(set(ls)) == len(ls):
            m = 0
            for x in ls:
                m |= 1 << x
            masks.append((m, float(r[0] - l[1])))
    full = (1 << b) - 1
    vals = []
    for Zc in combinations(range(b), 7 * s):
        z = 0
        for x in Zc:
            z |= 1 << x
        nz = full & ~z
        v = sum(w for m, w in masks if not m & nz)
        vals.append((v, Zc))
    vals.sort()
    best = vals[0][0]
    cands = [Zc for v, Zc in vals if v <= best + 1e-9]
    exact = []
    for Zc in cands:
        lo, hi = volume(pcs, b, T, set(Zc))
        exact.append((lo / LAM, hi / LAM, Zc))
    exact.sort()
    lo, hi, Zc = exact[0]
    second = next((v for v, _ in vals if v > best + 1e-9), None)
    return lo, hi, Zc, len(cands), len(vals), second, pcs


def main():
    out = []
    P = out.append
    P('## (f) least fraction b T Z over Z in range b with #Z = 7s (supersets only add clean pieces)')
    for b, T in [(10, 1), (10, 2), (20, 1), (20, 2)]:
        lo, hi, Zc, nmin, nall, second, pcs = least_fraction(b, T)
        P(f'b={b} T={T}: alphabets={nall}; min fraction in [{float(lo):.15f}, {float(hi):.15f}] '
          f'(width {float(hi-lo):.1e}); attained by {nmin} alphabet(s), e.g. Z={list(Zc)}; next value '
          f'{second/float(LAM) if second is not None else None:.15f}')
        p = normalizer(b, 7 * (b // 10), T)
        P(f'   p_T = {float(p):.6f}; min fraction / p_T = {float(lo / p):.6f}')
        for N in [F(1000), F(10007, 7), F(20000)]:
            row = []
            for xi in [F(0), F(1, 2), F(5, 7)]:
                pts = grid(N, xi)
                H = sum(clean(letters_at(b, T, t), set(Zc)) for t in pts)
                row.append(f'xi={xi}: H/W={H}/{len(pts)}={H/len(pts):.5f}')
            P(f'   N={N}: ' + '; '.join(row) + f'  (8D/N={8*b**T/float(N):.3f})')
    # alpha-mutant search
    P('## mutant: alpha <= fraction (in place of 2 alpha); search for alpha > (H/W)/p_T with 8D <= alpha N, N >= 5')
    found = []
    for b, T in [(2, 1), (3, 1), (4, 1), (6, 1), (8, 1), (10, 1), (4, 2), (27, 1)]:
        D = b ** T
        pcs, _ = pieces(b, T)
        Z = set(range(b))
        vlo, vhi = volume(pcs, b, T, Z)
        a = vlo / LAM  # alpha <= fraction, certified
        p = normalizer(b, b, T)
        if a == 0:
            continue
        Nmin = F(8 * D) / a
        tried = 0; fails = []
        for k in range(0, 400):
            N = Nmin * (1 + F(k, 200))
            for xi in [F(i, 16) for i in range(16)]:
                pts = grid(N, xi)
                H = sum(clean(letters_at(b, T, t), Z) for t in pts)
                tried += 1
                if not a <= F(H, len(pts)) / p:
                    fails.append((str(N), str(xi), H, len(pts)))
        P(f'b={b} T={T} Z=range(b): alpha={float(a):.6f} p={float(p):.6f} tried={tried} failures={len(fails)} '
          f'first={fails[:1]}')
        if fails:
            found.append((b, T, fails[0]))
    P(f'mutant instances found: {found}')
    print('\n'.join(out))


if __name__ == '__main__':
    main()
