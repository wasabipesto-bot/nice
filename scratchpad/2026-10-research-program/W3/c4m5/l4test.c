/* l4test.c (C4-M5): Lemma L4 (four prefixes), any (b, s, e).  Usage: l4test b s e
   For every y and every 4-set x1 < x2 < x3 < x4 of valid prefixes with equal windows at y:
   V = prod_{i<j}(xj - xi), c_i = V / prod_{j != i}(x_i - x_j) (integers), delta = gcd(c_i), M+ = sum_{c_i > 0} c_i/delta.
   Claim: if M+ * b^e <= B then z := sum (c_i/delta) H_y(x_i) = 0 and b^e | V/delta.   (H = lift of Lemma 0 of W3/C4-M.md.)
   Also: z == B^2 V/delta (mod N) and |z| < M+ * U for every 4-set (no condition).
   Mutant: the conclusion for 4-sets with M+ * b^e <= b * B (looser condition). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef __int128 i128; typedef unsigned __int128 u128; typedef int64_t i64; typedef uint64_t u64;
static i64 gcdi(i64 a, i64 b) { if (a < 0) a = -a; if (b < 0) b = -b; while (b) { i64 t = a % b; a = b; b = t; } return a; }
int main(int argc, char **argv) {
    i64 b = atoi(argv[1]); int s = atoi(argv[2]), e = atoi(argv[3]);
    i64 B = 1; for (int i = 0; i < s; i++) B *= b; i64 be = 1; for (int i = 0; i < e; i++) be *= b;
    i64 U = B * be; i128 N = (i128)B * U; i128 PW = N * B; i64 X0 = U / b, NX = U - X0;
    long tuples = 0, cond = 0, failz = 0, failV = 0, failcong = 0, mutcond = 0, mutfail = 0;
    i64 *xs = malloc(sizeof(i64) * NX); i128 *Hs = malloc(sizeof(i128) * NX); i64 *wv = malloc(sizeof(i64) * NX);
    i64 *ord = malloc(sizeof(i64) * NX);
    for (i64 y = 0; y < B; y++) {
        i128 y3 = (i128)y * y * y;
        for (i64 i = 0; i < NX; i++) { i128 n = (i128)(X0 + i) * B + y; i128 Z = ((n * n) % PW) * n % PW; wv[i] = (i64)(Z / N); Hs[i] = (Z - y3) / B; }
        /* group by window: counting sort */
        i64 *cnt = calloc(B + 1, sizeof(i64)); for (i64 i = 0; i < NX; i++) cnt[wv[i] + 1]++;
        for (i64 v = 0; v < B; v++) cnt[v + 1] += cnt[v];
        i64 *pos = malloc(sizeof(i64) * (B + 1)); memcpy(pos, cnt, sizeof(i64) * (B + 1));
        for (i64 i = 0; i < NX; i++) ord[pos[wv[i]]++] = i;
        for (i64 v = 0; v < B; v++) {
            i64 lo = cnt[v], hi = cnt[v + 1];
            for (i64 a = lo; a < hi; a++) for (i64 bb = a + 1; bb < hi; bb++) for (i64 c = bb + 1; c < hi; c++) for (i64 d = c + 1; d < hi; d++) {
                i64 id[4] = { ord[a], ord[bb], ord[c], ord[d] };   /* already increasing x since ord is increasing within a window */
                i64 x[4]; i128 H[4]; for (int k = 0; k < 4; k++) { x[k] = X0 + id[k]; H[k] = Hs[id[k]]; }
                i128 V = 1; for (int i = 0; i < 4; i++) for (int j = i + 1; j < 4; j++) V *= (x[j] - x[i]);
                i128 cc[4]; i64 del = 0;
                for (int i = 0; i < 4; i++) { i128 den = 1; for (int j = 0; j < 4; j++) if (j != i) den *= (x[i] - x[j]); cc[i] = V / den; del = gcdi(del, (i64)cc[i]); }
                i128 Mp = 0, z = 0; for (int i = 0; i < 4; i++) { cc[i] /= del; if (cc[i] > 0) Mp += cc[i]; z += cc[i] * H[i]; }
                i128 Vd = V / del;
                tuples++;
                i128 r = (z - (i128)B * B * Vd) % N; if (r < 0) r += N;
                if (r != 0 || !((z < 0 ? -z : z) < Mp * U)) failcong++;
                int ok = (z == 0) && (Vd % be == 0);
                if (Mp * be <= B) { cond++; if (z != 0) failz++; if (Vd % be) failV++; }
                else if (Mp * be <= (i128)b * B) { mutcond++; if (!ok) mutfail++; }
            }
        }
        free(cnt); free(pos);
    }
    printf("b=%lld s=%d e=%d: 4-sets with equal windows %ld; congruence/bound failures %ld; with M+ b^e <= B: %ld, failures z=0: %ld, b^e | V/delta: %ld; mutant (M+ b^e <= bB): %ld sets, failing %ld\n",
           (long long)b, s, e, tuples, failcong, cond, failz, failV, mutcond, mutfail);
    return 0;
}
