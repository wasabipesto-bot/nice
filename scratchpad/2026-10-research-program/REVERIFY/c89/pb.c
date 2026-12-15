/* pb.c -- independent recount of Q_j(b) for the pair (n, n^2) (conjecture 8).
 * Written 2026-12-15 from the Lean definitions only (Basic.lean: word, PairBalanced,
 * evenDoubled, oddDoubled, AtLevel, sieveRoots).
 *
 * Build: gcc -O2 -march=native -DB=<base> -DL=<len(n)> -o pb<B> pb.c   [-DDIAG]
 * Usage: pb<B> n0 count step     iterates n = n0 + i*step, i < count
 *   every n must satisfy len(n) = L and len(n^2) = B - L and the digit-sum residue
 *   (checked exactly for the first and last n; the caller generates the classes).
 * Output: one line  "S n0 count step cand pb lev0 lev1 ... lev15 cpu_s"
 *   plus "R n level" for each level-0/1 root.  DIAG: every n goes through the exact path
 *   and the fast verdict must agree; prints "D ... checksum".
 *
 * Fast path: digits of n (L), of n^2 mod b^L (L) and of n^2 div b^L (B-2L) go through
 *   tables of 3-, 2-, 1-digit chunks giving (pairs seen once, pairs seen twice, bad).
 *   State: s1 = pairs with count 1, s2 = pairs with count 2.  Adding chunk (t1,t2):
 *   bad if s2&(t1|t2) or s1&t2; s1' = s1^t1; s2' = s2|t2|(s1&t1).
 *   Pair-balanced iff never bad and s2 == all m pairs at the end.
 * Exact path: n^2 in unsigned __int128, every digit by division, full letter counts.
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>

#ifndef B
#error B
#endif
#ifndef L
#error L
#endif
#define M (B / 2)
#define H (B - 2 * L) /* digits of the high limb of n^2 */
typedef unsigned __int128 u128;
typedef uint64_t u64;
typedef uint32_t u32;

static u64 POW[40];
/* table entry: low 16 bits t1, next 16 bits t2, bit 32 bad */
static u64 *T3, T2[B * B], T1[B];

static u64 chunk_entry(const int *d, int k) {
    int c[M];
    memset(c, 0, sizeof c);
    for (int i = 0; i < k; i++) c[d[i] / 2]++;
    u64 t1 = 0, t2 = 0, bad = 0;
    for (int p = 0; p < M; p++) {
        if (c[p] == 1) t1 |= 1ull << p;
        else if (c[p] == 2) t2 |= 1ull << p;
        else if (c[p] >= 3) bad = 1;
    }
    return t1 | (t2 << 16) | (bad << 32);
}

static void build(void) {
    POW[0] = 1;
    for (int i = 1; i < 40; i++) POW[i] = POW[i - 1] * (u64)B; /* only used up to b^12 */
    T3 = malloc(sizeof(u64) * B * B * B);
    for (int v = 0; v < B * B * B; v++) {
        int d[3] = {v % B, v / B % B, v / (B * B)};
        T3[v] = chunk_entry(d, 3);
    }
    for (int v = 0; v < B * B; v++) {
        int d[2] = {v % B, v / B};
        T2[v] = chunk_entry(d, 2);
    }
    for (int v = 0; v < B; v++) {
        int d[1] = {v};
        T1[v] = chunk_entry(d, 1);
    }
}

#define ADD(e)                                                        \
    do {                                                              \
        u64 _e = (e);                                                 \
        u64 t1 = _e & 0xffff, t2 = (_e >> 16) & 0xffff;               \
        bad |= (_e >> 32) | (s2 & (t1 | t2)) | (s1 & t2);             \
        s2 = s2 | t2 | (s1 & t1);                                     \
        s1 = s1 ^ t1;                                                 \
    } while (0)

/* feed exactly D digits of x */
static inline void feed(u64 x, int D, u64 *ps1, u64 *ps2, u64 *pbad) {
    u64 s1 = *ps1, s2 = *ps2, bad = *pbad;
    while (D >= 3) {
        ADD(T3[x % (u64)(B * B * B)]);
        x /= (u64)(B * B * B);
        D -= 3;
    }
    if (D == 2) ADD(T2[x]);
    else if (D == 1) ADD(T1[x]);
    *ps1 = s1; *ps2 = s2; *pbad = bad;
}

static int lenb(u128 x) { int k = 0; while (x) { x /= B; k++; } return k; }

/* exact path: returns level (>=0) if pair-balanced with evenDoubled==oddDoubled, -1 if not
 * pair-balanced, aborts on evenDoubled != oddDoubled (would break AtLevel bookkeeping) */
static int exact(u64 n, int *ev_out, int *od_out) {
    u128 sq = (u128)n * n;
    if (lenb(n) != L || lenb(sq) != B - L) { fprintf(stderr, "LEN n=%llu\n", (unsigned long long)n); exit(3); }
    if ((n % (B - 1) + (u64)(sq % (B - 1))) % (B - 1) != (u64)(B * (B - 1) / 2) % (B - 1)) {
        fprintf(stderr, "RESIDUE n=%llu\n", (unsigned long long)n); exit(3);
    }
    int cnt[B];
    memset(cnt, 0, sizeof cnt);
    u64 x = n; while (x) { cnt[x % B]++; x /= B; }
    u128 y = sq; while (y) { cnt[(int)(y % B)]++; y /= B; }
    int ev = 0, od = 0;
    for (int i = 0; i < M; i++) {
        if (cnt[2 * i] + cnt[2 * i + 1] != 2) return -1;
        if (cnt[2 * i] == 2) ev++;
        if (cnt[2 * i + 1] == 2) od++;
    }
    *ev_out = ev; *od_out = od;
    return ev;
}

int main(int argc, char **argv) {
    if (argc != 4) { fprintf(stderr, "usage: n0 count step\n"); return 2; }
    u64 n0 = strtoull(argv[1], 0, 10), count = strtoull(argv[2], 0, 10), h = strtoull(argv[3], 0, 10);
    build();
    const u64 R = POW[L];
    const u64 FULL = (1ull << M) - 1;
    clock_t c0 = clock();
    /* check endpoints exactly */
    { int e, o; exact(n0, &e, &o); exact(n0 + (count - 1) * h, &e, &o); }
    u128 sq = (u128)n0 * n0;
    u64 lo = (u64)(sq % R), hi = (u64)(sq / R);
    u128 d1 = (u128)2 * n0 * h + (u128)h * h; /* (n+h)^2 - n^2 */
    u64 dlo = (u64)(d1 % R), dhi = (u64)(d1 / R);
    u128 d2 = (u128)2 * h * h;
    u64 clo = (u64)(d2 % R), chi = (u64)(d2 / R);
    u64 lev[16] = {0}, npb = 0;
#ifdef DIAG
    u64 chk = 0;
#endif
    u64 n = n0;
    for (u64 i = 0; i < count; i++) {
        u64 s1 = 0, s2 = 0, bad = 0;
        feed(lo, L, &s1, &s2, &bad);
#ifndef DIAG
        if (!bad) {
#endif
            feed(n, L, &s1, &s2, &bad);
            feed(hi, H, &s1, &s2, &bad);
#ifndef DIAG
        }
#endif
        int fast = (!bad && s2 == FULL);
#ifdef DIAG
        {
            u128 t = (u128)n * n;
            if ((u64)(t % R) != lo || (u64)(t / R) != hi) { fprintf(stderr, "MISMATCH limbs n=%llu\n", (unsigned long long)n); return 4; }
            chk = chk * 1000003ull + lo + 7 * hi + 13 * n;
            int e, o, lv = exact(n, &e, &o);
            if ((lv >= 0) != fast) { fprintf(stderr, "MISMATCH verdict n=%llu\n", (unsigned long long)n); return 4; }
        }
#endif
        if (fast) {
            int e, o;
            u128 t = (u128)n * n;
            if ((u64)(t % R) != lo || (u64)(t / R) != hi) { fprintf(stderr, "MISMATCH limbs n=%llu\n", (unsigned long long)n); return 4; }
            int lv = exact(n, &e, &o);
            if (lv < 0) { fprintf(stderr, "MISMATCH exact n=%llu\n", (unsigned long long)n); return 4; }
            if (e != o) { fprintf(stderr, "EVODD n=%llu %d %d\n", (unsigned long long)n, e, o); return 5; }
            lev[lv]++; npb++;
            if (lv <= 1) printf("R %llu %d\n", (unsigned long long)n, lv);
        }
        /* step */
        n += h;
        lo += dlo; hi += dhi;
        if (lo >= R) { lo -= R; hi++; }
        dlo += clo; dhi += chi;
        if (dlo >= R) { dlo -= R; dhi++; }
    }
    double cpu = (double)(clock() - c0) / CLOCKS_PER_SEC;
    printf("S %llu %llu %llu %llu %llu", (unsigned long long)n0, (unsigned long long)count,
           (unsigned long long)h, (unsigned long long)count, (unsigned long long)npb);
    for (int j = 0; j < 16; j++) printf(" %llu", (unsigned long long)lev[j]);
    printf(" %.2f\n", cpu);
#ifdef DIAG
    printf("D checksum %llu\n", (unsigned long long)chk);
#endif
    return 0;
}
