// pcube.c: count the n whose cube has exactly B base-B digits with every digit once ("pandigital cubes"),
// and the near misses with exactly one digit repeated once (B-1 distinct digits).
// Written from scratch for the CUBE thread (2026-11-30); no code taken from any other counter.
//
// Build:  gcc -O3 -march=native -fopenmp -DBASE=30 -o pcube30 pcube.c        (24 <= BASE <= 32)
//         add -DDIAG for the exhaustive diagnostic mode (slow; every candidate through the exact path)
//         without -fopenmp it builds single-threaded (run several processes on disjoint n ranges instead)
// Run:    pcube NLO NHI LOGFILE THREADS [log2 of chunk size, default 30]
//         counts every n in [NLO, NHI] with n^3 = B(B-1)/2 (mod B-1). The caller passes the exact first and last
//         n whose cube has B digits (bounds.py). Finished chunks are appended to LOGFILE; a restart skips them.
//
// Method. Candidates of one residue class are n, n+h, n+2h, ... with h = B-1. The cube is carried by third
// differences in radix R = B^12, two limbs (the low 24 digits), with 64-bit additions only. The low digits are
// tested three at a time through a table, a whole 12-digit limb without branches; a candidate stops at a limb with a
// repeated digit unless every repeat in it is of 0 or B-1 (with the right digit sum a one-repeat near miss repeats one of those and misses the other, but the code
// does not rely on that: anything that reaches the exact path is classified from its full digits). A candidate
// whose low 24 digits allow a hit or a one-repeat near miss goes to the exact path: the cube from scratch in
// 192 bits, every digit by division, and a comparison of its low 24 digits with the carried limbs.
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#ifdef _OPENMP
#include <omp.h>
#endif

typedef unsigned __int128 u128;
typedef uint64_t u64;
typedef uint32_t u32;

#ifndef BASE
#error "compile with -DBASE=<base>"
#endif
#if BASE < 24 || BASE > 32
#error "24 <= BASE <= 32 (two full 12-digit limbs, digits fit a 32-bit mask, R < 2^63)"
#endif
#define B ((u64)BASE)
#define H ((u64)(BASE - 1))
static const u64 B3 = B * B * B;
static const u64 R = B * B * B * B * B * B * B * B * B * B * B * B; // B^12
static const u64 B6 = B * B * B * B * B * B;
static const u64 B9 = B * B * B * B * B * B * B * B * B;
static const u32 EXT = 1U | (1U << (BASE - 1));

typedef struct { u32 m, d; } t3;          // mask of the three digits; mask of digits present at least twice
static t3 *T3;

static void build_tables(void) {
    T3 = aligned_alloc(64, ((B3 * sizeof(t3) + 63) / 64) * 64);
    for (u64 v = 0; v < B3; v++) {
        u64 a = v % B, b = (v / B) % B, c = v / (B * B);
        u32 m = 0, d = 0;
        u64 dg[3] = {a, b, c};
        for (int i = 0; i < 3; i++) { u32 bit = 1U << dg[i]; if (m & bit) d |= bit; m |= bit; }
        T3[v].m = m; T3[v].d = d;
    }
}

// ---- exact arithmetic for the start of a chunk and for the exact path -------------------------------------
static void cube192(u64 n, u64 out[3]) {       // n < 2^50, n^3 < 2^150
    u128 sq = (u128)n * n;
    u128 p0 = (u128)(u64)sq * n;
    u128 p1 = (u128)(u64)(sq >> 64) * n;
    u128 t = (p0 >> 64) + (u64)p1;
    out[0] = (u64)p0; out[1] = (u64)t; out[2] = (u64)(p1 >> 64) + (u64)(t >> 64);
}
static u64 divmod3(u64 a[3], u64 d) {          // a /= d in place, returns the remainder
    u128 r = 0;
    for (int i = 2; i >= 0; i--) { u128 cur = (r << 64) | a[i]; a[i] = (u64)(cur / d); r = cur % d; }
    return (u64)r;
}
static void cubeR(u64 n, u64 limb[3]) {        // n^3 in radix R, three limbs (the third is below R for B-digit cubes)
    u64 a[3]; cube192(n, a);
    limb[0] = divmod3(a, R); limb[1] = divmod3(a, R); limb[2] = divmod3(a, R);
    if (a[0] | a[1] | a[2]) { fprintf(stderr, "cubeR: cube of %llu exceeds R^3\n", (unsigned long long)n); exit(3); }
}
static void subR(const u64 x[3], const u64 y[3], u64 z[3]) {   // z = x - y, x >= y, radix R
    u64 borrow = 0;
    for (int i = 0; i < 3; i++) {
        u64 yi = y[i] + borrow;                                  // <= R
        if (x[i] >= yi) { z[i] = x[i] - yi; borrow = 0; } else { z[i] = x[i] + R - yi; borrow = 1; }
    }
    if (borrow) { fprintf(stderr, "subR: negative\n"); exit(3); }
}

// exact classification of one n. Returns the number of distinct digits; *rep = the digit that occurs twice when
// exactly one digit is repeated once (else -1); *miss = the missing digit in that case.
static int exact_digits(u64 n, int *rep, int *miss, u64 lo24[2]) {
    u64 a[3]; cube192(n, a);
    int cnt[BASE]; memset(cnt, 0, sizeof cnt);
    int nd = 0; u64 l0 = 0, l1 = 0, pw = 1;
    while (a[0] | a[1] | a[2]) {
        u64 dg = divmod3(a, B);
        if (nd < 12) { l0 += dg * pw; pw = (nd == 11) ? 1 : pw * B; }
        else if (nd < 24) { l1 += dg * pw; pw *= B; }
        cnt[dg]++; nd++;
    }
    if (nd != BASE) { fprintf(stderr, "exact: cube of %llu has %d digits, not %d\n", (unsigned long long)n, nd, BASE); exit(3); }
    lo24[0] = l0; lo24[1] = l1;
    int k = 0, twice = 0, more = 0, r = -1, m = -1;
    for (int i = 0; i < BASE; i++) {
        if (cnt[i]) k++; else m = i;
        if (cnt[i] == 2) { twice++; r = i; }
        if (cnt[i] > 2) more++;
    }
    *rep = -1; *miss = -1;
    if (k == BASE - 1 && twice == 1 && more == 0) { *rep = r; *miss = m; }
    return k;
}

// ---- per-chunk work -------------------------------------------------------------------------------------------
typedef struct {
    u64 cand, s0, s1, exact, rep_lo, rep_hi, rep_other, ex_calls;
#ifdef DIAG
    u64 csum, d1, hist[BASE + 1];
#endif
    int nh; u64 hn[4096]; int hk[4096];          // hits of this chunk: n and kind (0 exact, 1 repeat 0, 2 repeat B-1, 3 other)
} res_t;

// the low 24 digits one at a time, allowing one repeat of 0 or of B-1. Returns 1 if n must go to the exact path.
static inline int careful_low(u64 f0, u64 f1) {
    u32 mask = 0; int reps = 0;
    u64 x = f0;
    for (int half = 0; half < 2; half++) {
        for (int i = 0; i < 12; i++) {
            u64 q = x / B; u32 bit = 1U << (x - q * B); x = q;
            if (mask & bit) { if (!(bit & EXT) || reps) return 0; reps = 1; }
            mask |= bit;
        }
        x = f1;
    }
    return 1;
}

static void run_chunk(u64 nstart, u64 cnt, res_t *out) {
    res_t r; memset(&r, 0, sizeof r);
    u64 F[3], G[3], K[3], D1[3], D1b[3], D2[3];
    cubeR(nstart, F); cubeR(nstart + H, G); cubeR(nstart + 2 * H, K);
    subR(G, F, D1); subR(K, G, D1b); subR(D1b, D1, D2);
    u64 f0 = F[0], f1 = F[1], a0 = D1[0], a1 = D1[1], c0 = D2[0], c1 = D2[1];
    const u64 e0 = 6 * H * H * H;                // third difference, far below R
    u64 n = nstart;
    for (u64 j = 0; j < cnt; j++, n += H) {
        int go_exact = 0;
#ifdef DIAG
        r.csum += f0 * 0x9E3779B97F4A7C15ULL + (f1 ^ (f1 << 7));
        {   // limb 1 alone: twelve distinct digits?
            u64 x = f1; u32 mk = 0; int ok = 1;
            for (int i = 0; i < 12; i++) { u64 q = x / B; u32 bit = 1U << (x - q * B); x = q; if (mk & bit) ok = 0; mk |= bit; }
            r.d1 += ok;
        }
#endif
        {
            // limb 0: the four digit triples at once, no early exit (the exit point is unpredictable)
            u64 q1 = f0 / B3, q2 = f0 / B6, q3 = f0 / B9;
            t3 e0 = T3[f0 - q1 * B3], e1 = T3[q1 - (q1 / B3) * B3], e2 = T3[q2 - q3 * B3], e3 = T3[q3];
            u32 m01 = e0.m | e1.m, m012 = m01 | e2.m;
            u32 coll = e0.d | e1.d | e2.d | e3.d | (e0.m & e1.m) | (m01 & e2.m) | (m012 & e3.m);
            if (coll) { if (coll & ~EXT) goto done; go_exact = careful_low(f0, f1); goto done; }
            r.s0++;
            u32 mask = m012 | e3.m;
            q1 = f1 / B3; q2 = f1 / B6; q3 = f1 / B9;
            e0 = T3[f1 - q1 * B3]; e1 = T3[q1 - (q1 / B3) * B3]; e2 = T3[q2 - q3 * B3]; e3 = T3[q3];
            u32 n0 = mask | e0.m, n01 = n0 | e1.m, n012 = n01 | e2.m;
            coll = e0.d | e1.d | e2.d | e3.d | (mask & e0.m) | (n0 & e1.m) | (n01 & e2.m) | (n012 & e3.m);
            if (coll) { if (coll & ~EXT) goto done; go_exact = careful_low(f0, f1); goto done; }
            r.s1++;
            go_exact = 1;
        }
    done:
#ifdef DIAG
        go_exact = 1;
#endif
        if (go_exact) {
            int rep, miss; u64 lo24[2];
            int k = exact_digits(n, &rep, &miss, lo24);
            r.ex_calls++;
            if (lo24[0] != f0 || lo24[1] != f1) {
                fprintf(stderr, "MISMATCH carried limbs at n=%llu\n", (unsigned long long)n); exit(4);
            }
#ifdef DIAG
            r.hist[k]++;
#endif
            int kind = -1;
            if (k == BASE) { r.exact++; kind = 0; }
            else if (rep == 0 && miss == BASE - 1) { r.rep_lo++; kind = 1; }
            else if (rep == BASE - 1 && miss == 0) { r.rep_hi++; kind = 2; }
            else if (rep >= 0) { r.rep_other++; kind = 3; }
            if (kind >= 0) {
                if (r.nh >= 4096) { fprintf(stderr, "hit buffer full\n"); exit(5); }
                r.hn[r.nh] = n; r.hk[r.nh] = kind; r.nh++;
            }
        }
        // f += D1; D1 += D2; D2 += D3   (mod R^2, radix R)
        u64 l, c;
        l = f0 + a0; c = l >= R; f0 = l - (c ? R : 0); l = f1 + a1 + c; f1 = l - (l >= R ? R : 0);
        l = a0 + c0; c = l >= R; a0 = l - (c ? R : 0); l = a1 + c1 + c; a1 = l - (l >= R ? R : 0);
        l = c0 + e0; c = l >= R; c0 = l - (c ? R : 0); l = c1 + c;      c1 = l - (l >= R ? R : 0);
    }
    r.cand = cnt;
    *out = r;
}

int main(int argc, char **argv) {
    if (argc < 5) { fprintf(stderr, "usage: %s NLO NHI LOGFILE THREADS [log2 chunk]\n", argv[0]); return 2; }
    u64 nlo = strtoull(argv[1], 0, 10), nhi = strtoull(argv[2], 0, 10);
    const char *logname = argv[3];
    int threads = atoi(argv[4]);
    int lg = argc > 5 ? atoi(argv[5]) : 30;
    u64 CH = 1ULL << lg;
    build_tables();
    // admissible residues of n mod B-1
    u64 target = (B * (B - 1) / 2) % H;
    int nres = 0; u64 res[64];
    for (u64 x = 0; x < H; x++) if ((x * x % H) * x % H == target) res[nres++] = x;
    // chunk list: (class, index)
    typedef struct { u64 n0, cnt; int cls; u64 idx; } chunk_t;
    size_t nchunks = 0, cap = 1 << 16; chunk_t *ch = malloc(cap * sizeof *ch);
    u64 total = 0;
    for (int i = 0; i < nres; i++) {
        u64 first = nlo + ((res[i] + H - nlo % H) % H);
        if (first > nhi) continue;
        u64 cnt = (nhi - first) / H + 1; total += cnt;
        for (u64 off = 0, idx = 0; off < cnt; off += CH, idx++) {
            if (nchunks == cap) { cap *= 2; ch = realloc(ch, cap * sizeof *ch); }
            ch[nchunks++] = (chunk_t){first + off * H, (cnt - off < CH) ? cnt - off : CH, (int)res[i], idx};
        }
    }
    // restart: which chunks are already in the log (same parameters only)
    char *done = calloc(nchunks, 1); size_t ndone = 0;
    FILE *lf = fopen(logname, "r");
    if (lf) {
        char line[512];
        while (fgets(line, sizeof line, lf)) {
            int b, lg2; unsigned long long a, z, id;
            if (sscanf(line, "C %d %llu %llu %d %llu", &b, &a, &z, &lg2, &id) == 5) {
                if (b != BASE || a != nlo || z != nhi || lg2 != lg) { fprintf(stderr, "log holds a different run\n"); return 2; }
                if (id < nchunks && !done[id]) { done[id] = 1; ndone++; }
            }
        }
        fclose(lf);
    }
    lf = fopen(logname, "a");
    if (!lf) { perror("log"); return 2; }
    fprintf(stderr, "base %d: n in [%llu, %llu], %d residue classes, %llu candidates, %zu chunks (%zu done), %d threads\n",
            BASE, (unsigned long long)nlo, (unsigned long long)nhi, nres, (unsigned long long)total, nchunks, ndone, threads);
#ifdef _OPENMP
    omp_set_num_threads(threads);
#else
    (void)threads;
#endif
    #pragma omp parallel for schedule(dynamic, 1)
    for (size_t i = 0; i < nchunks; i++) {
        if (done[i]) continue;
        res_t *r = malloc(sizeof *r);
        run_chunk(ch[i].n0, ch[i].cnt, r);
        #pragma omp critical
        {
            for (int h = 0; h < r->nh; h++)
                fprintf(lf, "H %d %zu %llu %d\n", BASE, i, (unsigned long long)r->hn[h], r->hk[h]);
            fprintf(lf, "C %d %llu %llu %d %zu cls=%d n0=%llu cand=%llu s0=%llu s1=%llu exact=%llu rep0=%llu repmax=%llu repother=%llu excalls=%llu",
                    BASE, (unsigned long long)nlo, (unsigned long long)nhi, lg, i, ch[i].cls, (unsigned long long)ch[i].n0,
                    (unsigned long long)r->cand, (unsigned long long)r->s0, (unsigned long long)r->s1, (unsigned long long)r->exact,
                    (unsigned long long)r->rep_lo, (unsigned long long)r->rep_hi, (unsigned long long)r->rep_other,
                    (unsigned long long)r->ex_calls);
#ifdef DIAG
            fprintf(lf, " csum=%llu d1=%llu hist=", (unsigned long long)r->csum, (unsigned long long)r->d1);
            for (int k = 0; k <= BASE; k++) fprintf(lf, "%llu%s", (unsigned long long)r->hist[k], k < BASE ? "," : "");
#endif
            fprintf(lf, "\n");
            fflush(lf);
        }
        free(r);
    }
    fclose(lf);
    return 0;
}
