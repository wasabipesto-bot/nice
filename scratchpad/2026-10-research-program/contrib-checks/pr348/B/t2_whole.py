"""T2: `whole`/`segment` at the sizes where it says more than the trivial n*L^4 (L = 9, 10, 12), with far and
row on one block; mutants q = 1, parent-dependent masks, small dropped.
Phases in double: phase = h*m*x**q with |h|*m <= 1.5e6 here, so the phase error is below |h|*m*4.5e-16 < 1e-9
turns, each wave is off by less than 7e-9, each block sum (<= 144 terms) by less than 1.1e-6, each square
by less than 3.2e-4, each block energy (n <= 6100 parents) by less than 2: printed margins are larger.
A Decimal (60-digit) spot check of 200 waves per case prints the largest deviation."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sys, random
from fractions import Fraction as F
from math import pi, floor, cos, sin, sqrt
from lib348 import wave_of_phase

random.seed(348)


def fwave(h, m, N, q):
    t = h * m * (N / m) ** q
    t -= floor(t)
    return complex(cos(2 * pi * t), sin(2 * pi * t))


def harmonic(N):
    return sum(1.0 / d for d in range(1, N + 1))


def case(L, h, q, b, B, A, n, masks_wanted, far_check):
    H = L * L
    K = b // H
    m = b * B
    qf, hf = float(q), float(h)
    ys = [[fwave(hf, float(m), float(b * (A + j) + r), qf) for r in range(b)] for j in range(n)]
    dev = 0.0
    for _ in range(200):
        j, r = random.randrange(n), random.randrange(b)
        zd = wave_of_phase(F(h), F(m), F(b) * (F(A) + j) + r, F(q))
        dev = max(dev, abs(zd - ys[j][r]))
    mine = n * H + (20 * B / (pi * abs(hf))) * (H * harmonic(H - 1) - H + 1)
    out = []
    for name in masks_wanted:
        if name == 'full':
            w = [1] * b
        elif name == 'binary':
            w = [r % 3 == 1 for r in range(b)]
        elif name == 'i^r':
            w = [1j**r for r in range(b)]
        elif name == 'adv0':
            w = [z.conjugate() for z in ys[0]]
        en = []
        for k in range(K):
            en.append(sum(abs(sum(w[r] * ys[j][r] for r in range(k * H, k * H + H)))**2 for j in range(n)))
        e = max(en)
        out.append(f"{name}: max block energy {e:.6g}; /7BL^3 {e/(7*B*L**3):.4g}; /nL^4 {e/(n*L**4):.4g}; "
                   f"/own-bound {e/mine:.4g}")
    print(f"L={L} h={h} q={q} b={b} B={B} A={A} n={n} K={K} 7BL^3={7*B*L**3:.6g} nL^4={n*L**4:.6g} "
          f"own bound nL^2+(20B/pi|h|)(L^2 H_(L^2-1)-L^2+1)={mine:.6g} decimal-dev={dev:.2e}")
    for s in out:
        print("   ", s)
    if far_check:
        w = [1] * b
        worst_far = worst_row = 0.0
        for r in range(H):
            rowsum = 0.0
            for s in range(H):
                ad = abs(sum(ys[j][s] * ys[j][r].conjugate() for j in range(n)))
                rowsum += ad
                if L <= abs(s - r) <= H:
                    worst_far = max(worst_far, ad / (5 * B / L))
            worst_row = max(worst_row, rowsum / (7 * B * L))
        print(f"    block 0, full mask: max |dot|/(5B/L) over far pairs {worst_far:.4g}; max row/(7BL) {worst_row:.4g}")
    sys.stdout.flush()


def controls():
    print("== mutants that must fail, at L = 9, B = 2592, A = 324, n = 2268, b = 81 ==")
    L, B, A, b = 9, 2592, 324, 81
    n = B - A
    # q = 1, h = 1: every phase h*m*x = b*(A+j)+r is an integer (Lean: x^1 = x), so every wave is exactly 1.
    pf = __import__('lib348').phase_frac
    fr = max(float(min(x, 1 - x)) for x in (pf(F(1), F(b * B), F(b * (A + j) + r), F(1))
                                            for j in range(0, n, 97) for r in range(b)))
    e = n * (L * L)**2
    print(f"q=1 h=1 full mask: largest sampled distance of the phase to an integer (60-digit evaluation) {fr:.1e}; "
          f"block energy = n L^4 = {e} "
          f"vs 7BL^3 = {7*B*L**3}: {'FAILS' if e > 7*B*L**3 else 'holds'}")
    # parent-dependent mask w_r^(j) = conj(y_j(r)): every block sum is L^2 exactly.
    print(f"parent-dependent complex mask: block energy = n L^4 = {e} vs 7BL^3 = {7*B*L**3}: "
          f"{'FAILS' if e > 7*B*L**3 else 'holds'}")
    # quadrant mask per parent (binary): computed, and the lower bound P_j >= b/(4 sqrt 2) checked per parent
    for q in (1.5, 2 / 3):
        m = float(b * B)
        worst, en = 1e9, 0.0
        for j in range(n):
            ys = [fwave(1.0, m, float(b * (A + j) + r), q) for r in range(b)]
            best = 0.0
            for k in range(4):   # quadrant k: angle in [k pi/2 - pi/4, k pi/2 + pi/4)
                c = complex(cos(k * pi / 2), sin(k * pi / 2))
                sel = [z for z in ys if (z * c.conjugate()).real >= abs((z * c.conjugate()).imag)]
                best = max(best, abs(sum(sel)))
            worst = min(worst, best / (b / (4 * sqrt(2))))
            en += best * best
        print(f"quadrant mask per parent q={q:.4f}: min over parents of P_j/(b/(4 sqrt2)) {worst:.4f}; "
              f"sum P_j^2 / (n b^2) {en/(n*b*b):.4f}")


if __name__ == '__main__':
    part = sys.argv[1]
    allm = ['full', 'binary', 'i^r', 'adv0']
    if part == 'a':
        for L in (9, 10):
            for h in (1, -1, 1.5):
                B = int(32 * abs(h) * L * L)
                A = B / 8
                n = floor(B - A)
                for q in (1.5, 2 / 3):
                    case(L, h, q, L * L, B, A, n, allm, far_check=(h == 1 and L == 9))
        L, h = 9, 1
        B = 32 * 81
        for q in (1.5, 2 / 3):
            case(L, h, q, 2 * 81 + 5, B, B / 8, floor(B - B / 8), allm, False)
    elif part == 'b':
        for h in (1, -1):
            L = 12
            B = 32 * L * L
            for q in (1.5, 2 / 3):
                case(L, h, q, L * L, B, B / 8, floor(B - B / 8), ['full', 'adv0'], False)
        print("== mutant small dropped: B = 16 L^2 at L = 9, 10 (7BL^3 still below nL^4) ==")
        for L in (9, 10):
            B = 16 * L * L
            for q in (1.5, 2 / 3):
                case(L, 1, q, L * L, B, B / 8, floor(B - B / 8), allm, False)
        controls()
