"""T1: small exact tests of entry_le, pair (given), far, band/row, segment/whole, interval_le, weighted, saving,
maximal, exceptional; the check.py cases of the notes reproduced with own code; mutants at the same sizes.
Phases at 60 digits (lib348), sums in double over <= 129 terms: every printed margin is far above 1e-9."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sys
from fractions import Fraction as F
from math import pi, ceil, floor, sqrt
from lib348 import waves, prefix, diameter, data_ok

EPS = 1e-9
fails = []


def lcg_mask(b, seed):
    out, x = [], seed
    for _ in range(b):
        x = (1103515245 * x + 12345) % 2**31
        t = x / 2**31
        from cmath import exp
        out.append(exp(2j * pi * t))
    return out


def masks(b, y0):
    return {'zero': [0j] * b, 'full': [1 + 0j] * b, 'binary': [complex(r % 3 == 1) for r in range(b)],
            'i^r': [1j**r for r in range(b)], 'random': lcg_mask(b, 7),
            'adv0': [z.conjugate() for z in y0]}


def run_case(tag, b, B, A, h, q, n, L, ys, mask, w, full_checks):
    H = L * L
    K = b // H
    ok = data_ok(b, B, A, h, q, n, L, w)
    x = [[w[r] * ys[j][r] for r in range(b)] for j in range(n)]
    Bf, hf = float(B), abs(float(h))
    res = {}
    # pair (given) and far, band, row on every full block, on the raw waves y and on x
    if full_checks:
        worst_pair = worst_far = worst_row = 0.0
        for k in range(K):
            blk = range(k * H, k * H + H)
            for r in blk:
                rowsum = 0.0
                for s in blk:
                    dot = sum(x[j][s] * x[j][r].conjugate() for j in range(n))
                    ad = abs(dot)
                    rowsum += ad
                    if r < s and 32 * abs(F(h)) * (s - r) <= B:
                        dy = abs(sum(ys[j][s] * ys[j][r].conjugate() for j in range(n)))
                        worst_pair = max(worst_pair, dy / (10 * Bf / (pi * hf * (s - r))))
                    if L <= abs(s - r) <= H:
                        worst_far = max(worst_far, ad / (5 * Bf / L))
                worst_row = max(worst_row, rowsum / (7 * Bf * L))
        res['pair'] = worst_pair
        res['far'] = worst_far
        res['row'] = worst_row
    # whole/segment
    blocks = [sum(abs(sum(x[j][r] for r in range(k * H, k * H + H)))**2 for j in range(n)) for k in range(K)]
    res['whole'] = max([e / (7 * Bf * L**3) for e in blocks], default=0.0)
    # peaks, interval_le (every cut vs 2*budget), weighted, saving, exceptional
    peaks, cuts, worst_il = [], set(), 0.0
    for j in range(n):
        p = prefix(x[j])
        best, arg = diameter(p)
        peaks.append(best)
        cuts.add(arg)
        budget = H + sum(abs(p[(k + 1) * H] - p[k * H]) for k in range(K))
        worst_il = max(worst_il, best / (2 * budget))
    res['interval_le'] = worst_il
    energy = sum(v * v for v in peaks)
    wb = 8 * n * L**4 + 56 * K * K * Bf * L**3
    res['weighted'] = energy / wb
    res['weighted_4nL4'] = energy / (4 * n * L**4 + 56 * K * K * Bf * L**3)      # mutant
    res['trivial'] = energy / (n * b * b) if n else 0.0
    if L**5 <= b * b:
        res['saving'] = L * energy / (64 * Bf * b * b)
        res['saving_L1.5'] = L**1.5 * energy / (64 * Bf * b * b)                 # mutant D^3
        for eps in (0.05, 0.2, 0.5, 0.9):
            cnt = sum(v >= eps * b for v in peaks)
            res[f'exc{eps}'] = L * cnt * eps**2 / (64 * Bf)
    elif L**4 <= b * b:
        res['saving_L2<=b'] = L * energy / (64 * Bf * b * b)                      # mutant D^4 <= b
    return ok, res, len(cuts), peaks


def report(tag, ok, res, ncuts):
    bad = [k for k, v in res.items() if v > 1 + EPS and k not in ('trivial',)]
    line = f"{tag} data={ok} cuts={ncuts} " + " ".join(f"{k}={v:.4g}" for k, v in res.items())
    print(line)
    for k in bad:
        fails.append((tag, k, res[k]))


def section_notes():
    print("== the notes' 64 cases (b, B, L, freq), A = ceil(B/8), n = B - A ==")
    tot_par, maxcuts, ncase = 0, 0, 0
    for b, B, L, freq in ((7, 224, 1, 1), (128, 128, 2, 1), (29, 576, 3, 2), (35, 1225, 4, 2)):
        A = (B + 7) // 8
        n = B - A
        for q in (F(3, 2), F(2, 3)):
            for h in (-freq, freq):
                ys = waves(b, B, A, h, q, n)
                for name in ('zero', 'full', 'binary', 'i^r'):
                    w = masks(b, ys[0])[name]
                    ok, res, nc, _ = run_case('', b, B, A, h, q, n, L, ys, name, w, False)
                    tot_par += n
                    maxcuts = max(maxcuts, nc)
                    ncase += 1
                    report(f"notes b={b} B={B} L={L} h={h} q={q} {name}", ok, res, nc)
                sys.stdout.flush()
    print(f"notes cases {ncase}, parent instances {tot_par}, most distinct maximizing cuts {maxcuts}")


def section_own():
    print("== own cases: ties B = 32|h|L^2, A = B/8 exactly, n = floor(B - A); b degenerate to 50 ==")
    for L in (1, 2):
        for h in (F(1), F(-1), F(3, 2), F(-5, 4)):
            B = 32 * abs(h) * L * L
            A = B / 8
            n = floor(B - A)
            for q in (F(3, 2), F(2, 3)):
                for b in sorted({1, L * L, L * L + 1, 2 * L * L - 1, 4, 5, 50}):
                    ys = waves(b, B, A, h, q, n)
                    for name, w in masks(b, ys[0]).items():
                        ok, res, nc, _ = run_case('', b, B, A, h, q, n, L, ys, name, w, b <= 50)
                        report(f"own L={L} h={h} q={q} b={b} B={B} A={A} n={n} {name}", ok, res, nc)
                    sys.stdout.flush()
    print("== mutant: Data.small dropped (B = 16|h|L^2) and b > B (Data otherwise held) ==")
    for L, h, B, b in ((1, F(1), 16, 20), (2, F(1), 64, 40), (2, F(3), 96, 30), (1, F(1), 32, 60), (2, F(1), 128, 200)):
        A = F(B, 8)
        n = floor(B - A)
        for q in (F(3, 2), F(2, 3)):
            ys = waves(b, B, A, h, q, n)
            for name, w in masks(b, ys[0]).items():
                ok, res, nc, _ = run_case('', b, B, A, h, q, n, L, ys, name, w, False)
                report(f"mut L={L} h={h} q={q} b={b} B={B} n={n} small={32*abs(h)*L*L <= B} {name}", ok, res, nc)
            sys.stdout.flush()


if __name__ == '__main__':
    which = sys.argv[1]
    if which == 'notes':
        section_notes()
    else:
        section_own()
    print(f"FAILURES (ratio > 1): {len(fails)}")
    for f in fails:
        print("FAIL", f)
