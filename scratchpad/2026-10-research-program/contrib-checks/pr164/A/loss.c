/* PR 164 referee A: exact loss counts at level i, split by type.
   usage: loss i b1 b2 [b ...]   (if exactly 3 args after i: range b1..b2; else list)
   For each base b and level i: over all r mod b^i, live = 2i low digits of r^2, r^3 distinct.
   For each live r and each z in [0,b): child digits X = digit_i((r+z b^i)^2), Y = digit_i(cube),
   computed directly from the child (not from the affine formula), and checked against it.
   Output per base: b i T_i T_{i+1} L=bT_i-T_{i+1}  L/b^i  SX/b^i SY/b^i J/b^i E/b^i  deadfrac
   SX = #(X in old), SY = #(Y in old), J = #(both), E = #(X==Y, neither old). L = SX+SY-J+E. */
#include <stdio.h>
#include <stdlib.h>
typedef unsigned __int128 u128;
typedef unsigned long long u64;

static int digit(u128 v, u64 b, int pos) { for (int k = 0; k < pos; k++) v /= b; return (int)(v % b); }

int main(int argc, char **argv) {
  int i = atoi(argv[1]);
  int nb = argc - 2; u64 bs[4096]; int n = 0;
  if (nb == 2) { for (u64 b = atoll(argv[2]); b <= (u64)atoll(argv[3]); b++) bs[n++] = b; }
  else for (int k = 2; k < argc; k++) bs[n++] = atoll(argv[k]);
  for (int q = 0; q < n; q++) {
    u64 b = bs[q]; u128 P = 1; for (int k = 0; k < i; k++) P *= b;
    u128 P1 = P * b;
    u64 T = 0, T1 = 0, SX = 0, SY = 0, J = 0, E = 0, dead = 0;
    char *old = calloc(b, 1);
    for (u128 r = 0; r < P; r++) {
      u128 s2 = (r * r) % P1, s3 = (((r * r) % P1) * r) % P1;
      int ok = 1; int lett[64];
      for (int k = 0; k < i; k++) { lett[2*k] = digit(s2, b, k); lett[2*k+1] = digit(s3, b, k); }
      for (int a = 0; a < 2*i && ok; a++) for (int c = a+1; c < 2*i; c++) if (lett[a] == lett[c]) { ok = 0; break; }
      if (!ok) { dead++; continue; }
      T++;
      for (int a = 0; a < 2*i; a++) old[lett[a]] = 1;
      u64 u = (u64)(r % b);
      u64 A = digit(s2, b, i), B = digit(s3, b, i);
      for (u64 z = 0; z < b; z++) {
        u128 c = r + (u128)z * P;
        u128 c2 = (c * c) % P1, c3 = ((c2) * c) % P1;
        int X = digit(c2, b, i), Y = digit(c3, b, i);
        if ((u64)X != (A + 2*u*z) % b || (u64)Y != (B + ((3*u*u) % b) * z) % b) { printf("AFFINE FAIL b=%llu\n", b); return 1; }
        int hx = old[X], hy = old[Y];
        SX += hx; SY += hy; J += hx && hy; E += (!hx && !hy && X == Y);
        if (!hx && !hy && X != Y) T1++;
      }
      for (int a = 0; a < 2*i; a++) old[lett[a]] = 0;
    }
    free(old);
    u64 L = b*T - T1;
    if (L != SX + SY - J + E) { printf("SPLIT FAIL\n"); return 1; }
    double Pd = (double)P;
    printf("%llu %d %llu %llu %llu %.6f %.6f %.6f %.6f %.6f %.3e\n", b, i, T, T1, L, L/Pd, SX/Pd, SY/Pd, J/Pd, E/Pd, dead/Pd);
    fflush(stdout);
  }
  return 0;
}
