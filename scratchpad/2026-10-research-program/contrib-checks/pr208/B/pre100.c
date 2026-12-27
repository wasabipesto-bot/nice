/* PR 208 referee B: exact fraction of the prefix grid of a G-like base b = 100 = 4*25 (s = 10, P = 4, Q = 25,
   M_x = 4^20) whose head list H(x) (first 10 base-100 digits of x^2 and of x^3) is repetition-free in Z, for many
   alphabets Z (random, structured, greedy-adversarial built from the grid itself), at every depth k = 1..10 and in
   every residue class mod 99. The hypotheses of the claim (P <= b^(1/8)) are NOT met at b = 100: a G-like control.
   Mode argument: "G" (M_x = 4^20) or "T" (mutant: terminating grid M_x = 100^7, x^2 ends in 14 zero digits, so
   positions 10..13 of x^2 are 0 and every head list repeats from depth 8: the count must collapse).
   Memory: refuses a grid needing more than 1.6 GB (grid + index); RLIMIT_DATA set (may be refused by the OS). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <sys/resource.h>
typedef unsigned __int128 u128;
typedef unsigned long long u64;
#define BASE 100
#define S 10
static const u64 T10 = 10000000000ULL;
static unsigned char *dg; static unsigned char *res; static long NP;

static int depth_of(const unsigned char *d, const unsigned char *inZ) {
  unsigned char seen[BASE]; memset(seen, 0, BASE);
  for (int k = 0; k < S; k++) {
    int a = d[2*k], c = d[2*k+1];
    if (!inZ[a] || !inZ[c] || a == c || seen[a] || seen[c]) return k;
    seen[a] = seen[c] = 1;
  }
  return S;
}
static double pk(int z, int k) { double p = 1; for (int i = 0; i < 2*k; i++) p *= (double)(z - i) / BASE; return p; }

static void report(const char *name, const unsigned char *inZ) {
  static long cnt[S+1][99]; memset(cnt, 0, sizeof cnt);
  long csz[99]; memset(csz, 0, sizeof csz);
  int z = 0; for (int i = 0; i < BASE; i++) z += inZ[i];
  for (long i = 0; i < NP; i++) { cnt[depth_of(dg + 20*i, inZ)][res[i]]++; csz[res[i]]++; }
  printf("%-28s z=%3d  A_k/p_k:", name, z);
  long ge[S+1][99]; for (int r = 0; r < 99; r++) { long a = 0; for (int k = S; k >= 0; k--) { a += cnt[k][r]; ge[k][r] = a; } }
  for (int k = 1; k <= S; k++) { long t = 0; for (int r = 0; r < 99; r++) t += ge[k][r]; printf(" %.3f", (double)t / NP / pk(z, k)); }
  long t10 = 0; for (int r = 0; r < 99; r++) t10 += ge[S][r];
  double A = (double)t10 / NP, chi = 0, mn = 1e9, mx = 0; int zero = 0;
  for (int r = 0; r < 99; r++) { double ex = csz[r]*A; if (ex > 0) chi += (ge[S][r]-ex)*(ge[S][r]-ex)/ex;
    double q = csz[r] ? (double)ge[S][r]/csz[r]/pk(z, S) : 0; if (q < mn) mn = q; if (q > mx) mx = q; if (!ge[S][r]) zero++; }
  printf(" | hits=%ld classes: min %.2f max %.2f chi2/df %.2f zero %d | naive (z/b)^(2s) mutant ratio %.3g\n",
         t10, mn, mx, chi/98, zero, A / pow((double)z/BASE, 2*S));
}

/* greedy: remove nremove letters; at each round remove the letter occurring in the most (dir=+1) or fewest (dir=-1)
   points that currently reach depth `dep` (restricted to class `cls` if cls >= 0) */
static void greedy(unsigned char *inZ, int nremove, int dir, int dep, int cls) {
  for (int i = 0; i < BASE; i++) inZ[i] = 1;
  long *idx = malloc(sizeof(long) * (size_t)NP); long n = 0;
  if (!idx) { printf("alloc failed\n"); exit(3); }
  for (long i = 0; i < NP; i++) if ((cls < 0 || res[i] == cls) && depth_of(dg + 20*i, inZ) >= dep) idx[n++] = i;
  for (int round = 0; round < nremove; round++) {
    long occ[BASE]; memset(occ, 0, sizeof occ); long m = 0;
    for (long j = 0; j < n; j++) {
      const unsigned char *d = dg + 20*idx[j];
      if (depth_of(d, inZ) < dep) continue;
      idx[m++] = idx[j];
      for (int k = 0; k < 2*dep; k++) occ[d[k]]++;
    }
    n = m;
    int best = -1;
    for (int l = 0; l < BASE; l++) if (inZ[l]) { if (best < 0 || (dir > 0 ? occ[l] > occ[best] : occ[l] < occ[best])) best = l; }
    inZ[best] = 0;
  }
  free(idx);
}

int main(int argc, char **argv) {
  struct rlimit rl = { 1500000000, 1500000000 }; setrlimit(RLIMIT_DATA, &rl);
  int term = argc > 1 && argv[1][0] == 'T';
  u128 B = (u128)T10 * T10;                         /* 100^10 = 10^20 */
  u128 M = term ? (u128)100000000000000ULL : ((u128)1 << 40);   /* 100^7 = 10^14, or 4^20 */
  u128 k0 = (B + 2*M - 1) / (2*M), k1 = (B*199 + 200*M - 1) / (200*M);  /* x/B in [1/2, 199/200) */
  NP = (long)(k1 - k0);
  if ((double)NP * 29 > 1.6e9) { printf("refused: %ld points\n", NP); return 3; }
  dg = malloc((size_t)NP * 20); res = malloc((size_t)NP);
  if (!dg || !res) { printf("alloc failed\n"); return 3; }
  for (long i = 0; i < NP; i++) {
    u128 x = M * (k0 + i);
    u128 xh = x / T10, xl = x % T10;
    /* x^2 / 10^20 */
    u128 c0 = xl*xl, c1 = 2*xh*xl, c2 = xh*xh;
    u128 car = c0 / T10; car = (car + c1) / T10; u128 sq = car + c2;        /* floor(x^2/10^20) */
    /* x^3 / 10^40 */
    u128 d0 = xl*xl*xl, d1 = 3*xh*xl*xl, d2 = 3*xh*xh*xl, d3 = xh*xh*xh;   /* each < 3e30 */
    car = d0 / T10; car = (car + d1) / T10; car = (car + d2) / T10; car = (car + d3) / T10; u128 cu = car;
    unsigned char a[S], c[S];
    for (int j = S-1; j >= 0; j--) { a[j] = (unsigned char)(sq % BASE); sq /= BASE; c[j] = (unsigned char)(cu % BASE); cu /= BASE; }
    if (sq || cu) { printf("length error at %ld\n", i); return 4; }
    for (int j = 0; j < S; j++) { dg[20*i + 2*j] = a[j]; dg[20*i + 2*j + 1] = c[j]; }
    res[i] = (unsigned char)(x % 99);
  }
  printf("mode %s: %ld grid points (all residues), %.0f per class\n", term ? "T (terminating mutant)" : "G", NP, NP/99.0);
  unsigned char Z[BASE];
  for (int i = 0; i < BASE; i++) Z[i] = 1; report("all letters", Z);
  srand(208);
  for (int j = 0; j < 8; j++) { for (int i = 0; i < BASE; i++) Z[i] = 1; int r = 0;
    while (r < 30) { int l = rand() % BASE; if (Z[l]) { Z[l] = 0; r++; } } char nm[40]; sprintf(nm, "random z=70 #%d", j); report(nm, Z); }
  for (int j = 0; j < 2; j++) { for (int i = 0; i < BASE; i++) Z[i] = 1; int r = 0;
    while (r < 20) { int l = rand() % BASE; if (Z[l]) { Z[l] = 0; r++; } } char nm[40]; sprintf(nm, "random z=80 #%d", j); report(nm, Z); }
  for (int i = 0; i < BASE; i++) Z[i] = !(i >= 25 && i < 55); report("drop [25,55) (sq leads)", Z);
  for (int i = 0; i < BASE; i++) Z[i] = !(i >= 12 && i < 42); report("drop [12,42) (cube leads)", Z);
  for (int i = 0; i < BASE; i++) Z[i] = !(i >= 70); report("drop [70,100)", Z);
  for (int i = 0; i < BASE; i++) Z[i] = !(i < 30); report("drop [0,30)", Z);
  for (int i = 0; i < BASE; i++) Z[i] = !(i % 10 < 3); report("drop residues 0,1,2 mod 10", Z);
  for (int i = 0; i < BASE; i++) Z[i] = !(i % 4 == 0 && i < 120); report("drop multiples of 4 (25)", Z);
  for (int i = 0; i < BASE; i++) Z[i] = !(i % 25 == 0 || (i % 4 == 0 && i >= 52)); report("drop mult of 25 + 4|i>=52", Z);
  greedy(Z, 30, +1, S, -1);  report("greedy-min full depth", Z);
  greedy(Z, 30, -1, S, -1);  report("greedy-max full depth", Z);
  greedy(Z, 30, +1, 1, -1);  report("greedy-min depth 1", Z);
  greedy(Z, 30, +1, 3, -1);  report("greedy-min depth 3", Z);
  greedy(Z, 30, +1, S, 0);   report("greedy-min on class 0 only", Z);
  greedy(Z, 30, +1, S, 50);  report("greedy-min on class 50 only", Z);
  return 0;
}
