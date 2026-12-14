/* lemma1.c -- exact value of the advisor's square-progression discrepancy (Lemma 1):
 *   E = sum_{j != 0} V(j) P(r j),  V(j) = |sum_{(u,v) in B_a} e(jv/M)|^2 / B^2,  P = Fejer kernel of the triangle
 *   weight of half-width N on Z/M, B_a = {|u| <= a, |v| <= 3a, |3tu + v| <= 3a}.
 * Computed in real space:  sum_j V(j) P(rj) = (M/B^2) sum_{|kappa|<N} ((N-|kappa|)/N^2) A_c(kappa r mod M),
 * A_c = autocorrelation of the v-profile c(v) = #{u : (u,v) in B_a}; E = that - 1 (the j = 0 term is 1).
 * Also prints the parts with |j| <= J0 = 0.62 M^(1/3) is NOT separable in real space; we print E only.
 * usage: lemma1 M a N r t      (r: a cube root of 3 mod M)  */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <stdint.h>
typedef long long ll;
static ll fdiv(ll a, ll b) { ll q = a / b; if ((a % b) && ((a < 0) != (b < 0))) q--; return q; }
static ll cdiv(ll a, ll b) { return -fdiv(-a, b); }
static ll inv(ll a, ll n) { ll t = 0, nt = 1, r = n, nr = ((a % n) + n) % n; while (nr) { ll q = r / nr, x; x = t - q * nt; t = nt; nt = x; x = r - q * nr; r = nr; nr = x; } return (t % n + n) % n; }
int main(int argc, char **argv) {
    ll M = atoll(argv[1]), a = atoll(argv[2]), N = atoll(argv[3]), r = atoll(argv[4]), t = atoll(argv[5]);
    ll V = 3 * a; ll W = 2 * V;              /* v in [-V, V], shifts in [-W, W] */
    double *c = calloc(2 * V + 1, sizeof(double));
    ll B = 0;
    for (ll v = -V; v <= V; v++) {
        /* u in [-a, a] with -3a <= 3tu + v <= 3a  */
        ll lo, hi;
        if (t > 0) { lo = cdiv(-3 * a - v, 3); hi = fdiv(3 * a - v, 3); }
        else { lo = cdiv(v - 3 * a, 3); hi = fdiv(v + 3 * a, 3); }
        if (lo < -a) lo = -a; if (hi > a) hi = a;
        ll cnt = hi >= lo ? hi - lo + 1 : 0;
        c[v + V] = (double)cnt; B += cnt;
    }
    double *A = calloc(2 * W + 1, sizeof(double));
    for (ll s = 0; s <= W; s++) {            /* A_c symmetric */
        double acc = 0;
        for (ll v = -V; v + s <= V; v++) acc += c[v + V] * c[v + s + V];
        A[s + W] = A[-s + W] = acc;
    }
    ll ri = inv(r, M);
    long double tot = 0;
    for (ll s = -W; s <= W; s++) {
        ll k = (ll)(((__int128)((s % M) + M) * ri) % M); if (k > M / 2) k -= M;   /* kappa = s / r, centred */
        if (k > -N && k < N) tot += (long double)(N - llabs(k)) / ((long double)N * N) * A[s + W];
    }
    long double S = (long double)M / ((long double)B * B) * tot;
    printf("M=%lld a=%lld N=%lld r=%lld t=%lld B=%lld (9a^2+5a+1=%lld) E=%.6Lf  [claimed <= 0.04]\n", M, a, N, r, t, B,
           9 * a * a + 5 * a + 1, S - 1.0L);
    return 0;
}
