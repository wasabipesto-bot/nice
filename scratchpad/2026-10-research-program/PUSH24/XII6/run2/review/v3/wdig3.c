/* review harness for v3: the production word check (word_check: linear product, modular check, schoolbook
 * cross-check when L <= 20,000) on one word, then dump the digit strings of n^2 and n^3 (uint32: XLS2, XLC2, digits).
 * usage: wdig3 b a c v outfile.  Includes the frozen v3 source unchanged. */
#define main c12x_main
#include "c12x_v3.c"
#undef main
int main(int argc, char **argv) {
    if (argc != 6) { fprintf(stderr, "usage: wdig3 b a c v outfile\n"); return 2; }
    long b = atol(argv[1]); word_bufs(b);
    double t0 = cpu_s();
    int r = word_check(atol(argv[2]), atol(argv[3]), atoi(argv[4]));
    double t1 = cpu_s();
    FILE *f = fopen(argv[5], "wb"); if (!f) return 4;
    uint32_t h[2] = { (uint32_t)XLS2, (uint32_t)XLC2 }; fwrite(h, 4, 2, f);
    for (int i = 0; i < XLS2; i++) { uint32_t d = (uint32_t)XS2[i]; fwrite(&d, 4, 1, f); }
    for (int i = 0; i < XLC2; i++) { uint32_t d = (uint32_t)XC2[i]; fwrite(&d, 4, 1, f); }
    if (fclose(f)) return 4;
    printf("wdig b=%ld a=%s c=%s v=%s L=%ld len2=%d len3=%d verdict=%s cpu=%.3f\n", b, argv[2], argv[3], argv[4], (long)Lr, XLS2, XLC2, r ? "NICE" : "not", t1 - t0);
    word_free(); (void)c12x_main;
    return 0;
}
