/* grp.c (referee of W3/C4-M10.md): given columns y1..yq, group all valid x by their windows there; the largest group meeting
 * >= 2 fibres, its fibres, its smallest x, and its full column set Y(X).  Usage: grp b s y1 y2 ... */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 b, s, B, U, N, nx; static u64 W(u64 x, u64 y) { u128 n = (u128)x * B + y; return (u64)((n * n * n / N) % B); }
static u64 *key; static int cmp(const void *a, const void *c) { u64 p = key[*(const u64 *)a], q = key[*(const u64 *)c]; return p < q ? -1 : (p > q ? 1 : 0); }
int main(int argc, char **argv) {
    b = atol(argv[1]); s = atol(argv[2]); int q = argc - 3; u64 ys[16]; for (int i = 0; i < q; i++) ys[i] = atol(argv[3 + i]);
    B = 1; for (u64 i = 0; i < s; i++) B *= b; U = b * B; N = U * B; nx = U - B; key = malloc(sizeof(u64) * nx); u64 *ord = malloc(sizeof(u64) * nx);
    for (u64 i = 0; i < nx; i++) { u64 h = 1469598103934665603ULL; for (int j = 0; j < q; j++) { h ^= W(B + i, ys[j]); h *= 1099511628211ULL; } key[i] = h; ord[i] = i; }
    qsort(ord, nx, sizeof(u64), cmp); long best = 0, bs = 0; char *fk = calloc(b, 1);
    for (u64 g = 0; g < nx;) { u64 e = g; while (e < nx && key[ord[e]] == key[ord[g]]) e++; int nf = 0; for (u64 r = g; r < e; r++) { u64 x = B + ord[r]; long k = (long)((u128)x * x % b * x % b); if (!fk[k]) { fk[k] = 1; nf++; } } for (u64 r = g; r < e; r++) { u64 x = B + ord[r]; fk[(long)((u128)x * x % b * x % b)] = 0; }
        if (nf >= 2 && (long)(e - g) > best) { best = e - g; bs = g; } g = e; }
    /* verify windows exactly (hash) and full Y */
    int ok = 1; for (long r = 1; r < best; r++) for (int j = 0; j < q; j++) if (W(B + ord[bs + r], ys[j]) != W(B + ord[bs], ys[j])) ok = 0;
    long yc = 0; printf("grp b=%lu s=%lu Y={", (unsigned long)b, (unsigned long)s); for (int j = 0; j < q; j++) printf("%s%lu", j ? "," : "", (unsigned long)ys[j]);
    printf("}: largest two-fibre group %ld (exact check %s); Y(X) = {", best, ok ? "ok" : "FAILED");
    int f = 1; if (best) for (u64 y = 0; y < B; y++) { u64 w0 = W(B + ord[bs], y); int a = 1; for (long r = 1; r < best; r++) if (W(B + ord[bs + r], y) != w0) { a = 0; break; } if (a) { yc++; printf("%s%lu", f ? "" : ",", (unsigned long)y); f = 0; } }
    int nf = 0; for (long r = 0; r < best; r++) { u64 x = B + ord[bs + r]; long k = (long)((u128)x * x % b * x % b); if (!fk[k]) { fk[k] = 1; nf++; } }
    u64 mn = ~0ULL; for (long r = 0; r < best; r++) if (B + ord[bs + r] < mn) mn = B + ord[bs + r];
    printf("}; fibres %d, x1 = %lu, |X||Y(X)| = %.4f b^s\n", nf, (unsigned long)mn, best * (double)yc / B);
    return 0;
}
