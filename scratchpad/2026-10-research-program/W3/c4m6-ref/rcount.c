/* Referee of W3/C4-M6.md: runs R(c), Proposition RN, LB0, LB2, Lemma VS, and max kub/D_t (my own program).
 * Usage: rcount b s e Pmax Hmax gmax      (e = 1: class shapes, g = gcd(3 b h^2 al be P, B); e = 0: g = gcd(3 h^2 al be P, B))
 * For every shape (h, al, be), gcd(al, be) = 1, P = al + be <= Pmax, h <= Hmax (and h P < B), with P <= g <= gmax, and EVERY c:
 * Z(c) = {z in [0, g) : |nu(z)| < V}, nu = centred residue of 3 h z (z + c g) mod g^2, V = g^2/(P B) (lists built with the coset
 * method: since V < g each z lies on at most two cosets of c).  Consecutive triples of Z(c): S = be' nu1 - P' nu2 + al' nu3;
 * small iff S = 3 h Q' (j = 0), big otherwise; R(c) = number of maximal runs of consecutive small triples.
 * Checks: RN (isolated points <= #big + 2; every run has <= 2 sqrt(2V/(3h)) + 2 points; #big <= 3 + (12hg)^(1/3);
 * kub <= #big + 2 + R (2 sqrt(2V/(3h)) + 2)); LB0 at c = 0; LB2 at c* = g/gcd(g, 3h) - 1 when g even and 4 | 3h;
 * VS (b a prime power): (a) sqrt(V/(3h)) <= 6^(1/4) b^(3/4) B^(-1/4) D_t, (b) (12hg)^(1/3) <= 72^(1/3) b^(1/3) D_t.
 * Mutant: run size <= sqrt(2V/(3h)) + 1.  Reports: largest R(c) (and the shape), largest max_c kub / D_t. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <stdint.h>
typedef __int128 i128;
static long gcdl(long a, long b) { if (a < 0) a = -a; if (b < 0) b = -b; while (b) { long t = a % b; a = b; b = t; } return a; }
static long inv(long a, long m) { long t = 0, nt = 1, r = m, nr = a % m; while (nr) { long q = r / nr, x; x = t - q * nt; t = nt; nt = x; x = r - q * nr; r = nr; nr = x; } return t < 0 ? t + m : t; }
int main(int argc, char **argv) {
    long b = atol(argv[1]), s = atol(argv[2]), e = atol(argv[3]), Pmax = atol(argv[4]), Hmax = atol(argv[5]), gmax = atol(argv[6]);
    long B = 1; for (int i = 0; i < s; i++) B *= b;
    long pb = 0; { long n = b; for (long d = 2; d * d <= n; d++) if (n % d == 0) { pb = d; while (n % d == 0) n /= d; if (n > 1) pb = -1; break; } if (!pb) pb = b; }
    int pp = pb > 0;
    long *cnt = malloc(sizeof(long) * (gmax + 1)), *start = malloc(sizeof(long) * (gmax + 2)), *fill = malloc(sizeof(long) * (gmax + 1));
    long *list = NULL; long lcap = 0;
    long shapes = 0, pairs = 0, skipped = 0, fIso = 0, fRun = 0, fBig = 0, fTot = 0, fLB0 = 0, fLB2 = 0, nLB2 = 0, fVSa = 0, fVSb = 0, mRun = 0;
    long Rmax = 0, Rh = 0, Ral = 0, Rbe = 0, Rc = 0, R2count = 0; double best = 0; long bh = 0, bal = 0, bbe = 0, bk = 0;
    for (long P = 2; P <= Pmax; P++) for (long al = 1; al < P; al++) {
        long be = P - al; if (gcdl(al, be) != 1) continue;
        for (long h = 1; h <= Hmax && h * P < B; h++) {
            i128 Q3 = (i128)3 * (e ? b : 1) * h * h * al * be * P;
            long g = gcdl((long)(Q3 % B), B); if (g == 0) g = B;
            if (g < P) continue;
            if (g > gmax) { skipped++; continue; }
            shapes++;
            i128 g2 = (i128)g * g; double V = (double)g2 / ((double)P * B);
            /* pass 1: counts per c; pass 2: fill */
            long all0 = 0;
            for (int pass = 0; pass < 2; pass++) {
                if (pass == 0) for (long c = 0; c < g; c++) cnt[c] = 0;
                else { start[0] = 0; for (long c = 0; c < g; c++) start[c + 1] = start[c] + cnt[c] + all0; if (start[g] > lcap) { lcap = start[g] + 16; list = realloc(list, sizeof(long) * lcap); } for (long c = 0; c < g; c++) fill[c] = start[c]; }
                for (long z = 0; z < g; z++) {
                    i128 a = ((i128)3 * h % g2) * ((i128)z * z % g2) % g2;
                    long a1 = (long)(a / g), a0 = (long)(a % g);
                    long tz = (long)(((i128)3 * h % g) * (z % g) % g);
                    long d = gcdl(tz, g);
                    for (int side = 0; side < 2; side++) {
                        long u; if (side == 0) { if (!(a0 < V)) continue; u = 0; } else { if (a0 == 0 || !((double)(g - a0) < V)) continue; u = g - 1; }
                        long rhs = ((u - a1) % g + g) % g;
                        if (tz == 0) { if (rhs == 0) { if (pass == 0) all0++; else for (long c = 0; c < g; c++) list[fill[c]++] = z; } continue; }
                        if (rhs % d) continue;
                        long gd = g / d; long c0 = (long)((i128)(rhs / d) * inv(tz / d, gd) % gd);
                        for (long c = c0; c < g; c += gd) { if (pass == 0) cnt[c]++; else list[fill[c]++] = z; }
                    }
                }
            }
            long D = h * (al > be ? al : be); double r3 = sqrt(V / (3.0 * h)), runb = 2 * sqrt(2 * V / (3.0 * h)) + 2;
            long kmaxc = 0;
            for (long c = 0; c < g; c++) {
                long k = fill[c] - start[c]; long *zs = list + start[c];
                /* sort small arrays (insertion; z inserted in increasing order except the 'all' ones) */
                for (long i = 1; i < k; i++) { long v = zs[i], j = i - 1; while (j >= 0 && zs[j] > v) { zs[j + 1] = zs[j]; j--; } zs[j + 1] = v; }
                if (k > kmaxc) kmaxc = k;
                pairs++;
                long nbig = 0, R = 0, inrun = 0, covered_n = 0; long runpts = 0; int *cov = calloc(k > 0 ? k : 1, sizeof(int));
                i128 *nu = malloc(sizeof(i128) * (k > 0 ? k : 1));
                for (long i = 0; i < k; i++) { i128 v = ((i128)3 * h % g2) * (((i128)zs[i] * ((i128)zs[i] + (i128)c * g)) % g2) % g2; if (v > g2 / 2) v -= g2; nu[i] = v; }
                for (long i = 0; i + 2 < k; i++) {
                    long d1 = zs[i + 1] - zs[i], d2 = zs[i + 2] - zs[i + 1], hp = gcdl(d1, d2), ap = d1 / hp, bp = d2 / hp, Pp = ap + bp;
                    i128 Qp = (i128)hp * hp * ap * bp * Pp; i128 S = (i128)bp * nu[i] - (i128)Pp * nu[i + 1] + (i128)ap * nu[i + 2];
                    int small = (S == 3 * (i128)h * Qp);
                    if (small) { cov[i] = cov[i + 1] = cov[i + 2] = 1; if (!inrun) { R++; inrun = 1; runpts = 3; } else runpts++; if (runpts > runb + 1e-9) fRun++; if (runpts > sqrt(2 * V / (3.0 * h)) + 1 + 1e-9) mRun++; }
                    else { nbig++; inrun = 0; }
                }
                long iso = 0; for (long i = 0; i < k; i++) if (!cov[i]) iso++; (void)covered_n;
                if (iso > nbig + 2) fIso++;
                if (nbig > 3 + cbrt(12.0 * h * g) + 1e-9) fBig++;
                if (k > nbig + 2 + R * runb + 1e-9) fTot++;
                if (R > Rmax) { Rmax = R; Rh = h; Ral = al; Rbe = be; Rc = c; }
                if (R >= 2) R2count++;
                if (c == 0 && k < (long)ceil(r3 - 1e-12)) fLB0++;
                free(cov); free(nu);
            }
            if (g % 2 == 0 && (3 * h) % 4 == 0) { long cs = g / gcdl(g, 3 * h) - 1; long k = fill[cs] - start[cs]; nLB2++; if (k < 2 * (long)ceil(r3 - 1e-12) - 1) fLB2++; }
            if (pp) { if (r3 > pow(6, 0.25) * pow(b, 0.75) * pow(B, -0.25) * D + 1e-9) fVSa++; }
            if (cbrt(12.0 * h * g) > cbrt(72.0) * cbrt((double)b) * D + 1e-9) fVSb++;
            double rr = (double)kmaxc / D; if (rr > best) { best = rr; bh = h; bal = al; bbe = be; bk = kmaxc; }
        }
    }
    printf("b=%ld s=%ld e=%ld Pmax=%ld Hmax=%ld: shapes %ld (skipped g>%ld: %ld), (shape, c) pairs %ld; largest R(c) = %ld (h=%ld al=%ld be=%ld c=%ld), pairs with R >= 2: %ld; largest max_c kub/D_t %.3f (h=%ld al=%ld be=%ld kub=%ld); b^(1/4) %.2f b^(1/3) %.2f b^((3-s)/4) %.2f\n",
           b, s, e, Pmax, Hmax, shapes, gmax, skipped, pairs, Rmax, Rh, Ral, Rbe, Rc, R2count, best, bh, bal, bbe, bk, pow(b, 0.25), cbrt((double)b), pow(b, (3.0 - s) / 4));
    printf("  RN: isolated > #big + 2: %ld; run longer than 2 sqrt(2V/3h) + 2: %ld; #big > 3 + (12hg)^(1/3): %ld; total bound: %ld | LB0 failures %ld; LB2 at c*: %ld shapes, failures %ld | VS (a) %s failures %ld, (b) failures %ld | mutant run <= sqrt(2V/3h) + 1 fails %ld\n",
           fIso, fRun, fBig, fTot, fLB0, nLB2, fLB2, pp ? "(prime power)" : "(not applicable)", fVSa, fVSb, mRun);
    return 0;
}
