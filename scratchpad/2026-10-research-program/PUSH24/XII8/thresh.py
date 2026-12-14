"""XII-8: thresholds of the certificate (PROOF.md sections 4, 6, 7).

  E(theta, G, m)        the bound for the non-resonant part (decreasing in m);
  exc_sup(...)          a rigorous upper bound, valid for every m >= m0 at once, of
                        sup over splits w in [theta m, L/2] of  R_res + err + eps  for the family a + c = m;
  exc_threshold(...)    the least m0 on a grid for which that bound is < 1/2.

python3 -I thresh.py      prints the tables used in PROOF.md."""
import sys, os, math
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib8 import Fhat


def Ebar(y, G, m):
    """8 sqrt(m/G) (m+1) / ((y m - 4)((m+1)/5 - y m - 4)): bound of err for w = y m (PROOF Lemma 5)"""
    return 8 * math.sqrt(m / G) * (m + 1) / ((y * m - 4) * ((m + 1) / 5 - y * m - 4))


def E(theta, G, m):
    return Ebar(theta, G, m)


def sinc2(t):
    if abs(t) < 1e-12: return 1.0
    s = math.sin(math.pi * t) / (math.pi * t)
    return s * s


# the exceptional family a + c = m: (weights index step, C) with z_i = C i / m at resonant index j = step * i
EXC = {
    (3, 9): dict(step=1, C=30, seg='centre'),      # G = 3, tau = +-9:  X5, X3 = +-10 a^3 = +-90 (mod 3m)
    (4, 8): dict(step=1, C=20, seg='centre'),      # G = 4, tau = +-8:  10 a^3 = +-80 (mod 4m)
    (4, 16): dict(step=1, C=40, seg='centre'),
    (4, 24): dict(step=1, C=60, seg='centre'),
    (4, 32): dict(step=1, C=80, seg='centre'),
    (8, 24): dict(step=1, C=30, seg='centre'),     # G = 8, tau = +-24: 10 a^3 = +-240 (mod 8m)
    (9, 27): dict(step=2, C=15, seg='X1'),         # G = 9: 5 a^3 = (+-135 + 9m)/2 (mod 9m): only even j resonate
}


def exc_sup(G, tau, theta, m0, cells=20000):
    """upper bound of sup_w Phi for every m >= m0 (see the module docstring); returns (bound, y at the maximum)"""
    p = EXC[(G, tau)]; step, C = p['step'], p['C']
    idx = [i for i in range(1, 2 * G) if step * i < 2 * G]
    Ft = {i: Fhat(step * i / G) + 1.0 / m0 for i in idx}
    kap = {i: (math.pi * i * C / m0 / math.sin(math.pi * i * C / m0)) ** 2 for i in idx}
    lip = sum(2 * Ft[i] * kap[i] * math.pi * i for i in idx)
    # non-resonant indices of the kernel (G = 9, odd j): D_T <= 1 / (T sin(pi * 0.49))^2, T >= (theta m0 - 4)/2
    odd = 0.0
    if step == 2:
        Tmin = (theta * m0 - 4) / 2
        odd = sum(2 * (Fhat(j / G) + 1.0 / m0) for j in range(1, 2 * G, 2)) / (Tmin * math.sin(math.pi * 0.49)) ** 2
    eps = 3 * math.pi ** 2 / (4 * (m0 + 1) ** 3)
    ymax = 0.1 + 0.5 / m0
    dy = (ymax - theta) / cells
    worst = (-1.0, None)
    for n in range(cells):
        y0 = theta + n * dy; y1 = y0 + dy
        xlo = C * (y0 / 2 - 2.0 / m0); xhi = C * y1 / 2; xm = (xlo + xhi) / 2
        S = sum(2 * Ft[i] * kap[i] * sinc2(i * xm) for i in idx) + lip * (xhi - xlo) / 2
        val = S + odd + max(Ebar(y0, G, m0), Ebar(y1, G, m0)) + eps
        if val > worst[0]: worst = (val, y0)
    return worst


def exc_threshold(G, tau, theta, lo=100000, hi=20000000, step=1000):
    """least m0 (multiple of step) with exc_sup < 1/2; None if not below hi"""
    if exc_sup(G, tau, theta, hi)[0] >= 0.5: return None
    a, b = lo // step, hi // step
    if exc_sup(G, tau, theta, a * step)[0] < 0.5: return a * step
    while b - a > 1:
        mid = (a + b) // 2
        if exc_sup(G, tau, theta, mid * step)[0] < 0.5: b = mid
        else: a = mid
    return b * step


def gen_threshold(G, theta, Rstar):
    """least m with E(theta, G, m) + Rstar + eps < 1/2 (E is decreasing)"""
    lo, hi = 1000, 10 ** 12
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if E(theta, G, mid) + Rstar + 3 * math.pi ** 2 / (4 * (mid + 1) ** 3) < 0.5: hi = mid
        else: lo = mid
    return hi


if __name__ == '__main__':
    print('generic pairs: least m with E(theta, G, m) + R* + eps < 1/2')
    print('  G   theta   R*=0.001   R*=0.01    R*=0.2     R*=0.4')
    for G in (3, 4, 8, 9):
        for th in (0.07, 0.075, 0.08):
            print('  %d   %.3f   %9d  %9d  %9d  %9d' % (G, th, gen_threshold(G, th, 0.001), gen_threshold(G, th, 0.01),
                                                       gen_threshold(G, th, 0.2), gen_threshold(G, th, 0.4)))
    print('family a + c = m: least m0 (grid 1000) such that sup_w Phi < 1/2 for every m >= m0; value of the bound at m0')
    print('  G  |tau|  theta    m0        bound    at y')
    for (G, tau) in sorted(EXC):
        for th in (0.07, 0.075, 0.08):
            m0 = exc_threshold(G, tau, th)
            if m0 is None: print('  %d  %3d   %.3f   none below 2e7' % (G, tau, th)); continue
            bd, y = exc_sup(G, tau, th, m0)
            print('  %d  %3d   %.3f   %9d  %.5f  %.4f' % (G, tau, th, m0, bd, y))
