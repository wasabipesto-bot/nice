/* conj6k2 (k = 26 leg): mask packing moved out of the Lean interpreter (UNTRUSTED, like gen/benes.c).
 * Reads the compact certificate written by gen/benes (2k-1 stage masks of 2^k bits, stage s at offset s*2^k/8,
 * bit i = byte i/8 bit i%8) and writes the pack literals of `#c6pack` already in field layout:
 *   P_q = sum over r <= k with s = q(k+1)+r < 2k-1 of (mask of stage s, its 2^k bits spread to fields of width k+1)
 *         shifted left by r,
 * i.e. bit (k+1)*i + r of P_q = bit i of the mask of stage q(k+1)+r. The value is exactly what `#c6pack PRE k f q`
 * computes (Gen.lean, `maskOf`, `spreadW`); `#c6packf` reads it with `natOfBytes`. Output file <out>_<q>.bin:
 * (k+1)*2^k/8 bytes, little-endian. The masks are untrusted data either way (`chain_sound` holds for every list
 * of stages), so where they are packed does not matter for soundness.
 * Usage: pack <cert.bin> <k> <out-prefix>       (writes <out-prefix>_0.bin, …, one per pack) */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>

int main(int argc, char **argv) {
    if (argc != 4) { fprintf(stderr, "usage: pack cert k out-prefix\n"); return 2; }
    int k = atoi(argv[2]);
    if (k < 3 || k > 30) { fprintf(stderr, "k out of range\n"); return 2; }
    unsigned long N = 1UL << k, nb = N / 8, w = (unsigned long)k + 1;
    int ns = 2 * k - 1, npk = (2 * k - 2) / (k + 1) + 1;
    FILE *f = fopen(argv[1], "rb");
    if (!f) { perror("cert"); return 2; }
    uint8_t *m = malloc((size_t)ns * nb);
    if (fread(m, 1, (size_t)ns * nb, f) != (size_t)ns * nb || fgetc(f) != EOF) {
        fprintf(stderr, "certificate size is not (2k-1)*2^k/8\n"); return 3;
    }
    fclose(f);
    size_t ob = (size_t)w * N / 8;
    uint8_t *P = malloc(ob);
    for (int q = 0; q < npk; q++) {
        memset(P, 0, ob);
        for (unsigned long r = 0; r < w; r++) {
            long s = (long)q * (long)w + (long)r;
            if (s >= ns) break;
            const uint8_t *ms = m + (size_t)s * nb;
            for (unsigned long i = 0; i < N; i++)
                if (ms[i >> 3] >> (i & 7) & 1) {
                    uint64_t bit = (uint64_t)w * i + r;
                    P[bit >> 3] |= (uint8_t)(1u << (bit & 7));
                }
        }
        char name[4096];
        snprintf(name, sizeof name, "%s_%d.bin", argv[3], q);
        FILE *o = fopen(name, "wb");
        if (!o || fwrite(P, 1, ob, o) != ob || fclose(o) != 0) { perror(name); return 4; }
        printf("pack k=%d q=%d stages=%ld..%ld bytes=%zu file=%s\n", k, q, (long)q * (long)w,
               ((long)q + 1) * (long)w - 1 < ns - 1 ? ((long)q + 1) * (long)w - 1 : ns - 1, ob, name);
    }
    free(P); free(m);
    return 0;
}
