/* Referee A, PR2: exact D(n) = number of distinct digits of n^2 and n^3 for a
   two-run word n = [a]^u [c]^v in base b.  Own code.  Method: m^p n^p =
   sum_e Z_e b^e (sparse, exact); long division by m^p from the top with
   __int128 remainders, then carry normalisation from the bottom; the final
   remainder must be 0 (self-check).
   Modes:
     dcount words   < lines "b a c u v [tag...]"  -> "b a c u v len2 len3 D D/b tag"
     dcount exh B0 B1          all words, L = ceil(b/5), every base in [B0,B1]
     dcount slow B T Q NR seed  slow-class search in base B (see below)       */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef __int128 i128;
typedef long long ll;

static ll *qd = 0; static ll qcap = 0;
static unsigned char *seen = 0; static ll seencap = 0;

/* digits of n^p into out (little endian), returns length (no leading zeros) */
static ll power_digits(ll b, ll a, ll c, ll u, ll v, int p, ll *out) {
    ll m = b - 1, L = u + v;
    /* coefficients: (a B^L + (c-a) B^v - c)^p */
    ll ex[10]; i128 co[10]; int nt = 0;
    static const int fact[4] = {1, 1, 2, 6};
    for (int i = 0; i <= p; i++) for (int j = 0; i + j <= p; j++) {
        int l = p - i - j;
        i128 val = fact[p] / (fact[i] * fact[j] * fact[l]);
        for (int t = 0; t < i; t++) val *= a;
        for (int t = 0; t < j; t++) val *= (c - a);
        for (int t = 0; t < l; t++) val *= -c;
        ll e = i * L + j * v;
        int f = -1;
        for (int s = 0; s < nt; s++) if (ex[s] == e) f = s;
        if (f < 0) { ex[nt] = e; co[nt] = val; nt++; } else co[f] += val;
    }
    ll top = p * L + 2;
    /* sort terms by exponent (descending) and walk them with a pointer */
    for (int x = 0; x < nt; x++) for (int y = x + 1; y < nt; y++) if (ex[y] > ex[x]) { ll te = ex[x]; ex[x] = ex[y]; ex[y] = te; i128 tc = co[x]; co[x] = co[y]; co[y] = tc; }
    i128 mp = 1; for (int t = 0; t < p; t++) mp *= m;
    i128 r = 0; int ptr = 0;
    if (b <= 50000) {
        ll r6 = 0, mp6 = (ll)mp;
        for (ll k = top; k >= 0; k--) {
            ll z = 0;
            while (ptr < nt && ex[ptr] == k) { z += (ll)co[ptr]; ptr++; }
            r6 = r6 * b + z;
            ll q = r6 / mp6; if (r6 % mp6 < 0) q -= 1;
            r6 -= q * mp6;
            out[k] = q;
        }
        r = r6;
    } else {
        for (ll k = top; k >= 0; k--) {
            i128 z = 0;
            while (ptr < nt && ex[ptr] == k) { z += co[ptr]; ptr++; }
            r = r * b + z;
            i128 q = r / mp; if (r % mp < 0) q -= 1;
            r -= q * mp;
            out[k] = (ll)q;
        }
    }
    if (r != 0) { fprintf(stderr, "nonzero remainder b=%lld a=%lld c=%lld u=%lld v=%lld p=%d\n", b, a, c, u, v, p); exit(2); }
    ll carry = 0;
    for (ll k = 0; k <= top; k++) {
        ll x = out[k] + carry;
        ll d = x % b; if (d < 0) d += b;
        carry = (x - d) / b;
        out[k] = d;
    }
    if (carry != 0) { fprintf(stderr, "carry overflow\n"); exit(2); }
    ll len = top + 1;
    while (len > 0 && out[len - 1] == 0) len--;
    return len;
}

static ll Dcount(ll b, ll a, ll c, ll u, ll v, ll *l2, ll *l3) {
    ll need = 3 * (u + v) + 8;
    if (need > qcap) { qcap = need * 2; qd = realloc(qd, qcap * sizeof(ll)); }
    if (b > seencap) { seencap = b * 2; seen = realloc(seen, seencap); }
    memset(seen, 0, b);
    ll D = 0;
    *l2 = power_digits(b, a, c, u, v, 2, qd);
    for (ll k = 0; k < *l2; k++) if (!seen[qd[k]]) { seen[qd[k]] = 1; D++; }
    *l3 = power_digits(b, a, c, u, v, 3, qd);
    for (ll k = 0; k < *l3; k++) if (!seen[qd[k]]) { seen[qd[k]] = 1; D++; }
    return D;
}

static ll modpow(ll x, ll e, ll m) { i128 r = 1, y = x % m; while (e) { if (e & 1) r = r * y % m; y = y * y % m; e >>= 1; } return (ll)r; }

int main(int argc, char **argv) {
    if (argc < 2) return 1;
    if (!strcmp(argv[1], "words")) {
        char line[512];
        while (fgets(line, sizeof line, stdin)) {
            ll b, a, c, u, v; char tag[256] = "";
            if (sscanf(line, "%lld %lld %lld %lld %lld %255[^\n]", &b, &a, &c, &u, &v, tag) < 5) continue;
            ll l2, l3, D = Dcount(b, a, c, u, v, &l2, &l3);
            printf("%lld %lld %lld %lld %lld %lld %lld %lld %.6f %s\n", b, a, c, u, v, l2, l3, D, (double)D / b, tag);
            fflush(stdout);
        }
    } else if (!strcmp(argv[1], "exh")) {
        ll B0 = atoll(argv[2]), B1 = atoll(argv[3]);
        for (ll b = B0; b <= B1; b++) {
            ll m = b - 1, L = (b + 4) / 5, best = -1, ba = 0, bc = 0, bu = 0, nw = 0; ll hist[4] = {0};
            for (ll a = 1; a <= m; a++) for (ll c = 0; c <= m; c++) for (ll u = 1; u < L; u++) {
                ll l2, l3, D = Dcount(b, a, c, u, L - u, &l2, &l3); nw++;
                if (D > best) { best = D; ba = a; bc = c; bu = u; }
                double f = (double)D / b; if (f >= 0.8) hist[0]++; if (f >= 0.85) hist[1]++; if (f >= 0.9) hist[2]++; if (f >= 0.95) hist[3]++;
            }
            printf("EXH b=%lld m=%lld L=%lld words=%lld maxD=%lld maxD/b=%.6f at a=%lld c=%lld u=%lld v=%lld  n>=.80:%lld .85:%lld .90:%lld .95:%lld\n",
                   b, m, L, nw, best, (double)best / b, ba, bc, bu, L - bu, hist[0], hist[1], hist[2], hist[3]);
            fflush(stdout);
        }
    } else if (!strcmp(argv[1], "slow")) {
        /* digits x with q x^3 = tau mod m, 1<=q<=Q, 0<|tau|<=T, plus x+-1, plus
           NR random digits; all ordered pairs (a != 0); splits: all if L<=S,
           else S evenly spaced plus both extremes. */
        ll b = atoll(argv[2]), T = atoll(argv[3]), Q = atoll(argv[4]), NR = atoll(argv[5]), seed = atoll(argv[6]);
        ll S = argc > 7 ? atoll(argv[7]) : 40, CAP = argc > 8 ? atoll(argv[8]) : 80;
        ll m = b - 1, L = (b + 4) / 5;
        ll *dig = malloc(sizeof(ll) * (CAP + 8)); int nd = 0;
        unsigned char *in = calloc(b, 1);
        /* priority: q=1 |tau| small first */
        for (ll q = 1; q <= Q && nd < CAP; q++) for (ll at = 1; at <= T && nd < CAP; at++) for (int sg = -1; sg <= 1 && nd < CAP; sg += 2) {
            ll tau = sg * at;
            for (ll x = 0; x < b && nd < CAP; x++) {
                i128 cube = (i128)x * x % m * x % m;
                if ((q * cube - tau) % m == 0 || ((q * cube - tau) % m + m) % m == 0) {
                    for (ll dx = -1; dx <= 1 && nd < CAP; dx++) { ll y = x + dx; if (y >= 0 && y <= m && !in[y]) { in[y] = 1; dig[nd++] = y; } }
                }
            }
        }
        srand((unsigned)seed);
        for (ll i = 0; i < NR && nd < CAP + 8; i++) { ll y = rand() % b; if (!in[y]) { in[y] = 1; dig[nd++] = y; } }
        ll best = -1, ba = 0, bc = 0, bu = 0, nw = 0;
        ll us[1000]; int nu = 0;
        if (L - 1 <= S) for (ll u = 1; u < L; u++) us[nu++] = u;
        else { us[nu++] = 1; us[nu++] = L - 1; for (ll i = 1; i <= S; i++) us[nu++] = 1 + (L - 2) * i / (S + 1); }
        for (int i = 0; i < nd; i++) for (int j = 0; j < nd; j++) {
            ll a = dig[i], c = dig[j]; if (a == 0) continue;
            for (int k = 0; k < nu; k++) {
                ll l2, l3, D = Dcount(b, a, c, us[k], L - us[k], &l2, &l3); nw++;
                if (D > best) { best = D; ba = a; bc = c; bu = us[k]; }
            }
        }
        printf("SLOW b=%lld m=%lld L=%lld digits=%d words=%lld maxD=%lld maxD/b=%.6f at a=%lld c=%lld u=%lld v=%lld\n",
               b, m, L, nd, nw, best, (double)best / b, ba, bc, bu, L - bu);
    }
    return 0;
}
