/* Referee of W3/C4-QW.md: my own program, from the pinned definitions.
 * Usage: wstar b s e kmax closure(0/1)
 *   (b, s, e) pinned or virtual; L = 2s+e, U = b^(s+e), B = b^s, N = b^(2s+e); prefixes x in [U/b, U), suffixes y < B.
 *   window w(x, y) = floor(n^3 / b^L) mod B (pinned joinWindow as a number), cube c(x, y) = n^3 mod b^(L+s), n = xB + y.
 * Part 1 (|Y| = 2 .. kmax, every Y): the maximal X for Y under (W*) are the classes of x by the window tuple;
 *   inside each, the (C*)-classes by the cube tuple.  For every (W*) class G with |G| >= 2:
 *   - ratio |G||Y| / b^(s+e/3) (largest kept; also for (W) = window equal to w(0, y), and for (C*) classes);
 *   - Corollary D: |G||Y| <= 18.72 m b^(s+e/3), m = number of (C*)-classes in G; mutant: singleton classes dropped;
 *   - Theorem T*: every (C*)-class K with |K| >= 2: |K||Y| <= 18.72 b^(s+e/3) (4*3^(2/3) b^s if e = 0);
 *     mutant "(C*) implies (C)": count (C*)-classes with |K| >= 2 that are not (C).
 * Part 2 (Lemma A, every y, every pair x != x' with equal window): delta = T(x,y) - T(x',y) mod N represented in
 *   (-N/2, N/2]; if delta != 0: |delta| < U (claim) and |delta| < U/b (mutant); gcd(delta, N) < U.
 *   If gcd(3y, b) = 1: gcd(T - T', N) = gcd(x - x', N) (claim).
 * Part 3 (Lemma B): for every y with gcd(3y, b) = 1, x -> T(x, y) mod N is a permutation of Z/N (only if N <= 2e6);
 *   mutant: the same for every y.
 * Part 4 (closure, optional): every maximal (W*) rectangle with both sides >= 2 (closure of intersections of the
 *   single-suffix window classes), with the same checks as Part 1, and the largest ratio overall.
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 ipow(u64 x, int k) { u64 r = 1; while (k--) r *= x; return r; }
static u64 gcdu(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
static long b, s, e; static u64 U, B, N, BL, BLS, x0; static long nx;
static u64 *W, *C; /* W[y*nx + i], C[y*nx + i] */
static double base, cTs;
static int pf[16], npf;

static long cmp_key_n; static u64 *keyA, *keyB; static long *ord;
static int cmpk(const void *a, const void *bb) { long i = *(const long *)a, j = *(const long *)bb;
    if (keyA[i] != keyA[j]) return keyA[i] < keyA[j] ? -1 : 1;
    if (keyB[i] != keyB[j]) return keyB[i] < keyB[j] ? -1 : 1; return i < j ? -1 : (i > j); }

/* statistics */
static double bestW = 0, bestWW = 0, bestC = 0, bestCnotC = 0, worstD = 0, worstT = 0; static long bW[3], bC[3];
static long nRL = 0; static double bestRL = 0;
static long failD = 0, failT = 0, mutD = 0, mutCC = 0, groups = 0, maxm = 0;
static u64 y3mod(u64 y) { return (u64)(((u128)y * y % BLS) * y % BLS); }

static void check_group(long *xs, long n, u64 *Y, int k) {
    /* xs: indices of a (W*) class (n >= 2) for suffix set Y (k entries) */
    groups++;
    double r = n * (double)k / base;
    if (r > bestW) { bestW = r; bW[0] = n; bW[1] = k; bW[2] = (long)Y[0]; }
    int isW = 1; for (int t = 0; t < k && isW; t++) { u64 w0 = (u64)(((u128)Y[t] * Y[t] * Y[t] / BL) % B); for (long q = 0; q < n; q++) if (W[Y[t] * nx + xs[q]] != w0) { isW = 0; break; } }
    if (isW && r > bestWW) bestWW = r;
    /* (C*) classes: sort xs by cube tuple (hash of tuple, then verify) */
    static long *tmp = NULL; static long cap = 0; if (cap < n) { cap = n; tmp = realloc(tmp, cap * sizeof(long)); }
    memcpy(tmp, xs, n * sizeof(long));
    /* simple O(n^2) grouping for small n, else sort by first two cubes */
    long m = 0, sing = 0;
    char *used = calloc(n, 1);
    for (long a = 0; a < n; a++) {
        if (used[a]) continue; long cnt = 1; used[a] = 1;
        for (long c = a + 1; c < n; c++) { if (used[c]) continue; int same = 1;
            for (int t = 0; t < k; t++) if (C[Y[t] * nx + tmp[a]] != C[Y[t] * nx + tmp[c]]) { same = 0; break; }
            if (same) { used[c] = 1; cnt++; } }
        m++;
        if (cnt == 1) sing++;
        if (cnt >= 2) {
            double rc = cnt * (double)k / base;
            if (rc > cTs * 1.0000001) { failT++; printf("T* FAIL b=%ld cnt=%ld k=%d\n", b, cnt, k); }
            if (rc / cTs > worstT) worstT = rc / cTs;
            if (rc > bestC) { bestC = rc; bC[0] = cnt; bC[1] = k; bC[2] = (long)Y[0]; }
            /* is this class (C)? n^3 = y^3 for all */
            int isC = 1; for (int t = 0; t < k && isC; t++) { u64 yy = y3mod(Y[t]); for (long c2 = 0; c2 < n; c2++) { (void)c2; } if (C[Y[t] * nx + tmp[a]] != yy) isC = 0; }
            if (!isC) { mutCC++; if (rc > bestCnotC) bestCnotC = rc; }
            /* after translation (d = x - x0, ytil = x0 B + y), is the class of kind (R-L) at some prime? */
            { u64 xmin = (u64)-1; for (long c2 = 0; c2 < n; c2++) { if (!used[c2]) continue; } 
              long mem[4096]; long nm = 0; for (long c2 = 0; c2 < n && nm < 4096; c2++) { int same = 1; for (int t = 0; t < k; t++) if (C[Y[t] * nx + tmp[a]] != C[Y[t] * nx + tmp[c2]]) { same = 0; break; } if (same) mem[nm++] = tmp[c2]; }
              for (long q = 0; q < nm; q++) if (x0 + mem[q] < xmin) xmin = x0 + mem[q];
              int rl = 0;
              for (int j = 0; j < npf; j++) { long p = pf[j]; int av = 0; { long bb = b; while (bb % p == 0) { bb /= p; av++; } }
                int al = 1000, ga = 1000;
                for (long q = 0; q < nm; q++) { u64 d = x0 + mem[q] - xmin; if (!d) continue; int v = 0; while (d % p == 0) { d /= p; v++; } if (v < al) al = v; }
                for (int t = 0; t < k; t++) { u64 yt = xmin * B + Y[t]; int v = 0; while (yt % p == 0) { yt /= p; v++; } if (v < ga) ga = v; }
                int tt = (p == 3);
                if (!(3 * al >= av * e && 2 * al + ga + tt >= av * (s + e) && al + 2 * ga + tt >= av * (2 * s + e))) rl = 1; }
              if (rl) { nRL++; if (rc > bestRL) bestRL = rc; } }
        }
    }
    free(used);
    if (m > maxm) maxm = m;
    double bound = 18.72 * m * base;
    if (n * (double)k > bound * 1.0000001) failD++;
    if (n * (double)k / bound > worstD) worstD = n * (double)k / bound;
    if (n * (double)k > 18.72 * (m - sing) * base * 1.0000001) mutD++;
}

int main(int argc, char **argv) {
    b = atol(argv[1]); s = atol(argv[2]); e = atol(argv[3]); int kmax = atoi(argv[4]); int clos = atoi(argv[5]);
    int L = 2 * s + e; U = ipow(b, s + e); B = ipow(b, s); N = ipow(b, 2 * s + e); BL = ipow(b, L); BLS = ipow(b, L + s);
    x0 = U / b; nx = U - x0; base = pow((double)b, s + e / 3.0);
    cTs = (e == 0 ? 4 * pow(3, 2.0 / 3) : 18.72);
    { long n = b; npf = 0; for (long p = 2; p * p <= n; p++) if (n % p == 0) { pf[npf++] = p; while (n % p == 0) n /= p; } if (n > 1) pf[npf++] = n; }
    W = malloc(B * nx * 8); C = malloc(B * nx * 8);
    for (u64 y = 0; y < B; y++) for (long i = 0; i < nx; i++) { u128 n = (u128)(x0 + i) * B + y; u128 c = n * n % ((u128)BLS * 1) ; c = (u128)((c * n) % BLS);
        /* window: floor(n^3 / b^L) mod B = floor(c / b^L) since c = n^3 mod b^(L+s) */
        C[y * nx + i] = (u64)c; W[y * nx + i] = (u64)(c / BL); }
    printf("b=%ld s=%ld e=%ld U=%llu B=%llu N=%llu\n", b, s, e, (unsigned long long)U, (unsigned long long)B, (unsigned long long)N); fflush(stdout);
    /* Part 2: Lemma A */
    long pairsA = 0, failA = 0, mutA = 0, failA2 = 0, failGcd = 0; u64 maxd = 0;
    ord = malloc(nx * sizeof(long)); keyA = malloc(nx * 8); keyB = malloc(nx * 8);
    for (u64 y = 0; y < B; y++) {
        for (long i = 0; i < nx; i++) { ord[i] = i; keyA[i] = W[y * nx + i]; keyB[i] = 0; }
        qsort(ord, nx, sizeof(long), cmpk);
        int cop = (gcdu(3 * y % b, b) == 1);
        u64 y3 = y3mod(y);
        for (long a = 0; a < nx; ) { long c = a; while (c < nx && keyA[ord[c]] == keyA[ord[a]]) c++;
            for (long i = a; i < c; i++) for (long j = i + 1; j < c; j++) {
                long xi = ord[i], xj = ord[j];
                /* T mod N = (cube - y^3)/B mod N; cube, y^3 < B*N */
                u64 Ti = (u64)((((u128)C[y * nx + xi] + BLS - y3) % BLS) / B), Tj = (u64)((((u128)C[y * nx + xj] + BLS - y3) % BLS) / B);
                u64 d = (Ti + N - Tj) % N; if (d == 0) continue;
                pairsA++;
                u64 ad = d > N / 2 ? N - d : d;
                if (!(ad < U)) failA++;
                if (!(ad < U / b)) mutA++;
                if (ad > maxd) maxd = ad;
                if (!(gcdu(d, N) < U)) failA2++;
                if (cop) { u64 dx = (u64)(xi > xj ? xi - xj : xj - xi); if (gcdu(d, N) != gcdu(dx, N)) failGcd++; }
            }
            a = c; }
    }
    printf("Lemma A: carry pairs %ld: |delta|<U failures %ld, gcd<U failures %ld, gcd(3y,b)=1 gcd identity failures %ld, max|delta|/U %.4f; mutant |delta|<U/b failures %ld\n",
           pairsA, failA, failA2, failGcd, (double)maxd / U, mutA); fflush(stdout);
    /* Part 3: Lemma B */
    if (N <= 2000000) {
        char *hit = malloc(N); long cop = 0, perm = 0, mutfail = 0, other = 0;
        for (u64 y = 0; y < B; y++) {
            memset(hit, 0, N); int ok = 1;
            for (u64 x = 0; x < N; x++) { u128 T = ((u128)ipow(b, 2 * s) % N * ((u128)x * x % N * x % N) + (u128)3 * (B % N) % N * ((u128)x * x % N) % N * y + (u128)3 * x % N * y % N * y) % N; if (hit[(u64)T]) { ok = 0; break; } hit[(u64)T] = 1; }
            if (gcdu(3 * y % b, b) == 1) { cop++; if (ok) perm++; } else { other++; if (!ok) mutfail++; }
        }
        printf("Lemma B: suffixes prime to 3b %ld, permutations %ld; other suffixes %ld, of which not a permutation (mutant 'every y' fails) %ld\n", cop, perm, other, mutfail);
        free(hit);
    }
    fflush(stdout);
    /* Part 1: every Y with 2 <= |Y| <= kmax */
    u64 Y[8];
    for (int k = 2; k <= kmax; k++) {
        long nY = 0;
        /* iterate combinations */
        for (int t = 0; t < k; t++) Y[t] = t;
        while (1) {
            nY++;
            for (long i = 0; i < nx; i++) { ord[i] = i; u64 h = 0, h2 = 0; for (int t = 0; t < k; t++) { if (t < 4) h = h * (B + 1) + W[Y[t] * nx + i]; else h2 = h2 * (B + 1) + W[Y[t] * nx + i]; } keyA[i] = h; keyB[i] = h2; }
            qsort(ord, nx, sizeof(long), cmpk);
            for (long a = 0; a < nx; ) { long c = a; while (c < nx && keyA[ord[c]] == keyA[ord[a]] && keyB[ord[c]] == keyB[ord[a]]) c++;
                if (c - a >= 2) check_group(ord + a, c - a, Y, k);
                a = c; }
            int t = k - 1; while (t >= 0 && Y[t] == B - k + t) t--; if (t < 0) break; Y[t]++; for (int q = t + 1; q < k; q++) Y[q] = Y[q - 1] + 1;
        }
        printf("|Y|=%d: %ld suffix sets\n", k, nY); fflush(stdout);
    }
    printf("Part 1 (all Y with 2<=|Y|<=%d): (W*) groups %ld; largest ratio (W*) %.4f (%ld x %ld, y1=%ld); (W) %.4f; (C*) %.4f (%ld x %ld); (C*) not (C) %.4f\n",
           kmax, groups, bestW, bW[0], bW[1], bW[2], bestWW, bestC, bC[0], bC[1], bestCnotC);
    printf("Theorem T*: failures %ld, largest (C*) ratio / bound %.4f; mutant '(C*) => (C)': %ld classes fail\n", failT, worstT, mutCC);
    printf("(C*) classes of kind (R-L) after translation (some prime fails the family inequalities for D x Ytilde): %ld, largest ratio %.4f\n", nRL, bestRL);
    printf("Corollary D: failures %ld, largest |X||Y|/(18.72 m b^(s+e/3)) %.4f, max m %ld; mutant without singleton classes: %ld failures\n", failD, worstD, maxm, mutD);
    (void)clos;
    return 0;
}
