/* rc.c -- referee tl2q-ref: independent recount of the digit tree at b = 2q.
   A node of depth j is R mod b^j whose squares' and cubes' low j digits are 2j distinct values.
   Digits are taken straight from N^2, N^3 mod b^(j+1) (128-bit), no slope formula.
   Usage: rc b K [J]   (counts depths 1..K; twin identity checked at unit nodes of depth 2..J, J <= K-2)
   Output per depth j:  D j T U E SAu SAe CHu CHe
     SAu = sum over unit nodes of f_{P2}*(b-2j-1);  SAe = sum over even nodes of 2 f_{P2}(f_{P3}-[P2=P3])
     (so sum of A(v) = (SAu+SAe)/q), CHu/CHe = number of children of unit/even nodes (j < K only). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>

typedef unsigned __int128 u128;
static int b, q, K, J;
static uint64_t pw[20];
static unsigned long long T[20], U[20], E[20], SAu[20], SAe[20], CHu[20], CHe[20];
static long long twin_nodes, twin_bad;

static int digit(u128 x, int i) { return (int)((x / pw[i]) % (u128)b); }

static int freepar(uint64_t mask, int par) { /* free residues of parity par */
  int c = 0;
  for (int v = par; v < b; v += 2) if (!((mask >> v) & 1)) c++;
  return c;
}

/* square and cube of N modulo b^(e) */
static void sqcube(uint64_t N, int e, u128 *s2, u128 *s3) {
  u128 M = pw[e];
  u128 n = (u128)N % M;
  u128 a = (n * n) % M;
  *s2 = a;
  *s3 = (a * n) % M;
}

static void dfs(uint64_t R, int j, uint64_t mask) {
  T[j]++;
  int r0 = (int)(R % b);
  int unit = r0 & 1;
  if (unit) U[j]++; else E[j]++;
  if (j == K) return;
  u128 s2, s3;
  sqcube(R, j + 1, &s2, &s3);
  int c = digit(s2, j), cp = digit(s3, j);
  int P2 = c & 1, P3 = cp & 1;
  int f0 = freepar(mask, 0), f1 = freepar(mask, 1);
  int fP2 = P2 ? f1 : f0, fP3 = P3 ? f1 : f0;
  if (unit) SAu[j] += (unsigned long long)fP2 * (b - 2 * j - 1);
  else SAe[j] += 2ULL * fP2 * (fP3 - (P2 == P3));
  /* twin identity data */
  int dotwin = unit && j >= 2 && j <= J;
  long long lhs = 0, XA = 0, XB = 0;
  int kappa = 0, pi = P2, DeltaP = f0 - f1;
  if (dotwin) {
    u128 t2, t3;
    sqcube(R, j + 2, &t2, &t3);
    int c1 = digit(t2, j + 1);
    int a = (c + 2 * c1) % 4;
    int s = (c + cp) % 2;
    kappa = (a + 2 * s) % 4;
  }
  long long nch = 0;
  for (int t = 0; t < b; t++) {
    uint64_t N = R + pw[j] * (uint64_t)t;
    u128 n2, n3;
    sqcube(N, j + 1, &n2, &n3);
    int x = digit(n2, j), y = digit(n3, j);
    if (x == y || ((mask >> x) & 1) || ((mask >> y) & 1)) continue;
    nch++;
    uint64_t nm = mask | (1ULL << x) | (1ULL << y);
    if (dotwin) {
      u128 m2, m3;
      sqcube(N, j + 2, &m2, &m3);
      int p2child = digit(m2, j + 1) & 1;
      int g0 = freepar(nm, 0), g1 = freepar(nm, 1);
      lhs += (p2child ? -1 : 1) * (long long)(g0 - g1);
      int chi = ((x % 4) == kappa) ? 1 : (((x % 4) == (kappa + 2) % 4) ? -1 : 99);
      if (chi == 99) { twin_bad += 1000000; }
      if ((y & 1) == pi) XA += chi; else XB += chi;
    }
    dfs(N, j + 1, nm);
  }
  if (unit) CHu[j] += nch; else CHe[j] += nch;
  if (dotwin) {
    long long sgn = pi ? -1 : 1;
    long long rhs = (long long)DeltaP * (XA - XB) - 2 * sgn * XA;
    twin_nodes++;
    if (rhs != lhs) twin_bad++;
  }
}

int main(int argc, char **argv) {
  if (argc < 3) { fprintf(stderr, "usage: rc b K [J]\n"); return 1; }
  b = atoi(argv[1]); K = atoi(argv[2]); J = argc > 3 ? atoi(argv[3]) : 0;
  q = b / 2;
  if (b % 2 || b > 60 || K + 2 >= 20) return 1;
  pw[0] = 1;
  for (int i = 1; i < 20; i++) pw[i] = pw[i - 1] * (uint64_t)b; /* only used up to K+2 */
  if (J > K - 2) J = K - 2;
  for (int r = 0; r < b; r++) {
    int x = (r * r) % b, y = (r * r * r) % b;
    if (x == y) continue;
    dfs((uint64_t)r, 1, (1ULL << x) | (1ULL << y));
  }
  for (int j = 1; j <= K; j++)
    printf("D %d %llu %llu %llu %llu %llu %llu %llu\n", j, T[j], U[j], E[j], SAu[j], SAe[j], CHu[j], CHe[j]);
  printf("TWIN b=%d depths 2..%d nodes %lld mismatches %lld\n", b, J, twin_nodes, twin_bad);
  return 0;
}
