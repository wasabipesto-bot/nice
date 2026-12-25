/* Lemma R of W3/C4-M3.md, exhaustive (my own program).  For p, E with p^E <= 4096, every c' = 0 (mod p) in [0, p^E),
 * every u in a set of units (u = 1, 2-or-3, p^E - 1, and all units when p^E <= 256), every r: the number of units w mod p^E
 * with u w (w + c') = r (mod p^E).  Claim: <= 2 (p odd), <= 4 (p = 2, if 4 | c' or E <= 2).  Reported: the maximum, with
 * and without the p = 2 proviso; mutants: bound 1 (p odd), 2 (p = 2). */
#include <stdio.h>
#include <stdlib.h>
int main(void) {
    int ps[] = {2, 3, 5, 7, 11, 13};
    for (int ip = 0; ip < 6; ip++) {
        int p = ps[ip];
        for (int E = 1; ; E++) {
            long M = 1; for (int i = 0; i < E; i++) M *= p; if (M > 4096) break;
            int *cnt = malloc(sizeof(int) * M);
            int maxP = 0, maxNoP = 0; long mutfail = 0, cases = 0;
            int us[600]; int nu = 0;
            if (M <= 256) { for (long u = 1; u < M; u++) if (u % p) us[nu++] = (int)u; }
            else { us[nu++] = 1; us[nu++] = (p == 2 ? 3 : 2); us[nu++] = (int)(M - 1); }
            for (int iu = 0; iu < nu; iu++) for (long cp = 0; cp < M; cp += p) {
                for (long r = 0; r < M; r++) cnt[r] = 0;
                for (long w = 1; w < M; w++) { if (w % p == 0) continue; long r = (long)((__int128)us[iu] * w % M * ((w + cp) % M) % M); cnt[r]++; }
                int mx = 0; for (long r = 0; r < M; r++) if (cnt[r] > mx) mx = cnt[r];
                int prov = (p != 2) || (cp % 4 == 0) || (E <= 2);
                cases++;
                if (prov) { if (mx > maxP) maxP = mx; if (mx > (p == 2 ? 2 : 1)) mutfail++; } else if (mx > maxNoP) maxNoP = mx;
            }
            printf("p=%d E=%d: (u, c') cases %ld; max solutions with the proviso %d (claim %d); without it (p = 2, c' = 2 mod 4, E >= 3) %d; mutant bound %d fails in %ld cases\n",
                   p, E, cases, maxP, p == 2 ? 4 : 2, maxNoP, p == 2 ? 2 : 1, mutfail);
            free(cnt);
        }
    }
    return 0;
}
