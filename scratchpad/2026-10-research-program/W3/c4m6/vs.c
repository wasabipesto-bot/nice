/* vs.c (C4-M6): Lemma VS on every class shape (e = 1) at b = p^a, s: with g = gcd(3 b h^2 al be P, b^s), V = g^2/(P B),
   D = h max(al, be):  (a) sqrt(V/(3h)) <= 6^(1/4) b^(3/4) B^(-1/4) D;  (b) (12 h g)^(1/3) <= 72^(1/3) b^(1/3) D.
   Mutants: (a) with b^(1/2) B^(-1/4) in place of b^(3/4) B^(-1/4); (b) with b^(1/4) in place of b^(1/3).
   Usage: vs p a s Pmax Hmax */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 gcdu(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
int main(int argc, char **argv) {
    u64 p = atoi(argv[1]); int a = atoi(argv[2]), s = atoi(argv[3]), Pmax = atoi(argv[4]); u64 Hmax = atoll(argv[5]);
    u64 b = 1; for (int i = 0; i < a; i++) b *= p; u64 B = 1; for (int i = 0; i < s; i++) B *= b;
    long n = 0, fa = 0, fb = 0, ma = 0, mb = 0; double ra = 0, rb = 0;
    for (int P = 2; P <= Pmax; P++) for (int al = 1; al < P; al++) { int be = P - al; if (gcdu(al, be) != 1) continue; int M = al > be ? al : be;
        for (u64 h = 1; h <= Hmax; h++) {
            u64 g = gcdu((u64)(((u128)3 * b * h * h * al * be * P) % B), B); if (g < (u64)P) continue;
            double V = (double)g * g / ((double)P * B), D = (double)h * M;
            double A = sqrt(V / (3.0 * h)), Bb = cbrt(12.0 * h * g);
            double ca = pow(6, 0.25) * pow(b, 0.75) * pow(B, -0.25) * D, cbb = cbrt(72.0) * cbrt((double)b) * D;
            n++; if (A > ca * (1 + 1e-12)) fa++; if (Bb > cbb * (1 + 1e-12)) fb++;
            if (A > pow(6, 0.25) * sqrt((double)b) * pow(B, -0.25) * D) ma++; if (Bb > cbrt(72.0) * pow(b, 0.25) * D) mb++;
            if (A / ca > ra) ra = A / ca; if (Bb / cbb > rb) rb = Bb / cbb; } }
    printf("p=%llu a=%d s=%d: shapes %ld; (a) fails %ld (max ratio %.3f), mutant %ld; (b) fails %ld (max ratio %.3f), mutant %ld\n", (unsigned long long)p, a, s, n, fa, ra, ma, fb, rb, mb);
    return 0;
}
