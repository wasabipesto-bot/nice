// lev3.c (W2/P1T level 3): for b = 2q, every depth-3 node r (residue mod b^3 whose 6 low digits of r^2, r^3 are
// distinct), its loss L = b - #children, computed by enumerating the b children with the digit formula
// d2 = (floor(R^2/b^3) + 2Rt) mod b, d3 = (floor(R^3/b^3) + 3R^2 t) mod b (CHECK-B 1.2(a)), 128-bit arithmetic.
// For even nodes it also computes the parity lower bound Lb(r) of Section 9 (from Pi2, Pi3 = parities of digit 3 of
// R^2, R^3, the number o of odd letters, and specialness 3s = 1 mod q) and checks Lb <= L.
// Prints: T3, T4, unit count and sum(L-6), even count |R3| and sum(L-6), sum(Lb-6), deficit nodes, Lb violations,
// and the histogram of the 6-bit parity class used by Lb.
// Usage: lev3 q0 q1   (all primes 5 <= q in [q0,q1], b = 2q <= 4000)
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef unsigned __int128 u128;
static int isprime(int n){ if(n<2) return 0; for(int d=2;d*d<=n;d++) if(n%d==0) return 0; return 1; }
static int Lb(int P2, int P3, int o, int special) {
    int e = 6 - o;
    if (P2 != P3) return 2 * (e > o ? e : o);
    int u = P2 == 0 ? e : o;
    if (u >= 2) return u == 2 ? 6 : 2 * u;
    // u <= 1, Pi = (1,1)
    if (!special) return 2;
    return o == 1 ? 4 : 0;
}
int main(int argc, char **argv) {
    int q0 = atoi(argv[1]), q1 = atoi(argv[2]);
    for (int q = q0; q <= q1; q++) {
        if (q < 5 || !isprime(q)) continue;
        int b = 2 * q; u128 B = b, B2 = B*B, B3 = B2*B;
        long long T3 = 0, T4 = 0, Nu = 0, Ne = 0, Ndef = 0, viol = 0, Nlowo = 0;
        long long sumLu = 0, sumLe = 0, sumLbe = 0;
        static unsigned char used[4096];
        for (uint64_t R = 0; R < (uint64_t)B3; R++) {
            u128 R2 = (u128)R * R, R3 = R2 * R;
            int L[6];
            L[0] = (int)(R2 % B); L[1] = (int)((R2 / B) % B); L[2] = (int)((R2 / B2) % B);
            L[3] = (int)(R3 % B); L[4] = (int)((R3 / B) % B); L[5] = (int)((R3 / B2) % B);
            int ok = 1;
            for (int a = 0; a < 6 && ok; a++) for (int c = a + 1; c < 6; c++) if (L[a] == L[c]) { ok = 0; break; }
            if (!ok) continue;
            T3++;
            for (int a = 0; a < 6; a++) used[L[a]] = 1;
            int c2 = (int)((R2 / B3) % B), c3 = (int)((R3 / B3) % B);
            int a2 = (int)((2 * (u128)R) % B), a3 = (int)((3 * R2) % B);
            int ch = 0, d2 = c2, d3 = c3;
            for (int t = 0; t < b; t++) {
                if (d2 != d3 && !used[d2] && !used[d3]) ch++;
                d2 += a2; if (d2 >= b) d2 -= b;
                d3 += a3; if (d3 >= b) d3 -= b;
            }
            for (int a = 0; a < 6; a++) used[L[a]] = 0;
            T4 += ch;
            int loss = b - ch;
            int r0 = (int)(R % b);
            if (r0 % 2) { Nu++; sumLu += loss - 6; continue; }
            Ne++; sumLe += loss - 6;
            int o = 0; for (int a = 0; a < 6; a++) o += L[a] & 1;
            int s = r0 / 2, special = ((3 * s - 1) % q + q) % q == 0;
            int lb = Lb(c2 & 1, c3 & 1, o, special);
            if (lb > loss) viol++;
            sumLbe += lb - 6;
            if (loss < 6) Ndef++;
            if (o <= 1) Nlowo++;
        }
        printf("q=%d b=%d T3=%lld T4=%lld excess6=%lld units=%lld sum(L-6)units=%lld R3=%lld sum(L-6)R3=%lld sum(Lb-6)R3=%lld deficitnodes=%lld lowo=%lld Lbviol=%lld\n",
               q, b, T3, T4, (long long)(b - 6) * T3 - T4, Nu, sumLu, Ne, sumLe, sumLbe, Ndef, Nlowo, viol);
        fflush(stdout);
    }
    return 0;
}
