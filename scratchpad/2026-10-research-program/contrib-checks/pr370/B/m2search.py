"""Referee B, pull request 370, mutant M2: `Away` asked only at the end of the cut where the slope is
smallest (instead of on the whole cut).  Repeats pile up just before the split, where G(x) - x is
stationary; the pile is longest when -4M/27 is just below a multiple of b (offset delta0 near -1/2).
Searches (b, B) for such an offset, then rebuilds the parents next to the split with powers.py's
objects and reports every window of repeats [i, j] with count > K_lo (the least K allowed at the
cut's low-slope end) together with the true least K on the whole cut (None = slope 1 reached).
Usage: python3 m2search.py
"""
import os
import sys
from fractions import Fraction as Fr
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))  # own folder: powers.py
import powers as pw  # noqa: E402


def delta0(b, B, q):
    v = Fr(4 * b * B, 27) * (-1 if q == '3/2' else 1)
    n = round(v / b)
    return v - n * b


def main():
    cands = {'3/2': [], '2/3': []}
    for q in cands:
        for b in range(2, 400):
            for B in range(max(b, -(-10000 // b)), 2000):
                d = delta0(b, B, q)
                if Fr(-1, 2) < d < Fr(-3, 10):
                    cands[q].append((abs(d + Fr(1, 2)), b * B, b, B, d))
        cands[q].sort()
    done = 0
    for q in ('3/2', '2/3'):
        for _, M, b, B, d in cands[q][:4]:
            g = pw.Grid(q, b, B)
            xs = (4 * g.M) / 9 if q == '3/2' else (8 * g.M) / 27
            Ps = sorted(set([int(xs // b) + k for k in (-2, -1, 0, 1, 2)]))
            fails = 0
            ex = None
            best = None
            for P in Ps:
                if not (-(-B // 8) <= P <= B - 1):
                    continue
                for Q, u, v, units in pw.runs(g, P):
                    labels = {r: sorted(set(n - b * Q for lo, n in offs)) for r, offs in units.items() if offs}
                    R = [r for r in sorted(labels) if r in labels[r]]
                    for ai, i in enumerate(R):
                        for aj in range(ai, len(R)):
                            j = R[aj]
                            cnt = aj - ai + 1
                            tmax = b * P + (j + 1 if q == '3/2' else i)
                            tmin = b * P + (i if q == '3/2' else j + 1)
                            Klo = g.Kmin(tmin)
                            Ktrue = g.Kmin(tmax)
                            if Ktrue is not None:
                                assert cnt <= Ktrue
                            if Klo is not None and (best is None or Fr(cnt, Klo) > best[0]):
                                best = (Fr(cnt, Klo), P, Q, i, j, cnt, Klo, Ktrue)
                            if Klo is not None and cnt > Klo:
                                fails += 1
                                if ex is None or cnt - Klo > ex[4] - ex[5]:
                                    ex = (P, Q, i, j, cnt, Klo, Ktrue)
            print(f"b={b} B={B} delta0={float(d):+.4f} q={q}: windows failing M2 = {fails}; "
                  f"largest excess (P,Q,i,j,count,K_lo,K_true) = {ex}; best ratio = "
                  f"{None if best is None else (float(best[0]),) + best[1:]}")
            done += 1
    print(f"smallest decision margin = {pw.MIN_MARGIN[0]:.3e}")


if __name__ == "__main__":
    main()
