/* Independent brute force for AUD2/BRUTE (shares no code with the nice repository).
 *
 * For every n in [lo, hi) at base b (b <= 128), with exact base-b schoolbook arithmetic:
 *   A:  n^2 (n + 1) == b (b - 1) / 2  (mod b - 1)      (digit-sum condition of a nice number)
 *   B_{L,J}: n in A and the lowest L digits of n^2, the lowest L digits of n^3, the highest J2 digits of n^2 and the
 *       highest J3 digits of n^3 are 2L + J2 + J3 pairwise distinct digits.
 * Two lists at once: L = L1 (B1) and L = L2 (B2), the same J2, J3.
 *
 * Usage: brute <b> <lo> <hi> <L1> <L2> <J2> <J3> <out> [table]
 * With [table] (one line "j2 j3" per block of b^4 consecutive n, from the block of lo, i.e. per value of n div b^4),
 * J2 and J3 are taken per block from the table instead (the exact count of certified top digits, see blocks.py).
 * Output: one line per n in B1: "n inB2"; a trailer line "# A <count> lowL1 <count> B1 <count> B2 <count>".
 *
 * n is kept as its base-b digits (incremented with carry), its residue mod b - 1 incrementally; n^2 and n^3 are
 * computed digit by digit (truncated to the low L2 digits first; in full only for n that pass the low test).
 */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef unsigned __int128 u128;
#define MAXD 96

static u128 parse(const char *s) {
    u128 x = 0;
    for (; *s; s++) {
        if (*s < '0' || *s > '9') { fprintf(stderr, "bad number\n"); exit(2); }
        x = x * 10 + (u128)(*s - '0');
    }
    return x;
}

static void print128(FILE *f, u128 x) {
    char buf[64];
    int i = 63;
    buf[i] = 0;
    if (x == 0) buf[--i] = '0';
    while (x) { buf[--i] = (char)('0' + (int)(x % 10)); x /= 10; }
    fputs(buf + i, f);
}

/* r[0..nr) = low nr digits of x[0..nx) * y[0..ny) in base b (exact, truncated); returns the length without leading
 * zeros (or nr if truncated). */
static int mul(const uint32_t *x, int nx, const uint32_t *y, int ny, uint32_t *r, int nr, uint32_t b) {
    uint64_t acc[2 * MAXD];
    int full = nx + ny;
    int lim = full < nr ? full : nr;
    memset(acc, 0, sizeof(acc));
    for (int i = 0; i < nx && i < lim; i++)
        for (int j = 0; j < ny && i + j < lim; j++) acc[i + j] += (uint64_t)x[i] * y[j];
    uint64_t carry = 0;
    for (int k = 0; k < lim; k++) {
        uint64_t v = acc[k] + carry;
        r[k] = (uint32_t)(v % b);
        carry = v / b;
    }
    int len = lim;
    if (lim < nr) {
        /* full product: carry must be zero by size */
        if (carry) { fprintf(stderr, "carry overflow\n"); exit(3); }
        while (len > 0 && r[len - 1] == 0) len--;
        for (int k = len; k < nr; k++) r[k] = 0;
    }
    return len;
}

int main(int argc, char **argv) {
    if (argc != 9 && argc != 10) {
        fprintf(stderr, "usage: brute b lo hi L1 L2 J2 J3 out\n");
        return 2;
    }
    uint32_t b = (uint32_t)atoi(argv[1]);
    u128 lo = parse(argv[2]), hi = parse(argv[3]);
    int L1 = atoi(argv[4]), L2 = atoi(argv[5]), J2 = atoi(argv[6]), J3 = atoi(argv[7]);
    if (L1 > L2) { fprintf(stderr, "need L1 <= L2\n"); return 2; }
    FILE *out = fopen(argv[8], "w");
    if (!out) { perror("open"); return 2; }
    int *tj2 = NULL, *tj3 = NULL, ntab = 0;
    if (argc == 10) {
        FILE *tf = fopen(argv[9], "r");
        if (!tf) { perror("table"); return 2; }
        tj2 = malloc(sizeof(int) * 4096); tj3 = malloc(sizeof(int) * 4096);
        while (ntab < 4096 && fscanf(tf, "%d %d", &tj2[ntab], &tj3[ntab]) == 2) ntab++;
        fclose(tf);
    }
    int blk = 0; /* index of n's block (n div b^4) from lo's */
    uint32_t m = b - 1;
    uint32_t target = (uint32_t)(((uint64_t)b * (b - 1) / 2) % m);
    int ok_res[256];
    for (uint32_t r = 0; r < m; r++) ok_res[r] = ((uint64_t)r * r % m * ((r + 1) % m) % m) == target;

    uint32_t nd[MAXD];
    int nlen = 0;
    {
        u128 x = lo;
        memset(nd, 0, sizeof(nd));
        while (x) { nd[nlen++] = (uint32_t)(x % b); x /= b; }
    }
    uint32_t res = (uint32_t)(lo % m);
    uint64_t cA = 0, cLow = 0, cB1 = 0, cB2 = 0;
    uint32_t s[MAXD * 2], c[MAXD * 3], sf[MAXD * 2], cf[MAXD * 3];
    for (u128 n = lo; n < hi; n++) {
        if (tj2) {
            if (blk >= ntab) { fprintf(stderr, "table too short\n"); return 6; }
            J2 = tj2[blk]; J3 = tj3[blk];
        }
        if (ok_res[res]) {
            cA++;
            /* low L2 digits of n^2 and n^3 */
            mul(nd, nlen, nd, nlen, s, L2, b);
            mul(s, L2, nd, nlen, c, L2, b);
            uint8_t seen[256];
            memset(seen, 0, b);
            int good1 = 1, good2 = 1;
            /* positions 0..L1-1 first, then L1..L2-1 */
            for (int p = 0; p < L2 && good2; p++) {
                uint32_t d2 = s[p], d3 = c[p];
                if (seen[d2]) { good2 = 0; if (p < L1) good1 = 0; break; }
                seen[d2] = 1;
                if (seen[d3]) { good2 = 0; if (p < L1) good1 = 0; break; }
                seen[d3] = 1;
            }
            if (good1) {
                cLow++;
                /* full n^2, n^3; highest J2 / J3 digits, against the low L1 (B1) and low L2 (B2) */
                int l2 = mul(nd, nlen, nd, nlen, sf, 2 * MAXD, b);
                int l3 = mul(sf, l2, nd, nlen, cf, 3 * MAXD, b);
                if (l2 < L2 + J2 || l3 < L2 + J3) { fprintf(stderr, "overlap of low and high digits\n"); return 4; }
                for (int p = 0; p < L2; p++)
                    if (sf[p] != s[p] || cf[p] != c[p]) { fprintf(stderr, "low digits mismatch\n"); return 5; }
                uint8_t s1[256];
                memset(s1, 0, b);
                int ok1 = 1;
                for (int p = 0; p < L1; p++) { s1[s[p]] = 1; s1[c[p]] = 1; }
                for (int p = l2 - J2; p < l2 && ok1; p++) { if (s1[sf[p]]) ok1 = 0; s1[sf[p]] = 1; }
                for (int p = l3 - J3; p < l3 && ok1; p++) { if (s1[cf[p]]) ok1 = 0; s1[cf[p]] = 1; }
                if (ok1) {
                    int ok2 = good2;
                    if (ok2) {
                        uint8_t s2[256];
                        memset(s2, 0, b);
                        for (int p = 0; p < L2; p++) { s2[s[p]] = 1; s2[c[p]] = 1; }
                        for (int p = l2 - J2; p < l2 && ok2; p++) { if (s2[sf[p]]) ok2 = 0; s2[sf[p]] = 1; }
                        for (int p = l3 - J3; p < l3 && ok2; p++) { if (s2[cf[p]]) ok2 = 0; s2[cf[p]] = 1; }
                    }
                    cB1++;
                    cB2 += ok2;
                    print128(out, n);
                    fprintf(out, " %d\n", ok2);
                }
            }
        }
        /* n += 1 */
        int i = 0;
        while (1) {
            if (i == nlen) { nd[nlen++] = 1; break; }
            if (++nd[i] < b) break;
            nd[i++] = 0;
        }
        if (i >= 4) blk++; /* digits 0..3 rolled over: next block */
        if (++res == m) res = 0;
    }
    fprintf(out, "# A %llu lowL1 %llu B1 %llu B2 %llu\n", (unsigned long long)cA, (unsigned long long)cLow,
            (unsigned long long)cB1, (unsigned long long)cB2);
    fclose(out);
    printf("A %llu lowL1 %llu B1 %llu B2 %llu\n", (unsigned long long)cA, (unsigned long long)cLow,
           (unsigned long long)cB1, (unsigned long long)cB2);
    return 0;
}
