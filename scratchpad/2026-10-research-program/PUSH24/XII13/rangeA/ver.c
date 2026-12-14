/* ver.c -- rangeA: independent verification of the Theorem R(a) prober run (XII-13), written from the definitions,
 * sharing no code with lib13.py / mkdig3.py / probe3.c.   cc -O2 -o ver ver.c
 *
 *   ver sieve LO HI                      own sieve (odd-only, segmented by 2^20): count, first, last prime in [LO, HI)
 *   ver check CLASSFILE < lines          lines "M chk1 n1 chk3 n3 E" (chk3 = '-' if no t3s2 list; E = 1: exact ends)
 *
 * Digits, by brute force over every residue r mod M (no cube-root algorithm):
 *   t1: every x, 0 < x < 3M, 3 !| x, with q0 * (x^3 mod m) = a m + tau, gcd(a, q0) = 1, for (q0, |tau|) in CLASSFILE
 *       and both signs (PROOF section 0, "Classes", 3 !| x); x runs over r + iM, i = 0, 1, 2, for every r whose cube
 *       r^3 mod M equals tau q0^{-1} mod M (any x of the class satisfies that), and the definition is tested exactly.
 *   t3: every x = 3x', 0 < x' < M, with q0 y = M a + t, y = 3x'^3 mod M, gcd(a, q0) = 1, for the six classes
 *       (2; +-1), (2; +-3), (2; +-5), (3; +-1), (3; +-2), (3; +-4).
 * The sorted list is hashed exactly as probe3 hashes its input list (FNV-1a 64 of "x " for each x) and compared with
 * the chk= of probe3's S line for that base.
 * Exact ends (E = 1): J(x) = the largest v <= L-1 such that the low v digits of the b-adic x^2/m^2 = sum x^2 (j+1) b^j
 * and -x^3/m^3 = sum x^3 C(j+2,2) b^j (since 1/(1-b)^2 = sum (j+1) b^j, 1/(1-b)^3 = sum C(j+2,2) b^j) are 2v distinct
 * values; K(x) = the largest u <= L-1 such that digits z2+1..u-3 after the point of (x/m)^2 and z3+1..u-4 of (x/m)^3
 * (z2, z3 = numbers of leading zero digits) are distinct, and K >= 7 by convention ([C12]).  Digits by carrying and by
 * long division with 128-bit integers.  Prints LONG lines for any end >= E = ceil(7m/100).
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>

typedef unsigned __int128 u128;
typedef __int128 i128;
typedef uint64_t u64;
typedef int64_t i64;

static u64 gcdu(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
static u64 powm(u64 a, u64 e, u64 n) { u64 r = 1 % n; a %= n; while (e) { if (e & 1) r = (u128)r * a % n; a = (u128)a * a % n; e >>= 1; } return r; }

/* ---------------------------------------------------------------- sieve */
static void do_sieve(u64 lo, u64 hi) {
    /* small primes up to sqrt(hi) by trial division, then a segmented odd-only sieve */
    u64 lim = 1; while (lim * lim < hi) lim++;
    u64 *sp = malloc(sizeof(u64) * (lim + 2)); u64 ns = 0;
    for (u64 p = 3; p <= lim; p += 2) { int pr = 1; for (u64 i = 0; i < ns && sp[i] * sp[i] <= p; i++) if (p % sp[i] == 0) { pr = 0; break; } if (pr) sp[ns++] = p; }
    u64 cnt = 0, first = 0, last = 0;
    if (lo <= 2 && 2 < hi) { cnt++; first = 2; last = 2; }
    const u64 SEG = 1 << 20;                     /* odd numbers per segment */
    unsigned char *seg = malloc(SEG);
    u64 o0 = lo | 1; if (o0 < 3) o0 = 3;
    for (u64 base = o0; base < hi; base += 2 * SEG) {   /* segment covers base, base+2, ..., base + 2(SEG-1) */
        memset(seg, 1, SEG);
        for (u64 i = 0; i < ns; i++) {
            u64 p = sp[i]; if (p * p >= base + 2 * SEG) break;
            u64 st = p * p; if (st < base) { st = ((base + p - 1) / p) * p; if (!(st & 1)) st += p; }
            for (u64 v = st; v < base + 2 * SEG; v += 2 * p) seg[(v - base) / 2] = 0;
        }
        for (u64 k = 0; k < SEG; k++) { u64 v = base + 2 * k; if (v >= hi) break; if (seg[k] && v > 1) { if (!first) first = v; last = v; cnt++; } }
    }
    printf("SIEVE [%llu, %llu): primes %llu, first %llu, last %llu\n", (unsigned long long)lo, (unsigned long long)hi,
           (unsigned long long)cnt, (unsigned long long)first, (unsigned long long)last);
}

/* ---------------------------------------------------------------- classes */
typedef struct { int g; i64 q, t; } cls_t;   /* g = 1: 3 !| x class (q; t); g = 3: 3 | x class (q; t); t signed */
static cls_t C1[400]; static int n1;
static cls_t C3[16]; static int n3;

#define HB 4096
typedef struct { u64 key; int idx[8]; int n; int used; } hent;
static hent H1[HB], H3[HB];
static void hput(hent *H, u64 key, int idx) {
    u64 h = (key * 0x9E3779B97F4A7C15ULL) >> 52;
    while (H[h].used && H[h].key != key) h = (h + 1) & (HB - 1);
    H[h].used = 1; H[h].key = key; if (H[h].n < 8) H[h].idx[H[h].n++] = idx; else { fprintf(stderr, "hash bucket full\n"); exit(2); }
}
static hent *hget(hent *H, u64 key) {
    u64 h = (key * 0x9E3779B97F4A7C15ULL) >> 52;
    while (H[h].used) { if (H[h].key == key) return &H[h]; h = (h + 1) & (HB - 1); }
    return 0;
}

typedef struct { u64 x; int g; i64 q, t; } dg_t;
static int cmpdg(const void *a, const void *b) { u64 x = ((const dg_t *)a)->x, y = ((const dg_t *)b)->x; return x < y ? -1 : x > y; }

static i64 floordiv64(i128 a, i128 b) { i128 q = a / b; if ((a % b) && ((a < 0) != (b < 0))) q--; return (i64)q; }

/* enumerate both lists for prime M */
static void enumerate(u64 M, int want3, dg_t *d1, int *k1, dg_t *d3, int *k3) {
    u64 m = 3 * M;
    memset(H1, 0, sizeof H1); memset(H3, 0, sizeof H3);
    for (int i = 0; i < n1; i++) {           /* r^3 = t / q (mod M) */
        u64 tq = (u64)(((C1[i].t % (i64)M) + (i64)M) % (i64)M) * (u128)powm(C1[i].q, M - 2, M) % M;
        hput(H1, tq, i);
    }
    if (want3) for (int i = 0; i < n3; i++) {  /* y = 3 r^3 = t / q (mod M) */
        u64 tq = (u64)(((C3[i].t % (i64)M) + (i64)M) % (i64)M) * (u128)powm(C3[i].q, M - 2, M) % M;
        hput(H3, tq, i);
    }
    *k1 = *k3 = 0;
    u64 c2 = 0, c3 = 0;                       /* r^2, r^3 mod M, r = 0 */
    for (u64 r = 1; r < M; r++) {
        /* (r)^3 = (r-1)^3 + 3(r-1)^2 + 3(r-1) + 1 ; r^2 = (r-1)^2 + 2(r-1) + 1 */
        u64 rm = r - 1;
        c3 = (c3 + 3 * c2 + 3 * rm + 1) % M;
        c2 = (c2 + 2 * rm + 1) % M;
        hent *e = hget(H1, c3);
        if (e) for (int a = 0; a < e->n; a++) {
            cls_t *c = &C1[e->idx[a]];
            for (u64 i = 0; i < 3; i++) {
                u64 x = r + i * M; if (x % 3 == 0) continue;
                u64 X = (u64)((u128)x * x % m * x % m);
                i128 num = (i128)c->q * X - c->t;
                if (num % (i128)m) continue;
                i64 aa = floordiv64(num, m);
                if (gcdu((u64)(aa < 0 ? -aa : aa), (u64)c->q) != 1) continue;
                d1[(*k1)++] = (dg_t){x, 1, c->q, c->t};
            }
        }
        if (want3) {
            u64 y = 3 * c3 % M;
            e = hget(H3, y);
            if (e) for (int a = 0; a < e->n; a++) {
                cls_t *c = &C3[e->idx[a]];
                i128 num = (i128)c->q * y - c->t;
                if (num % (i128)M) continue;
                i64 aa = floordiv64(num, M);
                if (gcdu((u64)(aa < 0 ? -aa : aa), (u64)c->q) != 1) continue;
                d3[(*k3)++] = (dg_t){3 * r, 3, c->q, c->t};
            }
        }
    }
    qsort(d1, *k1, sizeof(dg_t), cmpdg); qsort(d3, *k3, sizeof(dg_t), cmpdg);
    int w = 0; for (int i = 0; i < *k1; i++) if (!w || d1[w - 1].x != d1[i].x) d1[w++] = d1[i]; *k1 = w;   /* a set */
    w = 0; for (int i = 0; i < *k3; i++) if (!w || d3[w - 1].x != d3[i].x) d3[w++] = d3[i]; *k3 = w;
}

static u64 fnvlist(const dg_t *d, int k) {
    u64 h = 1469598103934665603ULL; char t[40];
    for (int i = 0; i < k; i++) { snprintf(t, sizeof t, "%llu ", (unsigned long long)d[i].x); for (char *s = t; *s; s++) { h ^= (unsigned char)*s; h *= 1099511628211ULL; } }
    return h;
}

/* ---------------------------------------------------------------- exact ends */
static uint32_t *stamp; static uint32_t cur;
static void newset(void) { cur++; }
static int seen(u64 v) { return stamp[v] == cur; }
static void mark(u64 v) { stamp[v] = cur; }

static u64 J_ex(u64 b, u64 x) {
    u64 L = (b + 4) / 5;
    u128 x2 = (u128)x * x, x3 = x2 * x, k2 = 0, k3 = 0; u64 v = 0;
    newset();
    for (u64 j = 0; j + 1 <= L - 1; j++) {
        u128 t = x2 * (j + 1) + k2; u64 s = (u64)(t % b); k2 = t / b;
        u128 c = (u128)(j + 1) * (j + 2) / 2;
        u128 t3 = x3 * c + k3; u64 q = (u64)(t3 % b); k3 = t3 / b;
        if (s == q || seen(s) || seen(q)) break;
        mark(s); mark(q); v = j + 1;
    }
    return v;
}

static u64 K_ex(u64 b, u64 x) {
    u64 m = b - 1, L = (b + 4) / 5;
    u128 m2 = (u128)m * m, m3 = m2 * m, r2 = (u128)x * x % m2, r3 = (u128)x * x % m3 * x % m3;
    /* digits 1, 2, ... after the point */
    enum { PRE = 16 };
    u64 S[PRE + 1], Cc[PRE + 1];
    for (int i = 1; i <= PRE; i++) { r2 *= b; S[i] = (u64)(r2 / m2); r2 %= m2; r3 *= b; Cc[i] = (u64)(r3 / m3); r3 %= m3; }
    int z2 = 0; while (z2 < PRE && S[z2 + 1] == 0) z2++;
    int z3 = 0; while (z3 < PRE && Cc[z3 + 1] == 0) z3++;
    if (z2 > 1 || z3 > 2) { fprintf(stderr, "leading zeros b=%llu x=%llu\n", (unsigned long long)b, (unsigned long long)x); exit(3); }
    /* u = 8: squares z2+1..5, cubes z3+1..4 */
    newset();
    for (int i = z2 + 1; i <= 5; i++) { if (seen(S[i])) return 7; mark(S[i]); }
    for (int i = z3 + 1; i <= 4; i++) { if (seen(Cc[i])) return 7; mark(Cc[i]); }
    u64 K = 8; u64 is = 6, ic = 5;     /* u adds square digit u-3 and cube digit u-4 */
    for (u64 u = 9; u <= L - 1; u++, is++, ic++) {
        u64 ds, dc;
        if (is <= PRE) ds = S[is]; else { r2 *= b; ds = (u64)(r2 / m2); r2 %= m2; }
        if (ic <= PRE) dc = Cc[ic]; else { r3 *= b; dc = (u64)(r3 / m3); r3 %= m3; }
        if (seen(ds)) break; mark(ds);
        if (seen(dc)) break; mark(dc);
        K = u;
    }
    return K;
}

static int readclasses(const char *fn) {
    FILE *f = fopen(fn, "r"); if (!f) return 0;
    long q, t; n1 = 0;
    while (fscanf(f, "%ld %ld", &q, &t) == 2) { C1[n1++] = (cls_t){1, q, t}; C1[n1++] = (cls_t){1, q, -t}; }
    fclose(f);
    long c3[6][2] = {{2, 1}, {2, 3}, {2, 5}, {3, 1}, {3, 2}, {3, 4}};
    n3 = 0; for (int i = 0; i < 6; i++) { C3[n3++] = (cls_t){3, c3[i][0], c3[i][1]}; C3[n3++] = (cls_t){3, c3[i][0], -c3[i][1]}; }
    return n1;
}

int main(int argc, char **argv) {
    if (argc == 4 && !strcmp(argv[1], "sieve")) { do_sieve(strtoull(argv[2], 0, 10), strtoull(argv[3], 0, 10)); return 0; }
    if (argc == 4 && !strcmp(argv[1], "ends")) {          /* ver ends b x : exact J, K (for the cross-test) */
        u64 b = strtoull(argv[2], 0, 10), x = strtoull(argv[3], 0, 10);
        stamp = calloc(b + 1, sizeof(uint32_t));
        printf("%llu %llu\n", (unsigned long long)J_ex(b, x), (unsigned long long)K_ex(b, x)); return 0;
    }
    if (argc != 3 || strcmp(argv[1], "check")) { fprintf(stderr, "usage\n"); return 2; }
    if (!readclasses(argv[2])) { fprintf(stderr, "classes?\n"); return 2; }
    dg_t *d1 = malloc(sizeof(dg_t) * 4096), *d3 = malloc(sizeof(dg_t) * 256);
    char chk1[64], chk3[64]; unsigned long long M; long e1, e3; int wantE;
    u64 tot1 = 0, tot3 = 0, bad = 0, nends = 0, nlong = 0, np = 0; double worst = 0; u64 wM = 0, wx = 0; char wend = '-';
    u64 maxb = 0;
    while (scanf("%llu %63s %ld %63s %ld %d", &M, chk1, &e1, chk3, &e3, &wantE) == 6) {
        u64 b = 3 * M + 1, m = 3 * M, E = (7 * m + 99) / 100;
        int want3 = strcmp(chk3, "-") != 0;
        int k1, k3; enumerate(M, want3, d1, &k1, d3, &k3);
        u64 h1 = fnvlist(d1, k1), h3 = want3 ? fnvlist(d3, k3) : 0;
        int ok1 = (k1 == e1) && (strtoull(chk1, 0, 16) == h1);
        int ok3 = !want3 || ((k3 == e3) && (strtoull(chk3, 0, 16) == h3));
        if (!ok1 || !ok3) { bad++; printf("MISMATCH M=%llu t1 own n=%d chk=%016llx run n=%ld chk=%s | t3 own n=%d chk=%016llx run n=%ld chk=%s\n",
                                         M, k1, (unsigned long long)h1, e1, chk1, k3, (unsigned long long)h3, e3, chk3); }
        tot1 += k1; tot3 += k3; np++;
        double pworst = 0; u64 pJ = 0, pK = 0;
        if (wantE) {
            if (b + 1 > maxb) { free(stamp); maxb = b + 1 > 32500000 ? b + 1 : 32500000; stamp = calloc(maxb, sizeof(uint32_t)); cur = 0; }
            for (int s = 0; s < 2; s++) {
                dg_t *d = s ? d3 : d1; int k = s ? k3 : k1;
                for (int i = 0; i < k; i++) {
                    u64 J = J_ex(b, d[i].x), K = K_ex(b, d[i].x); nends += 2;
                    if (J > pJ) pJ = J; if (K > pK) pK = K;
                    if ((double)J / m > worst) { worst = (double)J / m; wM = M; wx = d[i].x; wend = 'L'; }
                    if ((double)K / m > worst) { worst = (double)K / m; wM = M; wx = d[i].x; wend = 'H'; }
                    if ((double)(J > K ? J : K) / m > pworst) pworst = (double)(J > K ? J : K) / m;
                    if (J >= E || K >= E) { nlong++; printf("LONG b=%llu x=%llu class=(%lld;%lld)%s J=%llu K=%llu E=%llu\n", (unsigned long long)b,
                                         (unsigned long long)d[i].x, (long long)d[i].q, (long long)d[i].t, d[i].g == 3 ? " 3|x" : "", (unsigned long long)J, (unsigned long long)K, (unsigned long long)E); }
                }
            }
            printf("P M=%llu n1=%d n3=%d maxJ=%llu maxK=%llu E=%llu max/m=%.5f\n", M, k1, k3, (unsigned long long)pJ, (unsigned long long)pK, (unsigned long long)E, pworst);
        }
    }
    printf("VER primes %llu, t1 digits %llu, t3 digits %llu, list mismatches %llu, digit-ends computed exactly %llu, ends >= E %llu, largest end/m %.5f (b=%llu x=%llu end %c)\n",
           (unsigned long long)np, (unsigned long long)tot1, (unsigned long long)tot3, (unsigned long long)bad, (unsigned long long)nends,
           (unsigned long long)nlong, worst, (unsigned long long)(3 * wM + 1), (unsigned long long)wx, wend);
    return 0;
}
