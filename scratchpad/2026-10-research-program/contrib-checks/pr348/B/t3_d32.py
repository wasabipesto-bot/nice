"""T3: power_scale at its smallest admissible size, D = 32, h = 1, b = B = 2^25, A = B/8, n = 7B/8, on a SAMPLE
of parents (the statement sums over all n = 29,360,128 parents: not computable here).
P_j = max over cuts |S_c - S_a| = diameter of the prefix points; bracketed rigorously by the widths in four
directions (0, 45, 90, 135 degrees): W <= P_j <= W / cos(pi/8).
Phase: anchored every C = 4096 digits at 60 digits (Decimal: phi(r0) mod 1, alpha = h q x0^(q-1) mod 1,
beta = h q (q-1)/2 x0^(q-2)/m), cubic term bounded below 1e-17 turns, then double inside the chunk:
per-term phase error below 2e-12 turns (argument up to 2 pi * 4096 in libm), so each sum is off by at most
2 pi * 2^25 * 2e-12 < 5e-4, plus rounding of 2^25 additions of size <= 2^25: < 0.3 in all."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sys, time
from fractions import Fraction as F
from decimal import Decimal as Dm, localcontext
from math import cos, sin, pi
from lib348 import dec, dpow, PREC

C = 4096


def anchors(b, B, A, j, q, h=1):
    """For each chunk start r0: (phi(r0) mod 1, alpha mod 1, beta) as doubles."""
    m = F(b) * F(B)
    out = []
    with localcontext() as c:
        c.prec = PREC + 20
        md, hd = dec(m), dec(h)
        qd = dec(q)
        for r0 in range(0, b, C):
            x = dec(F(b) * (F(A) + j) + r0) / md
            xq = dpow(x, q)
            ph = hd * md * xq
            ph -= ph.to_integral_value(rounding='ROUND_FLOOR')
            al = hd * qd * xq / x
            al -= al.to_integral_value(rounding='ROUND_FLOOR')
            be = hd * qd * (qd - 1) / 2 * xq / (x * x) / md
            out.append((float(ph), float(al), float(be)))
    return out


def peak_bracket(b, anc, anc0=None):
    """w = 1 (anc0 None) or w_r = conj(e(phi_{j0}(r))) (anc0 = anchors of parent j0)."""
    tw = 2 * pi
    x = y = 0.0
    mins = [0.0] * 4
    maxs = [0.0] * 4
    s2 = 0.7071067811865476
    for ci, r0 in enumerate(range(0, b, C)):
        p0, a, be = anc[ci]
        if anc0 is not None:
            q0, a0, be0 = anc0[ci]
            p0, a, be = p0 - q0, a - a0, be - be0
        for t in range(min(C, b - r0)):
            th = tw * (p0 + t * (a + t * be))
            x += cos(th)
            y += sin(th)
            u, v = (x + y) * s2, (x - y) * s2
            if x < mins[0]: mins[0] = x
            elif x > maxs[0]: maxs[0] = x
            if y < mins[1]: mins[1] = y
            elif y > maxs[1]: maxs[1] = y
            if u < mins[2]: mins[2] = u
            elif u > maxs[2]: maxs[2] = u
            if v < mins[3]: mins[3] = v
            elif v > maxs[3]: maxs[3] = v
    W = max(maxs[i] - mins[i] for i in range(4))
    return W, W / cos(pi / 8), abs(complex(x, y))


if __name__ == '__main__':
    D = 32
    b = B = D**5
    A = F(B, 8)
    n = 7 * B // 8
    q = F(3, 2) if sys.argv[1] == '3/2' else F(2, 3)
    mode = sys.argv[2]
    per_parent_budget = (64 * B * b * b / (D * D * n))**0.5
    print(f"D={D} b=B={b} A={A} n={n} q={q}: the bound (i) says RMS_j P_j <= sqrt(64 B b^2/(D^2 n)) = "
          f"{per_parent_budget:.6g} (= b/{b/per_parent_budget:.4f})")
    if mode == 'full':
        js = [0, 1, n // 2, n - 1]
        for j in js:
            t0 = time.time()
            W, U, full = peak_bracket(b, anchors(b, B, A, j, q))
            print(f"  w=1 parent j={j}: {W:.6g} <= P_j <= {U:.6g}; |full sum| {full:.6g}; P_j/b <= {U/b:.3e} "
                  f"({time.time()-t0:.0f}s)")
            sys.stdout.flush()
    else:
        j0 = n // 2
        a0 = anchors(b, B, A, j0, q)
        for dj in (0, 1, 2**10, 2**20):
            t0 = time.time()
            W, U, full = peak_bracket(b, anchors(b, B, A, j0 + dj, q), a0)
            print(f"  fixed mask adversarial for j0={j0}: parent j0+{dj}: {W:.6g} <= P <= {U:.6g}; P/b <= {U/b:.3e} "
                  f"({time.time()-t0:.0f}s)")
            sys.stdout.flush()
