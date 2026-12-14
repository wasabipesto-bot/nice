/* hexerr.c -- the actual error of the advisor's hexagon count, for real K3 digits, at random translations.
 *   C = sum_{k,p} W_a(k-K, centred(rp - Y)) w(p - p0) [Q(k) = rp - n (mod M)],  Main = N*B/M^2,
 * W_a = normalized autocorrelation of B_a = {|u|<=a, |v|<=3a, |3tu+v|<=3a}, w(p) = max(1-|p|/N, 0),
 * Q(k) = (X/3)C(k,2) + (P/3)k mod M, r = s/3 = 3x'^2 mod M.  The advisor bounds |C - Main| (the l != 0 part plus the
 * small l = 0 discrepancy) by sqrt(M).  We print the distribution of (C - Main)/sqrt(M) over random (K, Y, p0, n).
 * usage: hexerr M a N trials seed      (uses the first K3 digit x' found, both signs t tried in order) */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <stdint.h>
typedef long long ll; typedef unsigned __int128 u128;
static ll M, a, N; static int t;
static ll md(ll x) { x %= M; return x < 0 ? x + M : x; }
static ll cen(ll x) { x = md(x); return x > M / 2 ? x - M : x; }
static ll inv(ll A, ll n) { ll T = 0, nt = 1, r = n, nr = md(A); while (nr) { ll q = r / nr, x; x = T - q * nt; T = nt; nt = x; x = r - q * nr; r = nr; nr = x; } return md(T); }
static ll mx(ll p, ll q) { return p > q ? p : q; } static ll mn(ll p, ll q) { return p < q ? p : q; }
/* overlap count |B ∩ (B + (u, v))| */
static ll overlap(ll u, ll v) {
    ll tot = 0;
    for (ll up = mx(-a, u - a); up <= mn(a, u + a); up++) {
        ll lo = -3 * a, hi = 3 * a;                         /* |v'| <= 3a */
        lo = mx(lo, -3 * a - 3 * t * up); hi = mn(hi, 3 * a - 3 * t * up);              /* |3t u' + v'| <= 3a */
        lo = mx(lo, v - 3 * a); hi = mn(hi, v + 3 * a);                               /* |v' - v| <= 3a */
        ll c = 3 * t * (up - u) - v;                                                   /* |3t(u'-u) + v' - v| <= 3a */
        lo = mx(lo, -3 * a - c); hi = mn(hi, 3 * a - c);
        if (hi >= lo) tot += hi - lo + 1;
    }
    return tot;
}
static uint64_t rs = 88172645463325252ULL;
static uint64_t xr(void) { rs ^= rs << 13; rs ^= rs >> 7; rs ^= rs << 17; return rs; }
int main(int argc, char **argv) {
    M = atoll(argv[1]); a = atoll(argv[2]); N = atoll(argv[3]); int trials = atoi(argv[4]); rs ^= (uint64_t)atoll(argv[5]);
    ll xp = 0;
    for (ll y = 1; y < M; y++) { ll c = (ll)((u128)y * y % M * y % M); ll v = md(3 * c); if (v == 1 || v == M - 1) { xp = y; t = v == 1 ? 1 : -1; break; } }
    if (!xp) { printf("M=%lld: no K3 digit\n", M); return 0; }
    ll r = md((ll)((u128)3 * xp % M * xp % M));
    ll A2 = md(3 * t);                                   /* X/3 = 9 x'^3 = 3t (mod M) */
    ll m = 3 * M; u128 X = (u128)(3 * xp) * (3 * xp) * (3 * xp);
    u128 num = t == 1 ? X - 9 : X + 9;
    ll Pp = (ll)((num / (u128)m) / 3 % (u128)M);   /* P/3 mod M */
    ll ri = inv(r, M);
    double B = 9.0 * a * a + 5.0 * a + 1, Main = N * B / ((double)M * M), sq = sqrt((double)M);
    double sum = 0, sum2 = 0, maxabs = 0;
    for (int tr = 0; tr < trials; tr++) {
        ll K = xr() % M, Y = xr() % M, p0 = xr() % M, n = xr() % M;
        double C = 0;
        for (ll u = -2 * a; u <= 2 * a; u++) {
            ll k = K + u;
            ll Q = md(md((ll)((u128)md(A2) * (u128)md(k * (k - 1) / 2) % M)) + md((ll)((u128)Pp * (u128)md(k) % M)));
            ll target = md(Q + n);                             /* r p = Q + n */
            ll p = (ll)((u128)target * ri % M);
            ll dp = cen(p - p0); if (dp <= -N || dp >= N) continue;
            ll v = cen(target - Y);
            if (v < -6 * a || v > 6 * a) continue;
            ll ov = overlap(u, v); if (!ov) continue;
            C += (double)ov / B * (1.0 - (double)llabs(dp) / N);
        }
        double e = (C - Main) / sq; sum += e; sum2 += e * e; if (fabs(e) > maxabs) maxabs = fabs(e);
    }
    printf("M=%lld x'=%lld t=%d r=%lld a=%lld N=%lld Main/sqrtM=%.4f trials=%d: (C-Main)/sqrtM mean %.4f rms %.4f max|.| %.4f\n",
           M, xp, t, r, a, N, Main / sq, trials, sum / trials, sqrt(sum2 / trials), maxabs);
    return 0;
}
