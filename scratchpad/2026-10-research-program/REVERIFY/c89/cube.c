/* cube.c -- independent recount of pandigital cubes P3(b) (conjecture 9).
 * Written 2026-12-15 from the Lean definitions only (Statements.lean: cubeRange, P3).
 *
 * Build: gcc -O2 -march=native -DB=<base> -o cube<B> cube.c   [-DDIAG]   (needs B >= 25)
 * Usage: cube<B> n0 count step     iterates n = n0 + i*step, i < count; every n must have
 *   len(n^3) = B (checked exactly at both ends).
 * Output: "S n0 count step cand hits rep0 repmax other cpu_s", one "X n code" per hit
 *   (code 0) or one-repeat word (b-1 distinct digits: code 1 if 0 repeats, 2 if b-1
 *   repeats, 3 otherwise).  DIAG: exact path on every n, checks the verdicts agree.
 *
 * n^3 is carried in three limbs of radix R = b^12 (lo, mid: 12 digits each; hi: B-24
 * digits) by third differences.  The fast test walks 3-digit chunks through a table
 * (digit mask, repeats inside the chunk) and stops at the second repeat.  Anything
 * with at most one repeat is recomputed exactly: n^3 from n by 128-bit products in
 * radix R, compared with the carried limbs, every digit by division.
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>

#ifndef B
#error B
#endif
#define HD (B - 24)
#ifdef HITONLY
#define MAXREP 0 /* stop at the first repeat: hits only, near misses not listed */
#else
#define MAXREP 1
#endif
typedef unsigned __int128 u128;
typedef uint64_t u64;

static u64 R;
static u64 *T3; /* low 32 bits: digit mask; bits 32..33: repeats inside chunk (0..2) */
static u64 T1[B];

typedef struct { u64 l[3]; } N3;

static inline void add3(N3 *a, const N3 *b) {
    u64 c;
    a->l[0] += b->l[0]; c = a->l[0] >= R; a->l[0] -= c ? R : 0;
    a->l[1] += b->l[1] + c; c = a->l[1] >= R; a->l[1] -= c ? R : 0;
    a->l[2] += b->l[2] + c;
}

/* exact x (< b^36) from a u128 pair: value = hi128 * R^? -- we build from u128 parts */
static N3 from_u128(u128 x) { /* x < R^2 * 2^64 suffices for our uses */
    N3 r;
    r.l[0] = (u64)(x % R); x /= R;
    r.l[1] = (u64)(x % R); x /= R;
    r.l[2] = (u64)x;
    return r;
}

/* exact cube of n in three limbs */
static N3 cube_exact(u64 n) {
    u128 sq = (u128)n * n;
    u64 a0 = (u64)(sq % R);
    u128 a1 = sq / R;           /* < R for our ranges (n^2 < b^20 < b^24) */
    u128 x0 = (u128)n * a0;     /* < 2^64 * R */
    u64 lo = (u64)(x0 % R);
    u128 y = (u128)n * (u64)a1 + x0 / R; /* n^3 div R */
    N3 r;
    r.l[0] = lo;
    r.l[1] = (u64)(y % R);
    r.l[2] = (u64)(y / R);
    return r;
}

static int len3(const N3 *a) {
    int k = 0; u64 x;
    if (a->l[2]) { k = 24; x = a->l[2]; }
    else if (a->l[1]) { k = 12; x = a->l[1]; }
    else { x = a->l[0]; }
    while (x) { k++; x /= B; }
    return k;
}

/* exact classification: returns -1 if more than one repeat, else code 0..3 */
static int classify(const N3 *a) {
    int cnt[B]; memset(cnt, 0, sizeof cnt);
    for (int j = 0; j < 3; j++) {
        u64 x = a->l[j];
        int D = (j < 2) ? 12 : HD;
        for (int i = 0; i < D; i++) { cnt[x % B]++; x /= B; }
        if (x) { fprintf(stderr, "limb overflow\n"); exit(3); }
    }
    int distinct = 0, rep = -1;
    for (int d = 0; d < B; d++) { if (cnt[d]) distinct++; if (cnt[d] >= 2) rep = d; }
    if (distinct == B) return 0;
    if (distinct < B - 1) return -1;
    return rep == 0 ? 1 : (rep == B - 1 ? 2 : 3);
}

int main(int argc, char **argv) {
    if (argc != 4) { fprintf(stderr, "usage: n0 count step\n"); return 2; }
    u64 n0 = strtoull(argv[1], 0, 10), count = strtoull(argv[2], 0, 10), h = strtoull(argv[3], 0, 10);
    R = 1; for (int i = 0; i < 12; i++) R *= B;
    T3 = malloc(sizeof(u64) * B * B * B);
    for (int v = 0; v < B * B * B; v++) {
        int d[3] = {v % B, v / B % B, v / (B * B)};
        u64 m = 0; int rep = 0;
        for (int i = 0; i < 3; i++) { if (m >> d[i] & 1) rep++; m |= 1ull << d[i]; }
        T3[v] = m | ((u64)rep << 32);
    }
    for (int v = 0; v < B; v++) T1[v] = 1ull << v;
    clock_t c0 = clock();
    {
        N3 a = cube_exact(n0), z = cube_exact(n0 + (count - 1) * h);
        if (len3(&a) != B || len3(&z) != B) { fprintf(stderr, "LEN\n"); return 3; }
    }
    /* differences: D1 = (n+h)^3-n^3 = 3n^2h+3nh^2+h^3, D2 = 6nh^2+6h^3, D3 = 6h^3 */
    N3 c = cube_exact(n0);
    u128 n = n0;
    u128 hh = h;
    N3 d1, d2, d3;
    {
        /* 3n^2h may exceed 2^128? n^2 < b^20; for b=30 n^2 < 3.5e29, *3h ~ 3e31 < 3.4e38 ok */
        u128 t1 = 3 * n * n * hh + 3 * n * hh * hh + hh * hh * hh;
        d1 = from_u128(t1);
        d2 = from_u128(6 * n * hh * hh + 6 * hh * hh * hh);
        d3 = from_u128(6 * hh * hh * hh);
    }
    u64 hits = 0, r0 = 0, rmax = 0, roth = 0;
#ifdef DIAG
    u64 chk = 0;
#endif
    u64 nn = n0;
    for (u64 i = 0; i < count; i++) {
        u64 mask = 0, reps = 0;
        int alive = 1;
        for (int j = 0; j < 3 && alive; j++) {
            u64 x = c.l[j];
            int D = (j < 2) ? 12 : HD;
            while (D >= 3) {
                u64 e = T3[x % (u64)(B * B * B)];
                x /= (u64)(B * B * B);
                D -= 3;
                u64 em = e & 0xffffffffull;
                reps += (e >> 32) + __builtin_popcountll(mask & em);
                mask |= em;
                if (reps > MAXREP) { alive = 0; break; }
            }
            if (alive) while (D > 0) {
                u64 em = T1[x % B]; x /= B; D--;
                reps += __builtin_popcountll(mask & em);
                mask |= em;
                if (reps > MAXREP) { alive = 0; break; }
            }
        }
#ifdef DIAG
        {
            N3 e = cube_exact(nn);
            if (memcmp(&e, &c, sizeof e)) { fprintf(stderr, "MISMATCH limbs n=%llu\n", (unsigned long long)nn); return 4; }
            chk = chk * 1000003ull + c.l[0] + 7 * c.l[1] + 13 * c.l[2];
            int cl = classify(&e);
            if ((cl >= 0 && cl <= MAXREP * 3) != alive) { fprintf(stderr, "MISMATCH verdict n=%llu\n", (unsigned long long)nn); return 4; }
        }
#endif
        if (alive) {
            N3 e = cube_exact(nn);
            if (memcmp(&e, &c, sizeof e)) { fprintf(stderr, "MISMATCH limbs n=%llu\n", (unsigned long long)nn); return 4; }
            int cl = classify(&e);
            if (cl < 0 || cl > MAXREP * 3) { fprintf(stderr, "MISMATCH class n=%llu\n", (unsigned long long)nn); return 4; }
            if (cl == 0) hits++; else if (cl == 1) r0++; else if (cl == 2) rmax++; else roth++;
            printf("X %llu %d\n", (unsigned long long)nn, cl);
        }
        nn += h;
        add3(&c, &d1);
        add3(&d1, &d2);
        add3(&d2, &d3);
    }
    double cpu = (double)(clock() - c0) / CLOCKS_PER_SEC;
    printf("S %llu %llu %llu %llu %llu %llu %llu %llu %.2f\n", (unsigned long long)n0, (unsigned long long)count,
           (unsigned long long)h, (unsigned long long)count, (unsigned long long)hits, (unsigned long long)r0,
           (unsigned long long)rmax, (unsigned long long)roth, cpu);
#ifdef DIAG
    printf("D checksum %llu\n", (unsigned long long)chk);
#endif
    return 0;
}
