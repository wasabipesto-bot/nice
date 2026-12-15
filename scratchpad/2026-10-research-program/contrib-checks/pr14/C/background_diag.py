"""Referee C, PR 14: finite diagnostic for §4.1 (background marginal) on actual roots.

For random 3-run words in bases with highly composite m, find long cube gaps (no nonzero Z_e in the
gap, trimmed by 2p+1 at the lower end), classify g = gcd(X, m), q = m/g, and report the total-variation
distance of the actual digits' z = r - d/m histogram (R = 3, 4 bins per unit) from uniform.
Diagnostic only: no finite sample says anything about a limit.  Usage: python3 -I background_diag.py
"""
import random
from math import gcd


def run():
    rng = random.Random(7)
    R, BINS = 3, 4
    rows = []
    for b in (1981, 2521, 2311):
        m = b - 1
        L = -(-b // 5)
        for _ in range(40):
            cuts = sorted(rng.sample(range(L // 6, L - L // 6), 2))
            lens = [cuts[0], cuts[1] - cuts[0], L - cuts[1]]
            digs = [rng.randrange(1, b), rng.randrange(b), rng.randrange(b)]
            w = []
            for d, ln in zip(digs, lens):
                w += [d] * ln
            n = 0
            for d in w:
                n = n * b + d
            a = [0] + w + [0]
            c = {L - j: a[j + 1] - a[j] for j in range(L + 1) if a[j + 1] != a[j]}
            Z = {0: 1}
            for _ in range(3):
                nz = {}
                for e1, v1 in Z.items():
                    for e2, v2 in c.items():
                        nz[e1 + e2] = nz.get(e1 + e2, 0) + v1 * v2
                Z = {e: v for e, v in nz.items() if v}
            N = n ** 3
            dl = []
            while N:
                N, r = divmod(N, b)
                dl.append(r)
            ex = sorted(Z)
            for lo, hi in zip(ex, ex[1:]):
                start, end = lo + 7, hi  # positions lo+7 .. hi-1 lie in the gap, trimmed
                if end - start < m // 20:
                    continue
                X = sum(v for e, v in Z.items() if e >= hi)
                g = gcd(X, m)
                q = m // g
                hist = [0] * (R * BINS)
                cnt = 0
                for i in range(start, min(end, len(dl))):
                    d = dl[i]
                    rr = d % R or R
                    z = rr - d / m
                    k = min(int(z * BINS), R * BINS - 1)
                    hist[max(k, 0)] += 1
                    cnt += 1
                if cnt == 0:
                    continue
                tv = 0.5 * sum(abs(h / cnt - 1 / (R * BINS)) for h in hist)
                kind = "linear" if q <= 12 else ("bgcd" if g <= 12 else "background")
                rows.append((kind, b, g, q, cnt, tv))
    for kind in ("linear", "bgcd", "background"):
        sel = [r for r in rows if r[0] == kind]
        if not sel:
            print(kind, "none")
            continue
        tvs = sorted(r[5] for r in sel)
        print(f"{kind:10s} gaps {len(sel):4d}  TV median {tvs[len(tvs)//2]:.4f}  max {tvs[-1]:.4f}")
    bg = [r for r in rows if r[0] == "background"]
    for r in sorted(bg, key=lambda r: -r[5])[:6]:
        print("  worst background: b=%d g=%d q=%d n=%d TV=%.4f" % r[1:])


if __name__ == "__main__":
    run()
