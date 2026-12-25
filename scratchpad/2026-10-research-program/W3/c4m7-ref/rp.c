/* Referee of W3/C4-M7.md (my own program, from the pinned definitions; shape enumeration as in my rcount.c for C4-M6).
 * Usage: rp b s e Pmax Hmax gmax [hmin]
 *   e = 1: class shapes, g = gcd(3 b h^2 al be P, B);  e = 0: g = gcd(3 h^2 al be P, B);  B = b^s.
 * For every shape (h, al, be), gcd(al, be) = 1, P = al + be <= Pmax, hmin <= h <= Hmax, h P < B, with P <= g <= gmax, and EVERY c
 * in [0, g): Z(c) = {z in [0, g) : |nu(z)| < V}, nu = centred residue of 3 h z (z + c g) mod g^2, V = g^2/(P B) (|nu| < V tested
 * exactly as |nu| P B < g^2).  Consecutive triples: small iff S = 3 h Q' exactly; runs = maximal blocks of small triples.
 * For every run C (all exact integer arithmetic unless marked [ld]):
 *   RN: all points on one quadratic 3h z^2 + lam z + mu (lam = N/Dn reduced), checked point by point;
 *   A: every small triple 3h d1 d2 < 2V; d_C^2 < r^2 (r^2 = 2V/(3h)); no small triple when 3h >= 2V;
 *   B: every pair u < w on one side of z* = -lam/(6h): (w-u)(|w-z*|+|u-z*|) < r^2; window -r^2/(2 d_C) < z* < g + r^2/(2 d_C);
 *      side remark: span of each side < r;
 *   C: (lam - 3hcg) d_C in g^2 Z; distinct vertices per Z(c) <= 3; delta (reduced denominator of phi) < r;
 *   D: mu in (g^2/delta) Z; per vertex: at most one T = -m_C in [-V, V); every T < 4V^2/(3h) [ld]; points of all runs with that
 *      vertex <= 6r + 4;  total points in runs (union) <= 18r + 12;
 *   RN parts used by RP: #isolated <= #big + 2, #big < 3 + (12hg)^(1/3) [ld];
 *   RP: kub <= 17 + (12hg)^(1/3) + 18 r [ld];  E0 (e = 0): kub <= 46.7 D, and its two steps (12hg)^(1/3) <= 4.17 hM,
 *      r <= sqrt2 D;  E1 (e = 1): kub <= (17 + 4.17 b^(1/3) + 25.5 b^(1/2)) D_t, step r <= sqrt(2b) D_t;
 *      C2' (e = 1, b = p^a, s >= 2): kub <= (17 + 44.1 b^(1/3)) D_t, step r <= 2.214 b^(1/4) D_t.
 *   Symmetry (the [J] of section 2): Z(c) minus {0} invariant under z -> g - z at c = g - 1 (every g) and at c = g/2 - 1 (g even).
 * Mutants (each should fail somewhere): A: 3h d1 d2 < V; B: window with r^2/(4 d_C); B': z* in [0, g); C: <= 1 vertex;
 *   C': (lam - 3hcg) in g^2 Z; D: per vertex <= 2r + 1; D': per vertex <= r + 2; RP: kub <= (12hg)^(1/3);
 *   E0 steps without h: (12hg)^(1/3) <= 4.17 M, r <= sqrt2 M; E1 step without b: r <= sqrt2 D_t; C2' step at s = 1 (run with s = 1).
 */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <stdint.h>
typedef __int128 i128;
static long gcdl(long a, long b) { if (a < 0) a = -a; if (b < 0) b = -b; while (b) { long t = a % b; a = b; b = t; } return a; }
static i128 gcdi(i128 a, i128 b) { if (a < 0) a = -a; if (b < 0) b = -b; while (b) { i128 t = a % b; a = b; b = t; } return a; }
static i128 absi(i128 a) { return a < 0 ? -a : a; }
static long inv(long a, long m) { long t = 0, nt = 1, r = m, nr = a % m; while (nr) { long q = r / nr, x; x = t - q * nt; t = nt; nt = x; x = r - q * nr; r = nr; nr = x; } return t < 0 ? t + m : t; }
static i128 mod(i128 a, i128 m) { i128 r = a % m; return r < 0 ? r + m : r; }
#define NF 40
static long F[NF]; static const char *FN[NF] = {
 "RN quadratic", "A small triple", "A d_C<r", "A no-run range", "B pair", "B window", "B side span<r", "C(a) lattice", "C <=3 vertices", "C delta<r",
 "D mu coset", "D one T in [-V,V)", "D T<4V^2/3h", "D <=6r+4 per vertex", "RP total <=18r+12", "RN iso<=big+2", "RN big<3+cbrt", "RP kub bound", "E0 kub<=46.7D", "E0 step cbrt",
 "E0 step r", "E1 kub", "E1 step r", "C2' kub", "C2' step r", "sym c=g-1", "sym c=g/2-1",
 "MUT A 3h d1d2<V", "MUT B window r^2/4d", "MUT B' z* in [0,g)", "MUT C <=1 vertex", "MUT C' no d_C", "MUT D <=2r+1", "MUT D' <=r+2", "MUT RP kub<=cbrt(12hg)",
 "MUT E0 cbrt no h", "MUT E0 r no h", "MUT E1 r no b", "MUT C2' step (s=1 only)", "" };
int main(int argc, char **argv) {
    long b = atol(argv[1]), s = atol(argv[2]), e = atol(argv[3]), Pmax = atol(argv[4]), Hmax = atol(argv[5]), gmax = atol(argv[6]);
    long hmin = argc > 7 ? atol(argv[7]) : 1;
    long B = 1; for (int i = 0; i < s; i++) B *= b;
    long pb = 0; { long n = b; for (long d = 2; d * d <= n; d++) if (n % d == 0) { pb = d; while (n % d == 0) n /= d; if (n > 1) pb = -1; break; } if (!pb) pb = b; }
    int pp = pb > 0;
    long *cnt = malloc(sizeof(long) * (gmax + 1)), *start = malloc(sizeof(long) * (gmax + 2)), *fill = malloc(sizeof(long) * (gmax + 1));
    long *list = NULL; long lcap = 0;
    long shapes = 0, pairs = 0, skipped = 0, nruns = 0;
    long maxV = 0, maxR = 0; long wV[5] = {0}, wR[5] = {0};
    double mx[8] = {0}; long wh[8][5]; const char *MN[8] = {"d_C/r", "pts per vertex/(6r+4)", "run pts/(18r+12)", "kub/(17+cbrt+18r)", "kub/(46.7D) e=0", "kub/E1 const D_t", "kub/C2' const D_t", "pts per vertex/(r+1)"};
    long R2 = 0, R2odd = 0, V2 = 0;
    for (long P = 2; P <= Pmax; P++) for (long al = 1; al < P; al++) {
        long be = P - al; if (gcdl(al, be) != 1) continue;
        for (long h = hmin; h <= Hmax && h * P < B; h++) {
            i128 Q3 = (i128)3 * (e ? b : 1) * h * h * al * be * P;
            long g = gcdl((long)(Q3 % B), B); if (g == 0) g = B;
            if (g < P) continue;
            if (g > gmax) { skipped++; continue; }
            shapes++;
            i128 g2 = (i128)g * g; i128 PB = (i128)P * B; long double V = (long double)g2 / (long double)PB;
            long double r = sqrtl(2 * V / (3.0L * h)); long double cb = cbrtl(12.0L * h * g);
            long M = al > be ? al : be, D = h * M;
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
                        long u; if (side == 0) { if (!((i128)a0 * PB < g2)) continue; u = 0; } else { if (a0 == 0 || !((i128)(g - a0) * PB < g2)) continue; u = g - 1; }
                        long rhs = ((u - a1) % g + g) % g;
                        if (tz == 0) { if (rhs == 0) { if (pass == 0) all0++; else for (long c = 0; c < g; c++) list[fill[c]++] = z; } continue; }
                        if (rhs % d) continue;
                        long gd = g / d; long c0 = (long)((i128)(rhs / d) * inv(tz / d, gd) % gd);
                        for (long c = c0; c < g; c += gd) { if (pass == 0) cnt[c]++; else list[fill[c]++] = z; }
                    }
                }
            }
            /* step checks (shape level) */
            if (e == 0) {
                if (cb > 4.17L * h * M + 1e-12L) F[19]++; if (r > sqrtl(2.0L) * D + 1e-12L) F[20]++;
                if (cb > 4.17L * M + 1e-12L) F[35]++; if (r > sqrtl(2.0L) * M + 1e-12L) F[36]++;
            } else {
                if (r > sqrtl(2.0L * b) * D + 1e-12L) F[22]++; if (r > sqrtl(2.0L) * D + 1e-12L) F[37]++;
                if (pp && s >= 2 && r > 2.214L * powl(b, 0.25L) * D + 1e-12L) F[24]++;
                if (pp && s == 1 && r > 2.214L * powl(b, 0.25L) * D + 1e-12L) F[38]++;
            }
            for (long c = 0; c < g; c++) {
                long k = fill[c] - start[c]; long *zs = list + start[c];
                for (long i = 1; i < k; i++) { long v = zs[i], j = i - 1; while (j >= 0 && zs[j] > v) { zs[j + 1] = zs[j]; j--; } zs[j + 1] = v; }
                pairs++;
                i128 *nu = malloc(sizeof(i128) * (k > 0 ? k : 1)); char *sm = calloc(k > 0 ? k : 1, 1); char *cov = calloc(k > 0 ? k : 1, 1);
                int *vid = malloc(sizeof(int) * (k > 0 ? k : 1));
                for (long i = 0; i < k; i++) { i128 v = ((i128)3 * h % g2) * (((i128)zs[i] * ((i128)zs[i] + (i128)c * g)) % g2) % g2; if (v > g2 / 2) v -= g2; nu[i] = v; }
                /* symmetry */
                if (c == g - 1 || (g % 2 == 0 && c == g / 2 - 1)) {
                    int ok = 1; for (long i = 0; i < k; i++) if (zs[i] != 0) { long m = g - zs[i]; long lo = 0, hi = k - 1, f = 0; while (lo <= hi) { long md = (lo + hi) / 2; if (zs[md] == m) { f = 1; break; } if (zs[md] < m) lo = md + 1; else hi = md - 1; } if (!f) ok = 0; }
                    if (!ok) F[c == g - 1 ? 25 : 26]++;
                }
                long nbig = 0;
                for (long i = 0; i + 2 < k; i++) {
                    long d1 = zs[i + 1] - zs[i], d2 = zs[i + 2] - zs[i + 1], hp = gcdl(d1, d2), ap = d1 / hp, bp = d2 / hp, Pp = ap + bp;
                    i128 Qp = (i128)hp * hp * ap * bp * Pp; i128 S = (i128)bp * nu[i] - (i128)Pp * nu[i + 1] + (i128)ap * nu[i + 2];
                    sm[i] = (S == 3 * (i128)h * Qp);
                    if (sm[i]) { cov[i] = cov[i + 1] = cov[i + 2] = 1;
                        if (!((i128)3 * h * d1 * d2 * PB < 2 * g2)) F[1]++;
                        if (!((i128)3 * h * d1 * d2 * PB < g2)) F[27]++;
                        if (!((i128)3 * h * PB < 2 * g2)) F[3]++; }
                    else nbig++;
                }
                long iso = 0; for (long i = 0; i < k; i++) if (!cov[i]) iso++;
                if (iso > nbig + 2) F[15]++;
                if (!((long double)nbig < 3 + cb - 1e-12L)) F[16]++;
                /* runs */
                i128 vN[64], vD[64]; long vcnt[64]; long nv = 0; long R = 0; for (long i = 0; i < k; i++) vid[i] = -1;
                char *inv_ = calloc(k > 0 ? k : 1, 1); /* union of run points */
                i128 tV[64]; int tVset[64]; for (int q = 0; q < 64; q++) tVset[q] = 0; /* T in [-V, V) per vertex (same vertex => same Dn) */
                for (long i = 0; i + 2 < k;) {
                    if (!sm[i]) { i++; continue; }
                    long j = i; while (j + 1 + 2 < k && sm[j + 1]) j++;
                    long p0 = i, p1 = j + 2; R++; nruns++;
                    long dC = 0; for (long q = p0; q < p1; q++) dC = gcdl(dC, zs[q + 1] - zs[q]);
                    i128 Dn = zs[p0 + 1] - zs[p0]; i128 N = (nu[p0 + 1] - nu[p0]) - (i128)3 * h * (zs[p0 + 1] + zs[p0]) * Dn;
                    i128 gg = gcdi(N, Dn); if (gg == 0) gg = Dn; N /= gg; Dn /= gg;
                    /* RN: every point on the quadratic: (nu - 3h z^2) Dn - N z constant */
                    i128 K0 = (nu[p0] - (i128)3 * h * zs[p0] * zs[p0]) * Dn - N * zs[p0];
                    for (long q = p0; q <= p1; q++) if ((nu[q] - (i128)3 * h * zs[q] * zs[q]) * Dn - N * zs[q] != K0) F[0]++;
                    /* mu = K0 / Dn */
                    if (!((i128)3 * h * dC * dC * PB < 2 * g2)) F[2]++;
                    { long double dr = (long double)dC / r; if (dr > mx[0]) { mx[0] = dr; wh[0][0] = h; wh[0][1] = al; wh[0][2] = be; wh[0][3] = c; wh[0][4] = g; } }
                    /* C(a) */
                    i128 lam3 = N - (i128)3 * h * c * g * Dn; /* (lam - 3hcg) * Dn */
                    if (mod(lam3 * dC, Dn * g2) != 0) F[7]++;
                    if (mod(lam3, Dn * g2) != 0) F[31]++;
                    i128 delta = Dn * g2 / gcdi(lam3, Dn * g2);
                    if (!(delta * delta * 3 * h * PB < 2 * g2)) F[9]++;
                    if (mod(K0 * delta, Dn * g2) != 0) F[10]++;
                    /* B: window */
                    if (!(N * PB * dC < 2 * g2 * Dn && -N * PB * dC < (i128)6 * h * Dn * PB * dC * g + 2 * g2 * Dn)) F[5]++;
                    if (!(N * PB * dC < g2 * Dn && -N * PB * dC < (i128)6 * h * Dn * PB * dC * g + g2 * Dn)) F[28]++;
                    /* z* = -N/(6h Dn) in [0, g): -N >= 0 and -N < 6h Dn g */
                    if (!(-N >= 0 && -N < (i128)6 * h * Dn * g)) F[29]++;
                    i128 Q = (i128)6 * h * Dn, A = -N;
                    long lmin = -1, lmax = -1, rmin = -1, rmax = -1;
                    for (long q = p0; q <= p1; q++) { i128 sq = (i128)zs[q] * Q - A; if (sq <= 0) { if (lmin < 0) lmin = zs[q]; lmax = zs[q]; } if (sq >= 0) { if (rmin < 0) rmin = zs[q]; rmax = zs[q]; }
                        for (long w = q + 1; w <= p1; w++) { i128 sw = (i128)zs[w] * Q - A; if ((sq >= 0 && sw >= 0) || (sq <= 0 && sw <= 0)) {
                            if (!((i128)(zs[w] - zs[q]) * (absi(sw) + absi(sq)) * 3 * h * PB < 2 * g2 * Q)) F[4]++; } } }
                    if (lmin >= 0 && !((i128)(lmax - lmin) * (lmax - lmin) * 3 * h * PB < 2 * g2)) F[6]++;
                    if (rmin >= 0 && !((i128)(rmax - rmin) * (rmax - rmin) * 3 * h * PB < 2 * g2)) F[6]++;
                    /* vertex id */
                    long id = -1; for (long t = 0; t < nv; t++) if (vN[t] == N && vD[t] == Dn) id = t;
                    if (id < 0) { if (nv >= 64) { printf("more than 64 vertices: abort\n"); return 1; } vN[nv] = N; vD[nv] = Dn; vcnt[nv] = 0; id = nv++; }
                    /* T = -m_C = N^2/(12 h Dn^2) - K0/Dn  [ld for the upper test; exact for [-V, V)] */
                    i128 tau = N * N - (i128)12 * h * Dn * K0; /* T = tau / (12 h Dn^2) */
                    int inV = (tau * PB < (i128)12 * h * Dn * Dn * g2) && (tau * PB >= -(i128)12 * h * Dn * Dn * g2);
                    long double T = (long double)tau / (12.0L * h * (long double)Dn * (long double)Dn);
                    if (!inV && T >= V && !(T < 4 * V * V / (3.0L * h) * (1 + 1e-15L))) F[12]++;
                    if (inV) { if (tVset[id]) { if (tV[id] != tau) F[11]++; } else { tVset[id] = 1; tV[id] = tau; } }
                    for (long q = p0; q <= p1; q++) { if (vid[q] != id && vid[q] >= 0) { /* point shared with a run of another vertex: count for both */ vcnt[id]++; } else if (vid[q] != id) { vid[q] = id; vcnt[id]++; } inv_[q] = 1; }
                    i = j + 1;
                }
                if (nv > 3) F[8]++; if (nv > 1) { F[30]++; V2++; }
                if (nv > maxV) { maxV = nv; wV[0] = h; wV[1] = al; wV[2] = be; wV[3] = c; wV[4] = g; }
                if (R > maxR) { maxR = R; wR[0] = h; wR[1] = al; wR[2] = be; wR[3] = c; wR[4] = g; }
                if (R >= 2) { R2++; if (g % 2) R2odd++; }
                long tot = 0; for (long i = 0; i < k; i++) tot += inv_[i];
                for (long t = 0; t < nv; t++) { long n = vcnt[t];
                    if (n > 4 && !((i128)(n - 4) * (n - 4) * 3 * h * PB <= 72 * g2)) F[13]++;
                    if ((long double)n > 2 * r + 1 + 1e-12L) F[32]++;
                    if ((long double)n > r + 2 + 1e-12L) F[33]++;
                    long double q1 = n / (6 * r + 4); if (q1 > mx[1]) { mx[1] = q1; wh[1][0] = h; wh[1][1] = al; wh[1][2] = be; wh[1][3] = c; wh[1][4] = g; }
                    long double q7 = n / (r + 1); if (q7 > mx[7]) { mx[7] = q7; wh[7][0] = h; wh[7][1] = al; wh[7][2] = be; wh[7][3] = c; wh[7][4] = g; } }
                if (tot > 12 && !((i128)(tot - 12) * (tot - 12) * 3 * h * PB <= 648 * g2)) F[14]++;
                { long double q = tot / (18 * r + 12); if (q > mx[2]) { mx[2] = q; wh[2][0] = h; wh[2][1] = al; wh[2][2] = be; wh[2][3] = c; wh[2][4] = g; } }
                long double kb = 17 + cb + 18 * r; if (!((long double)k <= kb + 1e-9L)) F[17]++;
                if ((long double)k > cb + 1e-12L) F[34]++;
                { long double q = k / kb; if (q > mx[3]) { mx[3] = q; wh[3][0] = h; wh[3][1] = al; wh[3][2] = be; wh[3][3] = c; wh[3][4] = g; } }
                if (e == 0) { long double q = k / (46.7L * D); if (q > 1) F[18]++; if (q > mx[4]) { mx[4] = q; wh[4][0] = h; wh[4][1] = al; wh[4][2] = be; wh[4][3] = c; wh[4][4] = g; } }
                else { long double q = k / ((17 + 4.17L * cbrtl(b) + 25.5L * sqrtl(b)) * D); if (q > 1) F[21]++; if (q > mx[5]) { mx[5] = q; wh[5][0] = h; wh[5][1] = al; wh[5][2] = be; wh[5][3] = c; wh[5][4] = g; }
                    if (pp && s >= 2) { long double q2 = k / ((17 + 44.1L * cbrtl(b)) * D); if (q2 > 1) F[23]++; if (q2 > mx[6]) { mx[6] = q2; wh[6][0] = h; wh[6][1] = al; wh[6][2] = be; wh[6][3] = c; wh[6][4] = g; } } }
                free(nu); free(sm); free(cov); free(vid); free(inv_);
            }
        }
    }
    printf("b=%ld s=%ld e=%ld Pmax=%ld h=%ld..%ld: shapes %ld (skipped g>%ld: %ld), (shape,c) pairs %ld, runs %ld; max distinct vertices %ld (h=%ld al=%ld be=%ld c=%ld g=%ld), (shape,c) with >= 2 vertices %ld; max R %ld (h=%ld al=%ld be=%ld c=%ld g=%ld), R>=2: %ld (odd g: %ld)\n",
           b, s, e, Pmax, hmin, Hmax, shapes, gmax, skipped, pairs, nruns, maxV, wV[0], wV[1], wV[2], wV[3], wV[4], V2, maxR, wR[0], wR[1], wR[2], wR[3], wR[4], R2, R2odd);
    printf("  largest:"); for (int t = 0; t < 8; t++) if (mx[t] > 0) printf(" %s %.6f (h=%ld al=%ld be=%ld c=%ld g=%ld);", MN[t], mx[t], wh[t][0], wh[t][1], wh[t][2], wh[t][3], wh[t][4]); printf("\n");
    printf("  failures:"); for (int t = 0; t < 27; t++) printf(" [%s] %ld;", FN[t], F[t]); printf("\n");
    printf("  mutants:"); for (int t = 27; t < 39; t++) printf(" [%s] %ld;", FN[t], F[t]); printf("\n");
    return 0;
}
