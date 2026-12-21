/* Referee B, PR 144: own exact covering decision for a key (h, z, A, B, g) and a direction sign.
   Arcs from my own derivation (CHECK-B.md, section 3), scaled by Q = 2 h D M T (all endpoints integral):
     good arc of q (half-open):  [ -s n B Q/h - l Q/D + H Q ,  length Q/10 - (u'-l) Q/D - 2 H Q )
     bad arc of p (closed):      [ -s n A Q/h - u' Q - K Q ,  width g Q/(2h) + (u'-l) Q + 2 K Q ]
   Decision per band is COMPLETE for this arc system: for every elementary q-segment, the closed bad arcs of the
   terms whose good arc contains the segment must have empty common intersection (checked at every arc start).
   Partition of (band, start range): same scheme as described in NOTES (T doubling to 128, then start bisection
   depth 3, bands with (lo+1)/T <= 2/125 vacuous).
   Input: lines "h z A B g"; output: same + " P+ P-" (1 = covered).  Also counts band attempts. */
#include <stdio.h>
#include <stdlib.h>
typedef long long ll;
static const ll M = 16000000;
static ll md(ll a, ll q) { ll r = a % q; return r < 0 ? r + q : r; }
static ll attempts = 0;

static int cmpll(const void *a, const void *b) { ll x = *(const ll *)a, y = *(const ll *)b; return x < y ? -1 : x > y; }

static int band(ll h, ll z, ll A, ll B, ll g, int s, ll lo, ll T, ll start, ll stop) {
    ll D = z * z, Q = 2 * h * D * M * T;
    ll gs[160], gl[160], bs[160], bw[160];
    int cnt = 0;
    attempts++;
    for (ll n = 0; n < 160; n++) {
        ll an = n * h + start, bn = n * h + stop;
        ll E = 3 * D * bn + 3 * z + D + 1, F = z * z * z * bn + 4 * D + 1;
        ll lQD = z * z * z * an * (an - 1) * lo * h;            /* l Q / D */
        ll uQD = z * z * z * bn * (bn + 1) * (lo + 1) * h;      /* u' Q / D */
        ll HQ = (E + 50) * 2 * h * T;
        ll KQ = (E + F + 2) * 2 * h * D * T;
        ll step = Q / h;
        __int128 g0 = -(__int128)s * n * B * step - lQD + HQ;
        ll glen = Q / 10 - (uQD - lQD) - 2 * HQ;
        __int128 b0 = -(__int128)s * n * A * step - D * uQD - KQ;
        ll bwid = g * (Q / (2 * h)) + D * (uQD - lQD) + 2 * KQ;
        if (Q % h || Q % 10 || Q % (2 * h)) { fprintf(stderr, "scale\n"); exit(2); }
        if (glen <= 0 || bwid >= Q) continue;
        gs[cnt] = (ll)(((g0 % Q) + Q) % Q); gl[cnt] = glen;
        bs[cnt] = (ll)(((b0 % Q) + Q) % Q); bw[cnt] = bwid;
        cnt++;
    }
    if (cnt == 0) return 0;
    ll ends[321]; int ne = 0;
    ends[ne++] = 0;
    for (int i = 0; i < cnt; i++) { ends[ne++] = gs[i]; ends[ne++] = md(gs[i] + gl[i], Q); }
    qsort(ends, ne, sizeof(ll), cmpll);
    for (int e = 0; e < ne; e++) {
        if (e && ends[e] == ends[e - 1]) continue;
        ll pt = ends[e];
        int S[160], ns = 0;
        for (int i = 0; i < cnt; i++) if (md(pt - gs[i], Q) < gl[i]) S[ns++] = i;
        if (ns == 0) return 0;
        /* is there a point in every closed bad arc of S? test each arc start */
        for (int a = 0; a < ns; a++) {
            ll p = bs[S[a]];
            int all = 1;
            for (int c = 0; c < ns && all; c++) if (md(p - bs[S[c]], Q) > bw[S[c]]) all = 0;
            if (all) return 0;
        }
    }
    return 1;
}

static int cover(ll h, ll z, ll A, ll B, ll g, int s, ll lo, ll T, ll a, ll b, int dep) {
    if ((lo + 1) * 125 <= 2 * T) return 1;
    if (band(h, z, A, B, g, s, lo, T, a, b)) return 1;
    if (T < 128) return cover(h, z, A, B, g, s, 2 * lo, 2 * T, a, b, dep) && cover(h, z, A, B, g, s, 2 * lo + 1, 2 * T, a, b, dep);
    if (dep && a < b) { ll c = (a + b) / 2; return cover(h, z, A, B, g, s, lo, T, a, c, dep - 1) && cover(h, z, A, B, g, s, lo, T, c + 1, b, dep - 1); }
    return 0;
}

int main(void) {
    ll h, z, A, B, g;
    while (scanf("%lld %lld %lld %lld %lld", &h, &z, &A, &B, &g) == 5) {
        ll before = attempts;
        int p = cover(h, z, A, B, g, 1, 0, 1, 2, h / g + 1, 3);
        int q = cover(h, z, A, B, g, -1, 0, 1, 2, h / g + 1, 3);
        printf("%lld %lld %lld %lld %lld %d %d %lld\n", h, z, A, B, g, p, q, attempts - before);
    }
    fprintf(stderr, "attempts %lld\n", attempts);
    return 0;
}
