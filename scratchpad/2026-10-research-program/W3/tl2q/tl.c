/* tl.c -- exact digit tree of base b = 2q to depth K, written for assignment TL2Q (shares no code
   with W3/pt/ptree.c, W3/pt2/tally.c or W3/pt2-ref/rref.c).
   A node of depth j is R mod b^j whose low j digits of R^2 and of R^3 are 2j distinct values.
   Usage: tl b K [r0lo r0hi]   (b even, b <= 126, b^K < 2^63)
   Output per depth j < K (nodes of depth j, children counted):
     L j unit|even N sumch Sf
       unit: Sf = sum over nodes of f_{Pi2}            (Pi2 = parity of digit j of R^2)
       even: Sf = sum over nodes of f_{Pi2}*(f_{Pi3} - [Pi2==Pi3])   (Pi3 = parity of digit j of R^3)
     T j N_unit N_even  for every depth 1..K.
   (f0, f1) = numbers of free even, free odd residues mod b. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128;
typedef uint64_t u64;
static int b, K, q;
static u64 MOD;             /* b^K */
static u64 pw[40];
static u64 cnt[40][2], sch[40][2];
static u128 sf[40][2];

static inline u64 mulm(u64 x, u64 y) { return (u64)(((u128)x * y) % MOD); }

static void dfs(int j, u64 R, u64 R2, u64 R3, u128 used, int f0, int f1, int r0, int ev) {
    cnt[j][ev]++;
    if (j == K) return;
    int c  = (int)((R2 / pw[j]) % b);
    int c3 = (int)((R3 / pw[j]) % b);
    int P2 = c & 1, P3 = c3 & 1;
    if (!ev) sf[j][0] += (P2 ? f1 : f0);
    else { u64 a = P2 ? f1 : f0; u64 bb = P3 ? f1 : f0; if (P2 == P3) bb -= 1; sf[j][1] += (u128)(a * bb); }
    int s2 = (2 * r0) % b, s3 = (int)((3ULL * r0 * r0) % b);
    int d2 = c, d3 = c3;
    u64 ch = 0;
    u64 tb = 0; /* t*b^j mod MOD */
    for (int t = 0; t < b; t++) {
        if (d2 != d3 && !((used >> d2) & 1) && !((used >> d3) & 1)) {
            ch++;
            if (j + 1 <= K) {
                u64 Rn = (R + tb) % MOD;
                u64 Rn2 = mulm(Rn, Rn), Rn3 = mulm(Rn2, Rn);
                int nf0 = f0 - !(d2 & 1) - !(d3 & 1);
                int nf1 = f1 - (d2 & 1) - (d3 & 1);
                dfs(j + 1, Rn, Rn2, Rn3, used | ((u128)1 << d2) | ((u128)1 << d3), nf0, nf1, r0, ev);
            }
        }
        d2 += s2; if (d2 >= b) d2 -= b;
        d3 += s3; if (d3 >= b) d3 -= b;
        tb = (tb + pw[j]) % MOD;
    }
    sch[j][ev] += ch;
}

int main(int argc, char **argv) {
    b = atoi(argv[1]); K = atoi(argv[2]); q = b / 2;
    int lo = 0, hi = b - 1;
    if (argc > 4) { lo = atoi(argv[3]); hi = atoi(argv[4]); }
    pw[0] = 1; for (int i = 1; i <= K; i++) pw[i] = pw[i - 1] * b;
    MOD = pw[K];
    for (int r0 = lo; r0 <= hi; r0++) {
        int a2 = (r0 * r0) % b, a3 = (int)(((u64)r0 * r0 * r0) % b);
        if (a2 == a3) continue;
        u128 used = ((u128)1 << a2) | ((u128)1 << a3);
        int f0 = q - !(a2 & 1) - !(a3 & 1), f1 = q - (a2 & 1) - (a3 & 1);
        u64 R = r0 % MOD;
        dfs(1, R, mulm(R, R), mulm(mulm(R, R), R), used, f0, f1, r0, r0 % 2 == 0);
        fprintf(stderr, "r0 %d done\n", r0);
    }
    printf("# tl b=%d K=%d r0=%d..%d\n", b, K, lo, hi);
    for (int j = 1; j <= K; j++) printf("T %d %llu %llu\n", j, (unsigned long long)cnt[j][0], (unsigned long long)cnt[j][1]);
    for (int j = 1; j < K; j++) for (int e = 0; e < 2; e++) {
        u128 v = sf[j][e]; char buf[64]; int n = 0; if (!v) buf[n++] = '0';
        while (v) { buf[n++] = '0' + (int)(v % 10); v /= 10; }
        printf("L %d %s %llu %llu ", j, e ? "even" : "unit", (unsigned long long)cnt[j][e], (unsigned long long)sch[j][e]);
        while (n) putchar(buf[--n]); putchar('\n');
    }
    printf("END\n");
    return 0;
}
