# Data for the director's leads 1, 2, 4 (C4-QX.md). Parameters (b, s, e) pinned or virtual.
# N = b^(2s+e), U = b^(s+e), B = b^s, valid x in [U/b, U), T(x, y) = B^2 x^3 + 3B x^2 y + 3 x y^2.
# Lead 1: for every pair x < x' of valid prefixes, S1(x, x') = #{y < B : T(x, y) - T(x', y) mod N lies in (-U, U)}
#   (by Lemma A of C4-QW every suffix of a (W*) rectangle containing x, x' is counted), split into y with residue 0
#   (no carry) and nonzero (carry); compared with H1 = (d B^3/N)^(1/3) + (N/(d B))^(1/2) + 1, d = x' - x.
# Lead 4: the same maxima by g = gcd(3d, N).
# Lead 2 (dual): for every pair y1 < y2, S2(y1, y2) = the largest number of valid x whose residues
#   T(x, y1) - T(x, y2) mod N lie in one open arc of length 2U; compared with
#   H2 = (e' U^2)^(1/3) + U/B + (U/(B e'))^(1/2) + 1, e' = y2 - y1.
import sys
from math import gcd

def run(b, s, e, sample):
    N, U, B = b ** (2 * s + e), b ** (s + e), b ** s
    xs = list(range(U // b, U))
    if sample and len(xs) > sample:
        step = len(xs) // sample
        xs1 = xs[::step]
    else:
        xs1 = xs
    T = {x: [(B * B * x ** 3 + 3 * B * x * x * y + 3 * x * y * y) % N for y in range(B)] for x in xs}
    best = (0, None); bestr = (0, None); bestc = (0, None); byg = {}
    for i, x in enumerate(xs1):
        Tx = T[x]
        for x2 in xs1[i + 1:]:
            T2 = T[x2]
            n0 = nc = 0
            for y in range(B):
                r = (Tx[y] - T2[y]) % N
                if r == 0:
                    n0 += 1
                elif r < U or r > N - U:
                    nc += 1
            S = n0 + nc
            d = x2 - x
            H1 = (d * B ** 3 / N) ** (1 / 3) + (N / (d * B)) ** 0.5 + 1
            g = gcd(3 * d, N)
            if S > best[0]: best = (S, (x, x2, d, g, n0, nc, round(H1, 2)))
            if S / H1 > bestr[0]: bestr = (S / H1, (x, x2, d, g, n0, nc, S, round(H1, 2)))
            if nc > bestc[0]: bestc = (nc, (x, x2, d, g, n0, nc, round(H1, 2)))
            key = g
            if S > byg.get(key, (0,))[0]: byg[key] = (S, nc, d, round(H1, 2))
    print('b=%d s=%d e=%d N=%d U=%d B=%d prefixes used %d/%d' % (b, s, e, N, U, B, len(xs1), len(xs)))
    print('  lead 1: max S1 %d at (x, x2, d, gcd(3d,N), #no-carry, #carry, H1) %s' % (best[0], best[1]))
    print('  lead 1: max S1/H1 %.3f at %s' % bestr)
    print('  lead 1: most carry suffixes for one pair %d at %s' % bestc)
    print('  lead 4: by g = gcd(3d, N): ' + '; '.join('g=%d: S1 %d (carry %d) d=%d H1=%s' % (g, *byg[g]) for g in sorted(byg)[:12]))
    # lead 2
    if B <= 120:
        best2 = (0, None); best2r = (0, None)
        for y1 in range(B):
            for y2 in range(y1 + 1, B):
                res = sorted((T[x][y1] - T[x][y2]) % N for x in xs)
                res2 = res + [r + N for r in res]
                j = 0; m = 0
                for i in range(len(res)):
                    while res2[j] - res2[i] < 2 * U - 1 and j < i + len(res):
                        j += 1
                    m = max(m, j - i)
                ep = y2 - y1
                H2 = (ep * U * U) ** (1 / 3) + U / B + (U / (B * ep)) ** 0.5 + 1
                if m > best2[0]: best2 = (m, (y1, y2, round(H2, 2)))
                if m / H2 > best2r[0]: best2r = (m / H2, (y1, y2, m, round(H2, 2)))
        print('  lead 2: max S2 %d at (y1, y2, H2) %s; max S2/H2 %.3f at %s' % (best2[0], best2[1], best2r[0], best2r[1]))
    sys.stdout.flush()

if __name__ == '__main__':
    sample = int(sys.argv[1])
    for a in sys.argv[2:]:
        b, s, e = map(int, a.split(','))
        run(b, s, e, sample)
