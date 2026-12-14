"""Referee A, PR2: seam of the digit circle for a fixed-type cube piece.
PROOF (7) predicts: density at (residue r, y -> 1) = density at (residue r-1, y -> 0).
Counts cube digits of one long piece in the top and bottom 1/K of the digit
range, per residue mod R, and compares (r, top) with (r-1, bottom) [claimed]
and with (r, bottom), (r+1, bottom) [controls].  Standard library only."""
import sys
from math import comb

def Zc(a, c, u, v, p):
    L = u + v
    A = {0: -c}
    A[v] = A.get(v, 0) + (c - a)
    A[L] = A.get(L, 0) + a
    res = {0: 1}
    for _ in range(p):
        nr = {}
        for e1, t1 in res.items():
            for e2, t2 in A.items():
                nr[e1 + e2] = nr.get(e1 + e2, 0) + t1 * t2
        res = nr
    return res

def cube_roots(m, tau, lim=4):
    out = []
    for x in range(2, m - 1):
        if (x * x % m * x - tau) % m == 0:
            out.append(x)
            if len(out) >= lim:
                break
    return out

START = 4
def main(b, tau, R, K=128):
    m = b - 1
    L = -(-b // 5)
    roots = cube_roots(m, tau)
    if not roots:
        print('no root', b, tau); return
    c = roots[0]
    a = (7 * c + 3) % m or 5
    v = L // 2
    u = L - v
    Z = Zc(a, c, u, v, 3)
    # low cube end: positions 4 .. v-1, X = c^3
    above = [(e, t) for e, t in Z.items() if e > 0]
    X = sum(t for _, t in above); W = sum(e * t for e, t in above)
    top = [0] * R; bot = [0] * R; N = 0
    for k in range(START, v):
        P = sum(t * comb(e - k - 1, 2) for e, t in above)
        G = m * m * P + m * (W - (k + 1) * X) + X
        rem = G % m**3
        if rem == 0:
            continue
        d = ((m + 1) * rem) // m**3
        N += 1
        if K * d >= (K - 1) * (m + 1):
            top[d % R] += 1
        elif K * d < (m + 1):
            bot[d % R] += 1
    scale = R * K / N
    claimed = max(abs(top[r] - bot[(r - 1) % R]) for r in range(R)) * scale
    ctrl0 = max(abs(top[r] - bot[r]) for r in range(R)) * scale
    ctrl1 = max(abs(top[r] - bot[(r + 1) % R]) for r in range(R)) * scale
    print(f'b={b} m%R={m % R} R={R} tau={tau} c={c} X%m={X % m} N={N} K={K} '
          f'top={top} bot={bot} maxdiff(r,r-1)={claimed:.3f} ctrl(r,r)={ctrl0:.3f} ctrl(r,r+1)={ctrl1:.3f} '
          f'(densities; expected count/cell ~ {N / (R * K):.1f})')

if __name__ == '__main__':
    import os
    START = int(os.environ.get('SEAM_START', '4'))
    for spec in sys.argv[1:]:
        b, tau, R = map(int, spec.split(':'))
        main(b, tau, R)
        sys.stdout.flush()
