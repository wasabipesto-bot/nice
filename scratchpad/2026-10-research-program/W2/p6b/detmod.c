/* detmod.c: modular linear algebra for the Part B certificates of W2/P6-TEMPLATES.md (section 7c).
 *
 * Mode "select p": reads k, m, then a k x m integer matrix (rows), then a permutation of 0..k-1 (an order);
 *   scans the rows in that order and keeps a row iff it is independent mod p of the rows kept so far;
 *   prints the number kept and their indices.  Used only to choose candidate subsets: nothing is concluded from it.
 * Mode "det": reads m, np, then np primes (each < 2^24), then an m x m integer matrix; prints det mod each prime
 *   (in 0..p-1).  The driver reconstructs the exact determinant by the Chinese remainder theorem with a product of
 *   primes exceeding twice the Hadamard bound.
 * Arithmetic: entries are kept as uint64 with lazy reduction.  With p < 2^24 every product of two reduced values is
 *   < 2^48, and an entry receives at most m <= 1023 such updates between reductions, so it stays below 2^58 < 2^64.
 * Build: cc -O3 -o detmod detmod.c
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>

static uint64_t powmod(uint64_t a, uint64_t e, uint64_t p) {
    uint64_t r = 1 % p;
    a %= p;
    while (e) {
        if (e & 1) r = r * a % p;
        a = a * a % p;
        e >>= 1;
    }
    return r;
}

static long long *readmat(int rows, int cols) {
    long long *a = malloc(sizeof(long long) * (size_t)rows * cols);
    for (long i = 0; i < (long)rows * cols; i++)
        if (scanf("%lld", &a[i]) != 1) { fprintf(stderr, "read error\n"); exit(2); }
    return a;
}

static uint64_t redu(long long x, uint64_t p) {
    long long r = x % (long long)p;
    return (uint64_t)(r < 0 ? r + (long long)p : r);
}

static uint64_t detp(const long long *a0, int m, uint64_t p, uint64_t *w) {
    for (long i = 0; i < (long)m * m; i++) w[i] = redu(a0[i], p);
    uint64_t det = 1;
    for (int k = 0; k < m; k++) {
        int piv = -1;
        for (int i = k; i < m; i++) {
            w[(long)i * m + k] %= p;
            if (w[(long)i * m + k]) { piv = i; break; }
        }
        if (piv < 0) return 0;
        if (piv != k) {
            for (int j = 0; j < m; j++) {
                uint64_t t = w[(long)k * m + j];
                w[(long)k * m + j] = w[(long)piv * m + j];
                w[(long)piv * m + j] = t;
            }
            det = (p - det) % p;
        }
        uint64_t *rk = w + (long)k * m;
        for (int j = k; j < m; j++) rk[j] %= p;
        det = det * rk[k] % p;
        uint64_t inv = powmod(rk[k], p - 2, p);
        for (int i = k + 1; i < m; i++) {
            uint64_t *ri = w + (long)i * m;
            uint64_t x = ri[k] % p;
            if (!x) continue;
            uint64_t f = (p - x * inv % p) % p;
            for (int j = k; j < m; j++) ri[j] += f * rk[j];
            /* lazy: ri[j] grows by < 2^48 per pivot; at most m pivots */
        }
    }
    return det;
}

int main(int argc, char **argv) {
    if (argc < 2) { fprintf(stderr, "usage: detmod select P | detmod det\n"); return 2; }
    if (!strcmp(argv[1], "det")) {
        int m, np;
        if (scanf("%d %d", &m, &np) != 2) return 2;
        uint64_t *pr = malloc(sizeof(uint64_t) * np);
        for (int i = 0; i < np; i++) {
            unsigned long long x;
            if (scanf("%llu", &x) != 1) return 2;
            if (x >= (1ULL << 24) || m > 1023) { fprintf(stderr, "prime or size out of range\n"); return 2; }
            pr[i] = x;
        }
        long long *a = readmat(m, m);
        uint64_t *w = malloc(sizeof(uint64_t) * (size_t)m * m);
        for (int i = 0; i < np; i++) printf("%llu\n", (unsigned long long)detp(a, m, pr[i], w));
        return 0;
    }
    if (!strcmp(argv[1], "select")) {
        uint64_t p = strtoull(argv[2], 0, 10);
        int k, m;
        if (scanf("%d %d", &k, &m) != 2) return 2;
        long long *a = readmat(k, m);
        int *ord = malloc(sizeof(int) * k);
        for (int i = 0; i < k; i++) if (scanf("%d", &ord[i]) != 1) return 2;
        uint64_t *basis = malloc(sizeof(uint64_t) * (size_t)m * m);
        int *pivcol = malloc(sizeof(int) * m);
        int *kept = malloc(sizeof(int) * m);
        int nb = 0;
        uint64_t *v = malloc(sizeof(uint64_t) * m);
        for (int s = 0; s < k && nb < m; s++) {
            int i = ord[s];
            for (int j = 0; j < m; j++) v[j] = redu(a[(long)i * m + j], p);
            for (int t = 0; t < nb; t++) {
                uint64_t x = v[pivcol[t]];
                if (!x) continue;
                uint64_t *bt = basis + (long)t * m;
                uint64_t f = (p - x) % p; /* basis rows are normalised: pivot 1 */
                for (int j = 0; j < m; j++) v[j] = (v[j] + f * bt[j]) % p;
            }
            int pc = -1;
            for (int j = 0; j < m; j++) if (v[j]) { pc = j; break; }
            if (pc < 0) continue;
            uint64_t inv = powmod(v[pc], p - 2, p);
            for (int j = 0; j < m; j++) basis[(long)nb * m + j] = v[j] * inv % p;
            pivcol[nb] = pc;
            kept[nb++] = i;
        }
        printf("%d\n", nb);
        for (int t = 0; t < nb; t++) printf("%d ", kept[t]);
        printf("\n");
        return 0;
    }
    return 2;
}
