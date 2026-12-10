// pairs.c: count the pair-balanced candidates of an even base B by level (DAN12 / C8, 2026-12-01).
// Written from scratch; the only model was this program's sister CUBE/src/pcube.c. No other counter was read.
//
// A candidate is n with len(n) + len(n^2) = B (base-B digits) and n + n^2 = B(B-1)/2 (mod B-1).
// Labels are paired (0,1), (2,3), ..., (B-2,B-1); a candidate is pair-balanced if each of the m = B/2 pairs
// supplies exactly two of the B digits of n and n^2 together. Its level j is the number of pairs whose even label
// occurs twice (equal, by the digit sum, to the number whose odd label occurs twice; checked).
//
// Build:  gcc -O3 -march=native -fopenmp -DBASE=30 -o pairs30 pairs.c       (BASE even, 24 <= BASE <= 30)
//         add -DDIAG for the diagnostic mode (every candidate also through the exact path; extra statistics)
//         without -fopenmp it builds single-threaded (run several processes on disjoint n ranges instead)
// Run:    pairs NLO NHI LOGFILE THREADS [log2 of chunk size, default 30]
//         NLO, NHI: the exact first and last n with len(n) + len(n^2) = B (bounds.py). Finished chunks are
//         appended to LOGFILE; a restart skips them.
//
// Method. Candidates of one residue class are n, n+h, n+2h, ... with h = B-1. n^2 is carried by second
// differences in radix R = B^12 (low limb f0 = the low 12 digits, high limb f1 = the rest), 64-bit additions only.
// Per-pair digit counts are packed 4 bits per pair in one 64-bit word; a table gives the packed counts of a digit
// triple. Stage 0: the low limb of n^2; stop if some pair already has 3 or more digits. Stage 1: add the digits of
// n (the padding zeros of a 12-digit limb are subtracted from pair 0's field); same test. Stage 2: add the high
// limb of n^2 (padding subtracted); pair-balanced iff the word equals 0x22...2. Every stage-2 pass is redone in
// the exact path (128-bit n^2, every digit by division, both limbs compared with the carried ones) before it counts.
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <stddef.h>
#ifdef _OPENMP
#include <omp.h>
#endif

typedef unsigned __int128 u128;
typedef uint64_t u64;
typedef uint32_t u32;

#ifndef BASE
#error "compile with -DBASE=<base>"
#endif
#if BASE < 12 || BASE > 32 || (BASE % 2)
#error "BASE even, 12 <= BASE <= 32 (C1: 32 added, 12..20 allowed for the small-base checks)"
#endif
#define B ((u64)BASE)
#define H ((u64)(BASE - 1))
#define MP (BASE / 2)
// lengths: len(n) = LN, len(n^2) = LQ (checked at start-up against the arguments and in the exact path)
#if BASE % 3 == 0
#define LN (BASE / 3)
#define LQ (2 * LN)
#else
#define LN ((BASE + 1) / 3)
#define LQ (2 * LN - 1)
#endif
#define PADN ((u64)(12 - LN))     // zeros added to n to make a 12-digit limb
// C1: zeros added to the low limb of n^2 when n^2 has fewer than 12 digits (bases 12, 14 only; 0 for b >= 18) and
// zeros added to the high limb (the whole limb when n^2 has at most 12 digits). All padding lands in pair 0.
#define PAD0 ((u64)(LQ < 12 ? 12 - LQ : 0))
#define PADH ((u64)(LQ > 12 ? 24 - LQ : 12))
#if LN > 12 || LQ > 24 || LN < 1
#error "limb layout: n must fit one 12-digit limb, n^2 two"
#endif

static const u64 B3 = B * B * B;
static const u64 B6 = B * B * B * B * B * B;
static const u64 B9 = B * B * B * B * B * B * B * B * B;
static const u64 R = B * B * B * B * B * B * B * B * B * B * B * B;   // B^12 <= 2^60 for B <= 32 (= 2^60 at 32)

#define F1 0x1111111111111111ULL
#if MP == 16
#define FIELDS (~0ULL)                      // sixteen 4-bit fields fill the word exactly (base 32)
#else
#define FIELDS ((1ULL << (4 * MP)) - 1)
#endif
static const u64 TWOS = (0x2222222222222222ULL & FIELDS);
static const u64 MC = (0xCCCCCCCCCCCCCCCCULL & FIELDS), M1 = (F1 & FIELDS);

static u64 *T3;     // packed per-pair counts of the three digits of v (v < B^3)

static void build_tables(void) {
    T3 = aligned_alloc(64, ((B3 * sizeof(u64) + 63) / 64) * 64);
    for (u64 v = 0; v < B3; v++) {
        u64 d[3] = {v % B, (v / B) % B, v / (B * B)}, w = 0;
        for (int i = 0; i < 3; i++) w += 1ULL << (4 * (d[i] / 2));
        T3[v] = w;
    }
}
// C1 audit for MP = 16 (sixteen 4-bit fields = the whole word): field values on the counted path are at most
// 12 (stage 0) or 2 + 12 = 14 (stages 1, 2: entered only with every field <= 2), so no field carries into its
// neighbour and nothing is lost at bit 64. The padding subtractions never borrow: the limb's field 0 holds at
// least as many zeros as are subtracted. See NOTES.md.
// some field >= 3 (fields <= 15, no carries between fields): bit 2 or bit 3 set, or bits 0 and 1 both set
static inline u64 bad(u64 x) { return (x & MC) | (x & (x >> 1) & M1); }

static inline u64 limbw(u64 f) {   // packed counts of the 12 digits of f < R
    u64 q1 = f / B3, q2 = f / B6, q3 = f / B9;
    return T3[f - q1 * B3] + T3[q1 - q2 * B3] + T3[q2 - q3 * B3] + T3[q3];
}

// ---- exact path ------------------------------------------------------------------------------------------------
// classify n from scratch: returns 1 if pair-balanced; *lev = level; *maxp = largest pair count; low/high limb
// of n^2 recomputed by division into lo[0], lo[1]
static int exact(u64 n, int *lev, int *maxp, u64 lo[2]) {
    int cnt[BASE]; memset(cnt, 0, sizeof cnt);
    u128 q = (u128)n * n;
    int nq = 0; u64 l0 = 0, l1 = 0, pw = 1;
    while (q) {
        u64 d = (u64)(q % B); q /= B;
        if (nq < 12) { l0 += d * pw; pw = (nq == 11) ? 1 : pw * B; } else { l1 += d * pw; pw *= B; }
        cnt[d]++; nq++;
    }
    int nn = 0; u64 x = n;
    while (x) { cnt[x % B]++; x /= B; nn++; }
    if (nn != LN || nq != LQ) {
        fprintf(stderr, "exact: n=%llu has %d+%d digits, expected %d+%d\n", (unsigned long long)n, nn, nq, LN, LQ); exit(3);
    }
    lo[0] = l0; lo[1] = l1;
    int ok = 1, ev = 0, od = 0, mx = 0;
    for (int i = 0; i < MP; i++) {
        int c = cnt[2 * i] + cnt[2 * i + 1];
        if (c > mx) mx = c;
        if (c != 2) ok = 0;
        if (cnt[2 * i] == 2 && cnt[2 * i + 1] == 0) ev++;
        if (cnt[2 * i + 1] == 2 && cnt[2 * i] == 0) od++;
    }
    *maxp = mx; *lev = -1;
    if (ok) {
        if (ev != od) { fprintf(stderr, "exact: n=%llu pair-balanced with %d even-twice, %d odd-twice\n", (unsigned long long)n, ev, od); exit(3); }
        *lev = ev;
    }
    return ok;
}

// ---- per-chunk work -------------------------------------------------------------------------------------------
#define HMAX 65536
typedef struct {
    u64 cand, s0, s1, pb, excalls, lev[MP + 1];
#ifdef DIAG
    u64 csum, maxp[BASE + 1];
#endif
    int nh; u64 hn[HMAX]; int hl[HMAX];      // level-0 and level-1 roots of this chunk
} res_t;

static void run_chunk(u64 nstart, u64 cnt, res_t *r) {
    memset(r, 0, offsetof(res_t, hn));
    // n^2 and its first difference (n+h)^2 - n^2 = 2nh + h^2, in radix R; second difference 2h^2
    u128 q = (u128)nstart * nstart, d1 = (u128)2 * nstart * H + (u128)H * H;
    u64 f0 = (u64)(q % R), f1 = (u64)(q / R), a0 = (u64)(d1 % R), a1 = (u64)(d1 / R);
    const u64 c0 = 2 * H * H;
    u64 n = nstart;
    for (u64 j = 0; j < cnt; j++, n += H) {
        int go = 0;
#ifdef DIAG
        r->csum += f0 * 0x9E3779B97F4A7C15ULL + (f1 ^ (f1 << 7)) + n * 0xC2B2AE3D27D4EB4FULL;
#endif
        u64 w = limbw(f0) - PAD0;
        if (!bad(w)) {
            r->s0++;
            w += limbw(n) - PADN;
            if (!bad(w)) {
                r->s1++;
                w += limbw(f1) - PADH;
                go = (w == TWOS);
            }
        }
#ifdef DIAG
        {
            int lev, mx; u64 lo[2];
            int ok = exact(n, &lev, &mx, lo);
            if (lo[0] != f0 || lo[1] != f1) { fprintf(stderr, "MISMATCH carried limbs at n=%llu\n", (unsigned long long)n); exit(4); }
            if (ok != go) { fprintf(stderr, "MISMATCH fast %d exact %d at n=%llu\n", go, ok, (unsigned long long)n); exit(4); }
            r->maxp[mx]++;
        }
#endif
        if (go) {
            int lev, mx; u64 lo[2];
            int ok = exact(n, &lev, &mx, lo);
            r->excalls++;
            if (lo[0] != f0 || lo[1] != f1) { fprintf(stderr, "MISMATCH carried limbs at n=%llu\n", (unsigned long long)n); exit(4); }
            if (!ok) { fprintf(stderr, "MISMATCH fast pass not pair-balanced at n=%llu\n", (unsigned long long)n); exit(4); }
            r->pb++; r->lev[lev]++;
            if (lev <= 1) {
                if (r->nh >= HMAX) { fprintf(stderr, "hit buffer full\n"); exit(5); }
                r->hn[r->nh] = n; r->hl[r->nh] = lev; r->nh++;
            }
        }
        // f += D1; D1 += D2   (radix R, two limbs)
        u64 l, c;
        l = f0 + a0; c = l >= R; f0 = l - (c ? R : 0); f1 = f1 + a1 + c;
        l = a0 + c0; c = l >= R; a0 = l - (c ? R : 0); a1 += c;
    }
    r->cand = cnt;
}

int main(int argc, char **argv) {
    if (argc < 5) { fprintf(stderr, "usage: %s NLO NHI LOGFILE THREADS [log2 chunk]\n", argv[0]); return 2; }
    u64 nlo = strtoull(argv[1], 0, 10), nhi = strtoull(argv[2], 0, 10);
    const char *logname = argv[3];
    int threads = atoi(argv[4]);
    int lg = argc > 5 ? atoi(argv[5]) : 30;
    u64 CH = 1ULL << lg;
    // the run must stay inside the one length class this build is for; f1 < R and D1 < 2^63 throughout
    {
        u64 lim = 1; for (int i = 0; i < LN; i++) lim *= B;          // B^LN
        u128 qlim = 1; for (int i = 0; i < LQ; i++) qlim *= B;      // B^LQ
        u128 qlo = 1; for (int i = 0; i < LQ - 1; i++) qlo *= B;
        if (nlo > nhi || nhi >= lim || nlo < lim / B || (u128)nhi * nhi >= qlim || (u128)nlo * nlo < qlo || qlim > (u128)R * R) {
            fprintf(stderr, "range outside the length class %d+%d\n", LN, LQ); return 2;
        }
    }
    build_tables();
    u64 target = (B * (B - 1) / 2) % H;
    int nres = 0; u64 res[64];
    for (u64 x = 0; x < H; x++) if ((x + x * x) % H == target) res[nres++] = x;
    typedef struct { u64 n0, cnt; int cls; } chunk_t;
    size_t nchunks = 0, cap = 1 << 16; chunk_t *ch = malloc(cap * sizeof *ch);
    u64 total = 0;
    for (int i = 0; i < nres; i++) {
        u64 first = nlo + ((res[i] + H - nlo % H) % H);
        if (first > nhi) continue;
        u64 cnt = (nhi - first) / H + 1; total += cnt;
        for (u64 off = 0; off < cnt; off += CH) {
            if (nchunks == cap) { cap *= 2; ch = realloc(ch, cap * sizeof *ch); }
            ch[nchunks++] = (chunk_t){first + off * H, (cnt - off < CH) ? cnt - off : CH, (int)res[i]};
        }
    }
    char *done = calloc(nchunks + 1, 1); size_t ndone = 0;
    FILE *lf = fopen(logname, "r");
    if (lf) {
        char line[1024];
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
    fprintf(stderr, "base %d: n in [%llu, %llu], lengths %d+%d, %d residue classes, %llu candidates, %zu chunks (%zu done), %d threads\n",
            BASE, (unsigned long long)nlo, (unsigned long long)nhi, LN, LQ, nres, (unsigned long long)total, nchunks, ndone, threads);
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
            for (int k = 0; k < r->nh; k++)
                fprintf(lf, "H %d %zu %llu %d\n", BASE, i, (unsigned long long)r->hn[k], r->hl[k]);
            fprintf(lf, "C %d %llu %llu %d %zu cls=%d n0=%llu cand=%llu s0=%llu s1=%llu pb=%llu excalls=%llu lev=",
                    BASE, (unsigned long long)nlo, (unsigned long long)nhi, lg, i, ch[i].cls, (unsigned long long)ch[i].n0,
                    (unsigned long long)r->cand, (unsigned long long)r->s0, (unsigned long long)r->s1,
                    (unsigned long long)r->pb, (unsigned long long)r->excalls);
            for (int k = 0; k <= MP; k++) fprintf(lf, "%llu%s", (unsigned long long)r->lev[k], k < MP ? "," : "");
#ifdef DIAG
            fprintf(lf, " csum=%llu maxp=", (unsigned long long)r->csum);
            for (int k = 0; k <= BASE; k++) fprintf(lf, "%llu%s", (unsigned long long)r->maxp[k], k < BASE ? "," : "");
#endif
            fprintf(lf, "\n");
            fflush(lf);
        }
        free(r);
    }
    fclose(lf);
    return 0;
}
