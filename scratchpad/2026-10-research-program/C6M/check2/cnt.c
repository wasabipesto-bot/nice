/* C6M check2 (independent checker, 2026-12-14): |S0 u C0| at clean positions from Lemma 2.1 ONLY:
 * digit of n^m at position (l+1)E-1-r is floor(b*W/p^m), W = G_l * b^r mod p^m (no carry rule, no digit formula).
 * Also: pre-carry repeats of y = floor(W/p^2) (cube), P_i = #{r : y_i(r) in S0'}, N_ij exactly, and the identity.
 * usage: cnt k p E Gsq1 Gsq0 Gc2 Gc1 Gc0        cc -O2 -o cnt cnt.c */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned __int128 u128;
static u128 parse(const char *s) { u128 x = 0; while (*s) x = x * 10 + (u128)(*s++ - '0'); return x; }
static inline int getb(const uint64_t *m, uint64_t v) { return (m[v >> 6] >> (v & 63)) & 1; }
static inline void setb(uint64_t *m, uint64_t v) { m[v >> 6] |= (uint64_t)1 << (v & 63); }
static uint64_t pc(const uint64_t *m, uint64_t w) { uint64_t s = 0; for (uint64_t i = 0; i < w; i++) s += __builtin_popcountll(m[i]); return s; }
int main(int argc, char **argv) {
    if (argc != 9) { fprintf(stderr, "args\n"); return 2; }
    int k = atoi(argv[1]); uint64_t p = strtoull(argv[2], 0, 10), E = strtoull(argv[3], 0, 10);
    u128 Gs[2] = { parse(argv[5]), parse(argv[4]) };          /* index l: Gs[0] = G0, Gs[1] = G1 */
    u128 Gc[3] = { parse(argv[8]), parse(argv[7]), parse(argv[6]) };
    uint64_t b = p + 1; u128 p2 = (u128)p * p, p3 = p2 * p;
    uint64_t words = b / 64 + 2;
    uint64_t *Un = calloc(words, 8), *S0 = calloc(words, 8), *S0p = calloc(words, 8), *Yall = calloc(words, 8);
    uint64_t *Y0[3]; for (int j = 0; j < 3; j++) Y0[j] = calloc(words, 8);
    if (!Un || !S0 || !S0p || !Yall || !Y0[0] || !Y0[1] || !Y0[2]) { fprintf(stderr, "alloc\n"); return 3; }
    /* square: l = 1 (positions 2E-1-r), l = 0 (positions E-1-r), r = 0..E-8 */
    for (int l = 0; l < 2; l++) {
        u128 W = Gs[l] % p2;
        for (uint64_t r = 0; r + 8 <= E; r++) {
            uint64_t dig = (uint64_t)(((u128)b * W) / p2);
            setb(S0, dig); setb(Un, dig);
            W = ((u128)b * W) % p2;
        }
    }
    uint64_t nS0 = pc(S0, words);
    for (uint64_t v = 0; v < b; v++) if (getb(S0, v)) { setb(S0p, v); if (v) setb(S0p, v - 1); }
    uint64_t nS0p = pc(S0p, words);
    /* cube pass 1: strings i = 1 (l = 2), 2 (l = 1), 3 (l = 0); r = 0..E-12 */
    uint64_t nR = E - 11, rep = 0, Pi[3] = {0, 0, 0}, notS0[3] = {0, 0, 0}, carries[3] = {0, 0, 0};
    for (int i = 1; i <= 3; i++) {
        u128 W = Gc[3 - i] % p3;
        for (uint64_t r = 0; r < nR; r++) {
            u128 bw = (u128)b * W;
            uint64_t dig = (uint64_t)(bw / p3);
            uint64_t y = (uint64_t)(W / p2);
            int c = (int)(dig - y);
            if (c != 0 && c != 1) { fprintf(stderr, "carry out of range\n"); return 4; }
            carries[i - 1] += c;
            setb(Un, dig);
            if (getb(Yall, y)) rep++; else setb(Yall, y);
            if (!c) setb(Y0[i - 1], y);
            if (getb(S0p, y)) Pi[i - 1]++;
            if (!getb(S0, dig)) notS0[i - 1]++;
            W = bw % p3;
        }
    }
    /* cube pass 2: N_ij = #{(r,s) : y_j(s) = y_i(r)+1, c_i(r) = 1, c_j(s) = 0, y_i(r)+1 not in S0} */
    uint64_t N[3][3]; memset(N, 0, sizeof N);
    for (int i = 1; i <= 3; i++) {
        u128 W = Gc[3 - i] % p3;
        for (uint64_t r = 0; r < nR; r++) {
            u128 bw = (u128)b * W;
            uint64_t dig = (uint64_t)(bw / p3), y = (uint64_t)(W / p2);
            if (dig == y + 1 && y + 1 < p && !getb(S0, y + 1))
                for (int j = 0; j < 3; j++) if (getb(Y0[j], y + 1)) N[i - 1][j]++;
            W = bw % p3;
        }
    }
    uint64_t D = pc(Un, words), C0minusS0 = D - nS0, sN = 0, sP = notS0[0] + notS0[1] + notS0[2];
    for (int i = 0; i < 3; i++) for (int j = 0; j < 3; j++) sN += N[i][j];
    printf("k=%d p=%llu E=%llu |S0|=%llu |S0'|=%llu cube positions=%llu pre-carry repeats=%llu\n", k,
           (unsigned long long)p, (unsigned long long)E, (unsigned long long)nS0, (unsigned long long)nS0p,
           (unsigned long long)(3 * nR), (unsigned long long)rep);
    printf("carries per string: %llu %llu %llu\n", (unsigned long long)carries[0], (unsigned long long)carries[1], (unsigned long long)carries[2]);
    printf("P_i = #{y_i in S0'}: %llu %llu %llu\n", (unsigned long long)Pi[0], (unsigned long long)Pi[1], (unsigned long long)Pi[2]);
    for (int i = 0; i < 3; i++) printf("N(%d,j) = %llu %llu %llu\n", i + 1, (unsigned long long)N[i][0], (unsigned long long)N[i][1], (unsigned long long)N[i][2]);
    printf("identity |C0\\S0| = sum #{delta notin S0} - sum N: %llu = %llu - %llu : %s\n", (unsigned long long)C0minusS0,
           (unsigned long long)sP, (unsigned long long)sN, (C0minusS0 == sP - sN) ? "yes" : "NO");
    printf("|S0 u C0| = %llu  3b/4 = %llu  ratio %.6f  4|S0uC0| >= 3b: %s\n", (unsigned long long)D,
           (unsigned long long)(3 * b / 4), (double)D / (double)b, (4 * D >= 3 * b) ? "YES" : "NO");
    return 0;
}
