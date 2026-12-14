/* t7_chirp.c -- Test 2 of turn 2: the chirp lemma (Lemma 3) checked exactly.
 * For the hexagon B_a, column j: w(i) = W(i,j)/p_j = |sum_{(u,v) in B_a} e(-(iu+jv)/M)|^2 / (M^2 B p_j), i in Z/M (exact,
 * O(M*a)); for a coefficient d, E(beta) = |sum_i w(i) e((-d*i^2/2 + beta*i)/M)| for EVERY beta (O(M^2) with a table).
 * Prints max_beta E against the advisor's Ufast(d) (and c(h0)).  usage: t7_chirp M a j d1 d2 ...  */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
typedef long long ll;
static ll M, a;
static double cfun(int D) { return (1 + 0.00857 * D + 0.000029 * (double)D * D) / sqrt((double)D); }
static ll cabsM(ll x) { x %= M; if (x < 0) x += M; return x < M - x ? x : M - x; }
static double ufast(ll d, int *h0out) {
    int h0 = 51; double L = 1;
    for (int h = 1; h <= 50; h++) { ll e = cabsM((ll)h * d); if (e <= 2 * a) { if (h < h0) h0 = h; L += (1 + (h <= 25)) * (e <= a ? 1.0 : 0.5); } }
    double u = cfun(h0); double v = cfun(51) * sqrt(L); if (v < u) u = v; if (u > 1) u = 1;
    *h0out = h0; return u;
}
int main(int argc, char **argv) {
    M = atoll(argv[1]); a = atoll(argv[2]); ll j = atoll(argv[3]);
    double *cs = malloc(sizeof(double) * M), *sn = malloc(sizeof(double) * M), *w = malloc(sizeof(double) * M);
    for (ll k = 0; k < M; k++) { cs[k] = cos(2 * M_PI * k / M); sn[k] = sin(2 * M_PI * k / M); }
    /* column sums S_u = sum_{v in I_u} e(-jv/M), I_u = [max(-3a, -3a-3u), min(3a, 3a-3u)] (t = +1) */
    ll nu = 2 * a + 1; double *Sr = malloc(sizeof(double) * nu), *Si = malloc(sizeof(double) * nu);
    double B = 0;
    for (ll u = -a; u <= a; u++) {
        ll lo = -3 * a > -3 * a - 3 * u ? -3 * a : -3 * a - 3 * u, hi = 3 * a < 3 * a - 3 * u ? 3 * a : 3 * a - 3 * u;
        double sr = 0, si = 0;
        for (ll v = lo; v <= hi; v++) { ll k = ((-j * v) % M + M) % M; sr += cs[k]; si += sn[k]; B += 1; }
        Sr[u + a] = sr; Si[u + a] = si;
    }
    double tot = 0;
    for (ll i = 0; i < M; i++) {
        double re = 0, im = 0;
        for (ll u = -a; u <= a; u++) { ll k = ((-i * u) % M + M) % M; re += cs[k] * Sr[u + a] - sn[k] * Si[u + a]; im += cs[k] * Si[u + a] + sn[k] * Sr[u + a]; }
        w[i] = re * re + im * im; tot += w[i];
    }
    for (ll i = 0; i < M; i++) w[i] /= tot;          /* normalize: sum w = 1 (= W(.,j)/p_j) */
    ll inv2 = (M + 1) / 2;
    for (int q = 4; q < argc; q++) {
        ll d = atoll(argv[q]) % M; if (d < 0) d += M;
        ll *ph = malloc(sizeof(ll) * M);
        for (ll i = 0; i < M; i++) { ll i2 = (i * i) % M; ph[i] = (M - (( (d * inv2) % M) * i2) % M) % M; }
        double best = 0; ll bb = 0;
        for (ll beta = 0; beta < M; beta++) {
            double re = 0, im = 0; ll bi = 0;
            for (ll i = 0; i < M; i++) { ll k = ph[i] + bi; if (k >= M) k -= M; re += w[i] * cs[k]; im += w[i] * sn[k]; bi += beta; if (bi >= M) bi -= M; }
            double E = sqrt(re * re + im * im); if (E > best) { best = E; bb = beta; }
        }
        int h0; double U = ufast(d, &h0);
        printf("M=%lld a=%lld j=%lld d=%lld: max_beta E = %.4f at beta=%lld; Ufast = %.4f (h0 = %d, c(h0) = %.3f) -> %s\n",
               M, a, j, d, best, bb, U, h0, cfun(h0), best <= U + 1e-9 ? "ok" : "VIOLATION");
        free(ph);
    }
    return 0;
}
