/* Referee A, PR 56: the necessary list of PROOF.md sections 2-3, by direct test of every digit x in [1, m).
   Rows: g = 1 (x odd, 3 !| x): Z = x^3, N in {j/gcd(j,9): 1 <= j < 18}, |N Z|_m <= 178.
         g = 4 (x = 2y, y odd, 3 !| y): Z = y^3, N in {j/gcd(j,9): 1 <= j < 144}, |N Z|_m <= 178.
         g = 9 (x = 3y, y odd): Z = 3 y^3, N in 1..17, |N Z|_m <= 49; and, for i <= 26, |2Z|_m < 1261000.
   Every other x has g >= 16 and is not listed.  Usage: brute_list i outfile */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 W;
typedef uint64_t U;
static U gcdu(U a, U b){ while(b){U t=a%b;a=b;b=t;} return a; }
int main(int argc, char **argv){
  int i = atoi(argv[1]);
  U m = 9ULL << i;
  FILE *f = fopen(argv[2], "w");
  int N1[200], n1 = 0, N2[200], n2 = 0;
  for (int j = 1; j < 18; j++) { int q = j / (int)gcdu(j, 9), seen = 0; for (int a = 0; a < n1; a++) seen |= N1[a] == q; if (!seen) N1[n1++] = q; }
  for (int j = 1; j < 144; j++) { int q = j / (int)gcdu(j, 9), seen = 0; for (int a = 0; a < n2; a++) seen |= N2[a] == q; if (!seen) N2[n2++] = q; }
  U count = 0, c1 = 0, c2 = 0, c3 = 0, c6 = 0, sum = 0;
  for (U x = 1; x < m; x++) {
    int h; U y;
    if (x % 2 == 1 && x % 3 != 0) { h = 1; y = x; }
    else if (x % 4 == 2 && x % 3 != 0) { h = 2; y = x / 2; }
    else if (x % 2 == 1 && x % 3 == 0) { h = 3; y = x / 3; }
    else continue;
    U Z = (U)((W)y * y % m * y % m);
    if (h == 3) Z = (U)((W)Z * 3 % m);
    int yes = 0;
    if (h == 1) { for (int a = 0; a < n1 && !yes; a++) { U t = (U)((W)N1[a] * Z % m); if (t <= 178 || m - t <= 178) yes = 1; } if (yes) c1++; }
    else if (h == 2) { for (int a = 0; a < n2 && !yes; a++) { U t = (U)((W)N2[a] * Z % m); if (t <= 178 || m - t <= 178) yes = 1; } if (yes) c2++; }
    else {
      for (int q = 1; q < 18 && !yes; q++) { U t = (U)((W)q * Z % m); if (t <= 49 || m - t <= 49) yes = 1; }
      if (yes) c3++;
      else if (i <= 26) { U t = (U)((W)2 * Z % m); if (t < 1261000 || m - t < 1261000) { yes = 1; c6++; } }
    }
    if (yes) { count++; sum += x * 2654435761ULL; fprintf(f, "%llu\n", (unsigned long long)x); }
  }
  fclose(f);
  printf("i=%d m=%llu listed=%llu (row1 %llu, row2 %llu, row3-(3) %llu, row3-(6)-only %llu) hash=%llu |N1|=%d |N2|=%d\n",
         i, (unsigned long long)m, (unsigned long long)count, (unsigned long long)c1, (unsigned long long)c2,
         (unsigned long long)c3, (unsigned long long)c6, (unsigned long long)sum, n1, n2);
  return 0;
}
