/* digits.c: base-2^k digit extraction and window statistics for C6C probe.
 * Build: gcc -O2 -shared -fPIC -o libdigits.so digits.c
 * Input buffers are little-endian bytes of n^2 and n^3, padded by >= 8 zero bytes.
 * out[0]=cov, out[1]=distinct(square), out[2]=distinct(cube),
 * out[3..7]=distinct in windows W0..W4, out[8..17]=|Wi & Wj| for i<j in lexicographic order.
 * Windows: W0=sq[0,L) W1=sq[L,nsq) W2=cu[0,L) W3=cu[L,2L) W4=cu[2L,ncu). */
#include <stdint.h>
#include <string.h>

#define MAXW 4096 /* 2^18 bits */

static inline unsigned get_digit(const uint8_t *buf, long i, int k) {
    long bit = i * (long)k;
    long byte = bit >> 3;
    uint64_t w;
    memcpy(&w, buf + byte, 8);
    return (unsigned)((w >> (bit & 7)) & ((1u << k) - 1));
}

static int popc(const uint64_t *a, int nw) {
    int c = 0;
    for (int i = 0; i < nw; i++) c += __builtin_popcountll(a[i]);
    return c;
}

int analyze(const uint8_t *sq, long nsq, const uint8_t *cu, long ncu, int k, long L, int *out) {
    if (k < 1 || k > 18) return -1;
    int nw = ((1 << k) + 63) / 64;
    static uint64_t W[5][MAXW];
    for (int w = 0; w < 5; w++) memset(W[w], 0, nw * sizeof(uint64_t));
    long bnd[5][2] = {{0, L}, {L, nsq}, {0, L}, {L, 2 * L}, {2 * L, ncu}};
    for (int w = 0; w < 5; w++) {
        const uint8_t *buf = (w < 2) ? sq : cu;
        for (long i = bnd[w][0]; i < bnd[w][1]; i++) {
            unsigned d = get_digit(buf, i, k);
            W[w][d >> 6] |= 1ULL << (d & 63);
        }
    }
    static uint64_t S[MAXW], C[MAXW], A[MAXW];
    for (int i = 0; i < nw; i++) {
        S[i] = W[0][i] | W[1][i];
        C[i] = W[2][i] | W[3][i] | W[4][i];
        A[i] = S[i] | C[i];
    }
    out[0] = popc(A, nw);
    out[1] = popc(S, nw);
    out[2] = popc(C, nw);
    for (int w = 0; w < 5; w++) out[3 + w] = popc(W[w], nw);
    int p = 8;
    for (int i = 0; i < 5; i++)
        for (int j = i + 1; j < 5; j++) {
            int c = 0;
            for (int t = 0; t < nw; t++) c += __builtin_popcountll(W[i][t] & W[j][t]);
            out[p++] = c;
        }
    return 0;
}
