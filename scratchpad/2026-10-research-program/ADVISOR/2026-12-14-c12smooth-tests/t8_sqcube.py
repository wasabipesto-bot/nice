"""t8: the advisor's turn-3 square-cube address test (Lemma 2A, its reference code transcribed), run on every digit that
survives the cube-cube tests 1A + 1B (cov3) at one base, both ends; every returned witness is re-checked by evaluating
the two digits directly from the definitions (cube digit floor(b*{Phi(k)}), square digit from the closed forms of the
square's high and low digits).  Prints the survivors of both tests and the counts.
Usage: t8_sqcube.py b SURVIVORFILE (lines "U b x ...")"""
import sys
from math import gcd

def square_cube_witness(m, x, high):
    b = m + 1; x2 = x * x; X = x2 * x; q, s = divmod(x2, m)
    g = gcd(x2, m); M = m // g; u = x2 // g; a = pow(u, -1, M) if M > 1 else 0
    m2 = m * m; m3 = m2 * m; gm2 = g * m2
    N = (m + 9) // 10 - 6
    if high: sigma, Q, sp, k0, dk, lo, hi = 1, q, s, 2, 1, 1, N
    else: sigma, Q, sp, k0, dk, lo, hi = -1, -q - 1, m - s, -1, -1, 3, N + 2
    def Wnum(k): return (X * (m2 * (k * (k - 1) // 2) + m * k + 1) - sigma * x2 * m) % m3
    k = k0; W = Wnum(k); dW = (Wnum(k + dk) - W) % m3; ddW = (X * m2) % m3
    for _ in range(N):
        n, r = divmod(W, gm2)
        for nn, E in ((n, r), (n + 1, r - gm2)):
            if not (-m2 < E < m2): continue
            t = (a * nn) % M
            t = lo + (t - lo) % M
            if t > hi: continue
            F = (Q + sp + g * nn) % m
            if 0 <= m2 * F + m * sp + b * E < m3: return k, t, E
        W = (W + dW) % m3; dW = (dW + ddW) % m3; k += dk
    return None

def cube_digit(m, x, k):
    b = m + 1; den = m ** 3
    return b * ((x ** 3 * ((k * (k - 1) // 2) * m * m + k * m + 1)) % den) // den

def square_digit(m, x, high, t):
    q, s = divmod(x * x, m)
    if high:   # digit j = t + 1 of (x/m)^2: N = (q + (j-1)s) mod m, digit N + [N + s >= m]
        Nn = (q + t * s) % m; return Nn + (Nn + s >= m)
    k = t - 1  # low digit k >= 2 of x^2/m^2: N_k = ((k+1)s - q - 1) mod m, digit N_k + [N_k >= s]
    Nk = ((k + 1) * s - q - 1) % m; return Nk + (Nk >= s)

if __name__ == '__main__':
    b = int(sys.argv[1]); m = b - 1
    xs = [int(l.split()[2]) for l in open(sys.argv[2]) if l.startswith('U ')]
    if len(sys.argv) > 3: xs = [int(v) for v in sys.argv[3].split(',')]
    surv = []; badwit = 0
    for x in xs:
        res = {}
        for high in (False, True):
            w = square_cube_witness(m, x, high)
            if w is not None:
                k, t, E = w
                if cube_digit(m, x, k) != square_digit(m, x, high, t): badwit += 1; print('BAD WITNESS', x, high, w)
            res[high] = w
        if res[False] is None or res[True] is None:
            surv.append(x); print('SURVIVOR', x, 'low survives' if res[False] is None else '', 'high survives' if res[True] is None else '',
                                  'g=%d' % gcd(x * x, m), flush=True)
        elif len(xs) <= 5: print('witnesses', x, res)
    print(f'b={b} digits tested {len(xs)} survivors {len(surv)} {surv[:20]} bad witnesses {badwit}')
