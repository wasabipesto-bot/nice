# Lemma Q of W3/C4-QX.md, exhaustive at small (b, s, e) (my own program, from the definitions):
# for every pair x < x' of valid prefixes and every triple y1 < y2 < y3 < B, with T(x, y) = ((xB + y)^3 - y^3)/B
# computed from the cube, r_i = (T(x, y_i) - T(x', y_i)) mod N:
#   claim 1: 3 d D = (y3-y2) r1 - (y3-y1) r2 + (y2-y1) r3 (mod N), d = x - x', D = (y2-y1)(y3-y1)(y3-y2);
#   claim 2: if the windows agree, w(x, y_i) = w(x', y_i) for i = 1, 2, 3 ((W*) on {x, x'} x {y1, y2, y3}), then the
#            least absolute residue of 3dD mod N is < 2U(y3 - y1).
# Mutants: claim 1 without the factor 3; claim 2 with the bound U(y3 - y1).
# Also the b = 120 example (virtual s = 1, e = 0) by the definition.
import sys
def run(b, s, e):
    L = 2 * s + e; U, B, N = b ** (s + e), b ** s, b ** (2 * s + e); M = b ** (L + s)
    xs = range(U // b, U)
    Tt = {}; Wn = {}
    for x in xs:
        for y in range(B):
            c = (x * B + y) ** 3
            Tt[x, y] = (c - y ** 3) // B
            Wn[x, y] = (c // b ** L) % B
    n1 = f1 = m1 = n2 = f2 = m2 = 0; worst = 0.0
    for x in xs:
        for xp in xs:
            if xp <= x:
                continue
            d = x - xp
            P = [(Tt[x, y] - Tt[xp, y]) % N for y in range(B)]
            for y1 in range(B):
                for y2 in range(y1 + 1, B):
                    for y3 in range(y2 + 1, B):
                        D = (y2 - y1) * (y3 - y1) * (y3 - y2)
                        rhs = (y3 - y2) * P[y1] - (y3 - y1) * P[y2] + (y2 - y1) * P[y3]
                        n1 += 1
                        if (3 * d * D - rhs) % N: f1 += 1
                        if (d * D - rhs) % N: m1 += 1
                        if Wn[x, y1] == Wn[xp, y1] and Wn[x, y2] == Wn[xp, y2] and Wn[x, y3] == Wn[xp, y3]:
                            n2 += 1
                            r = (3 * d * D) % N; r = min(r, N - r)
                            if not r < 2 * U * (y3 - y1): f2 += 1
                            if not r < U * (y3 - y1): m2 += 1
                            worst = max(worst, r / (2 * U * (y3 - y1)))
    print('b=%d s=%d e=%d: triples %d, claim 1 failures %d, mutant (no 3) failures %d; (W*) triples %d, claim 2 failures %d, largest ratio to 2U(y3-y1) %.4f, mutant U(y3-y1) failures %d'
          % (b, s, e, n1, f1, m1, n2, f2, worst, m2), flush=True)

for (b, s, e) in [(5, 1, 0), (7, 1, 0), (10, 1, 0), (12, 1, 0), (16, 1, 0), (7, 1, 1), (10, 1, 1), (12, 1, 1), (14, 1, 1),
                  (4, 2, 0), (5, 2, 0), (6, 2, 0), (3, 2, 1), (4, 2, 1), (3, 3, 0)]:
    run(b, s, e)
# the b = 120 example
b, s, e = 120, 1, 0; B = U = 120; N = 14400
bad = 0; arcs = []
for x in range(1, 120):
    T = lambda y: ((x * B + y) ** 3 - y ** 3) // B
    v = (T(70) - T(50)) % N
    if v: bad += 1
print('b=120 (s=1, e=0): x in [1, 120): T(x,70) - T(x,50) = 0 mod N for %d of 119 prefixes (nonzero for %d)' % (119 - bad, bad))
H2 = (20 * U * U) ** (1 / 3) + U / B + (U / (B * 20)) ** 0.5 + 1
print('H2 = %.2f, 119/H2 = %.3f' % (H2, 119 / H2))
