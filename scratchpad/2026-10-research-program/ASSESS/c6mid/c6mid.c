/* C6-MIDDLE kill test (2026-12-15). Exact digits of n^2, n^3 in base b = 2^k (libgmp, prototypes declared here:
 * no gmp.h on eventeo), then:
 *   (1) lengths, membership in I_b, exact D;
 *   (2) structure test: along stride 1 and stride m (m from the spec), maximal runs of constant difference mod b
 *       (shared endpoints); counts, element-weighted step histogram, coverage; runs of constant SECOND difference
 *       (stride 1) for information;
 *   (3) certified interval union: runs (both strides, both powers) with step in {+-1, +-2} and length >= Lmin, as
 *       parity-class intervals, merged by sorting endpoints; size, number of input runs, number of merged intervals,
 *       cross-checked by a bitmap;
 *   (4) optional (C6A formula file): the Lemma 4.1 / 4.3 closed forms at every used position against the true digit,
 *       and the size G of the formula digit set.
 * Usage: c6mid SPEC [FORMULA]. Spec: "k L E m nterms", then "pos value" lines; n = sum value*b^pos + (b^E-1)/p. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <time.h>

typedef struct { int alloc; int size; uint64_t *d; } mpz;
void __gmpz_init(mpz *);
void __gmpz_clear(mpz *);
void __gmpz_import(mpz *, size_t, int, size_t, int, size_t, const void *);
void __gmpz_mul(mpz *, const mpz *, const mpz *);
size_t __gmpz_sizeinbase(const mpz *, int);

typedef unsigned __int128 u128;
static int K; static uint64_t B, P, HB; static long long L, E, M;
static time_t T0;
#define LOG(...) do { printf("[%3lds] ", (long)(time(NULL) - T0)); printf(__VA_ARGS__); fflush(stdout); } while (0)

static void add_at(uint64_t *lim, size_t nl, uint64_t bitoff, u128 v) {
    size_t i = bitoff / 64; unsigned sh = bitoff % 64;
    uint64_t parts[3];
    parts[0] = (uint64_t)(v << sh);
    parts[1] = sh ? (uint64_t)(v >> (64 - sh)) : (uint64_t)(v >> 64);
    parts[2] = sh ? (uint64_t)((v >> 64) >> (64 - sh)) : 0;
    uint64_t carry = 0;
    for (size_t q = 0; q < 3 || carry; q++) {
        if (i + q >= nl) { fprintf(stderr, "overflow\n"); exit(1); }
        uint64_t add = (q < 3 ? parts[q] : 0);
        uint64_t old = lim[i + q];
        uint64_t s1 = old + add; uint64_t c1 = s1 < old;
        uint64_t s2 = s1 + carry; uint64_t c2 = s2 < s1;
        lim[i + q] = s2; carry = c1 + c2;
    }
}

static u128 parse_u128(const char *s) { u128 v = 0; while (*s >= '0' && *s <= '9') v = v * 10 + (u128)(*s++ - '0'); return v; }

static uint32_t *to_digits(const mpz *x, long long *len) {
    size_t bits = __gmpz_sizeinbase(x, 2);
    long long n = (long long)((bits + K - 1) / K);
    uint32_t *d = malloc(sizeof(uint32_t) * (size_t)n);
    if (!d) exit(2);
    size_t nl = (size_t)x->size;
    for (long long pos = 0; pos < n; pos++) {
        uint64_t bit = (uint64_t)pos * K; size_t i = bit / 64; unsigned sh = bit % 64;
        u128 w = x->d[i];
        if (i + 1 < nl) w |= ((u128)x->d[i + 1]) << 64;
        d[pos] = (uint32_t)((uint64_t)(w >> sh) & (B - 1));
    }
    *len = n;
    return d;
}

static uint8_t *bm_new(void) { uint8_t *b = calloc((size_t)(B / 8 + 8), 1); if (!b) exit(2); return b; }
static inline void bm_set(uint8_t *b, uint64_t v) { b[v >> 3] |= (uint8_t)(1 << (v & 7)); }
static long long bm_count(const uint8_t *b) { long long c = 0; for (size_t i = 0; i < B / 8 + 8; i++) c += __builtin_popcount(b[i]); return c; }

/* ---------- runs ---------- */
typedef struct { uint32_t v0; uint32_t len; int32_t step; int32_t src; } Run;
static int CURSRC;     /* certified-candidate run: values v0 + j*step */
static Run *RUNS; static size_t NRUN, CAPRUN;
static void push_run(uint32_t v0, uint32_t len, int step) {
    if (NRUN == CAPRUN) { CAPRUN = CAPRUN ? 2 * CAPRUN : 1 << 16; RUNS = realloc(RUNS, CAPRUN * sizeof(Run)); if (!RUNS) exit(2); }
    RUNS[NRUN].v0 = v0; RUNS[NRUN].len = len; RUNS[NRUN].step = (int32_t)step; RUNS[NRUN].src = CURSRC; NRUN++;
}

#define HS 17   /* histogram of steps -8..8 (element weighted), index 8 = step 0 */
typedef struct { long long nruns3, elems3, elems_small, nseq, runs_any; long long hist[HS]; long long other; long long maxlen; } Stat;

static inline long long sstep(uint32_t a, uint32_t b_) { uint64_t d = ((uint64_t)b_ - a) & (B - 1); return d < HB ? (long long)d : (long long)d - (long long)B; }

/* walk sequence d[c], d[c+st], ... (count n) */
static void runs_seq(const uint32_t *d, long long c, long long st, long long n, Stat *S) {
    S->nseq++;
    if (n <= 0) return;
    long long j0 = 0;
    while (j0 < n - 1) {
        long long dl = sstep(d[c + j0 * st], d[c + (j0 + 1) * st]);
        long long j1 = j0 + 1;
        while (j1 + 1 < n && sstep(d[c + j1 * st], d[c + (j1 + 1) * st]) == dl) j1++;
        long long len = j1 - j0 + 1;
        S->runs_any++;
        if (len >= 3) {
            S->nruns3++; S->elems3 += len;
            if (len > S->maxlen) S->maxlen = len;
            if (dl >= -8 && dl <= 8) S->hist[dl + 8] += len; else S->other += len;
            if (dl == 1 || dl == -1 || dl == 2 || dl == -2) S->elems_small += len;
            push_run(d[c + j0 * st], (uint32_t)len, (int)dl);
        }
        j0 = j1;
    }
}

static void structure(const char *name, const uint32_t *d, long long n, long long st) {
    Stat S; memset(&S, 0, sizeof S);
    if (st == 1) runs_seq(d, 0, 1, n, &S);
    else for (long long c = 0; c < st; c++) runs_seq(d, c, st, (n - c + st - 1) / st, &S);
    LOG("%s stride %lld: positions %lld, all runs %lld (mean length %.3f); runs of length >= 3: %lld covering %lld elements"
        " (%.4f of positions), max length %lld; elements in runs with step +-1,+-2: %lld (%.4f)\n",
        name, st, n, S.runs_any, S.runs_any ? (double)(n + S.runs_any - S.nseq) / S.runs_any : 0.0, S.nruns3, S.elems3,
        (double)S.elems3 / n, S.maxlen, S.elems_small, (double)S.elems_small / n);
    printf("      step histogram (elements, runs >= 3):");
    for (int i = 0; i < HS; i++) if (S.hist[i]) printf(" [%d]%lld", i - 8, S.hist[i]);
    printf(" [other]%lld\n", S.other);
}

/* square lane relation: along stride 3m, digit steps of +-m (C6A Lemma 4.3: y_{i+3} = y_i + m) */
static void lanes(const uint32_t *d, long long n) {
    long long st = 3 * M, el = 0, elm = 0;
    for (long long c = 0; c < st; c++) {
        long long cnt = (n - c + st - 1) / st, j0 = 0;
        while (j0 < cnt - 1) {
            long long dl = sstep(d[c + j0 * st], d[c + (j0 + 1) * st]), j1 = j0 + 1;
            while (j1 + 1 < cnt && sstep(d[c + j1 * st], d[c + (j1 + 1) * st]) == dl) j1++;
            long long len = j1 - j0 + 1;
            if (len >= 3) { el += len; if (dl == M || dl == -M) elm += len; }
            j0 = j1;
        }
    }
    LOG("n^2 stride 3m: elements in runs >= 3: %lld (%.4f of positions), of which step +-m: %lld (%.4f of positions)\n",
        el, (double)el / n, elm, (double)elm / n);
}

/* second differences, stride 1, for information */
static void second_diff(const char *name, const uint32_t *d, long long n) {
    long long runs = 0, long3 = 0, el3 = 0, j0 = 0, maxl = 0;
    while (j0 + 2 < n) {
        long long dd = sstep(0, (uint32_t)(((uint64_t)d[j0 + 2] - 2 * (uint64_t)d[j0 + 1] + d[j0]) & (B - 1)));
        long long j1 = j0 + 1;
        while (j1 + 2 < n && sstep(0, (uint32_t)(((uint64_t)d[j1 + 2] - 2 * (uint64_t)d[j1 + 1] + d[j1]) & (B - 1))) == dd) j1++;
        long long len = j1 - j0 + 2;   /* elements j0 .. j1+1 */
        runs++;
        if (len >= 4) { long3++; el3 += len; if (len > maxl) maxl = len; }
        j0 = j1;
    }
    LOG("%s stride 1, constant SECOND difference: runs %lld, runs of length >= 4: %lld covering %lld elements (%.4f), max %lld\n",
        name, runs, long3, el3, (double)el3 / n, maxl);
}

/* ---------- interval union over parity classes ---------- */
typedef struct { uint64_t a, b; } Iv;
static int ivcmp(const void *x, const void *y) { const Iv *p = x, *q = y; return p->a < q->a ? -1 : p->a > q->a ? 1 : (p->b < q->b ? -1 : p->b > q->b); }
static Iv *IV[2]; static size_t NIV[2], CIV[2];
static void push_iv(int c, uint64_t a, uint64_t b) {
    if (a > b) return;
    if (NIV[c] == CIV[c]) { CIV[c] = CIV[c] ? 2 * CIV[c] : 1 << 16; IV[c] = realloc(IV[c], CIV[c] * sizeof(Iv)); if (!IV[c]) exit(2); }
    IV[c][NIV[c]].a = a; IV[c][NIV[c]].b = b; NIV[c]++;
}
/* half-index circular interval [a, a+len-1] mod B/2 in class c */
static void push_half(int c, uint64_t a, uint64_t len) {
    uint64_t H = B / 2; a %= H;
    if (a + len - 1 < H) push_iv(c, a, a + len - 1);
    else { push_iv(c, a, H - 1); push_iv(c, 0, a + len - 1 - H); }
}
/* plain interval [lo, hi] (0 <= lo <= hi < B) -> both classes */
static void push_plain(uint64_t lo, uint64_t hi) {
    push_iv(0, (lo + 1) / 2, hi / 2);                       /* evens 2x */
    if (hi >= 1) push_iv(1, lo == 0 ? 0 : (lo - 1 + 1) / 2, (hi - 1) / 2); /* odds 2x+1: x in [ceil((lo-1)/2), floor((hi-1)/2)] */
}
static uint8_t *certify(long long Lmin, long long D, const uint8_t *truebm, int keep) {
    NIV[0] = NIV[1] = 0;
    size_t nin = 0, bysrc[4] = {0, 0, 0, 0};
    uint8_t *bm = bm_new();
    for (size_t i = 0; i < NRUN; i++) {
        Run *r = &RUNS[i];
        if (r->len < Lmin) continue;
        if (!(r->step == 1 || r->step == -1 || r->step == 2 || r->step == -2)) continue;
        nin++; bysrc[r->src]++;
        int st = r->step; uint64_t len = r->len;
        uint64_t lo = st > 0 ? r->v0 : ((uint64_t)r->v0 + B - (uint64_t)(-st) * (len - 1)) % B;   /* smallest-index start */
        int as = st > 0 ? st : -st;
        if (as == 1) {
            if (lo + len - 1 < B) push_plain(lo, lo + len - 1);
            else { push_plain(lo, B - 1); push_plain(0, lo + len - 1 - B); }
        } else push_half((int)(lo & 1), lo >> 1, len);
        for (uint64_t j = 0; j < len; j++) bm_set(bm, (lo + (uint64_t)as * j) % B);
    }
    long long tot = 0; size_t merged = 0;
    for (int c = 0; c < 2; c++) {
        qsort(IV[c], NIV[c], sizeof(Iv), ivcmp);
        uint64_t ca = 0, cb = 0; int have = 0;
        for (size_t i = 0; i < NIV[c]; i++) {
            if (have && IV[c][i].a <= cb + 1) { if (IV[c][i].b > cb) cb = IV[c][i].b; }
            else { if (have) { tot += (long long)(cb - ca + 1); merged++; } ca = IV[c][i].a; cb = IV[c][i].b; have = 1; }
        }
        if (have) { tot += (long long)(cb - ca + 1); merged++; }
    }
    long long bmc = bm_count(bm);
    long long notin = 0;   /* sanity: every certified value is a true digit */
    for (size_t i = 0; i < B / 8 + 8; i++) notin += __builtin_popcount(bm[i] & (uint8_t)~truebm[i]);
    long long T = (long long)(3 * B / 4);
    LOG("CERT Lmin=%lld: runs used %zu, parity intervals %zu+%zu, merged %zu; union %lld = %.6f b (bitmap %lld, %s; not true digits: %lld);"
        " union - 3b/4 = %lld (%+.5f b); covers %.4f of D\n",
        Lmin, nin, NIV[0], NIV[1], merged, tot, (double)tot / B, bmc, bmc == tot ? "agree" : "DISAGREE", notin,
        tot - T, (double)(tot - T) / B, (double)tot / D);
    printf("      runs used by source: n^2 stride 1: %zu, n^3 stride 1: %zu, n^2 stride m: %zu, n^3 stride m: %zu\n", bysrc[0], bysrc[1], bysrc[2], bysrc[3]);
    if (!keep) { free(bm); return NULL; }
    return bm;
}

static void allsteps(long long D) {
    uint8_t *bm = bm_new(); size_t n = 0;
    for (size_t i = 0; i < NRUN; i++) {
        Run *r = &RUNS[i]; n++;
        for (uint64_t j = 0; j < r->len; j++) bm_set(bm, ((uint64_t)r->v0 + (uint64_t)((int64_t)r->step + (int64_t)B) * j) % B);
    }
    long long c = bm_count(bm);
    LOG("ALL-STEP runs >= 3 (any constant step, either stride): %zu runs, union %lld = %.6f b, union - 3b/4 = %lld, covers %.4f of D\n",
        n, c, (double)c / B, c - (long long)(3 * B / 4), (double)c / D);
    free(bm);
}

/* where do the digits outside the certified union sit? */
static void diag(const char *name, const uint32_t *d, long long n, const uint8_t *cert, long long lev) {
    long long reg[8] = {0}, tot = 0; long long *row = NULL;
    if (M > 1) row = calloc((size_t)M, sizeof(long long));
    for (long long i = 0; i < n; i++) {
        uint32_t v = d[i];
        if ((cert[v >> 3] >> (v & 7)) & 1) continue;
        tot++;
        long long rg = i < E ? 0 : (i < 2 * E ? 1 : (i < 3 * E ? 2 : 3));
        reg[rg]++;
        if (row && i < lev * E) { long long r = ((lev * E - 1 - i) % M + M) % M; row[r]++; }
    }
    printf("      %s: positions whose digit is outside the certified union: %lld; by region [0,E) %lld, [E,2E) %lld, [2E,3E) %lld, >=3E %lld\n",
           name, tot, reg[0], reg[1], reg[2], reg[3]);
    if (row) {
        long long thr = 0; for (long long r = 0; r < M; r++) thr += row[r];
        printf("      by row r = (%lldE-1-pos) mod m, rows holding >= 1%% of them:", lev);
        for (long long r = 0; r < M; r++) if (row[r] * 100 >= thr && row[r]) printf(" r%lld:%lld", r, row[r]);
        printf("\n");
        free(row);
    }
}

/* ---------- C6A formula check ---------- */
static void formula(const char *fn, const uint32_t *d2, long long n2, const uint32_t *d3, long long n3, long long D) {
    FILE *f = fopen(fn, "r"); if (!f) { perror(fn); exit(3); }
    long long s, m, E_, h2, st, y10;
    if (fscanf(f, "%lld %lld %lld %lld %lld %lld", &s, &m, &E_, &h2, &st, &y10) != 6) exit(3);
    uint8_t *bm = bm_new(); uint8_t *bmS = bm_new(); uint8_t *bmC = bm_new();
    long long used3 = 0, mis3 = 0, used2 = 0, mis2 = 0;
    for (int a = 0; a < 3; a++) {
        char tag[4]; int aa, lam;
        if (fscanf(f, "%3s %d %d", tag, &aa, &lam) != 3 || aa != a) exit(4);
        for (long long r = 0; r < m; r++) {
            int u; long long x, th;
            if (fscanf(f, "%d %lld %lld", &u, &x, &th) != 3) exit(4);
            if (!u) continue;
            for (long long i = 0; i < s; i++) {
                long long Y = (x + (long long)lam * i) % (long long)P; if (Y < 0) Y += P;
                uint64_t dig = (uint64_t)Y + (Y >= th ? 1 : 0);
                long long pos = 3 * E_ - (a * s + i) * m - 1 - r;
                if (pos < 0 || pos >= n3) exit(5);
                used3++; if (d3[pos] != dig) mis3++;
                bm_set(bm, dig); bm_set(bmC, dig);
            }
        }
    }
    for (int h = 0; h < 2; h++) {
        char tag[4]; int hh;
        if (fscanf(f, "%3s %d", tag, &hh) != 2 || hh != h) exit(4);
        int *use = malloc(sizeof(int) * (size_t)m);
        for (long long r = 0; r < m; r++) if (fscanf(f, "%d", &use[r]) != 1) exit(4);
        for (long long i = 0; i < s; i++) {
            long long y = h == 0 ? (long long)(((u128)h2 + (u128)i * st) % P) : (long long)(((u128)y10 + (u128)P * s - (u128)((u128)i * st % P)) % P);
            for (long long r = 0; r < m; r++) {
                if (!use[r]) continue;
                long long X1 = h == 0 ? (y + r) % (long long)P : ((y - r) % (long long)P + (long long)P) % (long long)P;
                if (h == 1 && X1 == 0) continue;     /* not used (C6A Lemma 2.2/4.3) */
                uint64_t dig = h == 0 ? (uint64_t)X1 + (X1 >= (long long)P - 1 ? 1 : 0) : (uint64_t)X1 + 1;
                long long pos = 2 * E_ - (h * s + i) * m - 1 - r;
                if (pos < 0 || pos >= n2) exit(5);
                used2++; if (d2[pos] != dig) mis2++;
                bm_set(bm, dig); bm_set(bmS, dig);
            }
        }
        free(use);
    }
    fclose(f);
    long long G = bm_count(bm);
    LOG("FORMULA %s: cube used %lld mismatches %lld; square used %lld mismatches %lld; |C| = %lld, |S| = %lld, G = %lld = %.6f b,"
        " G - 3b/4 = %lld; D - G = %lld\n", fn, used3, mis3, used2, mis2, bm_count(bmC), bm_count(bmS), G, (double)G / B,
        G - (long long)(3 * B / 4), D - G);
    free(bm); free(bmS); free(bmC);
}

static int score_one(const char *fn);
static int W2 = 0, W3 = 0, PRECISE = 0;
int main(int argc, char **argv) {
    T0 = time(NULL);
    if (!strcmp(argv[1], "score")) { for (int i = 2; i < argc; i++) score_one(argv[i]); return 0; }
    if (!strcmp(argv[1], "pscore")) { PRECISE = 1; W2 = atoi(argv[2]); W3 = atoi(argv[3]); for (int i = 4; i < argc; i++) score_one(argv[i]); return 0; }
    if (!strcmp(argv[1], "wscore")) { W2 = atoi(argv[2]); W3 = atoi(argv[3]); for (int i = 4; i < argc; i++) score_one(argv[i]); return 0; }
    FILE *f = fopen(argv[1], "r"); if (!f) { perror(argv[1]); return 3; }
    long long nt;
    if (fscanf(f, "%d %lld %lld %lld %lld", &K, &L, &E, &M, &nt) != 5) return 3;
    B = (uint64_t)1 << K; P = B - 1; HB = B / 2;
    size_t nl = (size_t)(((uint64_t)K * (uint64_t)(L + 2)) / 64 + 4);
    uint64_t *lim = calloc(nl, 8); if (!lim) return 2;
    for (long long j = 0; j < E; j++) { uint64_t bit = (uint64_t)j * K; lim[bit / 64] |= (uint64_t)1 << (bit % 64); }  /* repunit */
    char buf[128];
    for (long long t = 0; t < nt; t++) {
        long long pos; if (fscanf(f, "%lld %127s", &pos, buf) != 2) return 3;
        add_at(lim, nl, (uint64_t)pos * K, parse_u128(buf));
    }
    fclose(f);
    mpz n, n2, n3; __gmpz_init(&n); __gmpz_init(&n2); __gmpz_init(&n3);
    __gmpz_import(&n, nl, -1, 8, 0, 0, lim); free(lim);
    __gmpz_mul(&n2, &n, &n); __gmpz_mul(&n3, &n2, &n);
    size_t bn = __gmpz_sizeinbase(&n, 2);
    long long ln = (long long)((bn + K - 1) / K), l2, l3;
    uint32_t *d2 = to_digits(&n2, &l2), *d3 = to_digits(&n3, &l3);
    long long rootBound = (long long)((B - 2) / 5 + 1);
    LOG("k=%d b=%llu L=%lld E=%lld m=%lld: len n=%lld (<= rootBound %lld: %d), len n^2=%lld, len n^3=%lld, sum=%lld (= b: %d)\n",
        K, (unsigned long long)B, L, E, M, ln, rootBound, ln <= rootBound, l2, l3, l2 + l3, (uint64_t)(l2 + l3) == B);
    uint8_t *tb = bm_new();
    for (long long i = 0; i < l2; i++) bm_set(tb, d2[i]);
    for (long long i = 0; i < l3; i++) bm_set(tb, d3[i]);
    long long D = bm_count(tb);
    LOG("exact D = %lld = %.6f b, 3b/4 = %llu, D - 3b/4 = %lld, 4D >= 3b: %d\n", D, (double)D / B, (unsigned long long)(3 * B / 4),
        D - (long long)(3 * B / 4), 4 * D >= 3 * (long long)B);
    CURSRC = 0; structure("n^2", d2, l2, 1); CURSRC = 1; structure("n^3", d3, l3, 1);
    if (M > 1) { CURSRC = 2; structure("n^2", d2, l2, M); CURSRC = 3; structure("n^3", d3, l3, M); }
    if (M > 1) lanes(d2, l2);
    second_diff("n^2", d2, l2); second_diff("n^3", d3, l3);
    long long Ls[] = {3, 8, 32, 128, 512, 2048};
    for (int i = 0; i < 6; i++) certify(Ls[i], D, tb, 0);
    allsteps(D);
    uint8_t *c3 = certify(3, D, tb, 1);
    diag("n^2", d2, l2, c3, 2); diag("n^3", d3, l3, c3, 3);
    free(c3);
    if (argc > 2) for (int i = 2; i < argc; i++) formula(argv[i], d2, l2, d3, l3, D);
    LOG("done\n");
    return 0;
}

/* score mode: one line per spec: name, lengths ok, D, certified union (runs >= 3, steps +-1,+-2, n^2 stride 1 and
 * n^3 stride m), number of runs used */
static int score_one(const char *fn) {
    FILE *f = fopen(fn, "r"); if (!f) { perror(fn); return 3; }
    long long nt;
    if (fscanf(f, "%d %lld %lld %lld %lld", &K, &L, &E, &M, &nt) != 5) return 3;
    B = (uint64_t)1 << K; P = B - 1; HB = B / 2;
    size_t nl = (size_t)(((uint64_t)K * (uint64_t)(L + 2)) / 64 + 4);
    uint64_t *lim = calloc(nl, 8); if (!lim) exit(2);
    for (long long j = 0; j < E; j++) { uint64_t bit = (uint64_t)j * K; lim[bit / 64] |= (uint64_t)1 << (bit % 64); }
    char buf[128];
    for (long long t = 0; t < nt; t++) { long long pos; if (fscanf(f, "%lld %127s", &pos, buf) != 2) exit(3); add_at(lim, nl, (uint64_t)pos * K, parse_u128(buf)); }
    fclose(f);
    mpz n, n2, n3; __gmpz_init(&n); __gmpz_init(&n2); __gmpz_init(&n3);
    __gmpz_import(&n, nl, -1, 8, 0, 0, lim); free(lim);
    __gmpz_mul(&n2, &n, &n); __gmpz_mul(&n3, &n2, &n);
    long long ln = (long long)((__gmpz_sizeinbase(&n, 2) + K - 1) / K), l2, l3;
    uint32_t *d2 = to_digits(&n2, &l2), *d3 = to_digits(&n3, &l3);
    __gmpz_clear(&n); __gmpz_clear(&n2); __gmpz_clear(&n3);
    int ok = (ln <= (long long)((B - 2) / 5 + 1)) && ((uint64_t)(l2 + l3) == B);
    uint8_t *tb = bm_new();
    for (long long i = 0; i < l2; i++) bm_set(tb, d2[i]);
    for (long long i = 0; i < l3; i++) bm_set(tb, d3[i]);
    long long D = bm_count(tb);
    NRUN = 0; Stat S; memset(&S, 0, sizeof S);
    runs_seq(d2, 0, 1, l2, &S);
    for (long long c = 0; c < M; c++) runs_seq(d3, c, M, (l3 - c + M - 1) / M, &S);
    uint8_t *bm = bm_new(); long long used = 0;
    for (size_t i = 0; i < NRUN; i++) {
        Run *r = &RUNS[i];
        if (!(r->step == 1 || r->step == -1 || r->step == 2 || r->step == -2)) continue;
        used++;
        for (uint64_t j = 0; j < r->len; j++) bm_set(bm, ((uint64_t)r->v0 + (uint64_t)((int64_t)r->step + (int64_t)B) * j) % B);
    }
    long long cert = bm_count(bm);
    if (W3) {
        /* windowed: only positions in the grid region (n^2: [0,2E), n^3: [0,3E)) with no term site in [y-w+1, y],
           sites taken uniformly at every row = 0, P0, 2P0 (cube) / 0, P0 (square) mod m, P0 = L-3 */
        uint8_t *wb = bm_new(); long long P0 = L - 3, nused = 0;
        long long sc[3] = {0, P0 % M, (2 * P0) % M};
        uint8_t *bad2 = NULL, *bad3 = NULL;
        if (PRECISE) {   /* exact term sites (C6A Lemma 3.1 term list; same shape for the block-formula family) */
            long long s_ = E / M;
            bad2 = calloc((size_t)l2 + 64, 1); bad3 = calloc((size_t)l3 + 64, 1);
            #define MARK(arr, n, site, w) do { for (long long q_ = (site); q_ < (site) + (w) && q_ < (n); q_++) if (q_ >= 0) arr[q_] = 1; } while (0)
            for (long long v_ = 0; v_ <= 3 * s_; v_++) MARK(bad3, l3, 3 * E - v_ * M, W3);
            for (long long v_ = 0; v_ <= 2 * s_; v_++) MARK(bad3, l3, P0 + 2 * E - v_ * M, W3);
            for (long long v_ = 0; v_ <= s_; v_++) MARK(bad3, l3, 2 * P0 + E - v_ * M, W3);
            MARK(bad3, l3, 3 * P0, W3);
            for (long long v_ = 0; v_ <= 2 * s_; v_++) MARK(bad2, l2, 2 * E - v_ * M, W2);
            for (long long v_ = 0; v_ <= s_; v_++) MARK(bad2, l2, P0 + E - v_ * M, W2);
            MARK(bad2, l2, 2 * P0, W2);
        }
        for (int e = 2; e <= 3; e++) {
            const uint32_t *d = e == 2 ? d2 : d3; long long n = e == 2 ? l2 : l3, st = e == 2 ? 1 : M, w = e == 2 ? W2 : W3;
            long long top = e * E; int ns = e == 2 ? 2 : 3;
            for (long long c = 0; c < st; c++) {
                long long cnt = (n - c + st - 1) / st, j0 = 0;
                while (j0 < cnt - 1) {
                    long long dl = sstep(d[c + j0 * st], d[c + (j0 + 1) * st]), j1 = j0 + 1;
                    while (j1 + 1 < cnt && sstep(d[c + j1 * st], d[c + (j1 + 1) * st]) == dl) j1++;
                    if (j1 - j0 + 1 >= 3 && (dl == 1 || dl == -1 || dl == 2 || dl == -2))
                        for (long long j = j0; j <= j1; j++) {
                            long long y = c + j * st;
                            if (y >= top) continue;
                            int bad = 0;
                            if (PRECISE) bad = (e == 2 ? bad2 : bad3)[y];
                            else for (int q = 0; q < ns && !bad; q++) if ((((y - sc[q]) % M) + M) % M < w) bad = 1;
                            if (bad) continue;
                            bm_set(wb, d[y]); nused++;
                        }
                    j0 = j1;
                }
            }
        }
        long long wc = bm_count(wb); free(wb); free(bad2); free(bad3);
        printf("%s %d %lld %lld %lld %s(%d/%d) %lld %+lld\n", fn, ok, D, cert, used, PRECISE ? "precise" : "windowed", W2, W3, wc, wc - (long long)(3 * B / 4));
    } else printf("%s %d %lld %lld %lld\n", fn, ok, D, cert, used);
    fflush(stdout);
    free(bm); free(tb); free(d2); free(d3);
    return 0;
}
