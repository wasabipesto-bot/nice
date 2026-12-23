/* Second referee of P16: own count of the low block with one prescribed label.
   n uniform mod b^D. For each depth d <= D, label x, s in {0,1,2}: number of n such that the low d digits of
   n^2 and of n^3 (2d letters) contain x exactly s times and every other label at most once.
   Prints raw counts "d x c0 c1 c2"; analysis in lowcount_an.py. Written without reading lowpat.c. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
int main(int argc, char **argv) {
    if (argc < 3) return 1;
    uint64_t b = strtoull(argv[1], 0, 10); int D = atoi(argv[2]);
    uint64_t M = 1; for (int i = 0; i < D; i++) M *= b;            /* b^D <= 2^30 assumed */
    static uint64_t distinct[8], c1[8][128], c2[8][128];
    int cnt[128];
    for (uint64_t n = 0; n < M; n++) {
        uint64_t sq = n * n % M, cu = sq * n % M;                     /* < 2^60, no overflow for M <= 2^30 */
        for (uint64_t y = 0; y < b; y++) cnt[y] = 0;
        int dup = 0, two = -1, over = 0;
        uint64_t s = sq, c = cu;
        int used[16], nu = 0;
        for (int d = 1; d <= D; d++) {
            int a1 = (int)(s % b), a2 = (int)(c % b); s /= b; c /= b;
            int ls[2] = {a1, a2};
            for (int t = 0; t < 2; t++) {
                int y = ls[t];
                cnt[y]++;
                if (cnt[y] == 1) used[nu++] = y;
                else if (cnt[y] == 2) { dup++; two = y; }
                else over = 1;
            }
            if (over || dup > 1) break;                               /* no state counts at this or larger depth */
            if (dup == 0) { distinct[d]++; for (int i = 0; i < nu; i++) c1[d][used[i]]++; }
            else c2[d][two]++;
        }
    }
    for (int d = 1; d <= D; d++)
        for (uint64_t x = 0; x < b; x++)
            printf("%d %llu %llu %llu %llu\n", d, (unsigned long long)x,
                   (unsigned long long)(distinct[d] - c1[d][x]), (unsigned long long)c1[d][x],
                   (unsigned long long)c2[d][x]);
    printf("# b=%llu D=%d total=%llu\n", (unsigned long long)b, D, (unsigned long long)M);
    return 0;
}
