/* c12.c -- second, independent exact search for nice two-run numbers
 * (conjecture 12), written from the definition.  See
 * ../2026-12-15-c12-second-implementation.md for the soundness argument.
 *
 * Root: n = [a]^u [c]^v (u copies of a on top of v copies of c), u,v >= 1,
 * a != c, 1 <= a <= m, 0 <= c <= m, where m = b - 1.  L = u + v.
 * Closed form: n = (a b^L + (c - a) b^v - c) / m.
 *
 * Length lemma: n has L digits, so 5L-3 <= len(n^2)+len(n^3) <= 5L; a nice
 * n needs the total to be b, so L is the unique L with 5L-3 <= b <= 5L
 * (none when b = 1 mod 5).
 *
 * Discard rules (each proved in the write-up; each instrumented in verify
 * mode against exact big-integer digits):
 *  LOW  (c, v): for i < v, digit i of n^2 is digit i of the b-adic number
 *        c^2/m^2 and digit i of n^3 is digit i of -c^3/m^3.  K_c = 1 + first
 *        position k at which these 2(k+1) digits contain a repeat.  v >= K_c
 *        => repeated digit in n^2 n^3 => not nice.
 *  HIGH (a, v), a < m: with x2 = a^2/m^2, x3 = a^3/m^3 (base-b fractional
 *        expansions) and any P with L >= P + v + 5, floor(n^2 / b^(2L-P)) =
 *        floor(b^P x2) and floor(n^3 / b^(3L-P)) = floor(b^P x3).  So the
 *        top digits of n^2, n^3 are the significant digits of x2, x3 to
 *        depth P.  P_a = first depth at which they repeat, or at which the
 *        known lengths 2L - z2, 3L - z3 (z = leading zero fractional digits)
 *        fail len sum = b.  v <= L - P_a - 5 => not nice.
 *  AM   a = m: n = b^L - d with 1 <= d <= b^v; v <= L-3 => digits 2L-1 and
 *        2L-2 of n^2 are both m => not nice.
 *  Survivors: digit-sum test (n = u a + v c mod m; nice => n^2 + n^3 =
 *        b(b-1)/2 mod m), then full exact check.
 *
 * Modes:
 *   c12 search b_lo b_hi            every base in the range
 *   c12 list < file                 bases read from stdin
 *   c12 verify b_lo b_hi S seed X   instrumented: for each base, all
 *        candidates if there are at most X, else 3*S stratified random
 *        ones; each candidate's discard reason is checked digit by digit
 *        against exact n^2, n^3, and its exact niceness is computed.
 *   cc -O2 -o c12 c12.c
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>

typedef uint64_t u64;
typedef int64_t i64;
typedef unsigned __int128 u128;
typedef __int128 i128;

static i64 B, M, Lr;            /* base, m = b-1, root length */
static int *seen;               /* stamp array, size b */
static int gen;
static int *K;                  /* K[c], c = 0..m */
static int *PA;                 /* P_a for a = 1..m-1; a = m: special */
static char *RA;                /* reason for a: 'C' collision, 'L' length */
static int *Z2, *Z3;

static int cpu_cap;             /* pigeonhole cap on expansion depth */

/* (x*y) / d and (x*y) % d for x < d, y <= 2^32: quotient < y fits 64 bits,
 * so the hardware 128/64 divide applies. */
static inline void divstep(u64 x, u64 y, u64 d, u64 *q, u64 *r) {
    u128 t = (u128)x * y;
#if defined(__x86_64__)
    u64 hi = (u64)(t >> 64), lo = (u64)t, qq, rr;
    __asm__("divq %4" : "=a"(qq), "=d"(rr) : "a"(lo), "d"(hi), "r"(d));
    *q = qq; *r = rr;
#else   /* run2 copy: portable route (arm64) */
    *q = (u64)(t / d); *r = (u64)(t % d);
#endif
}

static void newgen(void) {
    if (++gen == 0x7fffffff) { memset(seen, 0, sizeof(int) * B); gen = 1; }
}

/* LOW digits: fill d2[0..k], d3[0..k] up to first repeat; return K = k+1.
 * If dd2/dd3 are NULL nothing stored. */
static int lowK(i64 c, int *dd2, int *dd3) {
    /* run2 copy: 128-bit lift.  m2 < 2^48 and |p2| <= m2 stay 64-bit; m3, p3 (|p3| <= m3 < 2^72) are 128-bit. */
    i64 m2 = M * M;
    i128 m3 = (i128)m2 * M;
    i128 Q3 = m3 / B, R3 = m3 % B;      /* m3 = Q3 B + R3, R3 = b - 1 */
    i64 p2 = c * c;                     /* |p2| <= m2 always */
    i128 p3 = -((i128)c * c * c);       /* |p3| <= m3 always */
    i64 Q2 = m2 / B;                    /* m2 = Q2 B + 1 */
    (void)R3;
    double invB = 1.0 / (double)B;
    newgen();
    for (int k = 0; k < cpu_cap; k++) {
        /* floor division x = q B + r, 0 <= r < B: double estimate, then an
         * exact integer correction loop (any estimate error is corrected). */
        i64 q = (i64)((double)p2 * invB), d = p2 - q * B;
        while (d < 0) { d += B; q--; }
        while (d >= B) { d -= B; q++; }
        p2 = q - d * Q2;                /* = (p2 - d m2)/B since m2 = Q2 B + 1 */
        i128 x = -p3;
        i128 q3 = (i128)((double)x * invB); i128 e128 = x - q3 * B;
        while (e128 < 0) { e128 += B; q3--; }
        while (e128 >= B) { e128 -= B; q3++; }
        i64 e = (i64)e128;
        /* (p3 - e m3)/B with m3 = Q3 B + (B - 1):
         * p3 - e m3 = -(q3 B + e) - e Q3 B - e B + e = B(-q3 - e Q3 - e) */
        p3 = -q3 - e * Q3 - e;
        if (dd2) { dd2[k] = (int)d; dd3[k] = (int)e; }
        int hit = 0;
        if (seen[d] == gen) hit = 1;
        seen[d] = gen;
        if (seen[e] == gen) hit = 1;
        seen[e] = gen;
        if (hit) return k + 1;
    }
    fprintf(stderr, "lowK: no repeat within cap (impossible)\n");
    exit(2);
}

/* HIGH digits for a < m.  Fractional digits f = 1..P of a^2/m^2 and a^3/m^3.
 * Returns P_a, sets reason, z2, z3.  If f2/f3 non-NULL, stores digits
 * f2[f-1], f3[f-1] for f = 1..P. */
static int highP(i64 a, char *reason, int *z2o, int *z3o, int *f2, int *f3) {
    u64 M2 = (u64)M * M;
    u128 M3 = (u128)M2 * (u64)M;        /* run2 copy: may exceed 2^64 (b > 2.6e6) */
    int big3 = M3 >> 64 != 0;
    u64 r2 = (u64)a * a;                /* < M2 */
    u128 r3 = (u128)r2 * (u64)a;        /* < M3 */
    int z2 = -1, z3 = -1;
    int need = (int)(5 * Lr - B);       /* required z2 + z3 */
    newgen();
    for (int f = 1; f <= cpu_cap + 3; f++) {
        u64 d2, d3;
        divstep(r2, (u64)B, M2, &d2, &r2);
        if (!big3) { u64 rr; divstep((u64)r3, (u64)B, (u64)M3, &d3, &rr); r3 = rr; }
        else { u128 t = r3 * (u64)B; d3 = (u64)(t / M3); r3 = t % M3; }   /* t < 2^96 */
        if (f2) { f2[f - 1] = (int)d2; f3[f - 1] = (int)d3; }
        int hit = 0;
        if (z2 < 0 && d2) z2 = f - 1;
        if (z3 < 0 && d3) z3 = f - 1;
        if (z2 >= 0) { if (seen[d2] == gen) hit = 1; seen[d2] = gen; }
        if (z3 >= 0) { if (seen[d3] == gen) hit = 1; seen[d3] = gen; }
        if (z2 >= 0 && z3 >= 0 && z2 + z3 != need) {
            *reason = 'L'; *z2o = z2; *z3o = z3; return f;
        }
        if (hit) { *reason = 'C'; *z2o = z2; *z3o = z3; return f; }
    }
    fprintf(stderr, "highP: no repeat within cap (impossible)\n");
    exit(2);
}

/* exact arithmetic */
static void mul(const u64 *x, int lx, const u64 *y, int ly, u64 *r) {
    memset(r, 0, sizeof(u64) * (lx + ly));
    for (int i = 0; i < lx; i++) {
        u64 carry = 0, xi = x[i];
        for (int j = 0; j < ly; j++) {
            u64 t = r[i + j] + xi * y[j] + carry;
            r[i + j] = t % (u64)B; carry = t / (u64)B;
        }
        int k = i + ly;
        while (carry) { u64 t = r[k] + carry; r[k] = t % (u64)B; carry = t / (u64)B; k++; }
    }
}
static u64 *XN, *XS, *XC; static int *XCNT;
static int XLS, XLC;
/* computes n^2, n^3 into XS/XC (lengths XLS/XLC); returns 1 iff nice */
static int exact(i64 a, i64 c, int v) {
    int L = (int)Lr;
    for (int i = 0; i < v; i++) XN[i] = (u64)c;
    for (int i = v; i < L; i++) XN[i] = (u64)a;
    mul(XN, L, XN, L, XS); XLS = 2 * L; while (XLS > 0 && XS[XLS - 1] == 0) XLS--;
    mul(XS, XLS, XN, L, XC); XLC = XLS + L; while (XLC > 0 && XC[XLC - 1] == 0) XLC--;
    if (XLS + XLC != B) return 0;
    memset(XCNT, 0, sizeof(int) * B);
    for (int i = 0; i < XLS; i++) if (++XCNT[XS[i]] > 1) return 0;
    for (int i = 0; i < XLC; i++) if (++XCNT[XC[i]] > 1) return 0;
    return 1;
}

static int digsum_ok(i64 a, i64 c, int u, int v) {
    u64 m = (u64)M;
    if (m == 1) return 1;
    u64 s = ((u128)(u64)u * a + (u128)(u64)v * c) % m;
    u64 s2 = (u128)s * s % m, s3 = (u128)s2 * s % m;
    u64 T = (u64)(((u128)B * (u64)M / 2) % m);
    return (s2 + s3) % m == T;
}

static void setup(i64 b) {
    B = b; M = b - 1;
    cpu_cap = (int)(b / 2 + 3);
    seen = calloc(b, sizeof(int)); gen = 0;
    K = calloc(b, sizeof(int)); PA = calloc(b + 1, sizeof(int));
    RA = calloc(b + 1, 1); Z2 = calloc(b + 1, sizeof(int)); Z3 = calloc(b + 1, sizeof(int));
    int Lm = (int)((b + 3) / 5) + 2;
    XN = calloc(Lm, sizeof(u64)); XS = calloc(2 * Lm + 2, sizeof(u64));
    XC = calloc(3 * Lm + 3, sizeof(u64)); XCNT = calloc(b, sizeof(int));
}
static void teardown(void) {
    free(seen); free(K); free(PA); free(RA); free(Z2); free(Z3);
    free(XN); free(XS); free(XC); free(XCNT);
}

/* lowest v that survives HIGH/AM for digit a */
static int vsurv_a(i64 a) {
    int t;
    if (a == M) { t = (int)Lr - 2; return t < 1 ? 1 : t; }
    t = (int)Lr - PA[a] - 4;
    return t < 1 ? 1 : t;
}

typedef struct { long cand, surv, dsok, nice, lenkill, collkill; int maxK, maxP, minP; char nicelist[512]; } Res;

static int compute_tables(Res *r) {
    r->maxK = 0; r->maxP = 0; r->minP = 1 << 30; r->lenkill = r->collkill = 0;
    for (i64 c = 0; c <= M; c++) { K[c] = lowK(c, NULL, NULL); if (K[c] > r->maxK) r->maxK = K[c]; }
    for (i64 a = 1; a < M; a++) {
        PA[a] = highP(a, &RA[a], &Z2[a], &Z3[a], NULL, NULL);
        if (RA[a] == 'L') r->lenkill++; else r->collkill++;
        if (PA[a] > r->maxP) r->maxP = PA[a];
        if (PA[a] < r->minP) r->minP = PA[a];
    }
    return 0;
}

static void search_base(i64 b) {
    if (b > 16000001) { fprintf(stderr, "b > 16000001 unsupported (run2 copy)\n"); exit(1); }
    Res r; memset(&r, 0, sizeof r);
    clock_t t0 = clock();
    if (b < 3 || b % 5 == 1) {
        printf("b %ld L - cand 0 surv 0 nice 0 cpu 0.000 (no admissible length)\n", (long)b);
        return;
    }
    Lr = (b + 3) / 5;
    if (Lr < 2) {
        printf("b %ld L %ld cand 0 surv 0 nice 0 cpu 0.000 (L < 2: no two-run roots)\n", (long)b, (long)Lr);
        return;
    }
    setup(b);
    r.cand = -1;   /* run2 copy: (L-1) m^2 overflows 64 bits above 2e6; not printed meaningfully */
    compute_tables(&r);
    int L = (int)Lr;
    for (i64 a = 1; a <= M; a++) {
        int lo = vsurv_a(a);
        if (lo > L - 1 || lo > r.maxK - 1) continue;
        for (i64 c = 0; c <= M; c++) {
            if (c == a) continue;
            int hi = K[c] - 1; if (hi > L - 1) hi = L - 1;
            for (int v = lo; v <= hi; v++) {
                r.surv++;
                if (!digsum_ok(a, c, L - v, v)) continue;
                r.dsok++;
                if (getenv("C12_WORDS")) printf("W %ld %ld %ld %d %d\n", (long)B, (long)a, (long)c, L - v, v);
                if (exact(a, c, v)) {
                    r.nice++;
                    char t[96]; snprintf(t, sizeof t, " [a=%ld u=%d c=%ld v=%d]", (long)a, L - v, (long)c, v);
                    if (strlen(r.nicelist) + strlen(t) < sizeof r.nicelist) strcat(r.nicelist, t);
                }
            }
        }
    }
    double cpu = (double)(clock() - t0) / CLOCKS_PER_SEC;
    printf("b %ld L %ld cand %ld maxK %d minP %d maxP %d lenA %ld collA %ld surv %ld dsok %ld nice %ld cpu %.3f%s\n",
           (long)b, (long)Lr, r.cand, r.maxK, r.minP, r.maxP, r.lenkill, r.collkill, r.surv, r.dsok, r.nice, cpu, r.nicelist);
    fflush(stdout);
    teardown();
}

/* ---------- verify mode ---------- */
static u64 rng_s;
static u64 rnd(void) { rng_s ^= rng_s << 13; rng_s ^= rng_s >> 7; rng_s ^= rng_s << 17; return rng_s; }
static long vstat[8], vfail[8];   /* 0 LOW 1 HIGH-C 2 HIGH-L 3 AM 4 surv 5 nice */

static void check_cand(i64 a, i64 c, int v, int *d2, int *d3, int *f2, int *f3) {
    int L = (int)Lr, u = L - v;
    int nice = exact(a, c, v);
    int discarded = 0;
    if (v >= K[c]) {                          /* LOW */
        discarded = 1; vstat[0]++;
        lowK(c, d2, d3);
        int ok = 1;
        for (int i = 0; i < K[c]; i++) {
            u64 s = i < XLS ? XS[i] : 0, t = i < XLC ? XC[i] : 0;
            if (s != (u64)d2[i] || t != (u64)d3[i]) ok = 0;
        }
        if (!ok) { vfail[0]++; printf("FAIL LOW b=%ld a=%ld c=%ld v=%d\n", (long)B, (long)a, (long)c, v); }
    } else if (a == M && v <= L - 3) {         /* AM */
        discarded = 1; vstat[3]++;
        if (!(XLS == 2 * L && XS[2 * L - 1] == (u64)M && XS[2 * L - 2] == (u64)M)) {
            vfail[3]++; printf("FAIL AM b=%ld a=%ld c=%ld v=%d\n", (long)B, (long)a, (long)c, v);
        }
    } else if (a < M && v <= L - PA[a] - 5) {  /* HIGH */
        discarded = 1; int P = PA[a]; int which = RA[a] == 'C' ? 1 : 2; vstat[which]++;
        char rs; int z2, z3;
        highP(a, &rs, &z2, &z3, f2, f3);
        /* z < 0: no significant digit within depth P, so len <= kL - P */
        int ok = (z2 >= 0 ? XLS == 2 * L - z2 : XLS <= 2 * L - P) &&
                 (z3 >= 0 ? XLC == 3 * L - z3 : XLC <= 3 * L - P);
        for (int f = 1; f <= P; f++) {
            int p2 = 2 * L - f, p3 = 3 * L - f;
            u64 s = p2 < XLS ? XS[p2] : 0, t = p3 < XLC ? XC[p3] : 0;
            if (s != (u64)f2[f - 1] || t != (u64)f3[f - 1]) ok = 0;
        }
        if (which == 2 && XLS + XLC == B) ok = 0;
        if (!ok) { vfail[which]++; printf("FAIL HIGH b=%ld a=%ld c=%ld v=%d P=%d\n", (long)B, (long)a, (long)c, v, P); }
    } else {
        vstat[4]++;
    }
    (void)u;
    if (nice) {
        vstat[5]++;
        printf("NICE b=%ld a=%ld u=%d c=%ld v=%d discarded=%d\n", (long)B, (long)a, u, (long)c, v, discarded);
        if (discarded) { vfail[5]++; printf("FAIL SOUNDNESS\n"); }
    }
}

static void verify_base(i64 b, long S, long X) {
    if (b < 3 || b % 5 == 1) { printf("b %ld no admissible length\n", (long)b); return; }
    Lr = (b + 3) / 5; int L = (int)Lr;
    if (L < 2) { printf("b %ld L %d no two-run roots\n", (long)b, L); return; }
    setup(b);
    Res r; memset(&r, 0, sizeof r);
    compute_tables(&r);
    int *d2 = calloc(cpu_cap + 4, sizeof(int)), *d3 = calloc(cpu_cap + 4, sizeof(int));
    int *f2 = calloc(cpu_cap + 8, sizeof(int)), *f3 = calloc(cpu_cap + 8, sizeof(int));
    long before[8]; memcpy(before, vstat, sizeof before);
    long n = (long)(L - 1) * M * M, done = 0;
    if (n <= X) {
        for (int v = 1; v <= L - 1; v++)
            for (i64 a = 1; a <= M; a++)
                for (i64 c = 0; c <= M; c++) if (c != a) { check_cand(a, c, v, d2, d3, f2, f3); done++; }
    } else {
        for (long s = 0; s < 3 * S; s++) {
            i64 a = 1 + (i64)(rnd() % (u64)M), c;
            do c = (i64)(rnd() % (u64)b); while (c == a);
            int v;
            if (s % 3 == 0) v = 1 + (int)(rnd() % (u64)(L - 1));                 /* uniform */
            else if (s % 3 == 1) { int t = K[c] - 1; if (t > L - 1) t = L - 1; if (t < 1) t = 1;
                v = 1 + (int)(rnd() % (u64)t); }   /* v < K_c where possible: exercises HIGH/AM/survivors */
            else { int t = r.maxP + 8; if (t > L - 1) t = L - 1; v = L - (int)(rnd() % (u64)t) - 1; if (v < 1) v = 1; } /* high v */
            check_cand(a, c, v, d2, d3, f2, f3); done++;
        }
    }
    printf("b %ld L %d cand %ld checked %ld low %ld highC %ld highL %ld am %ld surv %ld nice %ld\n",
           (long)b, L, n, done, vstat[0] - before[0], vstat[1] - before[1], vstat[2] - before[2],
           vstat[3] - before[3], vstat[4] - before[4], vstat[5] - before[5]);
    fflush(stdout);
    free(d2); free(d3); free(f2); free(f3);
    teardown();
}

int main(int argc, char **argv) {
    if (argc < 2) { fprintf(stderr, "see header\n"); return 1; }
    if (argc >= 4 && atol(argv[3]) > 16000001) { fprintf(stderr, "b > 16000001 unsupported (run2 copy)\n"); return 1; }
    if (!strcmp(argv[1], "search") && argc >= 4) {
        long lo = atol(argv[2]), hi = atol(argv[3]);
        for (long b = lo; b <= hi; b++) search_base(b);
    } else if (!strcmp(argv[1], "dump") && argc >= 4) {
        /* diagnostics: dump lo hi : per base, every c with K_c - 1 >= h and every
         * a < m with P_a + 4 >= h (h = ceil(L/2)); used only for the comparison */
        for (long b = atol(argv[2]); b <= atol(argv[3]); b++) {
            if (b < 3 || b % 5 == 1) continue;
            Lr = (b + 3) / 5; if (Lr < 2) continue;
            setup(b); Res r; memset(&r, 0, sizeof r); compute_tables(&r);
            long h = (Lr + 1) / 2;
            for (i64 c = 0; c <= M; c++) if (K[c] - 1 >= h) printf("J %ld %ld %d\n", b, (long)c, K[c] - 1);
            for (i64 a = 1; a < M; a++) if (PA[a] + 4 >= h) printf("A %ld %ld %d %c\n", b, (long)a, PA[a], RA[a]);
            teardown();
        }
    } else if (!strcmp(argv[1], "list")) {
        long b; while (scanf("%ld", &b) == 1) search_base(b);
    } else if (!strcmp(argv[1], "verify") && argc >= 7) {
        long lo = atol(argv[2]), hi = atol(argv[3]), S = atol(argv[4]);
        rng_s = (u64)atol(argv[5]) * 2654435761u + 88172645463325252ull;
        long X = atol(argv[6]);
        for (long b = lo; b <= hi; b++) verify_base(b, S, X);
        printf("TOTAL low %ld/%ld highC %ld/%ld highL %ld/%ld am %ld/%ld surv %ld nice %ld soundfail %ld\n",
               vfail[0], vstat[0], vfail[1], vstat[1], vfail[2], vstat[2], vfail[3], vstat[3],
               vstat[4], vstat[5], vfail[5]);
    } else { fprintf(stderr, "bad args\n"); return 1; }
    return 0;
}
