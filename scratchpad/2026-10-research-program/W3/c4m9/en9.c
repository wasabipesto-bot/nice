/* en9.c (C4-M9; from en8m.c of C4-M8: the tracked maximum is now the best rectangle meeting >= 2 fibres WITH |X| >= 3, included in the pruning threshold so that it is exact; from en5.c of C4-M5, record() extended): exact enumeration of maximal (W*) rectangles (both sides >= 2), any (b, s, e), with the shape of X.
   Usage: en5 b s e TOP KMAX
   Definitions (pinned, W3/C4-Q.md s.1): B = b^s, U = b^(s+e), N = B U; valid x in [U/b, U), y in [0, B);
   window w(x, y) = floor(n^3 / N) mod B, n = x B + y.  (W*): for each y in Y, w(., y) constant on X.
   Search: depth-first over Y = {y1 < y2 < ...}, node class C = prefixes with equal windows on the chosen y's, closure
   Ycl = every y < B constant on C; every maximal rectangle with |X| >= 2 is some C x Ycl.
   For each node rectangle with |Ycl| >= 2: kappa = number of residue classes of X mod b; krad = classes mod rad(b);
   kp = classes mod each prime p | b; kf = number of fibres of x -> x^3 mod b met by X (distinct values of x^3 mod b).
   Extra aggregates: bestf[k] by kf, bestr[k] by krad, bestfib = largest |X cap fibre| * |Y| (fibre parts >= 2).
   Aggregates: best[k] = largest |X||Y| over rectangles with kappa = k (k = 1 .. KMAX, last bucket = ">= KMAX"); and
   bestone = largest |X||Y| restricted to ONE class: for every rectangle and every class mod b, |X cap class| * |Y|
   (only classes with >= 2 prefixes).  Pruning: a child class C' is skipped when |C'| * B <= the smallest of all
   tracked maxima (so every tracked maximum is exact).  Top list: the TOP largest rectangles with their shapes. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 b, B, U, N, PW, X0, NX; static int s, e, TOP, KMAX;
static uint32_t *W;
static u64 *best, bestone = 0, nodes = 0;
static u64 gcdu(u64 a, u64 c) { while (c) { u64 t = a % c; a = c; c = t; } return a; }
typedef struct { u64 prod, nx, ny, kappa, g, maxcl, kf, krad, maxf, kp[8]; u64 X[40], Y[40]; } Rec;
static Rec mfrec; static u64 *bestf, *bestr, bestfib = 0, rad = 1, np_ = 0, pr[8]; static u64 *fsz, *rsz, *psz;
static Rec *top; static int ntop = 0;
static u64 thr(void) {
    u64 m = bestone < bestfib ? bestone : bestfib; for (int k = 1; k <= KMAX; k++) { if (best[k] < m) m = best[k]; if (bestf[k] < m) m = bestf[k]; if (bestr[k] < m) m = bestr[k]; }
    if (ntop == TOP && top[TOP - 1].prod < m) m = top[TOP - 1].prod;
    if (mfrec.prod < m) m = mfrec.prod;
    if (ntop < TOP) m = 0;
    return m;
}
static u64 *Ycl, *CNT, *START, *clsz;
static void record(u64 *C, u64 c, u64 ny) {
    if (ny < 2) return;
    memset(clsz, 0, sizeof(u64) * b);
    u64 kappa = 0, mx = 0, g = 0;
    for (u64 i = 0; i < c; i++) { u64 r = (C[i] + X0) % b; if (clsz[r]++ == 0) kappa++; if (clsz[r] > mx) mx = clsz[r]; if (i) g = gcdu(g, C[i] > C[0] ? C[i] - C[0] : C[0] - C[i]); }
    u64 p = c * ny; int kk = kappa >= (u64)KMAX ? KMAX : (int)kappa;
    if (p > best[kk]) best[kk] = p;
    if (mx >= 2 && mx * ny > bestone) bestone = mx * ny;
    memset(fsz, 0, sizeof(u64) * b); memset(rsz, 0, sizeof(u64) * b);
    u64 kf = 0, krad = 0, maxf = 0, kp[8] = {0};
    for (u64 i = 0; i < c; i++) { u64 x = C[i] + X0, f = (u64)(((u128)x * x % b) * x % b), r = x % rad; if (fsz[f]++ == 0) kf++; if (fsz[f] > maxf) maxf = fsz[f]; if (rsz[r]++ == 0) krad++; }
    for (u64 q = 0; q < np_; q++) { memset(psz, 0, sizeof(u64) * pr[q]); for (u64 i = 0; i < c; i++) { u64 r = (C[i] + X0) % pr[q]; if (psz[r]++ == 0) kp[q]++; } }
    int kf2 = kf >= (u64)KMAX ? KMAX : (int)kf, kr2 = krad >= (u64)KMAX ? KMAX : (int)krad;
    if (p > bestf[kf2]) bestf[kf2] = p; if (p > bestr[kr2]) bestr[kr2] = p;
    if (maxf >= 2 && maxf * ny > bestfib) bestfib = maxf * ny;
    if (kf >= 2 && c >= 3 && p > mfrec.prod) { mfrec.prod = p; mfrec.nx = c; mfrec.ny = ny; mfrec.kappa = kappa; mfrec.kf = kf; mfrec.maxf = maxf; mfrec.krad = krad;
        u64 *Cs = malloc(c * 8); memcpy(Cs, C, c * 8);
        for (u64 i = 1; i < c; i++) { u64 v = Cs[i]; u64 j = i; while (j > 0 && Cs[j - 1] > v) { Cs[j] = Cs[j - 1]; j--; } Cs[j] = v; }
        for (u64 i = 0; i < 40 && i < c; i++) mfrec.X[i] = Cs[i] + X0; for (u64 i = 0; i < 40 && i < ny; i++) mfrec.Y[i] = Ycl[i]; free(Cs); }
    if (ntop == TOP && p <= top[TOP - 1].prod) return;
    int pos = ntop < TOP ? ntop++ : TOP - 1;
    while (pos > 0 && top[pos - 1].prod < p) { top[pos] = top[pos - 1]; pos--; }
    Rec *R = &top[pos]; R->prod = p; R->nx = c; R->ny = ny; R->kappa = kappa; R->g = g; R->maxcl = mx;
    R->kf = kf; R->krad = krad; R->maxf = maxf; for (u64 q = 0; q < np_; q++) R->kp[q] = kp[q];
    u64 *Cs = malloc(c * 8); memcpy(Cs, C, c * 8);
    for (u64 i = 1; i < c; i++) { u64 v = Cs[i]; u64 j = i; while (j > 0 && Cs[j - 1] > v) { Cs[j] = Cs[j - 1]; j--; } Cs[j] = v; }
    for (u64 i = 0; i < 40 && i < c; i++) R->X[i] = Cs[i] + X0;
    for (u64 i = 0; i < 40 && i < ny; i++) R->Y[i] = Ycl[i];
    free(Cs);
}
static void dfs(u64 *C, u64 c, u64 last, int depth) {
    nodes++;
    u64 ny = 0;
    for (u64 y = 0; y < B; y++) { uint32_t v = W[C[0] * B + y]; u64 i = 1; for (; i < c; i++) if (W[C[i] * B + y] != v) break; if (i == c) Ycl[ny++] = y; }
    record(C, c, ny);
    u64 *buf = malloc(c * 8), *touched = malloc(c * 8);
    for (u64 y = (depth == 0 ? 0 : last + 1); y < B; y++) {
        uint32_t v1 = W[C[0] * B + y]; u64 i = 1; for (; i < c; i++) if (W[C[i] * B + y] != v1) break; if (i == c) continue;
        u64 nt = 0;
        for (u64 j = 0; j < c; j++) { uint32_t v = W[C[j] * B + y]; if (CNT[v]++ == 0) touched[nt++] = v; }
        u64 acc = 0; for (u64 t = 0; t < nt; t++) { u64 v = touched[t]; START[v] = acc; acc += CNT[v]; }
        for (u64 j = 0; j < c; j++) buf[START[W[C[j] * B + y]]++] = C[j];
        u64 *bs = malloc(nt * 8), *bz = malloc(nt * 8);
        for (u64 t = 0; t < nt; t++) { u64 v = touched[t]; bz[t] = CNT[v]; bs[t] = START[v] - CNT[v]; CNT[v] = 0; }
        for (u64 t = 0; t < nt; t++) if (bz[t] >= 2 && bz[t] * B > thr()) dfs(buf + bs[t], bz[t], y, depth + 1);
        free(bs); free(bz);
    }
    free(buf); free(touched);
}
int main(int argc, char **argv) {
    b = atoi(argv[1]); s = atoi(argv[2]); e = atoi(argv[3]); TOP = atoi(argv[4]); KMAX = atoi(argv[5]);
    B = 1; for (int i = 0; i < s; i++) B *= b; U = 1; for (int i = 0; i < s + e; i++) U *= b; N = B * U; PW = N * B;
    X0 = U / b; NX = U - X0;
    W = malloc(sizeof(uint32_t) * NX * B);
    for (u64 xi = 0; xi < NX; xi++) for (u64 y = 0; y < B; y++) { u128 n = (u128)(xi + X0) * B + y; u128 c3 = (n * n % PW) * n % PW; W[xi * B + y] = (uint32_t)(c3 / N); }
    best = calloc(KMAX + 1, 8); top = calloc(TOP, sizeof(Rec)); bestf = calloc(KMAX + 1, 8); bestr = calloc(KMAX + 1, 8);
    fsz = malloc(8 * b); rsz = malloc(8 * b); psz = malloc(8 * b);
    { u64 n = b; for (u64 d = 2; d <= n; d++) if (n % d == 0) { pr[np_++] = d; rad *= d; while (n % d == 0) n /= d; } }
    Ycl = malloc(8 * B); CNT = calloc(B + 1, 8); START = malloc(8 * (B + 1)); clsz = malloc(8 * b);
    u64 *C = malloc(8 * NX); for (u64 i = 0; i < NX; i++) C[i] = i;
    dfs(C, NX, 0, 0);
    double r1 = pow((double)b, s + e / 3.0), r2 = pow((double)b, (s + e) / 2.0);
    printf("b=%llu s=%d e=%d B=%llu U=%llu nodes=%llu\n", (unsigned long long)b, s, e, (unsigned long long)B, (unsigned long long)U, (unsigned long long)nodes);
    printf("  best by number of classes mod b (k=1..%d, last = >=%d):", KMAX, KMAX);
    for (int k = 1; k <= KMAX; k++) printf(" k%d:%llu(%.3f)", k, (unsigned long long)best[k], best[k] / r1);
    printf(" | best single-class part %llu (%.3f)\n", (unsigned long long)bestone, bestone / r1);
    printf("  best by number of fibres of x^3 mod b:"); for (int k = 1; k <= KMAX; k++) printf(" f%d:%llu(%.3f)", k, (unsigned long long)bestf[k], bestf[k] / r1);
    printf(" | best single-fibre part %llu (%.3f)\n", (unsigned long long)bestfib, bestfib / r1);
    printf("  best by number of classes mod rad(b)=%llu:", (unsigned long long)rad); for (int k = 1; k <= KMAX; k++) printf(" r%d:%llu(%.3f)", k, (unsigned long long)bestr[k], bestr[k] / r1); printf("\n");
    if (mfrec.prod) { printf("  best with >= 2 fibres and |X| >= 3: %llu = %llu x %llu (%.4f b^s), fibres %llu (largest part %llu), classes mod b %llu\n    X:", (unsigned long long)mfrec.prod, (unsigned long long)mfrec.nx, (unsigned long long)mfrec.ny, mfrec.prod / pow((double)b, s), (unsigned long long)mfrec.kf, (unsigned long long)mfrec.maxf, (unsigned long long)mfrec.kappa);
        for (u64 i = 0; i < mfrec.nx && i < 40; i++) printf(" %llu", (unsigned long long)mfrec.X[i]); printf("\n    Y:"); for (u64 i = 0; i < mfrec.ny && i < 40; i++) printf(" %llu", (unsigned long long)mfrec.Y[i]); printf("\n"); }
    for (int t = 0; t < ntop; t++) {
        Rec *R = &top[t];
        printf("  #%d %llu = %llu x %llu r1=%.4f r2=%.4f classes mod b %llu (largest %llu) gcd(X-x0)=%llu\n", t + 1, (unsigned long long)R->prod, (unsigned long long)R->nx, (unsigned long long)R->ny, R->prod / r1, R->prod / r2, (unsigned long long)R->kappa, (unsigned long long)R->maxcl, (unsigned long long)R->g);
        printf("    fibres %llu (largest %llu), classes mod rad %llu, classes mod p:", (unsigned long long)R->kf, (unsigned long long)R->maxf, (unsigned long long)R->krad);
        for (u64 q = 0; q < np_; q++) printf(" p%llu:%llu", (unsigned long long)pr[q], (unsigned long long)R->kp[q]); printf("\n    X:");
        for (u64 i = 0; i < R->nx && i < 24; i++) printf(" %llu", (unsigned long long)R->X[i]); if (R->nx > 24) printf(" ...");
        printf("\n    Y:"); for (u64 i = 0; i < R->ny && i < 24; i++) printf(" %llu", (unsigned long long)R->Y[i]); if (R->ny > 24) printf(" ...");
        printf("\n");
    }
    return 0;
}
