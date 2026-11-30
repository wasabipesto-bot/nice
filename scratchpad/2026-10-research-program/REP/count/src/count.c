/* REP.2 counter: histogram of K = number of distinct base-b digits of n^2 || n^3, for every n in [n_lo, n_hi).
 *
 * Method: incremental digit arrays. For n -> n+1:
 *   sq += d2, d2 += 2          (d2 = 2n+1)
 *   cu += d3, d3 += e3, e3 += 6 (d3 = 3n^2+3n+1, e3 = 6n+6)
 * all as little-endian base-b digit arrays with carry propagation. Each chunk is initialised from exact 128-bit
 * values, and at the last n of every chunk the digit arrays are compared with an exact 128-bit conversion; any
 * mismatch, length change or carry out of an array aborts the program.
 *
 * usage (hist requires the full maximal class; dump accepts any sub-interval of it):
 *        count hist <b> <T> <n_lo> <n_hi> <threads> <xthresh>
 *          prints "H,b,T,K,count" for every occupied K and "X,b,T,K,n" for every n with K >= xthresh
 *        count dump <b> <T> <n_lo> <n_hi>
 *          writes one byte (K) per n to stdout, same code path, one thread
 */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <pthread.h>
#include <stdatomic.h>

typedef unsigned __int128 u128;
#define MAXD 64
#define CHUNK ((uint64_t)1 << 22)

static unsigned B, T;
static uint64_t NLO, NHI;
static unsigned XTH = 1000;
static atomic_uint_fast64_t next_chunk;
static atomic_uint_fast64_t verified_chunks;
static pthread_mutex_t xmu = PTHREAD_MUTEX_INITIALIZER;
static uint64_t *xn; static uint8_t *xk; static size_t xcount, xcap = 20000000;

static _Noreturn void die(const char *m, uint64_t n) { fprintf(stderr, "FATAL: %s (n=%llu)\n", m, (unsigned long long)n); exit(2); }

static unsigned todig(u128 v, uint8_t *d) {   /* returns length; d little-endian, zero-filled to MAXD */
    unsigned L = 0;
    memset(d, 0, MAXD);
    while (v) { if (L >= MAXD) die("too many digits", 0); d[L++] = (uint8_t)(v % B); v /= B; }
    return L;
}
static unsigned ndig(u128 v) { unsigned L = 0; while (v) { v /= B; L++; } return L; }

/* S[0..Ls) += A[0..La); carry out of Ls is fatal */
static inline void add(uint8_t *restrict S, unsigned Ls, const uint8_t *restrict A, unsigned La, uint64_t n) {
    unsigned c = 0, i;
    const unsigned b = B;
    for (i = 0; i < La; i++) {
        unsigned s = S[i] + A[i] + c;
        c = s >= b;
        S[i] = (uint8_t)(c ? s - b : s);
    }
    while (c) {
        if (i >= Ls) die("carry out of array", n);
        unsigned s = S[i] + 1u;
        c = s == b;
        S[i] = (uint8_t)(c ? 0 : s);
        i++;
    }
}

typedef struct { uint64_t hist[MAXD + 1]; uint8_t *dumpbuf; } work_t;

static void do_chunk(uint64_t lo, uint64_t hi, work_t *w) {
    uint8_t sq[MAXD], cu[MAXD], d2[MAXD], d3[MAXD], e3[MAXD], six[MAXD], two[MAXD], ref[MAXD];
    u128 n = lo;
    unsigned L2 = todig(n * n, sq), L3 = todig(n * n * n, cu);
    if (L2 + L3 != T) die("chunk start not in class", lo);
    todig(2 * n + 1, d2);
    todig(3 * n * n + 3 * n + 1, d3);
    todig(6 * n + 6, e3);
    todig(6, six); todig(2, two);
    u128 h = hi;
    /* array lengths large enough for every value reached in this chunk (values at n = hi) */
    unsigned Ld2 = ndig(2 * h + 1), Ld3 = ndig(3 * h * h + 3 * h + 1), Le3 = ndig(6 * h + 6);
    if (Ld2 > L2 || Ld3 > L3) die("delta longer than target", lo);
    const unsigned Lsix = ndig(6), Ltwo = ndig(2);
    uint64_t *hist = w->hist;
    for (uint64_t m = lo; m < hi; m++) {
        uint64_t mask = 0;
        for (unsigned i = 0; i < L2; i++) mask |= (uint64_t)1 << sq[i];
        for (unsigned i = 0; i < L3; i++) mask |= (uint64_t)1 << cu[i];
        unsigned K = (unsigned)__builtin_popcountll(mask);
        hist[K]++;
        if (w->dumpbuf) w->dumpbuf[m - lo] = (uint8_t)K;
        if (K >= XTH) {
            pthread_mutex_lock(&xmu);
            if (xcount >= xcap) die("extreme list overflow", m);
            xn[xcount] = m; xk[xcount] = (uint8_t)K; xcount++;
            pthread_mutex_unlock(&xmu);
        }
        if (m == hi - 1) {   /* exact verification at the last n of the chunk */
            u128 v = m;
            unsigned l2 = todig(v * v, ref);
            if (l2 != L2 || memcmp(ref, sq, MAXD)) die("verify n^2 mismatch", m);
            unsigned l3 = todig(v * v * v, ref);
            if (l3 != L3 || memcmp(ref, cu, MAXD)) die("verify n^3 mismatch", m);
            /* also K from the exact digits */
            uint64_t mk = 0; uint8_t r2[MAXD];
            todig(v * v, r2);
            for (unsigned i = 0; i < l2; i++) mk |= (uint64_t)1 << r2[i];
            for (unsigned i = 0; i < l3; i++) mk |= (uint64_t)1 << ref[i];
            if ((unsigned)__builtin_popcountll(mk) != K) die("verify K mismatch", m);
            atomic_fetch_add(&verified_chunks, 1);
            break;
        }
        add(sq, L2, d2, Ld2, m);
        add(d2, MAXD, two, Ltwo, m);
        add(cu, L3, d3, Ld3, m);
        add(d3, MAXD, e3, Le3, m);
        add(e3, MAXD, six, Lsix, m);
    }
}

static void *worker(void *arg) {
    work_t *w = arg;
    for (;;) {
        uint64_t c = atomic_fetch_add(&next_chunk, 1);
        uint64_t lo = NLO + c * CHUNK;
        if (lo >= NHI || lo < NLO) break;
        uint64_t hi = (NHI - lo > CHUNK) ? lo + CHUNK : NHI;
        do_chunk(lo, hi, w);
    }
    return NULL;
}

static uint64_t parse(const char *s) { char *e; unsigned long long v = strtoull(s, &e, 10); if (*e) die("bad number", 0); return v; }

int main(int argc, char **argv) {
    if (argc < 6) { fprintf(stderr, "usage: see source\n"); return 1; }
    int dump = !strcmp(argv[1], "dump");
    B = (unsigned)parse(argv[2]); T = (unsigned)parse(argv[3]); NLO = parse(argv[4]); NHI = parse(argv[5]);
    if (B < 2 || B > 63 || NLO == 0 || NHI <= NLO) die("bad arguments", 0);
    /* n^3 < 2^128 for every value the code forms: largest is (n_hi)^3 and 3 n_hi^2 + 3 n_hi + 1 */
    {
        u128 h = NHI, sq, cu;
        if (__builtin_mul_overflow(h, h, &sq) || __builtin_mul_overflow(sq, h, &cu)) die("n^3 overflows 2^128", NHI);
        if (cu >> 126) die("n^3 too close to 2^128", NHI);
    }
    /* class membership is monotone in n, so checking both ends proves every n in between is in the class */
    {
        u128 a = NLO, z = NHI - 1, a1 = NLO - 1, z1 = NHI;
        if (ndig(a * a) + ndig(a * a * a) != T || ndig(z * z) + ndig(z * z * z) != T) die("range end not in class", NLO);
        if (!dump && NLO > 1 && ndig(a1 * a1) + ndig(a1 * a1 * a1) == T) die("range not maximal at low end", NLO);
        if (!dump && ndig(z1 * z1) + ndig(z1 * z1 * z1) == T) die("range not maximal at high end", NHI);
    }
    if (dump) {
        work_t w; memset(&w, 0, sizeof w);
        uint64_t N = NHI - NLO;
        w.dumpbuf = malloc(CHUNK);
        for (uint64_t lo = NLO; lo < NHI; lo += CHUNK) {
            uint64_t hi = (NHI - lo > CHUNK) ? lo + CHUNK : NHI;
            do_chunk(lo, hi, &w);
            fwrite(w.dumpbuf, 1, hi - lo, stdout);
        }
        (void)N;
        return 0;
    }
    int nt = (int)parse(argv[6]);
    XTH = (unsigned)parse(argv[7]);
    if (nt < 1 || nt > 64) die("bad threads", 0);
    xn = malloc(xcap * sizeof *xn); xk = malloc(xcap);
    pthread_t th[64]; work_t *w = calloc((size_t)nt, sizeof *w);
    for (int i = 0; i < nt; i++) pthread_create(&th[i], NULL, worker, &w[i]);
    for (int i = 0; i < nt; i++) pthread_join(th[i], NULL);
    uint64_t tot = 0;
    for (unsigned K = 0; K <= MAXD; K++) {
        uint64_t s = 0;
        for (int i = 0; i < nt; i++) s += w[i].hist[K];
        if (s) printf("H,%u,%u,%u,%llu\n", B, T, K, (unsigned long long)s);
        tot += s;
    }
    if (tot != NHI - NLO) die("histogram total != N", tot);
    uint64_t nchunks = (NHI - NLO + CHUNK - 1) / CHUNK;
    if (atomic_load(&verified_chunks) != nchunks) die("not every chunk verified", nchunks);
    for (size_t i = 0; i < xcount; i++) printf("X,%u,%u,%u,%llu\n", B, T, xk[i], (unsigned long long)xn[i]);
    printf("S,%u,%u,N=%llu,chunks_verified=%llu,xthresh=%u,xcount=%zu\n", B, T, (unsigned long long)tot,
           (unsigned long long)nchunks, XTH, xcount);
    return 0;
}
