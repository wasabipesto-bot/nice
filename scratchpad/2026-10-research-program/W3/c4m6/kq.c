/* kq.c (C4-M6; from kc1.c of C4-M5, mode 0 only used): adds the ratio kub / (2 sqrt(V/(3h)) + sqrt(3h) + 3) (conjecture Ksq).
   kc1.c (C4-M5): triples inside ONE residue class mod b at e = 1.  Usage: kc1 b s Pmax mode
   e = 1: B = b^s, U = bB, N = bB^2; prefixes x in [U/b, U); window w = floor(n^3/N) mod B.
   Class triple: x1, x2 = x1 + b h al, x3 = x1 + b h P (gcd(al, be) = 1, P = al + be), D = h max(al, be) (t-units).
   g = gcd(3 b h^2 al be P, B), V = g^2/(P B), K = u al^2 + v P^2 (u al + v P = 1), c = (2 x1 + b h K) mod g.
   kub(c) = #{z in [0, g) : |3 h z (z + c g) mod+- g^2| < V}.
   mode 2 (tests, every shape with g >= P, every x1, ALL y < B by direct windows):
     Lemma Kc:  Y(triple) subset of (B/g) Z and |Y(triple)| <= kub(c)        mutant: V/2 in place of V
     LY0c:      |Y(triple)| <= g (2 floor((P-1)/g) + 1) for EVERY class triple (g any)   mutant: P-1 in place of P
     LTc:       if no column of Y(triple) has a carry: |Y(triple)| <= 3^(2/3) b^(1/3) h + 1   mutant: without b^(1/3)
   mode 0: max over shapes and c of kub/D, over all shapes with g >= P and over hard ones (g^2 > P B gcd(3h, g^2)). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>
typedef unsigned __int128 u128; typedef __int128 i128; typedef uint64_t u64; typedef int64_t i64;
static u64 gcdu(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
static i64 egcd(i64 a, i64 b, i64 *x, i64 *y) { if (!b) { *x = 1; *y = 0; return a; } i64 x1, y1; i64 d = egcd(b, a % b, &x1, &y1); *x = y1; *y = x1 - (a / b) * y1; return d; }
int main(int argc, char **argv) {
    u64 b = atoi(argv[1]); int s = atoi(argv[2]), Pmax = atoi(argv[3]), mode = atoi(argv[4]);
    u64 B = 1; for (int i = 0; i < s; i++) B *= b; u64 U = b * B, X0 = U / b; u128 N = (u128)B * U, PW = N * B;
    double cb = cbrt((double)b);
    u64 pp = 0; int aexp = 0; { u64 n = b; for (u64 d = 2; d <= n; d++) if (n % d == 0) { pp = d; while (n % d == 0) { n /= d; aexp++; } break; } if (n != 1) pp = 0; }
    long nKP = 0, fKP = 0, fW = 0, mW = 0;
    long shapes = 0, hard = 0, tested = 0, fK = 0, mK = 0, fsub = 0, fLY = 0, mLY = 0, nLT = 0, fLT = 0, mLT = 0, mLY2 = 0, mLT2 = 0; double maxLT = 0;
    double best = 0, besth = 0, bestq = 0; u64 qh = 0; int qal = 0, qbe = 0; u64 bh = 0, bk = 0; int bal = 0, bbe = 0;
    u64 *cnt = NULL, *cntm = NULL, cap = 0;
    for (int P = 2; P <= Pmax; P++) for (int al = 1; al < P; al++) {
        int be = P - al; if (gcdu(al, be) != 1) continue; int mx = al > be ? al : be;
        for (u64 h = 1; X0 + b * h * P < U; h++) {
            u64 g = gcdu((u64)(((u128)3 * b * h * h * al * be * P) % B), B);
            u64 D = h * mx;
            if (mode == 2) {   /* LY0c for every class triple, any g */
                u64 bound = g * (2 * ((P - 1) / g) + 1), bm = g * (2 * ((P - 2) / g) + 1);
                u64 g1 = gcdu((u64)(((u128)3 * h * h * al * be * P) % B), B), bm2 = g1 * (2 * ((P - 1) / g1) + 1);   /* mutant 2: without the factor b */
                for (u64 x1 = X0; x1 + b * h * P < U; x1++) {
                    u64 x[3] = { x1, x1 + b * h * al, x1 + b * h * P }, k = 0, kc = 0;
                    for (u64 y = 0; y < B; y++) { u64 w[3]; u128 cc[3];
                        for (int i = 0; i < 3; i++) { u128 n = (u128)x[i] * B + y; u128 c3 = (n * n % PW) * n % PW; cc[i] = c3; w[i] = (u64)(c3 / N); }
                        if (w[0] == w[1] && w[1] == w[2]) { k++; if (cc[0] != cc[1] || cc[1] != cc[2]) kc++; } }
                    if (k > bound) fLY++; if (k > bm) mLY++; if (k > bm2) mLY2++;
                    if (k && kc == 0) { nLT++; if ((double)k > pow(3, 2.0 / 3) * cb * h + 1 + 1e-9) fLT++; if ((double)k > pow(3, 2.0 / 3) * h + 1 + 1e-9) mLT++; if ((double)k > (double)h / 2 + 1) mLT2++; if ((k - 1.0) / h > maxLT) maxLT = (k - 1.0) / h; }
                }
            }
            if (g < (u64)P) continue;
            shapes++;
            i64 u, v; egcd(al, P, &u, &v);
            i128 Kz = (i128)u * al * al + (i128)v * P * P; i64 K = (i64)(Kz % (i128)g); if (K < 0) K += g;
            u128 g2 = (u128)g * g; double V = (double)g * (double)g / ((double)P * (double)B);
            if (g > cap) { cap = g; cnt = realloc(cnt, cap * 8); cntm = realloc(cntm, cap * 8); }
            for (u64 c = 0; c < g; c++) {   /* direct count of kub(c) and of the mutant */
                u64 k = 0, km = 0;
                for (u64 z = 0; z < g; z++) { i128 a = (i128)(((u128)3 * h % g2) * (((u128)z * ((u128)z + (u128)c * g)) % g2) % g2); if (a > (i128)g2 / 2) a -= g2; double av = (double)(a < 0 ? -a : a); if (av < V) k++; if (av < V / 2) km++; }
                cnt[c] = k; cntm[c] = km;
            }
            u64 K1 = 0; for (u64 c = 0; c < g; c++) if (cnt[c] > K1) K1 = cnt[c];
            double r = (double)K1 / D; int ish = g2 > (u128)P * B * gcdu((u64)g2, 3 * h); hard += ish;
            if (pp) {   /* Theorem KPc checks */
                int m = 0, tt = (pp == 3), q = 0, gam = 0; { u64 x = h; while (x % pp == 0) { x /= pp; m++; } x = (u64)al * be * P; while (x % pp == 0) { x /= pp; q++; } x = g; while (x % pp == 0) { x /= pp; gam++; } }
                double rh = pp == 2 ? 4 : 2, Z = (tt + m >= 2 * gam) ? (double)g : pow(pp, (tt + m) / 2), carry = 0;
                if (tt + m < 2 * gam) { double Wv = V / pow(pp, tt + m);
                    if (Wv > pow(pp, aexp + m + q) / P * (1 + 1e-12)) fW++;
                    if (Wv > pow(pp, m + q) / P * (1 + 1e-12)) mW++;
                    carry = 2 * rh * ((double)pp * pp / (pp * pp - 1.0) * Wv + (double)pp / (pp - 1.0) * V / g); }
                nKP++; if ((double)K1 > Z + carry + 1e-9 || (double)K1 > sqrt(3.0 * h) + 2 * rh * ((double)pp * pp / (pp * pp - 1.0)) * b * h + rh * pp / (pp - 1.0) + 1e-9) fKP++;
            }
            { double q = (double)K1 / (2 * sqrt(V / (3.0 * h)) + sqrt(3.0 * h) + 3); if (q > bestq) { bestq = q; qh = h; qal = al; qbe = be; } }
            if (r > best) { best = r; bh = h; bal = al; bbe = be; bk = K1; } if (ish && r > besth) besth = r;
            if (mode == 2) {
                u64 G0 = B / g;
                for (u64 x1 = X0; x1 + b * h * P < U; x1++) {
                    u64 c = (u64)((2 * (u128)x1 + (u128)b * h * K) % g);
                    u64 x[3] = { x1, x1 + b * h * al, x1 + b * h * P }, k = 0;
                    for (u64 y = 0; y < B; y++) { u64 w[3];
                        for (int i = 0; i < 3; i++) { u128 n = (u128)x[i] * B + y; u128 c3 = (n * n % PW) * n % PW; w[i] = (u64)(c3 / N); }
                        if (w[0] == w[1] && w[1] == w[2]) { k++; if (y % G0) fsub++; } }
                    tested++; if (k > cnt[c]) fK++; if (k > cntm[c]) mK++;
                }
            }
        }
    }
    printf("b=%llu s=%d e=1 Pmax=%d: class shapes with g>=P %ld (hard %ld); max kub/D %.4f (h=%llu al=%d be=%d kub=%llu), hard %.4f; b^(1/3)=%.3f",
           (unsigned long long)b, s, Pmax, shapes, hard, best, (unsigned long long)bh, bal, bbe, (unsigned long long)bk, besth, cb);
    if (mode == 2) printf(" | tests: triples %ld, Kc fails %ld (y outside (B/g)Z %ld), mutant V/2 %ld; LY0c fails %ld, mutant %ld; LY0c mutant without b %ld; LTc carry-free %ld fails %ld, mutant (no b^(1/3)) %ld, mutant (k <= h/2 + 1) %ld, max (k-1)/h %.3f", tested, fK, fsub, mK, fLY, mLY, mLY2, nLT, fLT, mLT, mLT2, maxLT);
    printf(" | max kub/(2sqrt(V/3h)+sqrt(3h)+3) %.4f (h=%llu al=%d be=%d)", bestq, (unsigned long long)qh, qal, qbe);
    if (pp) printf(" | KPc: shapes %ld fails %ld; W <= p^(a+m+q)/P fails %ld, mutant (without p^a) %ld", nKP, fKP, fW, mW);
    printf("\n");
    return 0;
}
