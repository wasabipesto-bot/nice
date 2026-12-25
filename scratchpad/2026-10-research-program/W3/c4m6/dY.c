/* dY.c (C4-M6): exact max over x1 of |Y(triple)| for a class progression at e = 1 (direct windows), to compare
   with kub.  Usage: dY b s h [al be]   (triple x1, x1 + b h al, x1 + b h (al + be)); y runs over (B/g)Z, which
   contains Y(triple) when g >= P (Lemma Kc of W3/C4-M5.md); prints max |Y|, an argmax x1, and max |Y|/D. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 gcdu(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
int main(int argc, char **argv) {
    u64 b = atoi(argv[1]); int s = atoi(argv[2]); u64 h = atoll(argv[3]); int al = argc > 4 ? atoi(argv[4]) : 1, be = argc > 5 ? atoi(argv[5]) : 1, P = al + be;
    u64 B = 1; for (int i = 0; i < s; i++) B *= b; u64 U = b * B, X0 = U / b; u128 N = (u128)B * U, PW = N * B;
    u64 g = gcdu((u64)(((u128)3 * b * h * h * al * be * P) % B), B); u64 G0 = B / g;
    u64 best = 0, bx = 0;
    for (u64 x1 = X0; x1 + b * h * P < U; x1++) {
        u64 x[3] = { x1, x1 + b * h * al, x1 + b * h * P }, k = 0;
        for (u64 y = 0; y < B; y += G0) { u64 w[3];
            for (int i = 0; i < 3; i++) { u128 n = (u128)x[i] * B + y; u128 c3 = (n * n % PW) * n % PW; w[i] = (u64)(c3 / N); }
            if (w[0] == w[1] && w[1] == w[2]) k++; }
        if (k > best) { best = k; bx = x1; }
    }
    u64 D = h * (al > be ? al : be);
    printf("b=%llu s=%d h=%llu (al,be)=(%d,%d) g=%llu: max |Y(triple)| = %llu at x1=%llu, |Y|/D = %.3f\n", (unsigned long long)b, s, (unsigned long long)h, al, be, (unsigned long long)g, (unsigned long long)best, (unsigned long long)bx, (double)best / D);
    return 0;
}
