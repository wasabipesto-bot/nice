/* Referee's own box-norm evaluator (written before reading EX/q6/tbox.c).
   Lambda = E_{n0} E_{r,r'<R} |E_{s<S} F(n0+r+s b^mu) conj F(n0+r'+s b^mu)|^2,
   F(m) = prod_{j in flat} e(d_j(m^3)^2 / b), free factors == 1 ("flat-only").
   n0 runs over every stride-th integer of [b^(L-1), b^L - R - S b^mu).
   ctrl=1: the digit d_j(m^3) is replaced by an independent uniform digit for each (m, j) (seeded LCG/xorshift).
   usage: rbox b L mu R S stride ctrl seed j1 [j2 ...] */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <complex.h>
#include <stdint.h>

static uint64_t st;
static uint64_t xr(void) { st ^= st << 13; st ^= st >> 7; st ^= st << 17; return st; }

int main(int argc, char **argv) {
    if (argc < 10) { fprintf(stderr, "usage\n"); return 1; }
    int b = atoi(argv[1]), L = atoi(argv[2]), mu = atoi(argv[3]), R = atoi(argv[4]), S = atoi(argv[5]);
    int stride = atoi(argv[6]), ctrl = atoi(argv[7]);
    st = 88172645463325252ULL ^ (uint64_t)atoll(argv[8]) * 0x9E3779B97F4A7C15ULL; if (!st) st = 1;
    int nf = argc - 9; int fl[32]; for (int i = 0; i < nf; i++) fl[i] = atoi(argv[9 + i]);
    uint64_t lo = 1, bm = 1; for (int i = 0; i < L - 1; i++) lo *= b; uint64_t hi = lo * b;
    for (int i = 0; i < mu; i++) bm *= b;
    uint64_t span = hi - lo;
    double complex *Fv = malloc(sizeof(double complex) * span);
    for (uint64_t m = lo; m < hi; m++) {
        unsigned __int128 c = (unsigned __int128)m * m * m;
        double ph = 0;
        for (int i = 0; i < nf; i++) {
            unsigned __int128 x = c; for (int k = 0; k < fl[i]; k++) x /= b;
            int d = (int)(x % b);
            if (ctrl) d = (int)(xr() % b);
            ph += (double)((d * d) % b) / b;
        }
        Fv[m - lo] = cexp(2 * M_PI * I * ph);
    }
    uint64_t top = hi - R - (uint64_t)S * bm;
    double tot = 0; long cnt = 0;
    double complex F[64][64];
    for (uint64_t n0 = lo; n0 < top; n0 += stride) {
        for (int r = 0; r < R; r++) for (int s = 0; s < S; s++) F[r][s] = Fv[n0 + r + s * bm - lo];
        double acc = 0;
        for (int r = 0; r < R; r++) for (int r2 = 0; r2 < R; r2++) {
            double complex g = 0;
            for (int s = 0; s < S; s++) g += F[r][s] * conj(F[r2][s]);
            acc += creal(g) * creal(g) + cimag(g) * cimag(g);
        }
        tot += acc / ((double)R * R * S * S); cnt++;
    }
    double floorv = 1.0 / R + 1.0 / S - 1.0 / ((double)R * S);
    double model = floorv + (1 - floorv) * pow(b, -2.0 * nf);
    printf("b=%d L=%d mu=%d R=%d S=%d stride=%d ctrl=%d seed=%s flat=", b, L, mu, R, S, stride, ctrl, argv[8]);
    for (int i = 0; i < nf; i++) printf("%d%s", fl[i], i + 1 < nf ? "," : "");
    printf(" boxes=%ld Lambda=%.5f floor=%.5f model=%.5f\n", cnt, tot / cnt, floorv, model);
    return 0;
}
