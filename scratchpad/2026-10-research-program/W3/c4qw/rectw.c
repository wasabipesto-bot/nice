/* Largest rectangles X x Y (|X|, |Y| >= 2) on which the window depends on the suffix alone.
   Parameters b, s, e (pinned: s = floor(L/2), e = L - 2s, L = floor((b+3)/5); or virtual). U = b^(s+e), B = b^s,
   valid prefixes U/b <= x < U, suffixes 0 <= y < B, window w(x, y) = floor(n^3 / b^L) mod B, n = x B + y, L = 2s+e.
   mode 1 = (W*): for every y in Y, w(., y) is constant on X.
   mode 0 = (W):  for every y in Y and x in X, w(x, y) = w(0, y).
   EXHAUSTIVE: depth-first search over Y = {y1 < y2 < ...}, keeping the agreement class C of the chosen y's
   (classes of size >= 2 only); at every node the closure (all y constant on C, resp. equal to w(0, y)) is counted;
   every rectangle with |X| >= 2 lies in a class reached by the search, and the closure gives the largest Y for it.
   Prune: a child class C' is skipped when |C'| * B <= best (no rectangle inside it can do better).
   Output: best |X||Y| and ratio to b^(s+e/3); frontier F(k) = largest |X| with |Y| >= k (k = 2..kmax);
   best rectangle containing a pair WITHOUT the congruence (C); witness lists. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
typedef unsigned __int128 u128;
typedef uint64_t u64;

static int b, s, e, mode, L, crit = 0;
static u64 U, B, X0, NX, PW, BL, NN;
static uint32_t *W;      /* W[(x - X0) * B + y]: window (modes 0, 1) or class id of n^3 mod b^(L+s) (mode 2) */
static uint16_t *W0;     /* w(0, y) */
static double bound;
static u64 best = 0, bestC = 0;
static u64 *Fk;          /* Fk[k] = largest |C| with closure >= k */
static int KMAX;
static u64 *bestX, *bestY; static u64 bestnx, bestny;
static u64 *bestCX, *bestCY; static u64 bestCnx, bestCny;
static u64 mulmod(u64 a, u64 c, u64 m) { return (u64)((u128)a * c % m); }
static u64 nodes = 0;
static u64 maxM = 0, maxMc = 0, maxMny = 0, bestPure = 0, bestPc = 0, bestPny = 0, maxMb = 0;
static int cmpu64(const void *a, const void *b2) { u64 p = *(const u64 *)a, q = *(const u64 *)b2; return p < q ? -1 : p > q; }
static void classes(u64 *C, u64 c, u64 *Ylist, u64 ny) {   /* (C*)-classes of C with respect to Ylist */
    u64 *h = malloc(sizeof(u64) * c);
    for (u64 i = 0; i < c; i++) {
        u64 acc = 1469598103934665603ULL, x = C[i] + X0;
        for (u64 j = 0; j < ny; j++) {
            u64 n = (x * B + Ylist[j]) % PW;
            u64 v = mulmod(mulmod(n, n, PW), n, PW);
            acc = (acc ^ v) * 1099511628211ULL; acc ^= acc >> 29;
        }
        h[i] = acc;
    }
    qsort(h, c, sizeof(u64), cmpu64);
    u64 m = c ? 1 : 0;
    for (u64 i = 1; i < c; i++) if (h[i] != h[i - 1]) m++;
    free(h);
    if (m > maxM || (m == maxM && c * ny > maxMb)) { maxM = m; maxMc = c; maxMny = ny; maxMb = c * ny; }
    if (m >= 2 && m * ny > bestPure) { bestPure = m * ny; bestPc = m; bestPny = ny; }   /* one representative per class */
}

static int cong(u64 x, u64 y) { /* (x B + y)^3 == y^3 mod b^(L+s) */
    u64 n = (x * B + y) % PW;
    u64 n3 = mulmod(mulmod(n, n, PW), n, PW);
    u64 y3 = mulmod(mulmod(y % PW, y % PW, PW), y % PW, PW);
    return n3 == y3;
}
static inline uint32_t win(u64 xi, u64 y) { return W[xi * B + y]; }
static int congstar(u64 x, u64 x0, u64 y) { /* (C*): (x B + y)^3 == (x0 B + y)^3 mod b^(L+s) */
    u64 n = (x * B + y) % PW, m = (x0 * B + y) % PW;
    return mulmod(mulmod(n, n, PW), n, PW) == mulmod(mulmod(m, m, PW), m, PW);
}

static void record(u64 *C, u64 c, u64 *Ylist, u64 ny) {
    if (ny >= 2) {
        for (u64 k = 2; k <= ny && k <= (u64)KMAX; k++) if (c > Fk[k]) Fk[k] = c;
        if (mode == 1 && crit == 2) classes(C, c, Ylist, ny);
        if (c * ny > best) {
            best = c * ny; bestnx = c < 64 ? c : 64; bestny = ny < 64 ? ny : 64;
            for (u64 i = 0; i < bestnx; i++) bestX[i] = C[i] + X0;
            for (u64 i = 0; i < bestny; i++) bestY[i] = Ylist[i];
            bestnx = c; bestny = ny;
        }
        if (c * ny > bestC) {
            int bad = 0;
            for (u64 i = 0; i < c && !bad; i++) for (u64 j = 0; j < ny && !bad; j++) if (crit >= 1 ? !congstar(C[i] + X0, C[0] + X0, Ylist[j]) : !cong(C[i] + X0, Ylist[j])) bad = 1;
            if (bad) {
                bestC = c * ny;
                u64 m1 = c < 64 ? c : 64, m2 = ny < 64 ? ny : 64;
                for (u64 i = 0; i < m1; i++) bestCX[i] = C[i] + X0;
                for (u64 i = 0; i < m2; i++) bestCY[i] = Ylist[i];
                bestCnx = c; bestCny = ny;
            }
        }
    }
}

static u64 *Yclos;
static u64 *CNT, *START;
static u64 *SORTVAL;
static int cmpval(const void *a, const void *b2) { u64 p = SORTVAL[*(const u64 *)a], q = SORTVAL[*(const u64 *)b2]; return p < q ? -1 : p > q; }
static void dfs(u64 *C, u64 c, u64 last, int depth) {
    nodes++;
    /* closure */
    u64 ny = 0;
    for (u64 y = 0; y < B; y++) {
        uint32_t v = mode ? win(C[0], y) : W0[y];
        u64 i = 0;
        for (; i < c; i++) if (win(C[i], y) != v) break;
        if (i == c) Yclos[ny++] = y;
    }
    u64 *Ysave = malloc(sizeof(u64) * (ny + 1));
    memcpy(Ysave, Yclos, sizeof(u64) * ny);
    record(C, c, Ysave, ny);
    free(Ysave);
    /* children */
    u64 *buf = malloc(sizeof(u64) * c);
    u64 *touched = malloc(sizeof(u64) * c);
    for (u64 y = (depth == 0 ? 0 : last + 1); y < B; y++) {
        if (mode >= 1) {
            uint32_t v1 = win(C[0], y);
            u64 i = 1;
            for (; i < c; i++) if (win(C[i], y) != v1) break;
            if (i == c) continue;                     /* constant: already in the closure */
            /* counting split with cleanup (CNT is kept zero between uses) */
            u64 nt = 0;
            for (u64 j = 0; j < c; j++) { uint32_t v = win(C[j], y); if (CNT[v]++ == 0) touched[nt++] = v; }
            u64 acc = 0;
            for (u64 t2 = 0; t2 < nt; t2++) { u64 v = touched[t2]; START[v] = acc; acc += CNT[v]; }
            for (u64 j = 0; j < c; j++) buf[START[win(C[j], y)]++] = C[j];
            /* after the fill START[v] = end of bucket v */
            u64 sizes[1]; (void)sizes;
            u64 nb = nt;
            u64 *bs = malloc(sizeof(u64) * nb), *bz = malloc(sizeof(u64) * nb);
            for (u64 t2 = 0; t2 < nt; t2++) { u64 v = touched[t2]; bz[t2] = CNT[v]; bs[t2] = START[v] - CNT[v]; CNT[v] = 0; }
            for (u64 t2 = 0; t2 < nb; t2++)
                if (bz[t2] >= 2 && bz[t2] * B > (crit == 2 ? bestPure : bestC)) dfs(buf + bs[t2], bz[t2], y, depth + 1);
            free(bs); free(bz);
        } else {
            u64 v0 = W0[y];
            u64 sz = 0;
            for (u64 i = 0; i < c; i++) if (win(C[i], y) == v0) buf[sz++] = C[i];
            if (sz == c) continue;
            if (sz >= 2 && sz * B > (crit == 2 ? bestPure : bestC)) dfs(buf, sz, y, depth + 1);
        }
    }
    free(buf); free(touched);
}

int main(int argc, char **argv) {
    if (argc < 5) { fprintf(stderr, "usage: rectw b s e mode [kmax]\n"); return 1; }
    b = atoi(argv[1]); s = atoi(argv[2]); e = atoi(argv[3]); mode = atoi(argv[4]);
    KMAX = argc > 5 ? atoi(argv[5]) : 64;
    crit = argc > 6 ? atoi(argv[6]) : 0;
    L = 2 * s + e;
    U = 1; for (int i = 0; i < s + e; i++) U *= b;
    B = 1; for (int i = 0; i < s; i++) B *= b;
    PW = 1; for (int i = 0; i < L + s; i++) PW *= b;
    BL = 1; for (int i = 0; i < L; i++) BL *= b;
    NN = 1; for (int i = 0; i < 2 * s + e; i++) NN *= b;
    X0 = U / b; NX = U - X0;
    if (B > 65535) { fprintf(stderr, "B too large\n"); return 1; }
    W = malloc(sizeof(uint32_t) * NX * B); W0 = malloc(sizeof(uint16_t) * B);
    for (u64 xi = 0; xi < NX; xi++) {
        u64 x = xi + X0;
        for (u64 y = 0; y < B; y++) {
            u64 n = (x * B + y) % PW;
            u64 n3 = mulmod(mulmod(n, n, PW), n, PW);
            W[xi * B + y] = mode == 2 ? 0 : (uint32_t)((n3 / BL) % B);
        }
    }
    if (mode == 2) {   /* class ids of n^3 mod b^(L+s), per y */
        u64 *val = malloc(sizeof(u64) * NX); u64 *ord = malloc(sizeof(u64) * NX);
        for (u64 y = 0; y < B; y++) {
            for (u64 xi = 0; xi < NX; xi++) { u64 n = ((xi + X0) * B + y) % PW; val[xi] = mulmod(mulmod(n, n, PW), n, PW); ord[xi] = xi; }
            SORTVAL = val; qsort(ord, NX, sizeof(u64), cmpval);
            uint32_t id = 0;
            for (u64 i = 0; i < NX; i++) { if (i && val[ord[i]] != val[ord[i - 1]]) id++; W[ord[i] * B + y] = id; }
        }
        free(val); free(ord);
    }
    for (u64 y = 0; y < B; y++) {
        u64 n3 = mulmod(mulmod(y, y, PW), y, PW);
        W0[y] = (uint16_t)((n3 / BL) % B);
    }
    bound = pow((double)b, s + e / 3.0);
    Fk = calloc(KMAX + 1, sizeof(u64));
    bestX = malloc(64 * sizeof(u64)); bestY = malloc(64 * sizeof(u64));
    bestCX = malloc(64 * sizeof(u64)); bestCY = malloc(64 * sizeof(u64));
    Yclos = malloc(sizeof(u64) * B);
    u64 MX = (B > NX ? B : NX) + 1; CNT = calloc(MX, sizeof(u64)); START = malloc(sizeof(u64) * MX);
    u64 *C = malloc(sizeof(u64) * NX);
    for (u64 i = 0; i < NX; i++) C[i] = i;
    dfs(C, NX, 0, 0);
    printf("b=%d s=%d e=%d mode=%s U=%llu B=%llu nodes=%llu | best %llu = %llu x %llu ratio %.5f | best with a non-%s pair %llu = %llu x %llu ratio %.5f\n",
           b, s, e, mode == 2 ? "C*" : mode ? "W*" : "W", (unsigned long long)U, (unsigned long long)B, (unsigned long long)nodes,
           (unsigned long long)best, (unsigned long long)bestnx, (unsigned long long)bestny, best / bound, crit >= 1 ? "(C*)" : "(C)",
           (unsigned long long)bestC, (unsigned long long)bestCnx, (unsigned long long)bestCny, bestC / bound);
    if (mode == 1 && crit == 2) printf("  classes: most (C*)-classes in a (W*) rectangle %llu (in %llu x %llu); largest pure-carry rectangle (one x per class) %llu = %llu x %llu ratio %.5f\n", (unsigned long long)maxM, (unsigned long long)maxMc, (unsigned long long)maxMny, (unsigned long long)bestPure, (unsigned long long)bestPc, (unsigned long long)bestPny, bestPure / bound);
    printf("  F(k), k=2..: ");
    for (int k = 2; k <= KMAX; k++) { if (!Fk[k]) break; printf("%llu ", (unsigned long long)Fk[k]); }
    printf("\n  best X: ");
    for (u64 i = 0; i < (bestnx < 24 ? bestnx : 24); i++) printf("%llu ", (unsigned long long)bestX[i]);
    printf("\n  best Y: ");
    for (u64 i = 0; i < (bestny < 24 ? bestny : 24); i++) printf("%llu ", (unsigned long long)bestY[i]);
    printf("\n  non-(C) X: ");
    for (u64 i = 0; i < (bestCnx < 24 ? bestCnx : 24); i++) printf("%llu ", (unsigned long long)bestCX[i]);
    printf("\n  non-(C) Y: ");
    for (u64 i = 0; i < (bestCny < 24 ? bestCny : 24); i++) printf("%llu ", (unsigned long long)bestCY[i]);
    printf("\n");
    return 0;
}
