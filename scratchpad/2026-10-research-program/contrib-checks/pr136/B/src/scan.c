/* PR 136 referee B: apply the six field statements (as written in F12S/Remaining9.lean) mechanically to EVERY
   x in [1, m), m = 7*2^i, and list the x they do not exclude.
   Units: c12_64 then c12_65b; a unit left only by the x^2 = +-N branch is listed separately (c12_65a, proved).
   Non-units, m < 10^9: c12_67 -> c12_68 (InTable) -> c12_69 (ElevenU ++ ResidU), for every Q in 1..64.
   Non-units, m >= 10^9: c12_63i (ElevenT).
   Usage: scan i  */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128;
typedef __int128 i128;
typedef uint64_t u64;

static u64 gcd64(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
static u128 gcd128(u128 a, u128 b) { while (b) { u128 t = a % b; a = b; b = t; } return a; }

static const int EU[][3] = {{3,1,3},{4,1,2},{4,1,4},{4,2,4},{7,1,7},{8,1,8},{9,1,3},{9,1,6},{9,2,3},{9,2,6},{9,3,3},
                            {3,1,6},{4,1,6},{9,4,3}}; /* ElevenU ++ ResidU */
static const int ET[][3] = {{3,1,9},{4,1,8},{4,1,16},{4,2,16},{7,1,49},{8,1,64},{9,1,27},{9,1,54},{9,2,27},{9,2,54},{9,3,27}};

static int inTable(u64 g, u64 d, u64 Q, u64 t) {
  if (g == 4 && (d == 4 || d == 8) && Q == 6 && t == 12) return 1;
  int s; const int *bs; int n;
  static const int r33[] = {24,15,9}, r44[] = {28,22,16,10}, r48[] = {30,24,18,10}, r77[] = {28,21,21,14,14,7,7,7},
    r88[] = {24,24,16,16,16,8,8,8}, r99[] = {27,24,21,18,18,15,12,9,9,6}, r927[] = {42,36,33,30,27,24,21,15,12,9,6};
  if (g==3&&d==3){s=3;bs=r33;n=3;} else if (g==4&&d==4){s=2;bs=r44;n=4;} else if (g==4&&d==8){s=2;bs=r48;n=4;}
  else if (g==7&&d==7){s=7;bs=r77;n=8;} else if (g==8&&d==8){s=8;bs=r88;n=8;} else if (g==9&&d==9){s=3;bs=r99;n=10;}
  else if (g==9&&d==27){s=3;bs=r927;n=11;} else return 0;
  return Q >= 1 && (int)Q <= n && t > 0 && t % s == 0 && t <= (u64)bs[Q-1];
}
static int inEU(u64 g, u64 Q, u64 t) { for (int k = 0; k < 14; k++) if ((u64)EU[k][0]==g&&(u64)EU[k][1]==Q&&(u64)EU[k][2]==t) return 1; return 0; }
static int inET(u64 g, u64 Q, u64 t) { for (int k = 0; k < 11; k++) if ((u64)ET[k][0]==g&&(u64)ET[k][1]==Q&&(u64)ET[k][2]==t) return 1; return 0; }

static u64 M; static int I;
/* HZ = m / gcd(m, |x - Z|) */
static u64 HZ(u64 x, long Z) {
  i128 v = (i128)x - Z; if (v < 0) v = -v;
  u64 g = (v == 0) ? M : gcd64(M, (u64)v);
  return M / g;
}

int main(int argc, char **argv) {
  I = atoi(argv[1]); M = 7ULL << I; u64 m = M;
  int big = (m >= 1000000000ULL);
  u64 nu = 0, nuEx64 = 0, nuEx65 = 0, nnu = 0, surv = 0;
  for (u64 x = 1; x < m; x++) {
    u128 X2 = (u128)x * x, X3 = X2 * x;
    if ((x & 1) && x % 7) { /* unit */
      nu++;
      u64 r = (u64)(X3 % m); u64 t0 = r < m - r ? r : m - r;
      if (t0 <= 20) { nuEx65++; continue; } /* c12_64 conclusion = hypothesis of c12_65b (2nd/4th disjunct); else c12_64 excludes */
      u64 s2 = (u64)(X2 % m);
      int D1 = 0; for (u64 N = 1; N <= 5; N++) if (s2 == N || s2 == m - N) D1 = 1;
      int D2 = HZ(x,1) <= 100 || HZ(x,-1) <= 100;
      int D3 = HZ(x,2) <= 64 || HZ(x,-2) <= 64;
      if (!D1 && !D2 && !D3) { nuEx64++; continue; }
      if (D2 || D3) { nuEx65++; continue; }
      /* only D1: any disjunct of c12_65b for some Z? */
      int ok = 0; long Zs[4] = {1,-1,2,-2};
      for (int k = 0; k < 4; k++) { long Z = Zs[k]; u64 h = HZ(x,Z);
        i128 c = (i128)X3 - (i128)Z*Z*Z; i128 mm = (i128)m; int dv = (c % mm) == 0;
        if ((Z==1||Z==-1) && (h <= 100 || (h <= 231 && dv))) ok = 1;
        if ((Z==2||Z==-2) && (h <= 64 || (h <= 159 && dv))) ok = 1; }
      if (ok) { nuEx65++; continue; }
      printf("UNIT_D1_ONLY i=%d x=%llu\n", I, (unsigned long long)x); surv++;
      continue;
    }
    nnu++;
    u64 g = (u64)gcd128((u128)m, X2), d = (u64)gcd128((u128)m, X3);
    u128 gm = (u128)g * m, r = X3 % gm, R = 0;
    int Qmax = big ? 3 : 64;
    for (int Q = 1; Q <= Qmax; Q++) {
      R += r; if (R >= gm) R -= gm;   /* R = Q x^3 mod gm */
      i128 tau; int have = 0;
      u128 lim = big ? 64 : (u128)300 * g;
      if (R <= lim) { tau = (i128)R; have = 1; } else if (gm - R <= lim) { tau = -(i128)(gm - R); have = 1; }
      if (!have) continue;
      i128 A = ((i128)((u128)Q * X3) - tau) / (i128)gm;
      u128 aA = A < 0 ? (u128)(-A) : (u128)A;
      if (gcd128((u128)Q, aA) != 1) continue;
      u64 at = (u64)(tau < 0 ? -tau : tau);
      if (!big) {
        if (tau % (i128)g != 0 || at < g || at > 300 * g) continue; /* c12_67 shape */
        u64 u = at / g;
        if (!inTable(g, d, Q, u)) continue;      /* c12_68 */
        if (!inEU(g, Q, u)) continue;            /* c12_69 */
      } else {
        if (!inET(g, Q, at)) continue;           /* c12_63i */
      }
      printf("NONUNIT i=%d x=%llu g=%llu d=%llu Q=%d tau=%lld\n", I, (unsigned long long)x, (unsigned long long)g,
             (unsigned long long)d, Q, (long long)tau);
      surv++;
    }
  }
  printf("SUMMARY i=%d m=%llu units=%llu units_excl_by_64=%llu units_excl_by_65b=%llu nonunits=%llu survivor_lines=%llu\n",
         I, (unsigned long long)m, (unsigned long long)nu, (unsigned long long)nuEx64, (unsigned long long)nuEx65,
         (unsigned long long)nnu, (unsigned long long)surv);
  return 0;
}
