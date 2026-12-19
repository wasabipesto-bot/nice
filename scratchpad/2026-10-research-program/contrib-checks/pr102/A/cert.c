/* Referee A, PR 102 §5: own implementation of the exact shift certificate.
   Derivation and identities tested separately (ident.py). Signed 128-bit arithmetic for all
   cleared quantities. Prints per-h totals and every unresolved case. */
#include <stdio.h>
#include <stdlib.h>
typedef __int128 i128;
typedef long long ll;
static const ll MM = 16000000LL;
static const ll SS = 1LL << 24;
static ll md(ll a, ll b) { ll r = a % b; return r < 0 ? r + b : r; }
static i128 md128(i128 a, i128 b) { i128 r = a % b; return r < 0 ? r + b : r; }
static ll gcdl(ll a, ll b) { if (a < 0) a = -a; if (b < 0) b = -b; while (b) { ll t = a % b; a = b; b = t; } return a; }

typedef struct { ll h, z, a, c, psi, E, B, X4, eps; } Case;
static ll nleaf, maxj, maxdep, nfail, nchecks;

/* does index j certify the whole interval lambda*M*S in [lo,hi] ? */
static int ok(const Case *C, ll lo, ll hi, ll j) {
    ll h = C->h, h2 = h*h, h3 = h2*h, e = C->eps;
    ll k = e*j;
    ll K = k*(k-1)/2;                       /* binomial(k,2), >= 0 */
    ll P = md(h*C->E % (4*h3) * md(k, 4*h3) + C->psi - e*C->c*h, 4*h3);  /* P mod 4h^3 */
    ll v = md(P + 2*h2, 4*h2) - 2*h2;       /* v in [-2h^2, 2h^2), v = P mod 4h^2 */
    ll Jh = md(C->X4 * md(K, h) + (P - v)/(4*h2), h);   /* J mod h */
    ll V = md(h2*md(C->E,h)%h3*md(K,h3) % h3 + h*C->psi % h3 * md(k,h3) + C->a*C->a*C->a + e*C->c*h2, h3);
    ll Ap = md(V - e*(C->c*h2 + C->a*C->a*h) + C->B*Jh*h2, h3);
    i128 TwoMS = (i128)2*MM*SS;
    i128 W = (i128)h3*TwoMS;
    i128 chg = (i128)h3 * (C->z*C->z*C->z) * (i128)K * (i128)(lo + hi);
    i128 Z1 = md128((i128)V*TwoMS + chg, W);
    i128 Z2 = Z1 + (i128)v*h*TwoMS;
    i128 Z3 = md128((i128)Ap*TwoMS + chg, W);
    i128 err = (i128)h3 * ((i128)8*K*(hi - lo) + (i128)2*SS*(12*j + 12));
    i128 unit = (i128)h3*2*SS;               /* 1/M in units of 1/W */
    nchecks++;
    i128 b1 = err + unit;
    if (!(Z1 > b1 && W - Z1 > b1)) return 0;
    i128 b2 = err + unit*(8*j + 18);
    if (!(Z2 > b2 && W - Z2 > b2)) return 0;
    i128 b3 = err + unit*48;
    if (!(Z3 > b3 && 5*(Z3 + b3) < 2*W)) return 0;
    return 1;
}

static int cover(const Case *C, ll lo, ll hi, int dep) {
    ll lim = 150; for (int i = 0; i < dep && lim < 50000; i++) lim *= 4; if (lim > 50000) lim = 50000;
    for (ll j = 2; j <= lim; j++) if (ok(C, lo, hi, j)) {
        nleaf++; if (j > maxj) maxj = j; if (dep > maxdep) maxdep = dep; return 1; }
    if (dep >= 30 || hi - lo <= 1) {
        printf("UNRESOLVED h=%lld z=%lld a=%lld c=%lld psi=%lld E=%lld B=%lld eps=%lld lo=%lld hi=%lld\n",
               C->h, C->z, C->a, C->c, C->psi, C->E, C->B, C->eps, lo, hi);
        return 0; }
    ll mid = lo + (hi - lo)/2;
    int r1 = cover(C, lo, mid, dep + 1);
    int r2 = cover(C, mid, hi, dep + 1);    /* continue even after a failure, to list all */
    return r1 && r2;
}

int main(void) {
    ll hs[3] = {3, 4, 9};
    ll lo0 = (ll)((i128)MM*SS/1000000000LL);   /* floor(M S / 10^9) <= M S lambda for m <= 10^9 */
    ll total = 0;
    for (int ih = 0; ih < 3; ih++) {
        ll h = hs[ih], Q = (h == 4) ? 4 : 3, h3 = h*h*h, mod = 4*h3;
        ll ncase = 0, nbad = 0; nleaf = maxj = maxdep = 0; nchecks = 0;
        ll nshape = 0;
        for (ll z = -2; z <= 2; z += 4)
        for (ll a = 1; a < h; a++) { if (gcdl(a, h) != 1) continue;
        for (ll n = 0; n < mod; n++) {
            ll x = z + a*n;                       /* representative of x mod 4h^3 */
            if (md(h*n, 4) != 0 || md(x, 2) != 0) continue;
            ll Y = x*x/4;
            if (gcdl(gcdl(h*n/4, Y), h) != 1) continue;     /* gcd(m/4, Y, h) = 1 */
            ll c = 2*z*a + a*a*n, psi = 3*z*a*a + a*a*a*n, E = 12*a + n*psi;
            if (md(Q*E, 4*h) != 0) continue;     /* A = Q E'/(4h) integral */
            ll A = Q*E/(4*h);
            if (gcdl(A, Q) != 1) continue;
            ll X4 = md(x*x*x/4, h);
            nshape++;
            for (ll B = 0; B < h; B++) { if (md(B*Y + c, h) != 0) continue;
            for (ll e = -1; e <= 1; e += 2) {
                Case C = {h, z, a, md(c, mod), md(psi, mod), md(E, mod), B, X4, e};
                ncase++;
                if (!cover(&C, lo0, SS, 0)) nbad++;
            }}
        }}
        total += ncase;
        printf("h=%lld Q=%lld shapes=%lld cases=%lld leaves=%lld maxj=%lld maxdepth=%lld unresolved=%lld checks=%lld\n",
               h, Q, nshape, ncase, nleaf, maxj, maxdep, nbad, nchecks);
        fflush(stdout);
    }
    printf("total cases %lld\n", total);
    return 0;
}
