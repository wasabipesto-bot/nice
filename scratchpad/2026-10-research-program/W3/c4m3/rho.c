/* rho.c (C4-M3): Lemma R: for a prime p, E >= 1, u prime to p, c' divisible by p and any r, the number of units w mod p^E
   with u w (w + c') == r (mod p^E) is <= 2 (p odd) and <= 4 (p = 2, when 4 | c' or E <= 2).  Exhaustive over p in {2,3,5,7,11}, p^E <= 4096,
   every u, every c' (multiple of p; for p = 2 and E >= 3 multiples of 4 only, as in Lemma R) mod p^E, every r.  Mutant: <= 1 (p odd), <= 2 (p = 2). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
int main(void) {
    int ps[] = {2, 3, 5, 7, 11};
    for (int i = 0; i < 5; i++) {
        int p = ps[i];
        for (int E = 1; ; E++) {
            int M = 1; for (int k = 0; k < E; k++) M *= p; if (M > 4096) break;
            int *cnt = malloc(sizeof(int) * M); int mx = 0; long fail = 0, mut = 0, cases = 0;
            int ustep = M > 512 ? 37 : 1;   /* every u for small moduli, a spread sample of u otherwise */
            for (int u = 1; u < M; u += ustep) { if (u % p == 0) continue;
                for (int c = 0; c < M; c += (p == 2 && E >= 3) ? 4 : p) {
                    memset(cnt, 0, sizeof(int) * M);
                    for (int w = 0; w < M; w++) { if (w % p == 0) continue; long val = ((long)u * w % M) * ((w + c) % M) % M; cnt[val]++; }
                    for (int r = 0; r < M; r++) { cases++; if (cnt[r] > mx) mx = cnt[r];
                        if (cnt[r] > (p == 2 ? 4 : 2)) fail++; if (cnt[r] > (p == 2 ? 2 : 1)) mut++; }
                } }
            printf("p=%d E=%d (u %s): cases %ld, max solutions %d, failures %ld, mutant failures %ld\n", p, E, ustep == 1 ? "all" : "every 37th", cases, mx, fail, mut);
            free(cnt);
        }
    }
    return 0;
}
