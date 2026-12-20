/* review harness: time c12x's exact() on one word, and run it on chosen words.
 * usage: xexact b a c v    (u = L - v, L = (b+3)/5).  Includes the frozen source unchanged. */
#define main c12x_main
#include "c12x.c"
#undef main
int main(int argc, char **argv) {
    if (argc != 5) { fprintf(stderr, "usage: xexact b a c v\n"); return 1; }
    long b = atol(argv[1]), a = atol(argv[2]), c = atol(argv[3]); int v = atoi(argv[4]);
    B = b; M = b - 1; Lr = (b + 3) / 5;
    int Lm = (int)Lr + 2;
    XN = calloc(Lm, sizeof(u64)); XS = calloc(2 * Lm + 2, sizeof(u64)); XC = calloc(3 * Lm + 3, sizeof(u64)); XCNT = calloc(b, sizeof(int));
    double t0 = cpu_s();
    int r = exact(a, c, v);
    double t1 = cpu_s();
    printf("xexact b=%ld L=%ld a=%ld c=%ld v=%d nice=%d len2=%d len3=%d cpu=%.3f\n", b, (long)Lr, a, c, v, r, XLS, XLC, t1 - t0);
    (void)c12x_main;
    return 0;
}
