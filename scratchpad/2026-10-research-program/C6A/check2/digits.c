/* Referee A (C6A check), 2026-12-14. Exact digits of n^2, n^3 for the C6A root via libgmp (prototypes declared
 * here, no header), base b = 2^k so a digit is a k-bit field. Compares, at every used position, the true digit with
 * (i) floor(b x / p^e), x = W_t b^r mod p^e computed by direct 128-bit iteration from the closed-form prefix
 * residues (Lemmas 2.2, 2.3), and (ii) the closed form of Lemma 4.1 / 4.3. Computes exact D, G = |S u C| and the
 * per-third injectivity counts. Usage: digits PARAMFILE  (from params.py). k <= 31. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <time.h>

typedef struct { int alloc; int size; uint64_t *d; } mpz;
void __gmpz_init(mpz *);
void __gmpz_import(mpz *, size_t, int, size_t, int, size_t, const void *);
void __gmpz_mul(mpz *, const mpz *, const mpz *);
size_t __gmpz_sizeinbase(const mpz *, int);

typedef unsigned __int128 u128;
static int K; static uint64_t P;
static long long L, M, S, E, V0, V2, V1C, A, C, Dd, H, Z, DS, J, O;
static u128 CSTAR;

static void add_at(uint64_t *lim, size_t nl, uint64_t bitoff, u128 v) {
    size_t i = bitoff / 64; unsigned sh = bitoff % 64;
    uint64_t parts[3];
    parts[0] = (uint64_t)(v << sh);
    parts[1] = sh ? (uint64_t)(v >> (64 - sh)) : (uint64_t)(v >> 64);
    parts[2] = sh ? (uint64_t)((v >> 64) >> (64 - sh)) : 0;
    uint64_t carry = 0;
    for (int q = 0; q < 3 || carry; q++) {
        if (i + q >= nl) { fprintf(stderr, "overflow\n"); exit(1); }
        uint64_t add = (q < 3 ? parts[q] : 0);
        uint64_t old = lim[i + q];
        uint64_t s1 = old + add; uint64_t c1 = s1 < old;
        uint64_t s2 = s1 + carry; uint64_t c2 = s2 < s1;
        lim[i + q] = s2; carry = c1 + c2;
        if (q >= 2 && !carry) break;
    }
}

static inline uint64_t digit(const mpz *x, long long pos) {
    uint64_t bit = (uint64_t)pos * K; size_t i = bit / 64; unsigned sh = bit % 64;
    size_t n = (size_t)x->size;
    if (i >= n) return 0;
    u128 w = x->d[i];
    if (i + 1 < n) w |= ((u128)x->d[i + 1]) << 64;
    return (uint64_t)(w >> sh) & (((uint64_t)1 << K) - 1);
}

static uint8_t *bm_new(void) { uint8_t *b = calloc(((size_t)1 << K) / 8 + 8, 1); if (!b) exit(2); return b; }
static inline int bm_set(uint8_t *b, uint64_t v) { int was = (b[v >> 3] >> (v & 7)) & 1; b[v >> 3] |= 1 << (v & 7); return !was; }
static long long bm_count(uint8_t *b) { long long c = 0; size_t n = ((size_t)1 << K) / 8 + 8; for (size_t i = 0; i < n; i++) c += __builtin_popcount(b[i]); return c; }

static inline uint64_t modp(long long x) { long long r = x % (long long)P; return r < 0 ? r + P : r; }

int main(int argc, char **argv) {
    FILE *f = fopen(argv[1], "r");
    long long kk, pp;
    if (fscanf(f, "%lld %lld %lld %lld %lld %lld %lld %lld %lld %lld %lld %lld %lld %lld %lld %lld", &kk, &pp, &L, &M, &S, &E,
               &V0, &V2, &V1C, &A, &C, &Dd, &H, &Z, &DS, &J) != 16) return 3;
    unsigned long long cs; if (fscanf(f, "%llu %lld", &cs, &O) != 2) return 3;
    CSTAR = cs; K = kk; P = pp;
    uint64_t *coef = malloc((S + 1) * 8);
    for (long long i = 0; i <= S; i++) if (fscanf(f, "%llu", (unsigned long long *)&coef[i]) != 1) return 4;
    fclose(f);
    time_t t0 = time(0);
    /* build n */
    size_t nl = ((size_t)K * L) / 64 + 4;
    uint64_t *lim = calloc(nl, 8);
    for (long long i = 0; i < E; i++) add_at(lim, nl, (uint64_t)i * K, 1);       /* (b^E - 1)/p */
    for (long long i = 0; i <= S; i++) add_at(lim, nl, (uint64_t)(E - i * M) * K, coef[i]);
    add_at(lim, nl, (uint64_t)(L - 3) * K, CSTAR * (u128)P * P);
    mpz n, n2, n3; __gmpz_init(&n); __gmpz_init(&n2); __gmpz_init(&n3);
    __gmpz_import(&n, nl, -1, 8, 0, 0, lim); free(lim);
    __gmpz_mul(&n2, &n, &n);
    __gmpz_mul(&n3, &n2, &n);
    long long l1 = (__gmpz_sizeinbase(&n, 2) + K - 1) / K, l2 = (__gmpz_sizeinbase(&n2, 2) + K - 1) / K,
              l3 = (__gmpz_sizeinbase(&n3, 2) + K - 1) / K;
    printf("k=%d m=%lld s=%lld E=%lld L=%lld: len n=%lld (L? %d), len n^2=%lld, len n^3=%lld, sum=%lld, b=%llu, in I_b: %d  [%lds]\n",
           K, M, S, E, L, l1, l1 == L, l2, l3, l2 + l3, (unsigned long long)P + 1, (unsigned long long)(l2 + l3) == P + 1 && l1 == L,
           (long)(time(0) - t0));
    fflush(stdout);
    /* exact D */
    uint8_t *Dbm = bm_new();
    for (long long y = 0; y < l2; y++) bm_set(Dbm, digit(&n2, y));
    for (long long y = 0; y < l3; y++) bm_set(Dbm, digit(&n3, y));
    long long Dval = bm_count(Dbm);
    printf("exact D = %lld, D/b = %.6f, 4D >= 3b: %d  [%lds]\n", Dval, (double)Dval / (P + 1), 4 * Dval >= 3 * (long long)(P + 1),
           (long)(time(0) - t0));
    fflush(stdout);
    /* used rows */
    long long rho = O % M, rho2 = (2 * O) % M;
    char *ex[3], *exs[2];
    for (int a = 0; a < 3; a++) { ex[a] = calloc(M, 1); for (long long r = M - 9; r < M; r++) ex[a][r] = 1; }
    for (int a = 0; a < 2; a++) for (long long d = 0; d < 9; d++) ex[a][(((M - 1 - rho - d) % M) + M) % M] = 1;
    for (long long d = 0; d < 9; d++) ex[0][(((M - 1 - rho2 - d) % M) + M) % M] = 1;
    for (int h = 0; h < 2; h++) { exs[h] = calloc(M, 1); for (long long r = M - 6; r < M; r++) exs[h][r] = 1; }
    for (long long d = 0; d < 6; d++) exs[0][(((M - 1 - rho - d) % M) + M) % M] = 1;
    u128 p = P, p2 = p * p, p3 = p2 * p, b = p + 1;
    uint8_t *Gbm = bm_new(), *Cbm = bm_new(), *Sbm = bm_new();
    long long mism_direct = 0, mism_closed = 0, Npos[3] = {0, 0, 0}, Ydist[3] = {0, 0, 0}, Ddist[3] = {0, 0, 0};
    long long first_bad = -1;
    for (int a = 0; a < 3; a++) {
        uint8_t *Ybm = bm_new(), *Abm = bm_new();
        uint64_t u1 = (a == 1) ? P - 2 : 1, v1 = (a == 0) ? V0 : (a == 1) ? V1C : V2;
        long long w0 = (a == 0) ? A : (a == 1) ? Dd : C, lam = (a == 0) ? -2 : 1;
        for (long long i = 0; i < S; i++) {
            long long t = a * S + i;
            uint64_t w = modp(w0 + lam * i);
            u128 x = (u128)u1 + p * v1 + p2 * w;    /* W_t (Lemma 2.2) */
            for (long long r = 0; r < M; r++) {
                u128 bx = x * b;                     /* x = W_t b^r mod p^3 */
                uint64_t dg = (uint64_t)(bx / p3);
                if (!ex[a][r]) {
                    long long y = 3 * E - t * M - 1 - r;
                    uint64_t tru = digit(&n3, y);
                    if (tru != dg) { mism_direct++; if (first_bad < 0) first_bad = y; }
                    /* closed form, Lemma 4.1 */
                    long long Cr = r * (r - 1) / 2;
                    uint64_t X2, th;
                    if (a == 1) { X2 = modp((long long)((Dd + i) % (long long)P) + (long long)(((u128)r * (V1C + 1)) % p) - (long long)((2 * (u128)Cr) % p));
                                  th = P - V1C + 2 * r - 1; }
                    else { uint64_t v = (a == 0) ? V0 : V2;
                           X2 = modp((long long)modp(w0 + lam * i) + (long long)(((u128)r * v) % p) + (long long)(Cr % (long long)P));
                           th = P - v - r; }
                    uint64_t cf = X2 + (X2 >= th);
                    if (cf != dg) mism_closed++;
                    Npos[a]++; Ydist[a] += bm_set(Ybm, X2); Ddist[a] += bm_set(Abm, dg);
                    bm_set(Gbm, dg); bm_set(Cbm, dg);
                }
                x = bx % p3;
            }
        }
        free(Ybm); free(Abm);
    }
    printf("cube: used positions %lld/%lld/%lld; mismatches true vs floor(bx/p^3): %lld (first at %lld); closed form vs direct: %lld\n",
           Npos[0], Npos[1], Npos[2], mism_direct, first_bad, mism_closed);
    for (int a = 0; a < 3; a++) printf("  third %d: distinct pre-carry %lld (injective %d), distinct digits %lld\n", a, Ydist[a], Ydist[a] == Npos[a], Ddist[a]);
    fflush(stdout);
    long long smis = 0, sclosed = 0, Ns = 0, Sd = 0;
    long long st = (long long)(((u128)M + 2 * (u128)J * P) / 3 % p);
    long long y10 = modp(2 * Z % (long long)P + (long long)(((u128)(S - 1) * st) % p) + M - 1);
    for (int hh = 0; hh < 2; hh++) {
        for (long long i = 0; i < S; i++) {
            long long t = hh * S + i;
            uint64_t yv = hh == 0 ? modp(2 * H % (long long)P + (long long)(((u128)i * st) % p)) : modp(y10 - (long long)(((u128)i * st) % p));
            u128 x = (hh == 0 ? 1 : (u128)P - 1) + p * yv;    /* W'_t (Lemma 2.3) */
            for (long long r = 0; r < M; r++) {
                u128 bx = x * b;
                uint64_t dg = (uint64_t)(bx / p2);
                uint64_t X1 = (uint64_t)((x / p) % p);
                if (!exs[hh][r] && !(hh == 1 && X1 == 0)) {
                    long long y = 2 * E - t * M - 1 - r;
                    uint64_t tru = digit(&n2, y);
                    if (tru != dg) smis++;
                    uint64_t X1c = hh == 0 ? (yv + r) % P : modp((long long)yv - r);
                    uint64_t cf = hh == 0 ? (X1c == P - 1 ? P : X1c) : X1c + 1;
                    if (cf != dg) sclosed++;
                    Ns++; Sd += bm_set(Sbm, dg); bm_set(Gbm, dg);
                }
                x = bx % p2;
            }
        }
    }
    long long Gv = bm_count(Gbm), Cv = bm_count(Cbm), Sv = bm_count(Sbm);
    printf("square: used %lld, distinct %lld (injective %d); mismatches true vs floor(bx/p^2): %lld; closed form vs direct: %lld\n",
           Ns, Sd, Sd == Ns, smis, sclosed);
    long long thr = 3 * (long long)(P + 1);
    printf("G = %lld (G/b = %.6f), |C| = %lld, |S| = %lld, |S n C| = %lld, 4G >= 3b: %d; D - G = %lld  [%lds]\n", Gv,
           (double)Gv / (P + 1), Cv, Sv, Sv + Cv - Gv, 4 * Gv >= thr, Dval - Gv, (long)(time(0) - t0));
    return 0;
}
