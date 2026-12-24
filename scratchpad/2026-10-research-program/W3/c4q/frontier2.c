/* C4Q: exact all-pass rectangles of the join test at small bases.
 *
 * For base b, complete lists: P = all x in [U/b, U) (U = b^(L-s)), S = all y in [0, B) (B = b^s).
 * The pass graph G_w has an edge (x, y) iff the pair passes the pinned JoinPasses with the window
 * restricted to its LOWEST w digits (positions L .. L+w-1 of n^3), n = xB + y:
 *   (i)+(ii) n in A_b, (iii) forcedDigits has no repeat, (iv_w) none of the lowest w window digits
 *   is a forced digit.  w = s is the pinned JoinPasses (Lemma 1.1 of W3/C4-PROVE.md).
 * Mode "top": the HIGHEST w window digits instead (positions L+s-w .. L+s-1).
 * Only alive vertices (D(x), resp. E(y), without repeat) can have edges.
 *
 * Output: the exact frontier F(k) = max over k-sets K of suffixes of |common neighbourhood of K|
 * (for every k from 1 to the largest k with F(k) >= 1), computed by branch and bound over sets of
 * the chosen side ("side y": sets of suffixes; "side x": sets of prefixes; the two runs must give
 * transposed frontiers), plus one witness rectangle per frontier point.
 *
 * Exactness: the search enumerates every set K (increasing indices) whose common neighbourhood is
 * nonempty, except branches cut by the bound below, which is valid: at a node (K, C = N(K)) with last
 * index a_last, any extension K' = K + {a > a_last ...} with |N(K')| >= j has every added a adjacent to
 * >= j elements of C, so |K'| <= |K| + cnt_j, cnt_j = #{a > a_last : |N(a) cap C| >= j}; the node is
 * cut only if best[|K| + cnt_j] >= j for every j <= |C| (best[] is kept nonincreasing, and it is a lower
 * bound attained by a witness, so nothing larger is lost).
 *
 * Usage: frontier b w mode(lo|top) side(y|x) [seed]
 * seed > 0: the independent-window MODEL instead of the true window: (i)-(iii) exactly as above, and the
 * w window digits replaced by independent uniform digits (xorshift64*, seeded), one draw per pair
 * (the model of W3/C4-REFUTE.md 6.1).  seed absent or 0: the true window.
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>
#include <time.h>

typedef unsigned __int128 u128;
typedef uint64_t u64;

static int b, L, s, e, W, TOP;
static u128 Bp, Up, bL;
static u64 rng = 0;
static u64 rnd64(void) { rng ^= rng >> 12; rng ^= rng << 25; rng ^= rng >> 27; return rng * 2685821657736338717ULL; }

static int ndig(u128 v) { int k = 0; while (v) { v /= (u128)b; k++; } return k; }
static int digs(u128 v, int *d) { int k = 0; while (v) { d[k++] = (int)(v % (u128)b); v /= (u128)b; } return k; }
static u128 ipow(int base, int ex) { u128 r = 1; for (int i = 0; i < ex; i++) r *= (u128)base; return r; }
static int lensum(u128 n) { return ndig(n * n) + ndig(n * n * n); }
static u128 first_ge(int target) {
    u128 lo = 0, hi = bL;
    while (lo < hi) { u128 mid = (lo + hi) / 2; if (lensum(mid) >= target) hi = mid; else lo = mid + 1; }
    return lo;
}
static int common_top(u128 u, u128 v, int k, int *out) {
    int du[140], dv[140];
    int lu = digs(u, du), lv = digs(v, dv);
    if (lu != lv) return 0;
    int c = 0;
    for (int i = lu - 1; i >= 0 && c < k; i--) { if (du[i] != dv[i]) break; out[c++] = du[i]; }
    return c;
}
static int to_mask(const int *d, int k, u64 *m) {
    u64 r = 0;
    for (int i = 0; i < k; i++) { u64 bit = (u64)1 << d[i]; if (r & bit) return 0; r |= bit; }
    *m = r; return 1;
}

/* graph: side A = enumerated side, side B = neighbourhood side */
static int nA_, nB_;
static long *offA, *offB; static int *adjA, *adjB;
static u64 *valA, *valB;          /* the actual x or y values */
static int *best; static int maxk;
static int **wit; static int *witlen; static int **witC; static int *witClen;
static long nodes = 0;
static int *cnt; static int *touched;

static void record(int d, const int *K, const int *C, int c) {
    if (c > best[d]) {
        best[d] = c;
        wit[d] = realloc(wit[d], d * sizeof(int)); memcpy(wit[d], K, d * sizeof(int)); witlen[d] = d;
        witC[d] = realloc(witC[d], c * sizeof(int)); memcpy(witC[d], C, c * sizeof(int)); witClen[d] = c;
        for (int t = d - 1; t >= 1; t--) if (best[t] < c) {  /* subsets of K have at least C */
            best[t] = c;
            wit[t] = realloc(wit[t], t * sizeof(int)); memcpy(wit[t], K, t * sizeof(int)); witlen[t] = t;
            witC[t] = realloc(witC[t], c * sizeof(int)); memcpy(witC[t], C, c * sizeof(int)); witClen[t] = c;
        }
    }
}

static int *Kbuf;
static int cmpi(const void *p, const void *q) { int a = *(const int *)p, c = *(const int *)q; return (a > c) - (a < c); }
static void dfs(int d, int last, int *C, int c) {
    nodes++;
    if (d >= 1) record(d, Kbuf, C, c);
    /* candidate counts */
    int nt = 0;
    for (int i = 0; i < c; i++) {
        int v = C[i];
        for (long p = offB[v]; p < offB[v + 1]; p++) {
            int a = adjB[p];
            if (a <= last) continue;
            if (cnt[a] == 0) touched[nt++] = a;
            cnt[a]++;
        }
    }
    /* bound: hist of overlaps */
    int *hist = calloc(c + 2, sizeof(int));
    for (int i = 0; i < nt; i++) hist[cnt[touched[i]]]++;
    int ok = 0, cum = 0;
    for (int j = c; j >= 1; j--) {
        cum += hist[j];               /* cum = cnt_j */
        int dd = d + cum; if (dd > maxk) dd = maxk;
        if (cum > 0 && best[dd] < j) { ok = 1; break; }
    }
    free(hist);
    if (!ok) { for (int i = 0; i < nt; i++) cnt[touched[i]] = 0; return; }
    /* children in increasing order of a */
    int *cand = malloc(nt * sizeof(int)), nc = 0;
    for (int i = 0; i < nt; i++) cand[nc++] = touched[i];
    for (int i = 0; i < nt; i++) cnt[touched[i]] = 0;
    qsort(cand, nc, sizeof(int), cmpi);
    int *C2 = malloc((c + 1) * sizeof(int));
    for (int ci = 0; ci < nc; ci++) {
        int a = cand[ci];
        /* C2 = C cap N(a); both sorted */
        int k2 = 0; long p = offA[a], pe = offA[a + 1]; int i = 0;
        while (i < c && p < pe) {
            if (C[i] == adjA[p]) { C2[k2++] = C[i]; i++; p++; }
            else if (C[i] < adjA[p]) i++; else p++;
        }
        if (k2 == 0) continue;
        Kbuf[d] = a;
        dfs(d + 1, a, C2, k2);
    }
    free(C2); free(cand);
}


/* ---- fixed-k exact search (frontier2) ----
 * F(k) = max over k-sets K of side A (increasing indices) of |N(K)|.  DFS with the bound: a node with
 * common neighbourhood C (|C| = c) can only lead to a k-set with |N| > lb if c > lb and at least k - d
 * later candidates a have |N(a) cap C| > lb (every added a must keep more than lb of C).  Exact. */
static int lbk, KK; static int *wK, *wC; static int wc; static int *Kb2; static long nodes2; static double tlimit; static clock_t tstart; static int timedout;
static void dfsk(int d, int last, int *C, int c) {
    nodes2++;
    if (d == KK) { if (c > lbk) { lbk = c; memcpy(wK, Kb2, KK * sizeof(int)); memcpy(wC, C, c * sizeof(int)); wc = c; } return; }
    if (c <= lbk) return;
    if ((nodes2 & 4095) == 0 && (double)(clock() - tstart) / CLOCKS_PER_SEC > tlimit) timedout = 1;
    if (timedout) return;
    int nt = 0;
    for (int i = 0; i < c; i++) { int v = C[i];
        for (long p = offB[v]; p < offB[v + 1]; p++) { int a = adjB[p]; if (a <= last) continue; if (cnt[a] == 0) touched[nt++] = a; cnt[a]++; } }
    int *cand = malloc((nt + 1) * sizeof(int)), nc = 0;
    for (int i = 0; i < nt; i++) { if (cnt[touched[i]] > lbk) cand[nc++] = touched[i]; cnt[touched[i]] = 0; }
    if (nc < KK - d) { free(cand); return; }
    qsort(cand, nc, sizeof(int), cmpi);
    int *C2 = malloc((c + 1) * sizeof(int));
    for (int ci = 0; ci < nc; ci++) {
        if (nc - ci < KK - d) break;
        int a = cand[ci];
        int k2 = 0; long p = offA[a], pe = offA[a + 1]; int i = 0;
        while (i < c && p < pe) { if (C[i] == adjA[p]) { C2[k2++] = C[i]; i++; p++; } else if (C[i] < adjA[p]) i++; else p++; }
        if (k2 <= lbk) continue;
        Kb2[d] = a;
        dfsk(d + 1, a, C2, k2);
    }
    free(C2); free(cand);
}

int main(int argc, char **argv) {
    if (argc < 5) { fprintf(stderr, "usage: %s b w lo|top y|x\n", argv[0]); return 2; }
    b = atoi(argv[1]); W = atoi(argv[2]); TOP = (strcmp(argv[3], "top") == 0);
    int sidey = (strcmp(argv[4], "y") == 0);
    if (argc > 5) rng = (u64)atoll(argv[5]) * 0x9E3779B97F4A7C15ULL;
    clock_t t0 = clock();
    L = (b + 3) / 5; s = L / 2; e = L - 2 * s;
    if (3.0 * L * log2((double)b) >= 127.9 || b > 64) { printf("b=%d skipped\n", b); return 1; }
    if (W > s) W = s;
    Bp = ipow(b, s); Up = ipow(b, L - s); bL = ipow(b, L);
    int m = b - 1;
    int tgt = (int)(((long)b * (b - 1) / 2) % m);
    char *okres = calloc(m, 1);
    for (int r = 0; r < m; r++) { long v = ((long)r * r + (long)r * r * r) % m; okres[r] = (v == tgt); }
    u128 nlo = first_ge(b), nhi = first_ge(b + 1);
    /* suffixes */
    u64 nY = (u64)Bp;
    int *yid = malloc(nY * sizeof(int)); u64 *ymask = malloc(nY * sizeof(u64));
    int nYa = 0; u64 *yval = malloc(nY * sizeof(u64));
    for (u64 y = 0; y < nY; y++) {
        int d[80]; u128 y2 = (u128)y * y, y3 = y2 * y;
        for (int i = 0; i < s; i++) { d[i] = (int)(y2 % (u128)b); y2 /= (u128)b; }
        for (int i = 0; i < s; i++) { d[s + i] = (int)(y3 % (u128)b); y3 /= (u128)b; }
        if (to_mask(d, 2 * s, &ymask[y])) { yid[y] = nYa; yval[nYa++] = y; } else yid[y] = -1;
    }
    /* y lists by residue */
    int *ycnt = calloc(m, sizeof(int));
    for (int i = 0; i < nYa; i++) ycnt[yval[i] % m]++;
    int **yl = malloc(m * sizeof(int *));
    for (int r = 0; r < m; r++) { yl[r] = malloc((ycnt[r] + 1) * sizeof(int)); ycnt[r] = 0; }
    for (int i = 0; i < nYa; i++) { int r = yval[i] % m; yl[r][ycnt[r]++] = i; }
    /* prefixes and edges */
    long ecap = 1 << 20, ne = 0; int *ex = malloc(ecap * sizeof(int)), *ey = malloc(ecap * sizeof(int));
    u64 nXall = (u64)(Up - Up / (u128)b);
    u64 *xval = malloc(nXall * sizeof(u64)); int nXa = 0;
    for (u128 x = Up / (u128)b; x < Up; x++) {
        int d[80]; u128 u = x * Bp, v = x * Bp + Bp - 1;
        int c = common_top(u * u, v * v, s, d);
        c += common_top(u * u * u, v * v * v, s, d + c);
        u64 hx;
        if (!to_mask(d, c, &hx)) continue;
        int xi = nXa; xval[nXa++] = (u64)x;
        int rx = (int)(x % (u128)m);
        for (int r = 0; r < m; r++) {
            if (!okres[(rx + r) % m]) continue;
            for (int k = 0; k < ycnt[r]; k++) {
                int yi = yl[r][k]; u64 y = yval[yi];
                if (hx & ymask[y]) continue;
                u128 n = x * Bp + y;
                if (n < nlo || n >= nhi) continue;
                u64 F = hx | ymask[y];
                u128 Wv = (n * n * n / bL) % Bp;
                int wd[40];
                for (int j = 0; j < s; j++) { wd[j] = (int)(Wv % (u128)b); Wv /= (u128)b; }
                if (rng) for (int j = 0; j < s; j++) wd[j] = (int)(rnd64() % (u64)b);
                int pass = 1;
                for (int j = 0; j < W; j++) {
                    int dj = TOP ? wd[s - 1 - j] : wd[j];
                    if ((F >> dj) & 1) { pass = 0; break; }
                }
                if (!pass) continue;
                if (ne == ecap) { ecap *= 2; ex = realloc(ex, ecap * sizeof(int)); ey = realloc(ey, ecap * sizeof(int)); }
                ex[ne] = xi; ey[ne] = yi; ne++;
            }
        }
    }
    double tg = (double)(clock() - t0) / CLOCKS_PER_SEC;
    /* orient */
    int *ea = sidey ? ey : ex, *eb = sidey ? ex : ey;
    nA_ = sidey ? nYa : nXa; nB_ = sidey ? nXa : nYa;
    valA = sidey ? yval : xval; valB = sidey ? xval : yval;
    offA = calloc(nA_ + 1, sizeof(long)); offB = calloc(nB_ + 1, sizeof(long));
    for (long i = 0; i < ne; i++) { offA[ea[i] + 1]++; offB[eb[i] + 1]++; }
    for (int i = 0; i < nA_; i++) offA[i + 1] += offA[i];
    for (int i = 0; i < nB_; i++) offB[i + 1] += offB[i];
    adjA = malloc((ne + 1) * sizeof(int)); adjB = malloc((ne + 1) * sizeof(int));
    long *pa = malloc((nA_ + 1) * sizeof(long)), *pb = malloc((nB_ + 1) * sizeof(long));
    memcpy(pa, offA, (nA_ + 1) * sizeof(long)); memcpy(pb, offB, (nB_ + 1) * sizeof(long));
    /* edges come grouped by x increasing; to get sorted adjacency, fill B-lists by increasing a and A-lists by increasing b */
    /* fill adjA sorted by b: iterate edges sorted by eb. Do a counting pass via offB order. */
    {   /* first build B lists in edge order (a values in order of edge generation) then sort each */
        for (long i = 0; i < ne; i++) adjB[pb[eb[i]]++] = ea[i];
        for (long i = 0; i < ne; i++) adjA[pa[ea[i]]++] = eb[i];
        for (int v = 0; v < nB_; v++) qsort(adjB + offB[v], offB[v + 1] - offB[v], sizeof(int), cmpi);
        for (int v = 0; v < nA_; v++) qsort(adjA + offA[v], offA[v + 1] - offA[v], sizeof(int), cmpi);
    }
    int maxdegA = 0, maxdegB = 0;
    for (int v = 0; v < nA_; v++) if (offA[v + 1] - offA[v] > maxdegA) maxdegA = offA[v + 1] - offA[v];
    for (int v = 0; v < nB_; v++) if (offB[v + 1] - offB[v] > maxdegB) maxdegB = offB[v + 1] - offB[v];
    maxk = maxdegB + 1;
    tlimit = (argc > 6) ? atof(argv[6]) : 1e9;
    cnt = calloc(nA_ + 1, sizeof(int)); touched = malloc((nA_ + 1) * sizeof(int));
    wK = malloc((maxdegB + 2) * sizeof(int)); wC = malloc((nB_ + 1) * sizeof(int)); Kb2 = malloc((maxdegB + 2) * sizeof(int));
    int *Call = malloc((nB_ + 1) * sizeof(int));
    printf("%sb=%d L=%d s=%d e=%d w=%d mode=%s side=%s aliveX=%d aliveY=%d edges=%ld maxdegA=%d maxdegB=%d tgraph=%.1f\n", rng ? "MODEL " : "",
           b, L, s, e, W, TOP ? "top" : "lo", sidey ? "y" : "x", nXa, nYa, ne, maxdegA, maxdegB, tg);
    printf("%sfixedk b=%d w=%d mode=%s side=%s:", rng ? "MODEL " : "", b, W, TOP ? "top" : "lo", sidey ? "y" : "x");
    fflush(stdout);
    int Fprev = maxdegA, allexact = 1;
    char wl[1 << 16]; int wlen = 0; wl[0] = 0;
    for (KK = 1; KK <= maxdegB; KK++) {
        lbk = 0; nodes2 = 0; timedout = 0; tstart = clock();
        for (int a = 0; a < nA_ && !timedout; a++) {
            int c = (int)(offA[a + 1] - offA[a]);
            if (c <= lbk) continue;
            memcpy(Call, adjA + offA[a], c * sizeof(int));
            Kb2[0] = a;
            dfsk(1, a, Call, c);
        }
        if (lbk == 0) break;
        printf(" %d:%d%s", KK, lbk, timedout ? "+" : ""); fflush(stdout);
        if (timedout) allexact = 0;
        if (wlen < (1 << 16) - 4000) {
            wlen += snprintf(wl + wlen, (1 << 16) - wlen, "witness k=%d F=%d %s=[", KK, lbk, sidey ? "Y" : "X");
            for (int i = 0; i < KK && wlen < (1 << 16) - 200; i++) wlen += snprintf(wl + wlen, (1 << 16) - wlen, "%s%llu", i ? "," : "", (unsigned long long)valA[wK[i]]);
            wlen += snprintf(wl + wlen, (1 << 16) - wlen, "] %s=[", sidey ? "X" : "Y");
            for (int i = 0; i < wc && wlen < (1 << 16) - 200; i++) wlen += snprintf(wl + wlen, (1 << 16) - wlen, "%s%llu", i ? "," : "", (unsigned long long)valB[wC[i]]);
            wlen += snprintf(wl + wlen, (1 << 16) - wlen, "]\n");
        }
        Fprev = lbk;
        if (lbk < KK) break;   /* crossing reached: the other side's run gives the rest */
    }
    printf(" end%s tsearch=%.1f\n", allexact ? "" : " (+ = time limit, lower bound only)", (double)(clock() - t0) / CLOCKS_PER_SEC - tg);
    fputs(wl, stdout);
    return 0;
}
