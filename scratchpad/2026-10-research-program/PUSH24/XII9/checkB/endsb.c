/* Referee B: exact ends J, K from the definitions of [C12] (PUSH24/XII2/PROOF.md section 0), written from scratch
   (b-adic digits by the recursion R <- (R - d Q)/b, high digits by long division), for m = 9M.
     endsb one M x          : J(x), K(x) for one digit (validation)
     endsb base M R1 R9     : every digit x, M !| x, whose residue has a fraction a/q0 (q0 <= 17, lowest terms) with
                              |tau| <= R1 (3 !| x) or |t| <= R9 (3 | x); exact ends of all of them; classification as
                              K9 / residual (R) / odd listed (W) / unlisted (U); report.
   J(c): largest v <= L-1 with the low v digits of c^2/m^2 and -c^3/m^3 2v distinct values.
   K(a): largest u <= L-1 with digits z2+1..u-3 of (a/m)^2 and z3+1..u-4 of (a/m)^3 distinct; K >= 7.          */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef long long ll; typedef __int128 i128;
static ll m, b, M, Lc, Cc;
static uint32_t *stamp; static uint32_t ep = 0;
static ll gcdl(ll a, ll c) { if (a < 0) a = -a; if (c < 0) c = -c; while (c) { ll t = a % c; a = c; c = t; } return a; }
static ll cres(ll a, ll n) { a %= n; if (a < 0) a += n; return a > n / 2 ? a - n : a; }
static ll modb(i128 r) { ll d = (ll)(r % b); if (d < 0) d += b; return d; }
static int seen(ll d) { if (stamp[d] == ep) return 1; stamp[d] = ep; return 0; }

static ll Jend(ll c) {
    ep++;
    i128 Q2 = (i128)m * m, Q3 = Q2 * m;
    i128 R2 = (i128)c * c, R3 = -((i128)c * c * c);
    for (ll v = 1; v <= Lc - 1; v++) {
        ll d2 = modb(R2);                    /* Q2 = 1 mod b */
        R2 = (R2 - (i128)d2 * Q2) / b;
        ll d3 = modb(-R3);                   /* Q3 = -1 mod b */
        R3 = (R3 - (i128)d3 * Q3) / b;
        if (seen(d2)) return v - 1;
        if (seen(d3)) return v - 1;
    }
    return Lc - 1;
}
static ll Kend(ll a) {
    ep++;
    i128 Q2 = (i128)m * m, Q3 = Q2 * m;
    i128 r2 = (i128)a * a, r3 = (i128)a * a * a;
    /* leading zeros */
    ll z2 = 0, z3 = 0;
    { i128 r = r2; for (;;) { r *= b; if (r / Q2) break; z2++; } }
    { i128 r = r3; for (;;) { r *= b; if (r / Q3) break; z3++; } }
    ll j2 = 0, j3 = 0;     /* digits produced so far */
    ll K = Lc - 1;
    for (ll u = 1; u <= Lc - 1; u++) {
        ll js = u - 3, jc = u - 4; int col = 0;
        while (j2 < js) { j2++; r2 *= b; ll d = (ll)(r2 / Q2); r2 %= Q2; if (j2 >= z2 + 1 && seen(d)) col = 1; }
        while (j3 < jc) { j3++; r3 *= b; ll d = (ll)(r3 / Q3); r3 %= Q3; if (j3 >= z3 + 1 && seen(d)) col = 1; }
        if (col) { K = u - 1; break; }
    }
    return K < 7 ? 7 : K;
}

static int L9q[] = {1,1,1,1,2,2,3,4,4,5,5,5,6,7,7,7,8};
static int L9t[] = {1,2,3,4,1,3,3,1,3,1,2,3,3,1,2,3,1};
static int is_listed1(int q, ll tau) {
    static const int l1[] = {1,8,10,17,19,26,28,35,37,44,46,53,55,62,64,71,73,80,82,89,91,98,100,0};
    static const int l2[] = {7,11,25,29,43,47,61,65,79,83,97,0};
    static const int l4[] = {5,13,23,31,41,49,59,67,77,85,0};
    static const int l5[] = {4,13,14,22,23,31,32,41,49,58,59,67,68,76,77,0};
    static const int l7[] = {2,11,16,20,25,29,34,38,43,47,52,61,65,0};
    static const int l8[] = {1,17,19,35,37,53,0};
    const int *l = q == 1 ? l1 : q == 2 ? l2 : q == 4 ? l4 : q == 5 ? l5 : q == 7 ? l7 : q == 8 ? l8 : NULL;
    if (!l) return 0; ll t = tau < 0 ? -tau : tau;
    for (int i = 0; l[i]; i++) if (l[i] == t) return 1; return 0;
}

int main(int argc, char **argv) {
    M = atoll(argv[2]); m = 9 * M; b = m + 1; Lc = (b + 4) / 5; Cc = (177 * m + 1999) / 2000;
    stamp = calloc(b + 1, sizeof(uint32_t));
    if (!strcmp(argv[1], "one")) {
        ll x = atoll(argv[3]);
        printf("M=%lld m=%lld x=%lld J=%lld K=%lld L=%lld C=%lld\n", M, m, x, Jend(x), Kend(x), Lc, Cc);
        return 0;
    }
    ll R1 = atoll(argv[3]), R9 = atoll(argv[4]);
    ll n[4] = {0}, maxJ[4] = {0}, maxK[4] = {0}, xJ[4] = {0}, xK[4] = {0}, longc[4] = {0};
    const char *nm[4] = {"K9", "R(residual)", "W(odd listed)", "U(unlisted near)"};
    char lab[4][64] = {{0}};
    for (ll x = 1; x < m; x++) {
        if (x % M == 0) continue;
        int cat = -1, bq = 0; ll bt = 0;
        if (x % 3) {
            ll X0 = (ll)((i128)x * x % m * x % m);
            for (int q = 1; q <= 17 && !bq; q++) {
                if (q % 3 == 0) continue;
                ll tau = cres((ll)q * X0, m); ll a = ((ll)q * X0 - tau) / m;
                if (llabs(tau) <= R1 && gcdl(a, q) == 1) { bq = q; bt = tau; }
            }
            if (!bq) continue;
            cat = is_listed1(bq, bt) ? (bq % 2 ? 2 : 1) : 3;
        } else {
            ll xp = x / 3, M3 = 3 * M;
            ll y = (ll)((i128)xp * xp % M3 * xp % M3);
            for (int q = 1; q <= 17 && !bq; q++) {
                ll t = cres((ll)q * y, M3); ll a = ((ll)q * y - t) / M3;
                if (llabs(t) <= R9 && gcdl(a, q) == 1) { bq = q; bt = t; }
            }
            if (!bq) continue;
            int listed = 0;
            for (int c = 0; c < 17; c++) if (L9q[c] == bq && L9t[c] == llabs(bt)) listed = 1;
            if (bq == 2 && llabs(bt) == 1) cat = 0;
            else cat = listed ? (bq % 2 ? 2 : 1) : 3;
        }
        ll J = Jend(x), K = Kend(x);
        n[cat]++;
        if (J > maxJ[cat]) { maxJ[cat] = J; xJ[cat] = x; }
        if (K > maxK[cat]) { maxK[cat] = K; xK[cat] = x; }
        if (J >= Cc || K >= Cc) {
            longc[cat]++;
            if (cat != 0) printf("LONG %s x=%lld 3|x=%d class (%d;%lld) J=%lld K=%lld C=%lld\n", nm[cat], x, x % 3 == 0, bq, bt, J, K, Cc);
        }
        if (cat == 3 && (J >= m / 25 || K >= m / 25)) printf("  U digit with end >= m/25: x=%lld (%d;%lld) 3|x=%d J=%lld K=%lld (%.4f m)\n", x, bq, bt, x % 3 == 0, J, K, (double)(J > K ? J : K) / m);
        if ((cat == 1) && (J >= m / 25 || K >= m / 25)) { /* residual digits with ends >= m/25 */
            printf("  R digit with end >= m/25: x=%lld (%d;%lld) 3|x=%d J=%lld K=%lld (%.4f m)\n", x, bq, bt, x % 3 == 0, J, K, (double)(J > K ? J : K) / m);
        }
        (void)lab;
    }
    printf("M=%lld m=%lld C=%lld L=%lld (R1=%lld R9=%lld)\n", M, m, Cc, Lc, R1, R9);
    for (int c = 0; c < 4; c++)
        printf("  %-17s digits %6lld  max J %8lld (%.4f m, x=%lld)  max K %8lld (%.4f m, x=%lld)  ends >= C: %lld\n", nm[c], n[c],
               maxJ[c], (double)maxJ[c] / m, xJ[c], maxK[c], (double)maxK[c] / m, xK[c], longc[c]);
    return 0;
}
