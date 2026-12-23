# Parameters of the even-k (-2, 1, 1) three-lane member with V <= -s - 2m (half-density third 0), and the anchor
# S = V^2/3 - 3s - 1 (mod p/3, in units U = p/180) for s = s0 + u, u = 0..umax.
import sys
from bre import canonical_j, valid_js

def row(k, umax):
    b = 1 << k; p = b - 1; L = (b + 3) // 5
    js = canonical_j(k, 3)
    out = []
    for j in js:
        m = 15 << j
        F = (p - 3 * (1 << (k - j))) // 5
        s0 = -(-(F + 2 * m) // (m - 1))
        for u in range(umax + 1):
            s = s0 + u; V = F - s * m
            o = L - 3 - s * m
            S = (V * V // 3 - 3 * s - 1) % (p // 3)
            out.append((j, m, s, V, (-s - V) / m, o, S * 180.0 / p))
    return out

if __name__ == "__main__":
    umax = int(sys.argv[1])
    for k in range(int(sys.argv[2]), int(sys.argv[3]) + 1, 4):
        for (j, m, s, V, dv, o, SU) in row(k, umax):
            print("k=%d j=%d m=%d s=%d V=%d (-s-V)/m=%.2f o=%d S mod 60U = %.3f U" % (k, j, m, s, V, dv, o, SU))
