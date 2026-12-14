/* ck.c -- independent checker for XII-9 (check2).  Written from the definitions only (not from bridge.c / lib9.py).
 *
 * Ends (definitions of [C12], PUSH24/XII2/PROOF.md section 0):
 *   J(x): largest v <= L-1 such that the low v digits of x^2/m^2 and of -x^3/m^3 (b-adic) are 2v distinct values;
 *         1/m^2 = sum (j+1) b^j, -1/m^3 = sum C(j+2,2) b^j, so the digits come from carry recurrences.
 *   K(x): largest u <= L-1 such that square digits z2+1..u-3 of (x/m)^2 and cube digits z3+1..u-4 of (x/m)^3
 *         (after the point, by long division; z2, z3 = numbers of leading zeros) are distinct; K = 7 if they repeat
 *         already at u = 8; K(m) = 2.
 *
 * Modes:
 *   ck base M NRAND NEAR          for b = 9M+1: classify every digit (definition of the classes, PROOF section 0),
 *                                 list R(m) (count + FNV checksum in the format of ends.c), exact J, K of every digit
 *                                 of R(m), of every digit of the listed odd classes, of every digit of an unlisted class
 *                                 with |t| <= 150 (3|x) or |tau| <= NEAR (3!|x), of the digits jM, and of NRAND random
 *                                 other digits.  One summary line per base, plus a line per digit-end >= C.
 *   ck wall G M QMAX RANGE        Theorem W: every digit x (M !| x) of m = G M with an odd q <= QMAX, |tau| >= 1,
 *                                 M >= 100 G q |tau| (q x^3 = P m + tau, tau the centred residue); longest run of
 *                                 pairwise distinct cube digits D(k), k in [-RANGE, RANGE], exact J and K; compared
 *                                 with the smallest bound over the admissible (q, tau).
 *   ck ends b x                   exact J, K of one digit.
 *   ck dk b x k                   D(k) from the closed form vs from long division / b-adic carries (k >= 0 / k < 0)
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>

typedef unsigned __int128 u128;
typedef uint64_t u64;
typedef int64_t i64;

static uint32_t *seen; static uint32_t stamp; static u64 seen_n;
static void seen_alloc(u64 b) {
    if (b + 1 > seen_n) { free(seen); seen = calloc(b + 1, sizeof *seen); seen_n = b + 1; stamp = 0; }
}
static inline uint32_t newstamp(void) {
    if (++stamp == 0) { memset(seen, 0, seen_n * sizeof *seen); stamp = 1; }
    return stamp;
}

static u64 Jend(u64 b, u64 x) {
    u64 L = (b + 4) / 5;
    u128 x2 = (u128)x * x, x3 = x2 * x, c2 = 0, c3 = 0;
    uint32_t st = newstamp();
    u64 v = 0;
    for (u64 j = 0; j < L - 1; j++) {
        u128 t2 = x2 * (j + 1) + c2;
        u128 t3 = x3 * ((u128)(j + 1) * (j + 2) / 2) + c3;
        c2 = t2 / b; c3 = t3 / b;
        u64 s = (u64)(t2 - c2 * b), q = (u64)(t3 - c3 * b);
        if (s == q || seen[s] == st || seen[q] == st) break;
        seen[s] = st; seen[q] = st;
        v = j + 1;
    }
    return v;
}

static u64 Kend(u64 b, u64 x) {
    u64 m = b - 1, L = (b + 4) / 5;
    if (x == m) return 2;
    u128 m2 = (u128)m * m, m3 = m2 * m, r2 = (u128)x * x, r3 = r2 * x;
    /* digit i (1-based) of y = r/den: r <- r*b, digit = r / den, r <- r % den */
    u64 S[16], C[16];
    for (int i = 0; i < 16; i++) { r2 *= b; S[i] = (u64)(r2 / m2); r2 %= m2; r3 *= b; C[i] = (u64)(r3 / m3); r3 %= m3; }
    int z2 = 0, z3 = 0;
    while (z2 < 16 && S[z2] == 0) z2++;
    while (z3 < 16 && C[z3] == 0) z3++;
    if (z2 > 4 || z3 > 3) { fprintf(stderr, "odd leading zeros b=%llu x=%llu\n", (unsigned long long)b, (unsigned long long)x); exit(3); }
    uint32_t st = newstamp();
    /* u = 8: square digits z2+1 .. 5, cube digits z3+1 .. 4 (1-based); S[i-1] is digit i */
    for (int i = z2 + 1; i <= 5; i++) { u64 d = S[i - 1]; if (seen[d] == st) return 7; seen[d] = st; }
    for (int i = z3 + 1; i <= 4; i++) { u64 d = C[i - 1]; if (seen[d] == st) return 7; seen[d] = st; }
    u64 K = 8;
    int is = 6, ic = 5;            /* next 1-based digit indices */
    for (u64 u = 9; u <= L - 1; u++) {
        u64 ds, dc;
        if (is <= 16) ds = S[is - 1]; else { r2 *= b; ds = (u64)(r2 / m2); r2 -= (u128)ds * m2; }
        if (ic <= 16) dc = C[ic - 1]; else { r3 *= b; dc = (u64)(r3 / m3); r3 -= (u128)dc * m3; }
        is++; ic++;
        if (seen[ds] == st) break;
        seen[ds] = st;
        if (seen[dc] == st) break;
        seen[dc] = st;
        K = u;
    }
    return K;
}

static i64 cres(u64 a, u64 n) { a %= n; return a > n / 2 ? (i64)a - (i64)n : (i64)a; }
static u64 gcdu(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
static u64 fnv(u64 h, const char *s) { for (; *s; s++) { h ^= (unsigned char)*s; h *= 1099511628211ULL; } return h; }

/* classes listed in PROOF.md (Proposition A, M0 = 10^6) */
static int listed9(int q, i64 t) {   /* 3 | x, |t| */
    t = t < 0 ? -t : t;
    switch (q) {
        case 1: return t >= 1 && t <= 4;
        case 2: return t == 1 || t == 3;
        case 3: return t == 3;
        case 4: return t == 1 || t == 3;
        case 5: return t >= 1 && t <= 3;
        case 6: return t == 3;
        case 7: return t >= 1 && t <= 3;
        case 8: return t == 1;
    }
    return 0;
}
static const int T1[] = {1,8,10,17,19,26,28,35,37,44,46,53,55,62,64,71,73,80,82,89,91,98,100};
static const int T2[] = {7,11,25,29,43,47,61,65,79,83,97};
static const int T4[] = {5,13,23,31,41,49,59,67,77,85};
static const int T5[] = {4,13,14,22,23,31,32,41,49,58,59,67,68,76,77};
static const int T7[] = {2,11,16,20,25,29,34,38,43,47,52,61,65};
static const int T8[] = {1,17,19,35,37,53};
static int inl(const int *a, int n, i64 t) { for (int i = 0; i < n; i++) if (a[i] == t) return 1; return 0; }
static int listed1(int q, i64 t) {
    t = t < 0 ? -t : t;
    switch (q) {
        case 1: return inl(T1, 23, t);
        case 2: return inl(T2, 11, t);
        case 4: return inl(T4, 10, t);
        case 5: return inl(T5, 15, t);
        case 7: return inl(T7, 13, t);
        case 8: return inl(T8, 6, t);
    }
    return 0;
}

/* class of digit x of m = 9M: kind 9 (3|x) / 1 (3!|x), q0 (0 = none within the caps), t; returns kind */
static const int P12[] = {1,2,4,5,7,8,10,11,13,14,16,17};
static int classify(u64 M, u64 x, int *q0, i64 *t, int *lowest) {
    u64 m = 9 * M;
    *q0 = 0; *t = 0; *lowest = 0;
    if (x % 3 == 0) {
        u64 xp = x / 3, n = 3 * M;
        u64 y = (u64)((u128)xp * xp % n * xp % n);
        for (int q = 1; q <= 17; q++) {
            i64 tt = cres((u128)q * y % n, n);
            if (tt >= -150 && tt <= 150) {
                i64 a = ((i64)q * (i64)y - tt) / (i64)n;    /* exact */
                *q0 = q; *t = tt; *lowest = gcdu((u64)(a < 0 ? -a : a), q) == 1;
                return 9;
            }
        }
        return 9;
    } else {
        u64 X0 = (u64)((u128)x * x % m * x % m);
        for (int i = 0; i < 12; i++) {
            int q = P12[i];
            i64 tt = cres((u128)q * X0 % m, m);
            if (tt >= -4067 && tt <= 4067) {
                i64 a = ((i64)q * (i64)X0 - tt) / (i64)m;
                *q0 = q; *t = tt; *lowest = gcdu((u64)(a < 0 ? -a : a), q) == 1;
                return 1;
            }
        }
        return 1;
    }
}

static u64 rng = 0x9E3779B97F4A7C15ULL;
static u64 xr(void) { rng ^= rng << 13; rng ^= rng >> 7; rng ^= rng << 17; return rng; }

typedef struct { u64 x; int kind, q; i64 t; int cat; } dg_t;   /* cat: 0 residual, 1 listed odd, 2 near unlisted, 3 random, 4 jM, 5 K9 */
static const char *catname[] = {"RES", "ODD", "NEAR", "RAND", "JM", "K9"};

static int g_mask = 31;
static void do_base(u64 M, u64 nrand, i64 near) {
    u64 m = 9 * M, b = m + 1, L = (b + 4) / 5;
    u64 C = (177 * m + 1999) / 2000;
    seen_alloc(b);
    unsigned char *mark = calloc(m, 1);   /* 1 = chosen already */
    dg_t *D = malloc(sizeof(dg_t) * 4000000); u64 nD = 0;
    u64 nres = 0, hs = 1469598103934665603ULL, nonlowest_small = 0, nK9 = 0;
    for (u64 x = 1; x < m; x++) {
        if (x % M == 0) { D[nD++] = (dg_t){x, 0, 0, 0, 4}; mark[x] = 1; continue; }
        int q, lw; i64 t; int kind = classify(M, x, &q, &t, &lw);
        if (!q) continue;
        if (!lw) { nonlowest_small++; continue; }   /* smallest q0 is always in lowest terms: should not happen */
        int cat = -1;
        if (kind == 9) {
            if (q == 2 && (t == 1 || t == -1)) { nK9++; mark[x] = 1; continue; }   /* K9: long by design */
            if (listed9(q, t)) cat = (q % 2 == 0) ? 0 : 1;
            else cat = 2;
        } else {
            if (listed1(q, t)) cat = (q % 2 == 0) ? 0 : 1;
            else if (t >= -near && t <= near) cat = 2;
        }
        if (cat < 0) continue;
        D[nD++] = (dg_t){x, kind, q, t, cat}; mark[x] = 1;
        if (cat == 0) { char s[32]; snprintf(s, sizeof s, "%llu ", (unsigned long long)x); hs = fnv(hs, s); nres++; }
    }
    for (u64 i = 0; i < nrand; ) {
        u64 x = 1 + xr() % (m - 1);
        if (mark[x]) continue;
        mark[x] = 1; int q, lw; i64 t; int kind = classify(M, x, &q, &t, &lw);
        D[nD++] = (dg_t){x, kind, q, t, 3}; i++;
    }
    u64 mxJ[6] = {0}, mxK[6] = {0}, cnt[6] = {0}, mxJx[6] = {0}, mxKx[6] = {0}; u64 nlong = 0;
    for (u64 i = 0; i < nD; i++) {
        int c = D[i].cat;
        if (!((g_mask >> c) & 1)) continue;
        u64 x = D[i].x, J = Jend(b, x), K = Kend(b, x);
        cnt[c]++;
        if (J > mxJ[c]) { mxJ[c] = J; mxJx[c] = x; }
        if (K > mxK[c]) { mxK[c] = K; mxKx[c] = x; }
        if (J >= C || K >= C || (c == 4 && (J > 13 || K > 13))) {
            nlong++;
            printf("LONG b=%llu x=%llu cat=%s kind=%d q0=%d t=%lld J=%llu K=%llu C=%llu\n", (unsigned long long)b,
                   (unsigned long long)x, catname[c], D[i].kind, D[i].q, (long long)D[i].t, (unsigned long long)J,
                   (unsigned long long)K, (unsigned long long)C);
        }
    }
    printf("B b=%llu M=%llu C=%llu L=%llu nres=%llu chk=%016llx K9=%llu nonlowest=%llu long=%llu", (unsigned long long)b,
           (unsigned long long)M, (unsigned long long)C, (unsigned long long)L, (unsigned long long)nres,
           (unsigned long long)hs, (unsigned long long)nK9, (unsigned long long)nonlowest_small, (unsigned long long)nlong);
    for (int c = 0; c < 5; c++)
        printf(" %s:n=%llu,J=%llu(%.5f;x=%llu),K=%llu(%.5f;x=%llu)", catname[c], (unsigned long long)cnt[c],
               (unsigned long long)mxJ[c], (double)mxJ[c] / m, (unsigned long long)mxJx[c],
               (unsigned long long)mxK[c], (double)mxK[c] / m, (unsigned long long)mxKx[c]);
    printf("\n"); fflush(stdout);
    free(mark); free(D);
}

/* closed-form cube digit D(k) = floor(b {F(k)/m}), F(k) = X C(k,2) + X k/m + X/m^2; N(k) = m^2 F(k) mod m^3 */
static u128 Nk(u64 m, u128 X, i64 k) {
    u128 m3 = (u128)m * m * m, mm = (u128)m * m;
    /* C(k,2) for negative k: k(k-1)/2 >= 0 */
    i64 kk = k;
    u128 c2 = (u128)((__int128)kk * (kk - 1) / 2);
    u128 Xr = X % m3;
    u128 a = (Xr * (c2 % m)) % m3 * mm % m3;                   /* X C(k,2) m^2 mod m^3: only C mod m matters */
    __int128 kmod = kk % (i64)(m * m); if (kmod < 0) kmod += (i64)(m * m);
    u128 bterm = (Xr * ((u128)kmod % mm)) % m3 * m % m3;       /* X k m mod m^3: k mod m^2 matters */
    return (a + bterm + Xr) % m3;
}

static void do_wall(u64 G, u64 M, u64 qmax, i64 range) {
    u64 m = G * M, b = m + 1;
    u128 m3 = (u128)m * m * m, mm = (u128)m * m;
    seen_alloc(b);
    i64 *last = malloc(sizeof(i64) * (b + 1));
    u64 ntest = 0; double worst = 0, worstJ = 0, worstK = 0; u64 wx = 0, wJx = 0, wKx = 0;
    for (u64 x = 1; x < m; x++) {
        if (x % M == 0) continue;
        u64 X0 = (u64)((u128)x * x % m * x % m);
        double best = 1e300; int bq = 0; i64 bt = 0;
        for (u64 q = 1; q <= qmax; q += 2) {
            i64 tau = cres((u128)q * X0 % m, m);
            if (tau == 0) continue;
            u64 at = tau < 0 ? -tau : tau;
            if (at % M == 0) continue;
            if ((u128)M < (u128)100 * G * q * at) continue;
            double bd = M / 2.0 + 1 + (double)G * q * (6 + sqrt(2.0 * M / ((double)G * q * at)));
            if (bd < best) { best = bd; bq = (int)q; bt = tau; }
        }
        if (!bq) continue;
        ntest++;
        /* longest stretch of pairwise distinct D(k), k in [-range, range] */
        u128 X = (u128)x * x * x;
        u128 N = Nk(m, X, -range);
        /* Delta(k) = N(k+1) - N(k) = X m (k m + 1) mod m^3 */
        i64 k0 = -range;
        __int128 km = (__int128)k0 % (__int128)mm; if (km < 0) km += mm;
        u128 Dl = (X % m3) * m % m3 * (((u128)km * m + 1) % mm) % m3;
        u128 Dd = (X % m3) * mm % m3;
        for (u64 i = 0; i <= b; i++) last[i] = INT64_MIN;
        i64 start = k0; u64 run = 0;
        for (i64 k = k0; k <= range; k++) {
            u64 d = (u64)((N * b) / m3);
            if (last[d] != INT64_MIN && last[d] >= start) start = last[d] + 1;
            last[d] = k;
            u64 len = (u64)(k - start + 1);
            if (len > run) run = len;
            N += Dl; if (N >= m3) N -= m3;
            Dl += Dd; if (Dl >= m3) Dl -= m3;
        }
        u64 J = Jend(b, x), K = Kend(b, x);
        double r = run / best, rj = J / best, rk = K / (best + 6);
        if (r > worst) { worst = r; wx = x; }
        if (rj > worstJ) { worstJ = rj; wJx = x; }
        if (rk > worstK) { worstK = rk; wKx = x; }
        if (r >= 1 || rj >= 1 || rk >= 1)
            printf("VIOL G=%llu M=%llu x=%llu q=%d tau=%lld run=%llu J=%llu K=%llu bound=%.1f\n", (unsigned long long)G,
                   (unsigned long long)M, (unsigned long long)x, bq, (long long)bt, (unsigned long long)run,
                   (unsigned long long)J, (unsigned long long)K, best);
    }
    printf("W G=%llu M=%llu m=%llu range=%lld tested=%llu worst_run/bound=%.5f (x=%llu) worst_J/bound=%.5f (x=%llu) worst_K/(bound+6)=%.5f (x=%llu)\n",
           (unsigned long long)G, (unsigned long long)M, (unsigned long long)m, (long long)range, (unsigned long long)ntest,
           worst, (unsigned long long)wx, worstJ, (unsigned long long)wJx, worstK, (unsigned long long)wKx);
    fflush(stdout);
    free(last);
}

/* D(k) via long division (k >= 0: digit k+1 of (x/m)^3) or via carries (k <= -1: digit j = -k-1 of -x^3/m^3) */
static void do_dk(u64 b, u64 x, i64 k) {
    u64 m = b - 1; u128 m3 = (u128)m * m * m, X = (u128)x * x * x;
    u64 dc = (u64)((Nk(m, X, k) * b) / m3), dd;
    if (k >= 0) { u128 r = X; for (i64 i = 0; i <= k; i++) { r *= b; dd = (u64)(r / m3); r %= m3; } }
    else {
        i64 j = -k - 1; u128 c = 0;
        for (i64 i = 0; i <= j; i++) { u128 t = X * ((u128)(i + 1) * (i + 2) / 2) + c; dd = (u64)(t % b); c = t / b; }
    }
    printf("dk b=%llu x=%llu k=%lld closed=%llu def=%llu %s\n", (unsigned long long)b, (unsigned long long)x, (long long)k,
           (unsigned long long)dc, (unsigned long long)dd, dc == dd ? "ok" : "MISMATCH");
}

int main(int argc, char **argv) {
    if (argc >= 5 && !strcmp(argv[1], "base")) {
        u64 nr = strtoull(argv[3], 0, 10); i64 near = strtoll(argv[4], 0, 10);
        if (argc >= 6) g_mask = atoi(argv[5]);
        if (argc >= 7) rng ^= strtoull(argv[6], 0, 10) * 0x2545F4914F6CDD1DULL;
        u64 M;
        if (!strcmp(argv[2], "-")) { while (scanf("%llu", (unsigned long long *)&M) == 1) do_base(M, nr, near); }
        else do_base(strtoull(argv[2], 0, 10), nr, near);
        printf("CK-END\n");
        return 0;
    }
    if (argc >= 6 && !strcmp(argv[1], "wall")) {
        do_wall(strtoull(argv[2], 0, 10), strtoull(argv[3], 0, 10), strtoull(argv[4], 0, 10), strtoll(argv[5], 0, 10));
        return 0;
    }
    if (argc >= 4 && !strcmp(argv[1], "ends")) {
        u64 b = strtoull(argv[2], 0, 10), x = strtoull(argv[3], 0, 10); seen_alloc(b);
        printf("b=%llu x=%llu J=%llu K=%llu\n", (unsigned long long)b, (unsigned long long)x, (unsigned long long)Jend(b, x),
               (unsigned long long)Kend(b, x));
        return 0;
    }
    if (argc >= 5 && !strcmp(argv[1], "dk")) { do_dk(strtoull(argv[2], 0, 10), strtoull(argv[3], 0, 10), strtoll(argv[4], 0, 10)); return 0; }
    fprintf(stderr, "usage\n"); return 2;
}
