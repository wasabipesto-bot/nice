/* ends.c -- XII-9 kill test driver.
 * Compiles PUSH24/XII6/bridge.c UNMODIFIED (a copy named bridge.c must sit next to this file; its sha256 is
 * recorded in NOTES.md) and adds one mode:
 *
 *   ends ends NUM DEN b1 [b2 ...]
 *       for each base b: every digit 1 <= x <= m-1 with J(x) >= C or K(x) >= C, C = max(9, ceil(NUM*m/DEN))
 *       (clamped to L-1), with the exact end:
 *           E b x J end      /   E b x K end
 *       then   B b C=<cut> nJ=<count> nK=<count> survJ=<sieve survivors> survK=<...>
 *
 *   ends brutelist NUM DEN b...      the same E lines from exact ends of every digit (validation)
 *   ends rdig NUM DEN  < lines       decide "end >= C" for listed digits only (see do_rdig)
 *
 * The digits are found by bridge.c's probe sieve at cut C (sieve_low / sieve_high: a digit is discarded only on
 * an exhibited collision inside the window, which proves end < C) followed by its definitional recurrences
 * J_exact / K_exact for the survivors.  Every other mode is passed to bridge.c's own main.
 */
#define main bridge_main
#include "bridge.c"
#undef main

static void do_ends(u64 b, u64 num, u64 den) {
    base_t B; base_init(&B, b);
    u64 m = B.m, C = (num * m + den - 1) / den;
    if (C < 9) C = 9;
    if (C > B.L - 1) C = B.L - 1;
    build_tables(&B);
    u64 nJ = 0, nK = 0, sJ = 0, sK = 0;
    for (u64 x = 1; x < m; x++) {
        if (sieve_low(&B, x, C)) {
            sJ++;
            u64 J = J_exact(&B, x);
            if (J >= C) { printf("E %llu %llu J %llu\n", (unsigned long long)b, (unsigned long long)x, (unsigned long long)J); nJ++; }
        }
        if (sieve_high(&B, x, C)) {
            sK++;
            u64 K = K_exact(&B, x);
            if (K >= C) { printf("E %llu %llu K %llu\n", (unsigned long long)b, (unsigned long long)x, (unsigned long long)K); nK++; }
        }
    }
    printf("B %llu C=%llu nJ=%llu nK=%llu survJ=%llu survK=%llu\n", (unsigned long long)b, (unsigned long long)C,
           (unsigned long long)nJ, (unsigned long long)nK, (unsigned long long)sJ, (unsigned long long)sK);
    base_free(&B);
}

/* brutelist NUM DEN b...: the same E lines from the exact ends of every digit (no sieve); for validation */
static void do_brutelist(u64 b, u64 num, u64 den) {
    base_t B; base_init(&B, b);
    u64 m = B.m, C = (num * m + den - 1) / den;
    if (C < 9) C = 9;
    if (C > B.L - 1) C = B.L - 1;
    for (u64 x = 1; x < m; x++) {
        u64 J = J_exact(&B, x), K = K_exact(&B, x);
        if (J >= C) printf("E %llu %llu J %llu\n", (unsigned long long)b, (unsigned long long)x, (unsigned long long)J);
        if (K >= C) printf("E %llu %llu K %llu\n", (unsigned long long)b, (unsigned long long)x, (unsigned long long)K);
    }
    base_free(&B);
}

/* rdig NUM DEN  (lines "b n x1 ... xn" on stdin): for each listed digit decide whether J(x) >= C or K(x) >= C,
 * C = max(9, ceil(NUM*m/DEN)), by the probe sieve at cut C (no tables: one extended Euclid per digit) and, for
 * the digits the sieve leaves undecided, the definitional recurrences.  Output per base:
 *     L b x J|K end        for every listed digit-end >= C (none is expected for the residual classes)
 *     S b C=<cut> n=<digits> und=<sieve survivors> long=<digit-ends >= C> chk=<FNV-1a of the digit list>   */
static void do_rdig(u64 num, u64 den) {
    static char line[1 << 16];
    while (fgets(line, sizeof line, stdin)) {
        char *q = line; u64 b = strtoull(q, &q, 10), n = strtoull(q, &q, 10);
        if (b < 101 || b > 16000001ULL) { fprintf(stderr, "rdig: bad base\n"); exit(2); }
        base_t B; base_init(&B, b);
        u64 m = B.m, C = (num * m + den - 1) / den;
        if (C < 9) C = 9;
        if (C > B.L - 1) C = B.L - 1;
        u64 und = 0, lng = 0, hs = 1469598103934665603ULL;
        for (u64 i = 0; i < n; i++) {
            u64 x = strtoull(q, &q, 10);
            if (x < 1 || x >= m) { fprintf(stderr, "rdig: bad digit b=%llu\n", (unsigned long long)b); exit(2); }
            char t[32]; snprintf(t, sizeof t, "%llu ", (unsigned long long)x); hs = fnv(hs, t);
            if (sieve_low(&B, x, C)) {
                und++;
                u64 J = J_exact(&B, x);
                if (J >= C) { lng++; printf("L %llu %llu J %llu\n", (unsigned long long)b, (unsigned long long)x, (unsigned long long)J); }
            }
            if (sieve_high(&B, x, C)) {
                und++;
                u64 K = K_exact(&B, x);
                if (K >= C) { lng++; printf("L %llu %llu K %llu\n", (unsigned long long)b, (unsigned long long)x, (unsigned long long)K); }
            }
        }
        printf("S %llu C=%llu n=%llu und=%llu long=%llu chk=%016llx\n", (unsigned long long)b, (unsigned long long)C,
               (unsigned long long)n, (unsigned long long)und, (unsigned long long)lng, (unsigned long long)hs);
        base_free(&B);
    }
    printf("RDIG-END\n");
}

int main(int argc, char **argv) {
    if (argc >= 4 && !strcmp(argv[1], "rdig")) { do_rdig(strtoull(argv[2], 0, 10), strtoull(argv[3], 0, 10)); return 0; }
    if (argc >= 5 && !strcmp(argv[1], "brutelist")) {
        u64 num = strtoull(argv[2], 0, 10), den = strtoull(argv[3], 0, 10);
        for (int i = 4; i < argc; i++) do_brutelist(strtoull(argv[i], 0, 10), num, den);
        return 0;
    }
    if (argc >= 5 && !strcmp(argv[1], "ends")) {
        u64 num = strtoull(argv[2], 0, 10), den = strtoull(argv[3], 0, 10);
        for (int i = 4; i < argc; i++) {
            u64 b = strtoull(argv[i], 0, 10);
            if (b < 101 || b > 16000001ULL || den == 0) { fprintf(stderr, "ends: 101 <= b <= 16000001\n"); return 2; }
            do_ends(b, num, den);
            fflush(stdout);
        }
        return 0;
    }
    return bridge_main(argc, argv);
}
