/* v3: feature-test macro first, so that open_memstream and clock_gettime are declared under -std=c99 / -std=c11 */
#define _POSIX_C_SOURCE 200809L
/* c12x.c -- run2 candidate (PUSH24/XII6/run2/DESIGN.md): c12_128.c (the 128-bit copy of
 * REVERIFY/c12-second/c12.c, which shares no code with PUSH24/XII6/bridge.c) plus a linear-time sieve,
 * mode "fast".  Everything above the line "run2 sieve" is c12_128.c unchanged.
 *
 * Version 4 (2026-12-20): every digit of the n^2 and n^3 strings is checked to be < b (exit 6), before the verdict.
 * Version 3 (2026-12-20): every word that reaches the word check is also checked modulo two primes (n mod p from the
 * closed form, compared with the digit strings of n^2 and n^3 by Horner's rule): exit 6 on a mismatch.
 * Version 2 (2026-12-20): the word check is linear (section "v2: linear word check", above the sieve; the c12_128
 * part above it is unchanged); exit 6 on a word self-check failure; test modes wtest, wrand, env C12X_TESTPRED.
 * Version 1 (frozen for review and packaging; changes from v0 in run2/IMPLEMENTATION.md):
 *   c12x run LO HI        production, every base LO..HI (inclusive), 101 <= LO <= HI <= 16000000; bases with
 *                         b mod 5 = 1 produce no line; per base J/A/W lines and an S line (no CPU field), then
 *                         "DONE LO HI".  High-side self-check on every digit.
 *   Exit codes (v2, one meaning each): 0 everything passed; 1 selftest / wtest / wrand found a mismatch; 2 usage or
 *   range refused (also C12X_TESTPRED with run/selftest); 3 closed-form digit or inverse self-check failed;
 *   4 write error on stdout; 5 allocation failure; 6 word-check self-check failed (negative difference, non-zero
 *   remainder, carry out, or linear and schoolbook products differ); 7 lowK/highP found no repeat within the
 *   pigeonhole cap (impossible).  (The c12_128 diagnostic modes search/verify/list keep their own exit 1.)
 *   c12x selftest         22 reference bases (base 10 with the nice root 69; 6 with a word through the congruence),
 *                         the whole output of run 101..3000, 20 length controls of the word check; one line each, then PASSED/FAILED (exit 0/1).
 *   c12x fast LO HI [hn hd [cmp]]   v0's diagnostic mode (S line with CPU seconds); c12x stest/ends/search/verify/dump.
 *   Build: cc -O2 -Wall -Wextra -o c12x c12x.c   (C99 with __int128; libc only)
 *
 * Original header of c12.c follows.
 * c12.c -- second, independent exact search for nice two-run numbers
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
    exit(7);   /* v2: own exit code */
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
    exit(7);   /* v2: own exit code */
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
    /* v2: (L-1) m^2 overflows 64 bits above b ~ 2e6 (reviewer D3); compared and printed in floating point */
    double n = (double)(L - 1) * (double)M * (double)M; long done = 0;
    if (n <= (double)X) {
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
    printf("b %ld L %d cand %.0f checked %ld low %ld highC %ld highL %ld am %ld surv %ld nice %ld\n",
           (long)b, L, n, done, vstat[0] - before[0], vstat[1] - before[1], vstat[2] - before[2],
           vstat[3] - before[3], vstat[4] - before[4], vstat[5] - before[5]);
    fflush(stdout);
    free(d2); free(d3); free(f2); free(f3);
    teardown();
}



/* ======================================================================================== v2: linear word check
 * n = [a]^u [c]^v = a b^v R_u + c R_v with R_k = (b^k - 1)/m, m = b - 1.  For a digit string X (base b, low first):
 *   X n = a b^v (X b^u - X)/m + c (X b^v - X)/m.
 * Each term: a shifted copy minus X (non-negative: the final borrow must be 0), an exact division by the single
 * digit m from the top (the remainder must be 0), a multiplication by one digit, an addition; O(length).
 * Bounds (b <= 16,000,001 < 2^24): digits < 2^24; in the division rem*b + digit < m b + b = b^2 < 2^48; each
 * accumulator cell receives at most two products digit*digit < 2^48, so < 2^49, plus a carry < 2^26: all in u64.
 * Any violated exactness condition stops the program with exit code 6. */
static u64 *XS2, *XC2, *WT, *WD;   /* linear results and scratch, each of length >= 3L + 4 */
static int XLS2, XLC2;
static int g_wtest = 0, g_pred = 0; static long g_wtest_n = 0, g_wtest_bad = 0;
static long g_xlimit = 20000;      /* production: both methods, compared, when L <= g_xlimit */
static void wfail(const char *what) { fprintf(stderr, "SELFCHECK word %s b=%ld\n", what, (long)B); exit(6); }
/* P[0 .. lx+L-1] = X[0 .. lx-1] * n, n = [a]^u [c]^v, u + v = L */
static void times_n(const u64 *X, int lx, u64 a, u64 c, int u, int v, u64 *P) {
    int L = u + v; u64 b = (u64)B, m = (u64)M;
    int lp = lx + L;
    memset(P, 0, sizeof(u64) * (size_t)(lp + 1));
    for (int term = 0; term < 2; term++) {
        int k = term == 0 ? u : v, off = term == 0 ? v : 0; u64 mult = term == 0 ? a : c;
        int lt = lx + k;
        /* WT = X b^k - X */
        u64 borrow = 0;
        for (int i = 0; i < lt; i++) {
            u64 sh = (i >= k && i - k < lx) ? X[i - k] : 0, sub = i < lx ? X[i] : 0;
            u64 need = sub + borrow;
            if (sh >= need) { WT[i] = sh - need; borrow = 0; } else { WT[i] = sh + b - need; borrow = 1; }
        }
        if (borrow) wfail("negative difference");
        /* WD = WT / m exactly */
        u64 rem = 0;
        for (int i = lt - 1; i >= 0; i--) { u64 cur = rem * b + WT[i]; WD[i] = cur / m; rem = cur - WD[i] * m; }
        if (rem) wfail("division remainder");
        /* P += mult * WD * b^off */
        for (int i = 0; i < lt; i++) if (WD[i]) {
            if (i + off >= lp) wfail("length");
            P[i + off] += mult * WD[i];
        }
    }
    u64 carry = 0;
    for (int i = 0; i < lp; i++) { u64 cur = P[i] + carry; P[i] = cur % b; carry = cur / b; if (i == lp / 2 && carry >= 1) { P[i] += b; carry -= 1; } }
    if (carry) wfail("carry out");
}
static void wdigit(i64 a, i64 c, int v, int pw, int pos) {   /* v4 (H1) */
    fprintf(stderr, "SELFCHECK word digit >= b in n^%d at position %d b=%ld a=%lld c=%lld u=%d v=%d\n", pw, pos, (long)B, (long long)a, (long long)c, (int)Lr - v, v);
    exit(6);
}
/* n^2 into XS2 (XLS2 digits), n^3 into XC2 (XLC2); verdict exactly as exact(): lengths sum to b, all digits distinct.
 * Test-only predicates (C12X_TESTPRED, refused by run): 1 the length condition alone; 2 the digits of n^2 distinct;
 * 3 the length condition and the digits of n^2 distinct (two of the three parts of "nice"). */
static int exact_lin(i64 a, i64 c, int v) {
    int L = (int)Lr, u = L - v;
    for (int i = 0; i < v; i++) XN[i] = (u64)c;
    for (int i = v; i < L; i++) XN[i] = (u64)a;
    times_n(XN, L, (u64)a, (u64)c, u, v, XS2); XLS2 = 2 * L; while (XLS2 > 0 && XS2[XLS2 - 1] == 0) XLS2--;
    times_n(XS2, 2 * L, (u64)a, (u64)c, u, v, XC2); XLC2 = 3 * L; while (XLC2 > 0 && XC2[XLC2 - 1] == 0) XLC2--;
    /* v4 (H1): every digit of both strings must be < b (they are unsigned, so >= 0), checked before any use (the
     * verdict indexes a table of size b).  With the length/top-digit check and the two modular checks in mod_check,
     * the strings are then the unique base-b representations of n^2 and n^3, except with probability about 2^-122
     * (a wrong canonical string would have to agree with the true value modulo both 61-bit primes). */
    for (int i = 0; i < 2 * L; i++) if (XS2[i] >= (u64)B) wdigit(a, c, v, 2, i);
    for (int i = 0; i < 3 * L; i++) if (XC2[i] >= (u64)B) wdigit(a, c, v, 3, i);
    if (g_pred == 1) return XLS2 + XLC2 == B;
    if (g_pred == 2 || g_pred == 3) {
        if (g_pred == 3 && XLS2 + XLC2 != B) return 0;
        memset(XCNT, 0, sizeof(int) * B);
        for (int i = 0; i < XLS2; i++) if (++XCNT[XS2[i]] > 1) return 0;
        return 1;
    }
    if (XLS2 + XLC2 != B) return 0;
    memset(XCNT, 0, sizeof(int) * B);
    for (int i = 0; i < XLS2; i++) if (++XCNT[XS2[i]] > 1) return 0;
    for (int i = 0; i < XLC2; i++) if (++XCNT[XC2[i]] > 1) return 0;
    return 1;
}

/* v3: independent modular check of every word's digit strings (reviewer R1).  For p in {2^61 - 1, 2^61 - 31} (both
 * prime, both > m): n mod p = a b^v R_u + c R_v with R_k = (b^k - 1) m^-1 (mod p), computed from (a, u, c, v, b) by
 * modular exponentiation (m^-1 = m^(p-2)); the digit strings of n^2 and n^3 are evaluated mod p by Horner's rule and
 * must equal (n mod p)^2 and (n mod p)^3.  Bounds: residues < p < 2^61; a product of two residues < 2^122; in Horner
 * h b + d < 2^61 * 2^24 + 2^24 < 2^86: all in unsigned __int128.  A mismatch is exit 6. */
static const u64 MODP[2] = { 2305843009213693951ULL, 2305843009213693921ULL };
static inline u64 mulp(u64 x, u64 y, u64 p) { return (u64)(((u128)x * y) % p); }
static u64 powp(u64 x, u64 e, u64 p) { u64 r = 1 % p; x %= p; while (e) { if (e & 1) r = mulp(r, x, p); x = mulp(x, x, p); e >>= 1; } return r; }
static u64 horner(const u64 *D, int len, u64 b, u64 p) { u128 h = 0; for (int i = len - 1; i >= 0; i--) h = (h * b + D[i]) % p; return (u64)h; }
static void mod_check(i64 a, i64 c, int v) {
    u64 b = (u64)B, m = (u64)M; int L = (int)Lr, u = L - v;
    /* the trimmed lengths: within 2L and 3L, top digit non-zero (the Horner values below are blind to leading zeros) */
    if (XLS2 < 1 || XLS2 > 2 * L || XS2[XLS2 - 1] == 0 || XLC2 < 1 || XLC2 > 3 * L || XC2[XLC2 - 1] == 0) {
        fprintf(stderr, "SELFCHECK word length b=%ld a=%lld c=%lld u=%d v=%d\n", (long)B, (long long)a, (long long)c, u, v);
        exit(6);
    }
    for (int k = 0; k < 2; k++) {
        u64 p = MODP[k], im = powp(m, p - 2, p);
        u64 Ru = mulp((powp(b, (u64)u, p) + p - 1) % p, im, p), Rv = mulp((powp(b, (u64)v, p) + p - 1) % p, im, p);
        u64 n = (mulp(mulp((u64)a % p, powp(b, (u64)v, p), p), Ru, p) + mulp((u64)c % p, Rv, p)) % p;
        u64 n2 = mulp(n, n, p), n3 = mulp(n2, n, p);
        if (horner(XS2, XLS2, b, p) != n2 || horner(XC2, XLC2, b, p) != n3) {
            fprintf(stderr, "SELFCHECK word modular b=%ld a=%lld c=%lld u=%d v=%d p=%llu\n", (long)B, (long long)a, (long long)c, u, v, (unsigned long long)p);
            exit(6);
        }
    }
}
static int g_corrupt = 0;   /* test only (mode word): 2 or 3 corrupts one middle digit of n^2 or n^3 before the checks */
/* the word check used by fast_base: linear; plus the schoolbook product and a full comparison when L <= g_xlimit
 * (always in mode wtest) */
static int word_check(i64 a, i64 c, int v) {
    int r = exact_lin(a, c, v);
    if (g_corrupt == 2 && XLS2 > 2) XS2[XLS2 / 2] = (XS2[XLS2 / 2] + 1) % (u64)B;
    if (g_corrupt == 3 && XLC2 > 2) XC2[XLC2 / 2] = (XC2[XLC2 / 2] + 1) % (u64)B;
    mod_check(a, c, v);   /* v3: every word, every L */
    if (g_wtest || Lr <= g_xlimit) {
        int r0 = exact(a, c, v), L = (int)Lr, same = 1;
        if (XLS != XLS2 || XLC != XLC2) same = 0;
        (void)L;   /* lengths equal (checked above); compare every significant digit (the schoolbook buffers hold stale
                      data above XLS + L, so the comparison stops at the trimmed lengths) */
        for (int i = 0; i < XLS && same; i++) if (XS[i] != XS2[i]) same = 0;
        for (int i = 0; i < XLC && same; i++) if (XC[i] != XC2[i]) same = 0;
        if (!g_pred && r0 != r) same = 0;
        if (g_wtest) { g_wtest_n++; if (!same) { g_wtest_bad++; fprintf(stderr, "WTEST MISMATCH b=%ld a=%lld c=%lld v=%d\n", (long)B, (long long)a, (long long)c, v); } }
        else if (!same) wfail("linear and schoolbook products differ");
    }
    return r;
}

/* ======================================================================================== run2 sieve
 * Per base: decide which a can have P_a >= cut and which c can have J_c = K_c - 1 >= cut, without
 * expanding every digit to its first repeat.  A digit is discarded only on an exhibited repeat inside
 * the window (a proof that the end is below the cut); every undecided digit gets its exact end from the
 * definitional routines above (lowK, highP).  Closed forms used (b = m + 1, so b == 1 mod m):
 *   b^-(k+1) == 1 - (k+1) m + C(k+2,2) m^2 (mod m^3);   b^(j-1) == 1 + (j-1) m + C(j-1,2) m^2 (mod m^3).
 *   For 0 < N < D, gcd(D, b) = 1, digit k of the b-adic -N/D is floor(b R / D), R = N b^-(k+1) mod D.
 *   Fractional digit j >= 1 of N/D (0 < N < D) is floor(b R / D), R = N b^(j-1) mod D.
 * low square (c^2/m^2 = 1 + (-(m^2-c^2)/m^2)), c^2 = q m + s, s > 0, k >= 2 (valid when digits 0,1 differ):
 *   R = A m + (m - s), A = ((k+1) s - q - 1) mod m;  digit = A + [A m + (m - s) b >= m^2].
 * high square, depth j >= 1: R = A m + s, A = (q + (j-1) s) mod m; digit = A + [A m + s b >= m^2].
 * cubes: x^3 = X0 + X1 m + X2 m^2 (base-m digits); R = X0 + m T, T mod m^2 quadratic in the position;
 *   alpha = T / m, tau = T mod m: digit = alpha + [alpha m + tau (m+1) + X0 >= m^2].
 * A square digit d is the image of at most one A (A = d below the threshold, d - 1 above, none at it),
 * and A determines the position mod m/gcd(s, m) by one modular inverse: so "does cube digit d occur
 * among the square digits of the window" is O(1).  Positions 0, 1 (low) and depths 1..3 (high) are
 * checked against the definitional digits for every digit x (abort on any mismatch).
 */
/* v1: high-side self-check on every g_chkstep-th digit (the low side checks every digit).  Mode run and selftest
 * set it to 1 (every digit); mode fast keeps v0's 16; env C12X_CHKSTEP overrides in fast mode (for timing). */
static u64 g_chkstep = 16;
static u64 gm, gm2, gb; static double ginvm;
static u64 A21, A31, A32;   /* z2 = [a < A21], z3 = [a < A31] + [a < A32] (set by zthr) */
static long g_selfchk, g_probes;
static double g_tex;   /* CPU seconds in exact ends (lowK, highP) */
static double cpu_s(void) { struct timespec t; clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &t); return t.tv_sec + 1e-9 * t.tv_nsec; }

static u64 gRm; static int gSm;              /* floor(T/m) = (T Rm) >> Sm for T < 2^62 (Rm = 2^Sm/m + 1, Sm = 63 + lg m) */
static inline u64 divm_(u64 T) { return (u64)(((u128)T * gRm) >> gSm); }
static void divm_init(void) { int lg = 63 - __builtin_clzll(gm); gSm = 63 + lg; gRm = (u64)((((u128)1) << gSm) / gm + 1); }
/* g = gcd(s, m), *inv = (s/g)^-1 mod (m/g) (0 if m/g == 1); plain extended Euclid in signed 64 bits */
static u64 egcd_inv(u64 s, u64 m, u64 *inv) {
    i64 r0 = (i64)m, r1 = (i64)s, t0 = 0, t1 = 1;
    while (r1) { i64 qq = r0 / r1, tmp = r0 - qq * r1; r0 = r1; r1 = tmp; tmp = t0 - qq * t1; t0 = t1; t1 = tmp; }
    u64 g = (u64)r0, Mm = m / g;
    if (Mm == 1) { *inv = 0; return g; }
    i64 t = t0 % (i64)Mm; if (t < 0) t += (i64)Mm;
    *inv = (u64)t; return g;
}
/* per-base cache: for x = 1..m-1, s = x^2 mod m, g = gcd(s, m), inv = (s/g)^-1 mod m/g (one Euclid per x per base,
 * shared by the low and high sides and by both passes); 32-bit, since m < 2^32 */
static uint32_t *TG, *TI;
static void egcd_table(void) {
    /* units x (gcd(x, m) = 1): inverse of x by prefix products (one Euclid per base), inv(x^2) = inv(x)^2;
     * other x: one Euclid each.  Every entry is then verified by one multiplication. */
    u64 m = gm;
    TG = malloc(sizeof(uint32_t) * (m + 1)); TI = malloc(sizeof(uint32_t) * (m + 1));
    unsigned char *nonunit = calloc(m + 1, 1);
    if (!TG || !TI || !nonunit) { fprintf(stderr, "ALLOC failure b=%ld\n", (long)B); exit(5); }
    u64 r = m;
    for (u64 p = 2; p * p <= r; p++) if (r % p == 0) { while (r % p == 0) r /= p; for (u64 k = p; k <= m; k += p) nonunit[k] = 1; }
    if (r > 1) for (u64 k = r; k <= m; k += r) nonunit[k] = 1;
    u64 acc = 1;
    for (u64 x = 1; x < m; x++) if (!nonunit[x]) { TI[x] = (uint32_t)acc; acc = (acc * x) % m; }
    u64 ia; egcd_inv(acc, m, &ia);
    for (u64 x = m - 1; x >= 1; x--) {
        u64 sx = (x * x) % m;
        if (!nonunit[x]) {
            u64 ix = (ia * TI[x]) % m; ia = (ia * x) % m;
            TG[x] = 1; TI[x] = (uint32_t)((ix * ix) % m);
            if (m > 1 && (sx * TI[x]) % m != 1) { fprintf(stderr, "SELFCHECK inverse b=%ld x=%llu\n", (long)B, (unsigned long long)x); exit(3); }
        } else if (sx == 0) { TG[x] = (uint32_t)m; TI[x] = 0; }
        else {
            u64 iv, g = egcd_inv(sx, m, &iv); TG[x] = (uint32_t)g; TI[x] = (uint32_t)iv;
            u64 Mm = m / g;
            if (Mm > 1 && ((sx / g) * iv) % Mm != 1) { fprintf(stderr, "SELFCHECK inverse b=%ld x=%llu\n", (long)B, (unsigned long long)x); exit(3); }
        }
    }
    free(nonunit);
}
/* smallest A >= 0 with A m + beta b >= m^2 (beta <= m) */
static inline u64 sq_thr(u64 beta) {
    u128 bb = (u128)beta * gb;
    if (bb >= gm2) return 0;
    u64 need = gm2 - (u64)bb;
    return (need + gm - 1) / gm;
}
/* AP window: positions p in [plo, phi] with A_p == A0 + (p - p0) s (mod m).  Is digit d at some p? */
typedef struct { u64 s, g, Mm, inv, thr, A0, p0, plo, phi; } apw_t;
static inline int ap_hit(const apw_t *W, u64 d) {
    if (d == W->thr) return 0;
    u64 A = d < W->thr ? d : d - 1;
    if (A >= gm) return 0;
    u64 r = A >= W->A0 ? A - W->A0 : A + gm - W->A0;      /* (p - p0) s == r (mod m) */
    u64 t;
    if (W->g == 1) { u64 pr = r * W->inv; t = pr - divm_(pr) * gm; }   /* Mm = m; r, inv < m < 2^25: product < 2^50 */
    else { if (r % W->g) return 0; t = ((r / W->g) * W->inv) % W->Mm; }   /* p - p0 == t (mod Mm) */
    u64 p = W->p0 + t;
    if (p < W->plo) p += ((W->plo - p + W->Mm - 1) / W->Mm) * W->Mm;
    return p <= W->phi;
}
/* cube digit generator: T_i = (lo_i + m hi_i) mod m^2 with lo, hi linear/quadratic recurrences */
typedef struct { u64 X0, lo, dlo, hi, dh, ddh; } cub_t;
static inline u64 cub_digit(const cub_t *C) {
    u64 T = C->lo + gm * C->hi; if (T >= gm2) T -= gm2;
    u64 al = divm_(T), tau = T - al * gm;
    u64 I = al * gm + tau * (gm + 1) + C->X0;             /* < 2^52 */
    return al + (I >= gm2);
}
static inline void cub_next(cub_t *C) {
    C->lo += C->dlo; if (C->lo >= gm2) C->lo -= gm2;
    C->hi += C->dh; if (C->hi >= gm) C->hi -= gm;
    C->dh += C->ddh; if (C->dh >= gm) C->dh -= gm;
}
/* (x - y) mod n for x, y < n */
static inline u64 subm(u64 x, u64 y, u64 n) { return x >= y ? x - y : x + n - y; }
/* quotient n / d known to be below 2^52: double estimate, exact correction (no 128-bit division) */
static inline u64 qdiv(u128 n, u128 d) {
    u64 q = (u64)((double)n / (double)d);
    while (q && (u128)q * d > n) q--;
    while ((u128)(q + 1) * d <= n) q++;
    return q;
}

/* low end: 0 = a repeat among positions 0..E-1 is exhibited (J_c < E), 1 = undecided.  1 <= c <= m-1, E >= 4 */
static int low_sieve(u64 c, u64 E) {
    u64 m = gm, b = gb, c2 = c * c, q = c2 / m, s = c2 % m;
    /* definitional digits 0..2 (1/m^2 = sum (j+1) b^j, -1/m^3 = sum C(j+2,2) b^j) */
    /* X = c^3 = Xq b + Xr with c^2 = Qb + Rb: X = (Qb c) b + Rb c, all below 2^50 */
    u64 Qb = c2 / b, Rb = c2 % b, Xq = Qb * c + (Rb * c) / b, Xr = (Rb * c) % b;
    u64 k2 = 0, k3 = 0; u64 dsq[3], dcu[3];
    for (int j = 0; j < 3; j++) {
        u64 t = c2 * (u64)(j + 1) + k2; dsq[j] = t % b; k2 = t / b;              /* < 2^50 */
        u64 w = (u64)((j + 1) * (j + 2) / 2);                                     /* 1, 3, 6 */
        u64 lo = Xr * w + k3; dcu[j] = lo % b; k3 = Xq * w + lo / b;              /* (Xq b + Xr) w + k3 */
    }
    if (dsq[0] == dsq[1] || dsq[0] == dcu[0] || dsq[1] == dcu[1] || dsq[0] == dcu[1] || dsq[1] == dcu[0] || dcu[0] == dcu[1]) return 0;
    if (s == 0) return 0;                       /* square digits constant from position 2 on: repeat at 2, 3 */
    apw_t W; W.s = s; if (TG) { W.g = TG[c]; W.inv = TI[c]; } else W.g = egcd_inv(s, m, &W.inv); W.Mm = m / W.g;
    W.thr = sq_thr(m - s); W.A0 = (3 * s + 2 * m - q - 1) % m; W.p0 = 2; W.plo = 2; W.phi = E - 1;
    { u64 A2 = W.A0, y2 = A2 + (A2 >= W.thr);  /* self-check: position 2 */
      g_selfchk++; if (y2 != dsq[2]) { fprintf(stderr, "SELFCHECK low square b=%ld c=%llu\n", (long)B, (unsigned long long)c); exit(3); } }
    if (E - 2 > W.Mm) return 0;                 /* square digits 2..E-1 repeat (period Mm) */
    if (ap_hit(&W, dsq[0]) || ap_hit(&W, dsq[1])) return 0;
    /* cube: X b^-(i+1) mod m^3, X = X0 + X1 m + X2 m^2: T_i = (X1 - (i+1) X0) + m (X2 - (i+1) X1 + C(i+2,2) X0) */
    /* X = c^2 c = (q m + s) c: X mod m = (s c) mod m, X div m = q c + (s c) div m */
    u64 Xm = q * c + (s * c) / m, X0 = (s * c) % m, X1 = Xm % m, X2 = Xm / m;
    cub_t C; C.X0 = X0; C.lo = subm(X1, X0, gm2); C.dlo = X0 ? gm2 - X0 : 0;
    C.hi = (subm(X2, X1, m) + X0) % m; C.dh = subm((2 * X0) % m, X1, m); C.ddh = X0;
    /* hi_{i+1} - hi_i = -X1 + (i+2) X0 */
    for (u64 i = 0; i < E; i++) {
        u64 d = cub_digit(&C); g_probes++;
        if (i < 3) { g_selfchk++; if (d != dcu[i]) { fprintf(stderr, "SELFCHECK low cube b=%ld c=%llu i=%llu\n", (long)B, (unsigned long long)c, (unsigned long long)i); exit(3); } }
        if (d == dsq[0] || d == dsq[1] || ap_hit(&W, d)) return 0;
        cub_next(&C);
    }
    return 1;
}

/* high end, a in 1..m-1 with z2 + z3 == need (others have P_a <= 3): 0 = repeat among significant depths
 * <= E-1 exhibited (P_a < E), 1 = undecided.  E >= 8. */
static int high_sieve(u64 a, u64 E) {
    u64 m = gm, b = gb, a2 = a * a, q = a2 / m, s = a2 % m;
    u64 z2 = a < A21, z3 = (a < A31) + (a < A32);
    /* self-check (every digit a == 0 mod g_chkstep): definitional fractional digits 1..3 by long division, and z2, z3 */
    int chk = (a % g_chkstep) == 0; u64 fs[3] = {0, 0, 0}, fc[3] = {0, 0, 0};
    if (chk) { u128 r2 = a2, r3 = (u128)a2 * a, M3 = (u128)gm2 * m;
      for (int j = 0; j < 3; j++) { r2 *= b; fs[j] = qdiv(r2, gm2); r2 -= (u128)fs[j] * gm2; r3 *= b; fc[j] = qdiv(r3, M3); r3 -= (u128)fc[j] * M3; }
      if (z2 != (fs[0] ? 0u : 1u) || z3 != (fc[0] ? 0u : (fc[1] ? 1u : 2u))) { fprintf(stderr, "SELFCHECK high z b=%ld a=%llu\n", (long)B, (unsigned long long)a); exit(3); } }
    if (s == 0) return 0;
    apw_t W; W.s = s; if (TG) { W.g = TG[a]; W.inv = TI[a]; } else W.g = egcd_inv(s, m, &W.inv); W.Mm = m / W.g;
    W.thr = sq_thr(s); W.A0 = q; W.p0 = 1; W.plo = z2 + 1; W.phi = E - 1;
    if (chk) for (int j = 0; j < 3; j++) { u64 A = (q + (u64)j * s) % m, y = A + (A >= W.thr);
      g_selfchk++; if (y != fs[j]) { fprintf(stderr, "SELFCHECK high square b=%ld a=%llu j=%d\n", (long)B, (unsigned long long)a, j + 1); exit(3); } }
    if (E - 1 - z2 > W.Mm) return 0;
    /* cube depth j: X b^(j-1) mod m^3, T_j = (X1 + (j-1) X0) + m (X2 + (j-1) X1 + C(j-1,2) X0) */
    u64 Xm = q * a + (s * a) / m, X0 = (s * a) % m, X1 = Xm % m, X2 = Xm / m;
    cub_t C; C.X0 = X0; C.lo = X1 % gm2; C.dlo = X0; C.hi = X2 % m; C.dh = X1 % m; C.ddh = X0;
    /* hi_{j+1} - hi_j = X1 + (j-1) X0: at j = 1 it is X1, then grows by X0 */
    for (u64 j = 1; j <= E - 1; j++) {
        u64 d = cub_digit(&C);
        if (chk && j <= 3) { g_selfchk++; if (d != fc[j - 1]) { fprintf(stderr, "SELFCHECK high cube b=%ld a=%llu j=%llu\n", (long)B, (unsigned long long)a, (unsigned long long)j); exit(3); } }
        if (j >= z3 + 1) { g_probes++; if (ap_hit(&W, d)) return 0; }
        cub_next(&C);
    }
    return 1;
}

/* z2 + z3 by thresholds (z2 = [a^2 b < m^2], z3 = [a^3 b < m^3] + [a^3 b^2 < m^3]) */
static void zthr(void) {
    u128 m2 = gm2, m3 = (u128)gm2 * gm; u64 a;
    for (a = 1; (u128)a * a * gb < m2; a++)
        ;
    A21 = a;
    for (a = 1; (u128)a * a * a * gb < m3; a++)
        ;
    A31 = a;
    for (a = 1; (u128)a * a * a * gb * gb < m3; a++)
        ;
    A32 = a;
}
static inline int zsum(u64 a) { return (a < A21) + (a < A31) + (a < A32); }

typedef struct { u64 x, e; } xe_t;
static xe_t *HL, *LL; static size_t nH, nL, capH, capL;
static void push(xe_t **v, size_t *n, size_t *cap, u64 x, u64 e) {
    if (*n == *cap) { *cap = *cap ? 2 * *cap : 64; xe_t *nv = realloc(*v, sizeof(xe_t) * *cap);
        if (!nv) { fprintf(stderr, "ALLOC failure (list) b=%ld\n", (long)B); exit(5); }   /* v2: checked (reviewer D3) */
        *v = nv; }
    (*v)[*n].x = x; (*v)[*n].e = e; (*n)++;
}
static int cmpxe(const void *p, const void *q) { const xe_t *a = p, *b = q; return a->x < b->x ? -1 : a->x > b->x; }

/* high pass at cut E: every a (1..m-1) with P_a >= E, exact; returns survivors of the sieve */
static long high_pass(u64 E, int need) {
    long surv = 0; nH = 0;
    u64 amax = (need > 0 && E > 3) ? A31 : gm;      /* need >= 1 requires z3 >= 1, i.e. a < A31 */
    for (u64 a = 1; a < amax && a <= gm - 1; a++) {
        if (zsum(a) != need && E > 3) continue;   /* length rule: P_a <= 3 < E */
        if (E >= 8 && !high_sieve(a, E)) continue;
        surv++;
        double t0 = cpu_s();
        char rs; int z2, z3; int P = highP((i64)a, &rs, &z2, &z3, NULL, NULL);
        g_tex += cpu_s() - t0;
        if ((u64)P >= E) push(&HL, &nH, &capH, a, (u64)P);
    }
    return surv;
}
static long low_pass(u64 E) {
    long surv = 0; nL = 0;
    for (u64 c = 0; c <= gm; c++) {
        if (c >= 1 && c <= gm - 1 && E >= 4 && !low_sieve(c, E)) continue;
        surv++;
        double t0 = cpu_s();
        u64 J = (u64)lowK((i64)c, NULL, NULL) - 1;
        g_tex += cpu_s() - t0;
        if (J >= E) push(&LL, &nL, &capL, c, J);
    }
    return surv;
}

static int g_cmpmode = 1;   /* 1: low cut <= h so that every J >= h is listed (comparable with the first run) */
static u64 fnv1(u64 h, const char *t) { for (; *t; t++) { h ^= (unsigned char)*t; h *= 1099511628211ULL; } return h; }

/* v1: prod = 1 (modes run, selftest): S line without the CPU field (byte-identical across machines), allocation
 * failures stop the program (exit 5).  Lines go to fo.  Returns the per-base checksum (0 if the base was skipped). */
static u64 fast_base(i64 b, u64 hnum, u64 hden, int prod, FILE *fo) {
    if (b < 3 || b % 5 == 1) return 0;
    Lr = (b + 3) / 5; if (Lr < 2) return 0;
    struct timespec t0, t1; clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &t0);
    B = b; M = b - 1; gm = (u64)M; gm2 = gm * gm; gb = (u64)b; ginvm = 1.0 / (double)gm; divm_init();
    cpu_cap = (int)(b / 2 + 3);
    seen = calloc(b, sizeof(int)); gen = 0;
    int Lm = (int)Lr + 2;
    XN = calloc(Lm, sizeof(u64)); XS = calloc(2 * Lm + 2, sizeof(u64)); XC = calloc(3 * Lm + 3, sizeof(u64)); XCNT = calloc(b, sizeof(int));
    XS2 = calloc(3 * Lm + 4, sizeof(u64)); XC2 = calloc(3 * Lm + 4, sizeof(u64)); WT = calloc(3 * Lm + 4, sizeof(u64)); WD = calloc(3 * Lm + 4, sizeof(u64));
    if (!seen || !XN || !XS || !XC || !XCNT || !XS2 || !XC2 || !WT || !WD) { fprintf(stderr, "ALLOC failure b=%ld\n", (long)b); exit(5); }
    u64 L = (u64)Lr, h = (L + 1) / 2; int need = (int)(5 * L - (u64)b);
    g_tex = 0; g_probes = 0; double tA = cpu_s();
    zthr(); egcd_table();
    double tB = cpu_s();
    /* first high cut */
    u64 Hc = need > 0 ? (hnum * L + hden - 1) / hden : h;
    if (Hc < 8) Hc = 8;
    long sH1 = high_pass(Hc, need), sH2 = -1;
    double tC = cpu_s();
    u64 maxP = Hc - 1; for (size_t i = 0; i < nH; i++) if (HL[i].e > maxP) maxP = HL[i].e;
    i64 Lc_ = (i64)L - 4 - (i64)maxP; if (g_cmpmode && Lc_ > (i64)h) Lc_ = (i64)h; if (Lc_ < 1) Lc_ = 1;   /* below 4 the low pass takes exact ends of every digit */
    u64 Lc = (u64)Lc_;
    long sL = low_pass(Lc);
    double tD = cpu_s();
    u64 maxJ = 0; for (size_t i = 0; i < nL; i++) if (LL[i].e > maxJ) maxJ = LL[i].e;
    u64 H2 = 0;
    if (nL && (i64)maxJ >= (i64)L - 3 - (i64)Hc) {     /* some c could pair with an a of P_a < Hc */
        i64 t = (i64)L - 4 - (i64)maxJ; if (t < 1) t = 1; H2 = (u64)t;
        if (H2 < Hc) sH2 = high_pass(H2, need);
    }
    double tE = cpu_s();
    if (nH) qsort(HL, nH, sizeof(xe_t), cmpxe);   /* v1: no qsort on an empty (NULL) list (gcc UBSan, nonnull) */
    if (nL) qsort(LL, nL, sizeof(xe_t), cmpxe);
    char line[256]; u64 hs = 1469598103934665603ULL;
    for (size_t i = 0; i < nL; i++) if (LL[i].e >= h) { snprintf(line, sizeof line, "J %ld %llu %llu\n", (long)b, (unsigned long long)LL[i].x, (unsigned long long)(LL[i].e < L - 1 ? LL[i].e : L - 1)); fputs(line, fo); hs = fnv1(hs, line); }
    for (size_t i = 0; i < nH; i++) { snprintf(line, sizeof line, "A %ld %llu %llu\n", (long)b, (unsigned long long)HL[i].x, (unsigned long long)HL[i].e); fputs(line, fo); hs = fnv1(hs, line); }
    /* words: a in HL (exact P_a) or a = m (AM rule, lo = L - 2); c in LL with J_c >= lo_a */
    long surv = 0, dsok = 0, nice = 0;
    for (size_t ia = 0; ia <= nH; ia++) {
        u64 a, lo;
        if (ia < nH) { a = HL[ia].x; i64 t = (i64)L - (i64)HL[ia].e - 4; lo = t < 1 ? 1 : (u64)t; }
        else { a = gm; lo = L >= 3 ? L - 2 : 1; }
        for (size_t ic = 0; ic < nL; ic++) {
            u64 c = LL[ic].x, J = LL[ic].e; if (c == a) continue;
            u64 hi = J < L - 1 ? J : L - 1;
            for (u64 v = lo; v <= hi; v++) {
                surv++;
                if (g_wtest) {   /* test mode: every surviving word through both products, no congruence filter */
                    int nw = word_check((i64)a, (i64)c, (int)v);
                    if (nw) { snprintf(line, sizeof line, "WT %ld %llu %llu %llu %llu NICE-by-test\n", (long)b, (unsigned long long)a, (unsigned long long)c, (unsigned long long)(L - v), (unsigned long long)v); fputs(line, fo); }
                }
                if (!digsum_ok((i64)a, (i64)c, (int)(L - v), (int)v)) continue;
                dsok++;
                int nc = g_wtest ? exact_lin((i64)a, (i64)c, (int)v) : word_check((i64)a, (i64)c, (int)v); nice += nc;
                snprintf(line, sizeof line, "W %ld %llu %llu %llu %llu %s\n", (long)b, (unsigned long long)a, (unsigned long long)c, (unsigned long long)(L - v), (unsigned long long)v, nc ? "NICE" : "not");
                fputs(line, fo); hs = fnv1(hs, line);
            }
        }
    }
    clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &t1);
    double cpu = (t1.tv_sec - t0.tv_sec) + 1e-9 * (t1.tv_nsec - t0.tv_nsec);
    snprintf(line, sizeof line, "%ld %d %llu %llu %llu %ld %ld %ld %zu %zu", (long)b, need, (unsigned long long)Hc, (unsigned long long)Lc, (unsigned long long)H2, surv, dsok, nice, nH, nL);
    hs = fnv1(hs, line);
    if (prod)
        fprintf(fo, "S %ld L=%llu need=%d Hc=%llu Lc=%llu H2=%llu survH=%ld,%ld survL=%ld nA=%zu nJ=%zu surv=%ld dsok=%ld nice=%ld chk=%016llx\n",
               (long)b, (unsigned long long)L, need, (unsigned long long)Hc, (unsigned long long)Lc, (unsigned long long)H2, sH1, sH2, sL, nH, nL, surv, dsok, nice, (unsigned long long)hs);
    else
        fprintf(fo, "S %ld L=%llu need=%d Hc=%llu Lc=%llu H2=%llu survH=%ld,%ld survL=%ld nA=%zu nJ=%zu surv=%ld dsok=%ld nice=%ld chk=%016llx cpu=%.3f\n",
               (long)b, (unsigned long long)L, need, (unsigned long long)Hc, (unsigned long long)Lc, (unsigned long long)H2, sH1, sH2, sL, nH, nL, surv, dsok, nice, (unsigned long long)hs, cpu);
    if (getenv("C12X_TIME")) fprintf(stderr, "T %ld table=%.3f high1=%.3f low=%.3f high2=%.3f words=%.3f exact=%.3f probes/digit=%.2f\n", (long)b, tB - tA, tC - tB, tD - tC, tE - tD, cpu_s() - tE, g_tex, (double)g_probes / (double)gm);
    fflush(fo);
    free(seen); free(XN); free(XS); free(XC); free(XCNT); free(TG); free(TI); TG = TI = NULL;
    free(XS2); free(XC2); free(WT); free(WD); XS2 = XC2 = WT = WD = NULL;
    return hs;
}

/* sieve test: every digit of every base in [lo, hi]: sieve decision vs exact end at cut E = ceil(num m / den) */
static void stest(i64 lo, i64 hi, u64 num, u64 den) {
    long err = 0, nd = 0, keptL = 0, trueL = 0, keptH = 0, trueH = 0;
    for (i64 b = lo; b <= hi; b++) {
        if (b % 5 == 1) continue;
        Lr = (b + 3) / 5; if (Lr < 8) continue;
        B = b; M = b - 1; gm = (u64)M; gm2 = gm * gm; gb = (u64)b; ginvm = 1.0 / (double)gm; divm_init(); cpu_cap = (int)(b / 2 + 3);
        seen = calloc(b, sizeof(int)); gen = 0; zthr();
        int need = (int)(5 * Lr - b);
        u64 E = (num * gm + den - 1) / den; if (E < 8) E = 8;
        for (u64 x = 1; x <= gm - 1; x++) {
            nd++;
            u64 J = (u64)lowK((i64)x, NULL, NULL) - 1; int sl = low_sieve(x, E);
            keptL += sl; trueL += J >= E;
            if (!sl && J >= E) { err++; printf("ERR low b=%ld x=%llu J=%llu E=%llu\n", (long)b, (unsigned long long)x, (unsigned long long)J, (unsigned long long)E); }
            if (zsum(x) != need) { char rs; int z2, z3; int P = highP((i64)x, &rs, &z2, &z3, NULL, NULL);
                if (P > 3) { err++; printf("ERR length b=%ld x=%llu P=%d\n", (long)b, (unsigned long long)x, P); } continue; }
            char rs; int z2, z3; u64 P = (u64)highP((i64)x, &rs, &z2, &z3, NULL, NULL); int sh = high_sieve(x, E);
            keptH += sh; trueH += P >= E;
            if (!sh && P >= E) { err++; printf("ERR high b=%ld x=%llu P=%llu E=%llu\n", (long)b, (unsigned long long)x, (unsigned long long)P, (unsigned long long)E); }
        }
        free(seen);
    }
    printf("stest %ld..%ld cut %llu/%llu: digits %ld errors %ld kept low %ld (true %ld) kept high %ld (true %ld) selfchecks %ld\n",
           (long)lo, (long)hi, (unsigned long long)num, (unsigned long long)den, nd, err, keptL, trueL, keptH, trueH, g_selfchk);
}

/* v1: reference bases for mode selftest.  Expected checksums = the chk field of the S line written by v0
 * (c12x_v0.c, sha256 d24cba34...af1d123b) in mode "fast b b" (cut 1/16, comparison mode), Apple clang 17, arm64,
 * 2026-12-20; the run/selftest S line hashes the same text, so they must agree on every machine. */
static const struct { long b; unsigned long long chk; } REF[] = {
    { 102, 0xb64e5c75fcb4709aULL }, { 104, 0x0c4007e1bb0cd4d0ULL }, { 105, 0x9c69db9e14ab994eULL }, { 110, 0x248fe4b912700e98ULL },
    { 2000, 0x5b4f9c2b9b155b3cULL }, { 4000, 0x574e9f90927a27e6ULL },
    { 100665, 0xa6c33dc1daca5b35ULL }, { 101625, 0x6dcaa8cad8672ea3ULL }, { 104265, 0x45ef3659471aade7ULL },
    { 1000109, 0xa7ac3220ccf21087ULL }, { 1000125, 0xa762e93949295771ULL }, { 1048577, 0x6b3ae4e5dd3f4ebbULL },
    { 2359297, 0xe502cdc757858049ULL }, { 4782970, 0x3e7bbb5a868114f3ULL }, { 9437185, 0x7bccc41c9d71a4c8ULL },
    { 14348908, 0x06b558f77d34a8a7ULL }, { 14821685, 0xcb208a1dcce40307ULL }, { 15947938, 0x78796fdcd6759625ULL },
    /* v2: bases with a word through the digit-sum congruence (100,665, 101,625, 104,265 above also have one).
     * 1,006,425: chk equal in v1 (schoolbook, 930 s on eventeo, anvil2/test/logs/wtime.log) and v2; 8,000,265 and
     * 15,982,665 (b = 0 mod 5): v2 on both machines; their W lines equal the first run's. */
    /* v2: base 10, where the root 69 is nice: its checksum covers the line "W 10 6 9 1 1 NICE" (positive control of
     * the whole reporting path; also catches a verdict that ignores the length condition, mutant n07) */
    { 10, 0xf4cfa0fc51f09983ULL },
    { 1006425, 0xcf09077a1327697dULL }, { 8000265, 0x2da8cc5129f21c12ULL }, { 15982665, 0x1e8de987f4ecda0eULL },
};
static int out_ok(void) { fflush(stdout); return !ferror(stdout); }

/* v2 selftest part 2: FNV-1a (64-bit) of the whole text that `run 101 3000` writes before its DONE line.  Reference
 * 8f9cebbc77ddea43 = FNV-1a of v1's `run 101 3000` output (sha256 4fb0a817...246dc6, the reviewer's reference;
 * computed with Python from that file, 1,058,955 bytes). */
#define RUN101_3000_FNV 0x8f9cebbc77ddea43ULL
/* v2 selftest part 3: length controls of the word check.  (b, a, c, v, len n^2, len n^3, length-only verdict) from
 * Python big integers (run2/v2/lenctl.py): every case (z2, z3) in {(0,0), (0,1), (1,1), (1,2)} at bases with
 * 5L - b = 3, 2, 1, 0, and at b = 100,665 (L = 20,133). */
static const struct { long b, a, c; int v, l2, l3, lp; } LCTL[] = {
    { 102, 22, 0, 10, 42, 63, 0 },
    { 102, 11, 0, 10, 42, 62, 0 },
    { 102, 5, 0, 10, 41, 62, 0 },
    { 102, 1, 0, 10, 41, 61, 1 },
    { 103, 22, 0, 10, 42, 63, 0 },
    { 103, 11, 0, 10, 42, 62, 0 },
    { 103, 5, 0, 10, 41, 62, 1 },
    { 103, 1, 0, 10, 41, 61, 0 },
    { 104, 22, 0, 10, 42, 63, 0 },
    { 104, 11, 0, 10, 42, 62, 1 },
    { 104, 5, 0, 10, 41, 62, 0 },
    { 104, 1, 0, 10, 41, 61, 0 },
    { 105, 23, 0, 10, 42, 63, 1 },
    { 105, 11, 0, 10, 42, 62, 0 },
    { 105, 5, 0, 10, 41, 62, 0 },
    { 105, 1, 0, 10, 41, 61, 0 },
    { 100665, 5000, 0, 10066, 40266, 60399, 1 },
    { 100665, 1000, 0, 10066, 40266, 60398, 0 },
    { 100665, 50, 0, 10066, 40265, 60398, 0 },
    { 100665, 1, 0, 10066, 40265, 60397, 0 }
};
static void word_bufs(long b) {
    B = b; M = b - 1; Lr = (b + 3) / 5; int Lm = (int)Lr + 2;
    XN = calloc(Lm, sizeof(u64)); XS = calloc(2 * Lm + 2, sizeof(u64)); XC = calloc(3 * Lm + 3, sizeof(u64)); XCNT = calloc(b, sizeof(int));
    XS2 = calloc(3 * Lm + 4, sizeof(u64)); XC2 = calloc(3 * Lm + 4, sizeof(u64)); WT = calloc(3 * Lm + 4, sizeof(u64)); WD = calloc(3 * Lm + 4, sizeof(u64));
    if (!XN || !XS || !XC || !XCNT || !XS2 || !XC2 || !WT || !WD) { fprintf(stderr, "ALLOC failure\n"); exit(5); }
}
static void word_free(void) { free(XN); free(XS); free(XC); free(XCNT); free(XS2); free(XC2); free(WT); free(WD); XN = XS = XC = XS2 = XC2 = WT = WD = NULL; XCNT = NULL; }

int main(int argc, char **argv) {
    if (getenv("C12X_TESTPRED")) g_pred = atoi(getenv("C12X_TESTPRED"));
    if (argc >= 2 && !strcmp(argv[1], "wtest") && argc >= 4) {   /* v2 test: wtest LO HI: run's work, every surviving
                                                                    word through both products (no congruence filter) */
        g_wtest = 1;
        for (long b = atol(argv[2]); b <= atol(argv[3]); b++) {
            long n0 = g_wtest_n, e0 = g_wtest_bad;
            u64 h = fast_base(b, 1, 16, 1, stdout);
            if (h) printf("WTS %ld words %ld mismatches %ld\n", b, g_wtest_n - n0, g_wtest_bad - e0);
        }
        printf("wtest %s..%s: words compared %ld, mismatches %ld, predicate %d\n", argv[2], argv[3], g_wtest_n, g_wtest_bad, g_pred);
        return g_wtest_bad ? 1 : 0;
    }
    if (argc >= 2 && !strcmp(argv[1], "word") && argc >= 6) {   /* test: word b a c v: the production word check, timed;
                                                                    env C12X_CORRUPT=2|3 corrupts n^2 / n^3 (v3) */
        long b = atol(argv[2]); word_bufs(b); double t0 = cpu_s();
        if (getenv("C12X_CORRUPT")) g_corrupt = atoi(getenv("C12X_CORRUPT"));
        int r = word_check(atol(argv[3]), atol(argv[4]), atoi(argv[5]));   /* v3: the production path (+ modular check) */
        printf("word b=%ld a=%s c=%s v=%s L=%ld len2=%d len3=%d %s cpu=%.3f\n", b, argv[3], argv[4], argv[5], (long)Lr, XLS2, XLC2, r ? "NICE" : "not", cpu_s() - t0);
        word_free(); return 0;
    }
    if (argc >= 2 && !strcmp(argv[1], "wrand") && argc >= 6) {   /* v2 test: wrand LO HI N SEED: N uniformly random
                                                                    words (a, c, v) per base, both products compared */
        long lo = atol(argv[2]), hi = atol(argv[3]), N = atol(argv[4]); rng_s = (u64)atol(argv[5]) * 2654435761u + 88172645463325252ull;
        g_wtest = 1; long nn = 0;
        for (long b = lo; b <= hi; b++) {
            if (b < 3 || b % 5 == 1 || (b + 3) / 5 < 2) continue;
            B = b; M = b - 1; Lr = (b + 3) / 5; int Lm = (int)Lr + 2;
            XN = calloc(Lm, sizeof(u64)); XS = calloc(2 * Lm + 2, sizeof(u64)); XC = calloc(3 * Lm + 3, sizeof(u64)); XCNT = calloc(b, sizeof(int));
            XS2 = calloc(3 * Lm + 4, sizeof(u64)); XC2 = calloc(3 * Lm + 4, sizeof(u64)); WT = calloc(3 * Lm + 4, sizeof(u64)); WD = calloc(3 * Lm + 4, sizeof(u64));
            if (!XN || !XS || !XC || !XCNT || !XS2 || !XC2 || !WT || !WD) { fprintf(stderr, "ALLOC failure\n"); return 5; }
            for (long t = 0; t < N; t++) {
                i64 a = 1 + (i64)(rnd() % (u64)M), c; do c = (i64)(rnd() % (u64)b); while (c == a);
                int v = 1 + (int)(rnd() % (u64)(Lr - 1));
                if (word_check(a, c, v)) printf("WR %ld %lld %lld %ld %d NICE\n", b, (long long)a, (long long)c, (long)(Lr - v), v);
                nn++;
            }
            free(XN); free(XS); free(XC); free(XCNT); free(XS2); free(XC2); free(WT); free(WD); XS2 = XC2 = WT = WD = NULL;
        }
        printf("wrand %ld..%ld N=%ld: words compared %ld, mismatches %ld\n", lo, hi, N, nn, g_wtest_bad);
        return g_wtest_bad ? 1 : 0;
    }
    if (argc >= 2 && !strcmp(argv[1], "run")) {          /* v1 production: run LO HI (inclusive) */
        if (g_pred) { fprintf(stderr, "C12X_TESTPRED is for tests only; run refused\n"); return 2; }
        if (argc != 4) { fprintf(stderr, "usage: c12x run LO HI   (101 <= LO <= HI <= 16000000)\n"); return 2; }
        char *e1, *e2; long lo = strtol(argv[2], &e1, 10), hi = strtol(argv[3], &e2, 10);
        if (*e1 || *e2 || lo < 101 || hi > 16000000 || lo > hi) { fprintf(stderr, "range refused: need 101 <= LO <= HI <= 16000000\n"); return 2; }
        g_chkstep = 1;
        for (long b = lo; b <= hi; b++) fast_base(b, 1, 16, 1, stdout);   /* b mod 5 = 1: no line (no nice number, Proposition V) */
        printf("DONE %ld %ld\n", lo, hi);
        if (!out_ok()) { fprintf(stderr, "write error on stdout\n"); return 4; }
        return 0;
    }
    if (argc >= 2 && !strcmp(argv[1], "selftest") && g_pred) { fprintf(stderr, "C12X_TESTPRED is for tests only; selftest refused\n"); return 2; }
    if (argc >= 2 && !strcmp(argv[1], "selftest")) {     /* v1: reference bases; per-base lines go to /dev/null, one result line each */
        g_chkstep = 1; int fail = 0; size_t n = sizeof REF / sizeof REF[0];
        FILE *sink = fopen("/dev/null", "w");
        if (!sink) { fprintf(stderr, "cannot open /dev/null\n"); return 2; }
        for (size_t i = 0; i < n; i++) {
            u64 got = fast_base(REF[i].b, 1, 16, 1, sink);
            int ok = got == REF[i].chk; fail |= !ok;
            printf("selftest b=%ld chk=%016llx expected=%016llx %s\n", REF[i].b, (unsigned long long)got, REF[i].chk, ok ? "ok" : "MISMATCH");
            fflush(stdout);
        }
        fclose(sink);
        /* part 2: the whole output of run 101..3000 */
        { char *buf = NULL; size_t len = 0; FILE *ms = open_memstream(&buf, &len);
          if (!ms) { fprintf(stderr, "open_memstream failed\n"); return 5; }
          for (long b = 101; b <= 3000; b++) fast_base(b, 1, 16, 1, ms);
          fclose(ms);
          u64 h = 1469598103934665603ULL; for (size_t i = 0; i < len; i++) { h ^= (unsigned char)buf[i]; h *= 1099511628211ULL; }
          int ok = h == RUN101_3000_FNV; fail |= !ok;
          printf("selftest run 101..3000: %zu bytes fnv=%016llx expected=%016llx %s\n", len, (unsigned long long)h, RUN101_3000_FNV, ok ? "ok" : "MISMATCH");
          free(buf); }
        /* part 3: length controls of the word check, the real predicate and the length-only one */
        { int nb = 0, nl = (int)(sizeof LCTL / sizeof LCTL[0]);
          for (int i = 0; i < nl; i++) {
              word_bufs(LCTL[i].b);
              g_pred = 0; int r = exact_lin(LCTL[i].a, LCTL[i].c, LCTL[i].v);
              int ok = XLS2 == LCTL[i].l2 && XLC2 == LCTL[i].l3 && r == 0;
              g_pred = 1; int rp = exact_lin(LCTL[i].a, LCTL[i].c, LCTL[i].v); g_pred = 0;
              ok = ok && rp == LCTL[i].lp;
              if (Lr <= 2000) { int r0 = exact(LCTL[i].a, LCTL[i].c, LCTL[i].v); ok = ok && r0 == 0 && XLS == LCTL[i].l2 && XLC == LCTL[i].l3; }
              if (!ok) { nb++; printf("selftest length control b=%ld a=%ld c=%ld v=%d: lengths %d,%d expected %d,%d MISMATCH\n", LCTL[i].b, LCTL[i].a, LCTL[i].c, LCTL[i].v, XLS2, XLC2, LCTL[i].l2, LCTL[i].l3); }
              word_free();
          }
          fail |= nb != 0;
          printf("selftest length controls: %d words, %d mismatches %s\n", nl, nb, nb ? "MISMATCH" : "ok"); }
        printf("selftest %zu bases + run 101..3000 + length controls: %s\n", n, fail ? "FAILED" : "PASSED");
        if (!out_ok()) return 4;
        return fail ? 1 : 0;
    }
    if (argc < 2) { fprintf(stderr, "see header\n"); return 2; }
    if (argc >= 4 && atol(argv[3]) > 16000001) { fprintf(stderr, "b > 16000001 unsupported (run2 copy)\n"); return 2; }
    if (!strcmp(argv[1], "fast") && argc >= 4) {          /* run2: fast b_lo b_hi [hnum hden [cmp]] */
        long lo = atol(argv[2]), hi = atol(argv[3]);
        u64 hn = argc > 5 ? (u64)atol(argv[4]) : 1, hd = argc > 5 ? (u64)atol(argv[5]) : 16;
        if (argc > 6) g_cmpmode = atoi(argv[6]);
        if (getenv("C12X_CHKSTEP")) { g_chkstep = (u64)atol(getenv("C12X_CHKSTEP")); if (g_chkstep < 1) g_chkstep = 1; }
        for (long b = lo; b <= hi; b++) fast_base(b, hn, hd, 0, stdout);
        printf("DONE %ld %ld\n", lo, hi);
    } else if (!strcmp(argv[1], "ends") && argc >= 4) {   /* run2: ends b x1 x2 ...: exact J(x) (capped at L-1) and P_x */
        long b = atol(argv[2]); B = b; M = b - 1; Lr = (b + 3) / 5; cpu_cap = (int)(b / 2 + 3);
        seen = calloc(b, sizeof(int)); gen = 0;
        for (int i = 3; i < argc; i++) { long x = atol(argv[i]); int J = lowK(x, NULL, NULL) - 1; if (J > Lr - 1) J = (int)Lr - 1;
            char rs = '-'; int z2 = 0, z3 = 0, P = -1; if (x >= 1 && x < M) P = highP(x, &rs, &z2, &z3, NULL, NULL);
            printf("ends %ld %ld J %d P %d %c z2 %d z3 %d need %ld\n", b, x, J, P, rs, z2, z3, (long)(5 * Lr - b)); }
        free(seen);
    } else if (!strcmp(argv[1], "stest") && argc >= 6) {
        stest(atol(argv[2]), atol(argv[3]), (u64)atol(argv[4]), (u64)atol(argv[5]));
    } else if (!strcmp(argv[1], "search") && argc >= 4) {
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
    } else { fprintf(stderr, "bad args\n"); return 2; }
    return 0;
}
