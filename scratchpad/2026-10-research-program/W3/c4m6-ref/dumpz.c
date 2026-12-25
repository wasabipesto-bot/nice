/* Dump Z(c) for one class shape (e = 1) with nu, the consecutive triples (small/big) and the runs; my own program.
 * Usage: dumpz b s h al be c */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
typedef __int128 i128;
static long gcdl(long a, long b) { if (a < 0) a = -a; if (b < 0) b = -b; while (b) { long t = a % b; a = b; b = t; } return a; }
int main(int argc, char **argv) {
    long b = atol(argv[1]), s = atol(argv[2]), h = atol(argv[3]), al = atol(argv[4]), be = atol(argv[5]), c = atol(argv[6]);
    long B = 1; for (int i = 0; i < s; i++) B *= b; long P = al + be;
    long g = gcdl((long)(((i128)3 * b * h * h * al * be * P) % B), B); if (!g) g = B;
    i128 g2 = (i128)g * g; double V = (double)g2 / ((double)P * B);
    printf("b=%ld s=%ld h=%ld al=%ld be=%ld c=%ld: g=%ld V=%.3f sqrt(2V/3h)=%.3f run bound 2sqrt(2V/3h)+2=%.3f\n", b, s, h, al, be, c, g, V, sqrt(2 * V / (3.0 * h)), 2 * sqrt(2 * V / (3.0 * h)) + 2);
    long zs[100000]; i128 nu[100000]; long k = 0;
    for (long z = 0; z < g; z++) { i128 v = ((i128)3 * h % g2) * (((i128)z * ((i128)z + (i128)c * g)) % g2) % g2; if (v > g2 / 2) v -= g2; if ((double)(v < 0 ? -v : v) < V) { zs[k] = z; nu[k] = v; k++; } }
    printf("kub(c) = %ld; points (z: nu):", k); for (long i = 0; i < k; i++) printf(" %ld:%lld", zs[i], (long long)nu[i]); printf("\n");
    for (long i = 0; i + 2 < k; i++) {
        long d1 = zs[i + 1] - zs[i], d2 = zs[i + 2] - zs[i + 1], hp = gcdl(d1, d2), ap = d1 / hp, bp = d2 / hp, Pp = ap + bp;
        i128 Qp = (i128)hp * hp * ap * bp * Pp; i128 S = (i128)bp * nu[i] - (i128)Pp * nu[i + 1] + (i128)ap * nu[i + 2];
        printf("  triple (%ld, %ld, %ld): S = %lld, 3hQ' = %lld, j = %lld -> %s\n", zs[i], zs[i + 1], zs[i + 2], (long long)S, (long long)(3 * h * Qp), (long long)((3 * h * Qp - S) / g2), S == 3 * h * Qp ? "small" : "big");
    }
    return 0;
}
