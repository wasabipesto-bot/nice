/* f3.c (referee of W3/C4-M10.md; my own program from the pinned definitions, e = 1).
 * Usage: f3 F b s      Theorem F3 from the windows: group all valid x by (w(x, B/3), w(x, 2B/3)); the largest group meeting
 *                      >= 2 fibres against 2^l (b-1) B/(3b); its fibres, classes mod b and mod 3b, and its full column set
 *                      Y(X) (scan of all y < B).  If B >= 27b also part (d) on EVERY group: one class mod 3^(a+1); at each
 *                      p^e || m at most two classes mod p^e, and two only as {r, -1-r} with 3r+1 a primitive cube root mod
 *                      p^e; size <= 2^l (b-1) B/(3b).  Mutant: one class mod 3^(a+2).
 *        f3 T b s t    Lemma T on every valid x and every k in [0, t): w(x, kB/t) = floor(B R/M), R = (tx+k)^3 mod M, M = t^3 b;
 *                      if B >= M, equal windows imply equal R (per column).  Mutant: M replaced by t^2 b.
 *        f3 Q b s t    Lemma T3 (B >= t^3 b): every triple of columns k_i B/t, 1 <= k1 < k2 < k3 < t, every group of prefixes
 *                      with three equal windows: t^2 b | 3 Pi (x - x0).  Mutants: t^3 b | 3 Pi (x - x0); t^2 b | Pi (x - x0).
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 b, s, B, U, N, nx;
static u64 W(u64 x, u64 y) { u128 n = (u128)x * B + y; return (u64)((n * n * n / N) % B); }
static u64 *key; static int cmp(const void *a, const void *c) { u64 p = key[*(const u64 *)a], q = key[*(const u64 *)c]; return p < q ? -1 : (p > q ? 1 : 0); }
static long kapf(u64 x) { return (long)((u128)x * x % b * x % b); }
int main(int argc, char **argv) {
    char mode = argv[1][0]; b = atol(argv[2]); s = atol(argv[3]); B = 1; for (u64 i = 0; i < s; i++) B *= b; U = b * B; N = U * B; nx = U - B;
    if (mode == 'F') {
        long a = 0; u64 m = b; while (m % 3 == 0) { m /= 3; a++; } long pf[16], pe[16], np = 0, l = 0; { u64 n = m; for (u64 p = 2; p * p <= n; p++) if (n % p == 0) { long q = 1; while (n % p == 0) { n /= p; q *= p; } pf[np] = p; pe[np++] = q; if (p % 3 == 1) l++; } if (n > 1) { pf[np] = n; pe[np++] = n; if (n % 3 == 1) l++; } }
        u64 a1 = 1; for (long i = 0; i <= a; i++) a1 *= 3; /* 3^(a+1) */
        double formula = (double)(1L << l) * (b - 1) * B / (3.0 * b);
        key = malloc(sizeof(u64) * nx); u64 *ord = malloc(sizeof(u64) * nx);
        for (u64 i = 0; i < nx; i++) { key[i] = W(B + i, B / 3) * B + W(B + i, 2 * B / 3); ord[i] = i; }
        qsort(ord, nx, sizeof(u64), cmp);
        int dcheck = B >= 27 * b; long dviol = 0, dmut = 0, groups = 0, maxall = 0; long best = 0, bsa = 0; char *fk = calloc(b, 1);
        for (u64 g = 0; g < nx;) { u64 e = g; while (e < nx && key[ord[e]] == key[ord[g]]) e++; long sz = e - g; groups++; if (sz > maxall) maxall = sz;
            int nf = 0; for (u64 q = g; q < e; q++) { long k = kapf(B + ord[q]); if (!fk[k]) { fk[k] = 1; nf++; } } for (u64 q = g; q < e; q++) fk[kapf(B + ord[q])] = 0;
            if (nf >= 2 && sz > best) { best = sz; bsa = g; }
            if (dcheck) { u64 x0 = B + ord[g]; int bad = 0, mbad = 0;
                if (sz > formula + 1e-9) bad = 1;
                for (u64 q = g; q < e; q++) { u64 x = B + ord[q]; u64 dd = x > x0 ? x - x0 : x0 - x; if (dd % a1) bad = 1; if (dd % (a1 * 3)) mbad = 1;
                    for (long i = 0; i < np; i++) { u64 P = pe[i]; u64 r0 = x0 % P, r = x % P; if (r == r0) continue; u64 alt = (2 * P - 1 - r0) % P; /* -1 - r0 */
                        u64 u0 = (3 * r0 + 1) % P; int prim = ((u128)u0 * u0 + u0 + 1) % P == 0; if (!(r == alt && prim)) bad = 1; } }
                if (bad) dviol++; if (mbad) dmut++; }
            g = e; }
        /* the best group: fibres, classes, full Y */
        long nf = 0, ncb = 0, nc3 = 0, yc = 0; char *c1 = calloc(b, 1), *c3 = calloc(3 * b, 1); memset(fk, 0, b);
        for (long q = 0; q < best; q++) { u64 x = B + ord[bsa + q]; long k = kapf(x); if (!fk[k]) { fk[k] = 1; nf++; } if (!c1[x % b]) { c1[x % b] = 1; ncb++; } if (!c3[x % (3 * b)]) { c3[x % (3 * b)] = 1; nc3++; } }
        if (best) for (u64 y = 0; y < B; y++) { u64 w0 = W(B + ord[bsa], y); int ok = 1; for (long q = 1; q < best; q++) if (W(B + ord[bsa + q], y) != w0) { ok = 0; break; } if (ok) yc++; }
        printf("F b=%lu s=%lu (a=%ld, l=%ld): groups %ld (largest any %ld); largest two-fibre group %ld vs formula 2^l(b-1)B/(3b) = %.1f; fibres %ld, classes mod b %ld, mod 3b %ld; |Y(X)| = %ld; |X||Y| = %.4f b^s = %.4f b^(s+1/3); part (d) %s: violations %ld, mutant 'one class mod 3^(a+2)' fails %ld groups\n",
               (unsigned long)b, (unsigned long)s, a, l, groups, maxall, best, formula, nf, ncb, nc3, yc, best * 2.0 / B, best * 2.0 / pow(b, s + 1.0 / 3), dcheck ? "(B >= 27b)" : "(not applicable, B < 27b)", dviol, dmut);
        return 0;
    }
    u64 t = atol(argv[4]); u64 M = t * t * t * b;
    if (mode == 'T') {
        long cases = 0, fail = 0, conv = 0, mut = 0; u64 M2 = t * t * b; int dc = B >= M; u64 *map = dc ? malloc(sizeof(u64) * B) : NULL;
        for (u64 k = 0; k < t; k++) { u64 y = k * (B / t); if (dc) for (u64 i = 0; i < B; i++) map[i] = ~0ULL;
            for (u64 x = B; x < U; x++) { u64 w = W(x, y); u128 u = (u128)t * x + k; u64 R = (u64)(u * u % M * u % M); u64 f = (u64)((u128)B * R / M); cases++; if (f != w) fail++;
                u64 R2 = (u64)(u * u % M2 * u % M2); if ((u64)((u128)B * R2 / M2) != w) mut++;
                if (dc) { if (map[w] == ~0ULL) map[w] = R; else if (map[w] != R) conv++; } } }
        printf("T b=%lu s=%lu t=%lu (M = %lu, B %s M): cases %ld, Lemma T failures %ld; converse (equal windows => equal R) failures %s%ld; mutant modulus t^2 b fails %ld\n",
               (unsigned long)b, (unsigned long)s, (unsigned long)t, (unsigned long)M, dc ? ">=" : "<", cases, fail, dc ? "" : "(n/a) ", conv, mut);
        return 0;
    }
    if (mode == 'Q') {
        if (B < M) { printf("Q: B < t^3 b, not applicable\n"); return 0; }
        u64 **w = malloc(sizeof(u64 *) * t); for (u64 k = 1; k < t; k++) { w[k] = malloc(sizeof(u64) * nx); for (u64 i = 0; i < nx; i++) w[k][i] = W(B + i, k * (B / t)); }
        key = malloc(sizeof(u64) * nx); u64 *ord = malloc(sizeof(u64) * nx); long pairs = 0, fail = 0, m1 = 0, m2 = 0, mf = 0, triples = 0; u64 L2 = t * t * b, L3 = t * t * t * b;
        for (u64 k1 = 1; k1 < t; k1++) for (u64 k2 = k1 + 1; k2 < t; k2++) for (u64 k3 = k2 + 1; k3 < t; k3++) { triples++;
            u64 Pi = (k2 - k1) * (k3 - k2) * (k3 - k1);
            for (u64 i = 0; i < nx; i++) { key[i] = ((u64)w[k1][i] * B + w[k2][i]) * B + w[k3][i]; ord[i] = i; }
            qsort(ord, nx, sizeof(u64), cmp);
            for (u64 g = 0; g < nx;) { u64 e = g; while (e < nx && key[ord[e]] == key[ord[g]]) e++; long k0 = kapf(B + ord[g]); int multi = 0;
                for (u64 q = g + 1; q < e; q++) { u64 d = ord[q] > ord[g] ? ord[q] - ord[g] : ord[g] - ord[q]; pairs++;
                    if ((u128)3 * Pi * d % L2) fail++; if ((u128)3 * Pi * d % L3) m1++; if ((u128)Pi * d % L2) m2++; if (kapf(B + ord[q]) != k0) multi = 1; }
                if (multi) mf++; g = e; } }
        printf("Q b=%lu s=%lu t=%lu: triples of columns %ld, pairs %ld, Lemma T3 failures %ld; mutant t^3 b fails %ld; mutant without the 3 fails %ld; groups meeting two fibres %ld\n",
               (unsigned long)b, (unsigned long)s, (unsigned long)t, triples, pairs, fail, m1, m2, mf);
        return 0;
    }
    return 1;
}
