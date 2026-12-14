"""Check that every cube-cube first collision in K3.out is a reflection wall with e in {1, 2}:
pair (k1, k2) = (k2 + e, k2) with 9t*(k1 + k2 - 1)/2*... i.e. X*e*(k1+k2-1)/2 + X*e/m == 0 mod 1/b-cell; we test the
exact wall congruence of Theorem W (q = 1, tau = 9t, P = (x^3 - 9t)/m): tau*(S - 1) + 2P == 0 (mod M), S = k1 + k2."""
import sys
ok = bad = 0
for line in open(sys.argv[1]):
    f = line.split()
    if f[0] != 'R' or f[8] != 'CC': continue
    side, b, M, x, t, pn, po = f[1], int(f[2]), int(f[3]), int(f[4]), int(f[5]), int(f[9]), int(f[10])
    m = b - 1; X = x ** 3; tau = 9 * t
    assert (X - tau) % m == 0
    P = (X - tau) // m
    if side == 'J':   # low digit j at k = -j-1
        k1, k2 = -po - 1, -pn - 1
    else:             # high cube digit number n at k = n-1 (pn, po negative)
        k1, k2 = -pn - 1, -po - 1
    S = k1 + k2
    if (tau * (S - 1) + 2 * P) % M == 0: ok += 1
    else: bad += 1
print(f"cube-cube first collisions at a wall (tau(S-1)+2P = 0 mod M): {ok}; not: {bad}")
