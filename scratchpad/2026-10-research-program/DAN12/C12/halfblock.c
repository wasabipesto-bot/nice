/* halfblock.c -- rigorous fast check of conjecture 12 (two-run roots) per SKETCH.md / BRIEF-FAST.md.
 *
 * Root n = [a]*u [c]*v in base b, L = u + v = ceil(b/5), m = b - 1 (b == 1 mod 5 skipped: no nice number).
 *
 * LOW END.  n == c (b^v - 1)/m (mod b^v).  Since (b^v - 1)^2 == 1 and (b^v - 1)^3 == -1 (mod b^v), the low v
 * digits of n^2 and n^3 are the first v digits of the b-adic expansions of  c^2/m^2  and  -c^3/m^3.  These are
 * the same digits as the carry sequences with coefficients c^2 (j+1) and c^3 C(j+2,2) in SKETCH.md (both equal
 * x^2, x^3 mod b^v for x = c (b^v-1)/m); mode `jslow` computes them with the carry sequences in __int128 and the
 * test harness compares.
 *   b-adic digit recursion for y = p/q, q coprime to b:  d = p q^{-1} mod b,  p <- (p - d q)/b.
 *   Square: q = m^2 == 1 (mod b), q = (b-2) b + 1, so d = p mod b and p <- floor(p/b) - d (b-2).
 *     Start p = c^2 in [0, m^2].  Invariant |p| <= m^2:  p >= 0 gives p' in [-(b-1)(b-2), m^2/b];
 *     p = -K < 0 gives K' = ceil(K/b) + d (b-2) <= ceil(m^2/b) + (b-1)(b-2) <= m + m(m-1) = m^2, K' >= 1.
 *   Cube: y = -c^3/m^3, q = m^3 == -1 (mod b), q = (b^2-3b+2) b + (b-1).  With P = -p >= 0:
 *     d = P mod b and P <- floor(P/b) + d (m^2 - m + 1).  Start P = c^3 <= m^3.  Invariant P <= m^3 + 1:
 *     floor((m^3+1)/b) = m^2 - m + 1 and d <= m, so P' <= (m+1)(m^2-m+1) = m^3 + 1.
 * HIGH END.  Exact long division of a^2/m^2 (remainder r2 < m^2: digit = r2 b div m^2) and of a^3/m^3
 *   (remainder r3 < m^3; r3 = al m^2 + be, r3 b = al m^3 + T with T = al m^2 + be b < 2 m^3, so the digit is
 *   al + [T >= m^3] and the new remainder T mod m^3).
 *
 * OVERFLOW (b <= 10^6, so m < 10^6):  m^2 < 10^12, m^3 + 1 <= 10^18, r2 b < m^2 b <= 10^18, T < 2 m^3 < 2*10^18,
 *   d (m^2-m+1) <= m^3; all < 2^62 = 4.6*10^18 and inside uint64/int64.  Every quotient below is computed by
 *   fd_div, exact for x < 2^62 (proof at fd_make); build with -DSLOWDIV to use the hardware divide instead (the
 *   test harness diffs the two builds).  The code refuses b > 10^6.
 *
 * Modes:
 *   halfblock run LO HI THREADS      bases LO..HI-1: summary lines, CAND lines, TOPJ/TOPK lines (b >= 1000)
 *   halfblock J b | K b              J(c) for c = 0..m  /  K(a) for a = 1..m, one per line
 *   halfblock jslow b                J(c) by the __int128 carry sequences of SKETCH.md
 *   halfblock forced b a u           z2 z3 then the forced square digits (positions 1..u-3) and cube digits (1..u-4)
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <stdarg.h>
#include <pthread.h>
#include <time.h>

typedef unsigned __int128 u128;
typedef struct { uint64_t d, M; int S; } fdiv_t;

/* M = floor(2^S/d) + 1 with S = 63 + floor(log2 d), so M <= 2^63 + 1.  M d = 2^S + e, 0 < e <= d.
 * x M / 2^S = x/d + x e /(d 2^S); frac(x/d) <= (d-1)/d, so the floor is exact when x e < 2^S, which holds when
 * x d < 2^S; and 2^S > 2^62 d.  Hence exact for every x < 2^62. */
static fdiv_t fd_make(uint64_t d) {
    fdiv_t f; int lg = 63 - __builtin_clzll(d);
    f.d = d; f.S = 63 + lg;
    f.M = (uint64_t)((((u128)1) << f.S) / d + 1);
    return f;
}
static inline uint64_t fd_div(uint64_t x, const fdiv_t *f) {
#ifdef SLOWDIV
    return x / f->d;
#else
    return (uint64_t)(((u128)x * f->M) >> f->S);
#endif
}

/* ---------- per-thread workspace ---------- */
typedef struct {
    int bmax;
    int *J, *K, *order, *cnt;
    unsigned char *bits;   /* one byte per digit value; cleared via list */
    int *used;
} ws_t;

static void ws_init(ws_t *w, int bmax) {
    w->bmax = bmax;
    w->J = malloc(sizeof(int) * (bmax + 1)); w->K = malloc(sizeof(int) * (bmax + 1));
    w->order = malloc(sizeof(int) * (bmax + 1)); w->cnt = malloc(sizeof(int) * (bmax + 2));
    w->bits = calloc(bmax + 1, 1); w->used = malloc(sizeof(int) * (2 * bmax + 8));
}

/* J(c) for c = 0..m, capped at L-1 */
static void compute_J(int b, int L, ws_t *w) {
    const uint64_t m = b - 1, bb = b, cube_mul = m * m - m + 1;
    fdiv_t fb = fd_make(bb);
    for (uint64_t c = 0; c <= m; c++) {
        int64_t p = (int64_t)(c * c);
        uint64_t P = c * c * c;
        int v = 0, nu = 0;
        while (v < L - 1) {
            uint64_t s, t;
            if (p >= 0) {
                uint64_t q = fd_div((uint64_t)p, &fb);
                s = (uint64_t)p - q * bb;
                p = (int64_t)q - (int64_t)(s * (bb - 2));
            } else {
                uint64_t K = (uint64_t)(-p);
                uint64_t q = fd_div(K, &fb), r = K - q * bb;
                if (r == 0) { s = 0; p = -(int64_t)q; }
                else { s = bb - r; p = -(int64_t)(q + 1 + s * (bb - 2)); }
            }
            {
                uint64_t q = fd_div(P, &fb);
                t = P - q * bb;
                P = q + t * cube_mul;
            }
            if (s == t || w->bits[s] || w->bits[t]) break;
            w->bits[s] = w->bits[t] = 1; w->used[nu++] = (int)s; w->used[nu++] = (int)t;
            v++;
        }
        for (int i = 0; i < nu; i++) w->bits[w->used[i]] = 0;
        w->J[c] = v;
    }
}

/* digit generators for the high end */
typedef struct { uint64_t r2, r3, m2, m3, b; fdiv_t fm2; } hi_t;
static inline uint64_t hi_sq(hi_t *h) {
    uint64_t x = h->r2 * h->b, d = fd_div(x, &h->fm2);
    h->r2 = x - d * h->m2; return d;
}
static inline uint64_t hi_cu(hi_t *h) {
    uint64_t al = fd_div(h->r3, &h->fm2), be = h->r3 - al * h->m2;
    uint64_t T = al * h->m2 + be * h->b;
    if (T >= h->m3) { h->r3 = T - h->m3; return al + 1; }
    h->r3 = T; return al;
}
static void hi_init(hi_t *h, uint64_t b, uint64_t a) {
    uint64_t m = b - 1;
    h->b = b; h->m2 = m * m; h->m3 = m * m * m; h->fm2 = fd_make(h->m2);
    h->r2 = a * a; h->r3 = a * a * a;  /* a < m so both are proper remainders */
}

/* K(a) for a = 1..m */
static void compute_K(int b, int L, ws_t *w) {
    const uint64_t m = b - 1;
    w->K[0] = 0;
    w->K[m] = L - 1 < 2 ? L - 1 : 2;
    for (uint64_t a = 1; a < m; a++) {
        if (L - 1 < 8) { w->K[a] = L - 1; continue; }
        hi_t h; hi_init(&h, b, a);
        uint64_t sq[5], cu[4];
        for (int i = 0; i < 5; i++) sq[i] = hi_sq(&h);
        for (int i = 0; i < 4; i++) cu[i] = hi_cu(&h);
        int z2 = 0, z3 = 0;
        while (z2 < 5 && sq[z2] == 0) z2++;
        while (z3 < 4 && cu[z3] == 0) z3++;
        if (z2 > 1 || z3 > 2) { fprintf(stderr, "leading zeros out of range b=%d a=%llu\n", b, (unsigned long long)a); exit(3); }
        int nu = 0, dup = 0, Ka;
        #define ADD(x) do { uint64_t _x = (x); if (w->bits[_x]) dup = 1; else { w->bits[_x] = 1; w->used[nu++] = (int)_x; } } while (0)
        for (int i = z2; i < 5 && !dup; i++) ADD(sq[i]);
        for (int i = z3; i < 4 && !dup; i++) ADD(cu[i]);
        if (dup) Ka = 7;
        else {
            Ka = 8;
            for (int u = 9; u <= L - 1; u++) {
                ADD(hi_sq(&h));          /* square position u-3 */
                if (!dup) ADD(hi_cu(&h)); /* cube position u-4 */
                if (dup) break;
                Ka = u;
            }
        }
        #undef ADD
        for (int i = 0; i < nu; i++) w->bits[w->used[i]] = 0;
        w->K[a] = Ka;
    }
}

/* ---------- output buffer ---------- */
typedef struct { char *s; size_t n, cap; } buf_t;
static void bprintf(buf_t *B, const char *fmt, ...) {
    va_list ap;
    for (;;) {
        va_start(ap, fmt);
        int k = vsnprintf(B->s + B->n, B->cap - B->n, fmt, ap);
        va_end(ap);
        if ((size_t)k < B->cap - B->n) { B->n += k; return; }
        B->cap = 2 * B->cap + k + 64; B->s = realloc(B->s, B->cap);
    }
}

static double now(void) { struct timespec t; clock_gettime(CLOCK_MONOTONIC, &t); return t.tv_sec + 1e-9 * t.tv_nsec; }

static uint64_t mulmod(uint64_t x, uint64_t y, uint64_t m) { return (uint64_t)((u128)x * y % m); }

static void top10(const int *val, int lo, int hi, int *idx, int *n) {
    *n = 0;
    for (int i = lo; i <= hi; i++) {
        int k = *n;
        if (k == 10 && val[i] <= val[idx[9]]) continue;
        if (k < 10) (*n)++; else k = 9;
        while (k > 0 && val[idx[k - 1]] < val[i]) { idx[k] = idx[k - 1]; k--; }
        idx[k] = i;
    }
}

static void do_base(int b, ws_t *w, buf_t *B) {
    if (b % 5 == 1) return;
    double t0 = now();
    int L = (b + 4) / 5, m = b - 1;
    if (L < 2) { bprintf(B, "%d %d 0 0 0 0 0 0 0.000000\n", b, L); return; }
    compute_J(b, L, w);
    compute_K(b, L, w);
    int maxJ = -1, aJ = 0, maxK = -1, aK = 0;
    for (int c = 0; c <= m; c++) if (w->J[c] > maxJ) { maxJ = w->J[c]; aJ = c; }
    for (int a = 1; a <= m; a++) if (w->K[a] > maxK) { maxK = w->K[a]; aK = a; }
    long long pairs = 0, cands = 0;
    if (maxJ + maxK >= L) {
        /* c sorted by J descending (counting sort) */
        memset(w->cnt, 0, sizeof(int) * (L + 1));
        for (int c = 0; c <= m; c++) w->cnt[w->J[c]]++;
        int pos = 0; int start[L + 1];
        for (int j = L; j >= 0; j--) { start[j] = pos; pos += w->cnt[j]; }
        for (int c = 0; c <= m; c++) w->order[start[w->J[c]]++] = c;
        uint64_t mm = m, target = ((uint64_t)b * (uint64_t)(b - 1) / 2) % mm;
        for (int a = 1; a <= m; a++) {
            int Ka = w->K[a] < L - 1 ? w->K[a] : L - 1;
            int ulo = L - maxJ > 1 ? L - maxJ : 1;
            for (int u = ulo; u <= Ka; u++) {
                int v = L - u;
                for (int i = 0; i <= m && w->J[w->order[i]] >= v; i++) {
                    int c = w->order[i];
                    if (c == a) continue;
                    pairs++;
                    uint64_t r = ((uint64_t)u * a + (uint64_t)v * c) % mm;
                    if (mulmod(mulmod(r, r, mm), (r + 1) % mm, mm) != target) continue;
                    cands++;
                    bprintf(B, "CAND %d %d %d %d %d\n", b, a, c, u, v);
                }
            }
        }
    }
    if (b >= 1000) {
        int idx[10], n;
        top10(w->J, 0, m, idx, &n);
        for (int i = 0; i < n; i++) bprintf(B, "TOPJ %d %d %d\n", b, idx[i], w->J[idx[i]]);
        top10(w->K, 1, m, idx, &n);
        for (int i = 0; i < n; i++) bprintf(B, "TOPK %d %d %d\n", b, idx[i], w->K[idx[i]]);
    }
    bprintf(B, "%d %d %d %d %d %d %lld %lld %.6f\n", b, L, maxJ, aJ, maxK, aK, pairs, cands, now() - t0);
}

/* ---------- threaded driver ---------- */
static int g_next, g_hi;
static pthread_mutex_t g_lock = PTHREAD_MUTEX_INITIALIZER;

static void *worker(void *arg) {
    (void)arg;
    ws_t w; ws_init(&w, g_hi);
    buf_t B = { malloc(1 << 16), 0, 1 << 16 };
    for (;;) {
        pthread_mutex_lock(&g_lock);
        int b = g_next < g_hi ? g_next++ : -1;
        pthread_mutex_unlock(&g_lock);
        if (b < 0) break;
        B.n = 0;
        do_base(b, &w, &B);
        pthread_mutex_lock(&g_lock);
        fwrite(B.s, 1, B.n, stdout); fflush(stdout);
        pthread_mutex_unlock(&g_lock);
    }
    return NULL;
}

/* SKETCH.md's definition: carry sequences with coefficients c^2 (j+1) and c^3 C(j+2,2), in __int128 */
static void jslow(int b) {
    int L = (b + 4) / 5; u128 m = b - 1;
    for (u128 c = 0; c <= m; c++) {
        u128 car2 = 0, car3 = 0; unsigned char *seen = calloc(b, 1); int v = 0;
        for (u128 j = 0; v < L - 1; j++) {
            u128 t2 = c * c * (j + 1) + car2, t3 = c * c * c * ((j + 1) * (j + 2) / 2) + car3;
            int s = (int)(t2 % b), t = (int)(t3 % b);
            car2 = t2 / b; car3 = t3 / b;
            if (s == t || seen[s] || seen[t]) break;
            seen[s] = seen[t] = 1; v++;
        }
        printf("%d\n", v); free(seen);
    }
}

int main(int argc, char **argv) {
    if (argc >= 3 && !strcmp(argv[1], "J")) {
        int b = atoi(argv[2]), L = (b + 4) / 5; ws_t w; ws_init(&w, b);
        compute_J(b, L, &w); for (int c = 0; c < b; c++) printf("%d\n", w.J[c]); return 0;
    }
    if (argc >= 3 && !strcmp(argv[1], "K")) {
        int b = atoi(argv[2]), L = (b + 4) / 5; ws_t w; ws_init(&w, b);
        compute_K(b, L, &w); for (int a = 1; a < b; a++) printf("%d\n", w.K[a]); return 0;
    }
    if (argc >= 3 && !strcmp(argv[1], "jslow")) { jslow(atoi(argv[2])); return 0; }
    if (argc >= 5 && !strcmp(argv[1], "forced")) {
        int b = atoi(argv[2]), a = atoi(argv[3]), u = atoi(argv[4]);
        hi_t h; hi_init(&h, b, a);
        int sq[u], cu[u];
        for (int i = 0; i < u - 3; i++) sq[i] = (int)hi_sq(&h);
        for (int i = 0; i < u - 4; i++) cu[i] = (int)hi_cu(&h);
        int z2 = 0, z3 = 0;
        while (z2 < u - 3 && sq[z2] == 0) z2++;
        while (z3 < u - 4 && cu[z3] == 0) z3++;
        printf("%d %d\n", z2, z3);
        for (int i = 0; i < u - 3; i++) printf("%d ", sq[i]);
        printf("\n");
        for (int i = 0; i < u - 4; i++) printf("%d ", cu[i]);
        printf("\n");
        return 0;
    }
    if (argc >= 5 && !strcmp(argv[1], "run")) {
        int lo = atoi(argv[2]), hi = atoi(argv[3]), th = atoi(argv[4]);
        if (lo < 2 || hi > 1000001 || th < 1 || th > 64) { fprintf(stderr, "bad args (2 <= LO, HI <= 10^6+1)\n"); return 2; }
        g_next = lo; g_hi = hi;
        pthread_t tid[64];
        for (int i = 0; i < th; i++) pthread_create(&tid[i], NULL, worker, NULL);
        for (int i = 0; i < th; i++) pthread_join(tid[i], NULL);
        printf("DONE %d %d\n", lo, hi);
        return 0;
    }
    fprintf(stderr, "usage: see header\n");
    return 2;
}
