/* myver.c -- independent checker (XII-12 check2) of the author's witness files.  Written from the definitions,
 * shares no code with wit.c / wver.c / k3.h.
 * Usage: myver BLOCK.bin SAMPLEFILE MODPOW_EVERY
 *  - own segmented sieve of [Mlo, Mhi): the records must list exactly the primes M >= 5 there, in order;
 *  - class: 0 < x' < M, t in {+1,-1}, 3x'^3 = t (mod M), distinct, count 2 (M = 2 mod 3: one per sign), 6 (three per
 *    sign) if M = 1 mod 3 and 3 is a cube (Euler), else 0;
 *  - every witness: digits from Lemma 1 (re-derived by the checker) with b^{+-n} mod m^e by the binomial expansion
 *    of (1+m)^{+-n}; for every MODPOW_EVERY-th digit-end also by plain modular exponentiation (must agree);
 *    windows from the definitions of J and K (z2, z3 from the first digits);
 *  - prints a block line with prime count and checksums, F lines for ends without witness;
 *  - SAMPLEFILE gets "S M n x'1 t1 ..." for a hash-sampled subset of primes and for primes near the range ends. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned __int128 u128;
typedef uint64_t u64;
typedef int64_t i64;

/* a*b mod n, n < 2^94, a,b < n: Horner over the 32-bit limbs of b */
static u128 mulm(u128 a, u128 b, u128 n) {
    u128 r = 0;
    for (int s = 64; s >= 0; s -= 32) {
        u64 limb = (u64)((b >> s) & 0xffffffffu);
        r = ((r << 32) + a * limb) % n;
    }
    return r;
}
static u128 powm(u128 a, u64 e, u128 n) {
    u128 r = 1 % n; a %= n;
    while (e) { if (e & 1) r = mulm(r, a, n); a = mulm(a, a, n); e >>= 1; }
    return r;
}
static u64 powm64(u64 a, u64 e, u64 n) {
    u64 r = 1 % n; a %= n;
    while (e) { if (e & 1) r = (u64)((u128)r * a % n); a = (u64)((u128)a * a % n); e >>= 1; }
    return r;
}

static unsigned char *buf; static size_t blen, pos;
static void get(void *p, size_t n) { if (pos + n > blen) { printf("ERROR truncated\n"); exit(2); } memcpy(p, buf + pos, n); pos += n; }

int main(int argc, char **argv) {
    if (argc < 4) { fprintf(stderr, "usage\n"); return 1; }
    FILE *f = fopen(argv[1], "rb"); if (!f) { perror("open"); return 1; }
    fseek(f, 0, SEEK_END); blen = ftell(f); fseek(f, 0, SEEK_SET);
    buf = malloc(blen); if (fread(buf, 1, blen, f) != blen) { printf("ERROR read\n"); return 2; } fclose(f);
    FILE *sf = fopen(argv[2], "w"); u64 MPE = strtoull(argv[3], 0, 10);
    if (memcmp(buf, "XII12W1", 8)) { printf("ERROR magic\n"); return 2; }
    u64 Mlo, Mhi; memcpy(&Mlo, buf + 8, 8); memcpy(&Mhi, buf + 16, 8); pos = 24;
    /* base primes up to sqrt(Mhi) */
    u64 R = 2; while (R * R <= Mhi) R++;
    char *bs = calloc(R + 1, 1); u64 *bp = malloc(sizeof(u64) * (R + 1)); int nbp = 0;
    for (u64 i = 2; i <= R; i++) if (!bs[i]) { bp[nbp++] = i; for (u64 j = i * i; j <= R; j += i) bs[j] = 1; }
    const u64 SEG = 1 << 20; char *cs = malloc(SEG);
    u64 np = 0, sumM = 0, sumM2 = 0, nd = 0, ok = 0, nf = 0, nmp = 0, endctr = 0;
    for (u64 lo = Mlo; lo < Mhi; lo += SEG) {
        u64 hi = lo + SEG < Mhi ? lo + SEG : Mhi;
        memset(cs, 0, hi - lo);
        for (int k = 0; k < nbp; k++) {
            u64 p = bp[k]; if (p * p >= hi) break;
            u64 st = (lo + p - 1) / p * p; if (st < p * p) st = p * p;
            for (u64 q = st; q < hi; q += p) cs[q - lo] = 1;
        }
        for (u64 M = lo; M < hi; M++) {
            if (M < 5 || cs[M - lo]) continue;
            uint32_t M32; uint8_t n; get(&M32, 4); get(&n, 1);
            if (M32 != M) { printf("ERROR prime list expected %llu got %u\n", (unsigned long long)M, M32); return 3; }
            np++; sumM += M; sumM2 += M * M;
            int expect = (M % 3 == 2) ? 2 : (powm64(3, (M - 1) / 3, M) == 1 ? 6 : 0);
            if (n != expect) { printf("ERROR count M=%llu\n", (unsigned long long)M); return 3; }
            u64 m = 3 * M, b = m + 1, U = (13 * m + 99) / 100, L = (b + 4) / 5;
            if (U < 8 || U > L - 1) { printf("ERROR U\n"); return 3; }
            u64 m2 = m * m; u128 m3 = (u128)m2 * m;
            u128 bi3 = (m3 + 1 + (u128)m2 - m) % m3; u64 bi2 = m2 + 1 - m;
            if (mulm(b, bi3, m3) != 1 || (u128)b * bi2 % m2 != 1) { printf("ERROR inverse\n"); return 3; }
            u64 xs[6]; int cp = 0, cm = 0;
            u64 h = (M * 2654435761u) & 0xffffffffu;
            int samp = h < 0xffffffffu / 1500 || M < 25077 || M >= 654380000;
            if (samp) fprintf(sf, "S %llu %d", (unsigned long long)M, n);
            for (int d = 0; d < n; d++) {
                uint32_t xp; int8_t t; int32_t w[4];
                get(&xp, 4); get(&t, 1); get(w, 16); nd++;
                if (samp) fprintf(sf, " %u %d", xp, t);
                if (xp == 0 || xp >= M) { printf("ERROR xrange\n"); return 3; }
                for (int k = 0; k < d; k++) if (xs[k] == xp) { printf("ERROR dup\n"); return 3; }
                xs[d] = xp;
                u64 c3 = (u64)((u128)3 * xp % M * xp % M * xp % M);
                if (t == 1 && c3 == 1) cp++; else if (t == -1 && c3 == M - 1) cm++; else { printf("ERROR class M=%llu\n", (unsigned long long)M); return 3; }
                u64 x = 3 * (u64)xp; u64 x2 = x * x; u128 X = (u128)x2 * x;
                /* low end: cube position jc (b-adic -X/m^3), square position js (b-adic x^2/m^2) */
                if (w[0] < 0 || w[1] < 0) { nf++; printf("F %llu %u %d J\n", (unsigned long long)M, xp, t); }
                else {
                    u64 jc = w[0], js = w[1];
                    if (jc < 3 || jc > U - 1 || js < 2 || js > U - 1) { printf("ERROR lowwin M=%llu\n", (unsigned long long)M); return 3; }
                    u64 nc = jc + 1, ns = js + 1;
                    /* (1+m)^{-n} = 1 - n m + C(n+1,2) m^2  (mod m^3);  (1+m)^{-n} = 1 - n m (mod m^2) */
                    u128 cb = (u128)((u128)nc * (nc + 1) / 2 % m) * m2;
                    u128 ib3 = (m3 + 1 - (u128)(nc % m2) * m + cb) % m3;
                    u64 ib2 = (u64)((m2 + 1 - (u128)(ns % m) * m) % m2);
                    int mp = (endctr++ % MPE) == 0;
                    if (mp) {
                        nmp++;
                        if (powm(bi3, nc, m3) != ib3 || powm64(bi2, ns, m2) != ib2) { printf("BAD binomial low M=%llu\n", (unsigned long long)M); return 4; }
                    }
                    u128 c = mulm(X % m3, ib3, m3);
                    if (c == 0) { printf("ERROR c=0\n"); return 3; }
                    u64 dc = (u64)(((u128)b * c - 1) / m3);
                    u64 cs2 = (u64)((u128)(m2 - x2 % m2) % m2 * ib2 % m2);
                    u64 ds = (u64)((u128)b * cs2 / m2);
                    if (dc != ds || dc >= b) { printf("BAD low M=%llu x'=%u\n", (unsigned long long)M, xp); return 4; }
                    ok++;
                }
                /* high end */
                if (w[2] < 0 || w[3] < 0) { nf++; printf("F %llu %u %d K\n", (unsigned long long)M, xp, t); }
                else {
                    u64 ic = w[2], is = w[3];
                    /* first digits by long division: digit i of Z/m^e = floor(b r_{i}/m^e), r_{i+1} = b r_i mod m^e */
                    u64 z2 = 0, z3 = 0; { u128 r = x2 % m2; while (z2 < 4) { u128 tt = r * b; if (tt / m2) break; r = tt % m2; z2++; } }
                    { u128 r = X % m3; while (z3 < 4) { u128 tt = r * b; if (tt / m3) break; r = tt % m3; z3++; } }
                    if (z2 > 1 || z3 > 2) { printf("ERROR zeros\n"); return 3; }
                    if (ic < z3 || ic + 5 > U || is < z2 || is + 4 > U) { printf("ERROR highwin M=%llu\n", (unsigned long long)M); return 3; }
                    u128 cb = (u128)((u128)ic * (ic - (ic > 0)) / 2 % m) * m2;
                    if (ic == 0) cb = 0;
                    u128 pb3 = (1 + (u128)(ic % m2) * m + cb) % m3;
                    u64 pb2 = (u64)((1 + (u128)(is % m) * m) % m2);
                    int mp = (endctr++ % MPE) == 0;
                    if (mp) {
                        nmp++;
                        if (powm(b, ic, m3) != pb3 || powm64(b, is, m2) != pb2) { printf("BAD binomial high M=%llu\n", (unsigned long long)M); return 4; }
                    }
                    u128 c = mulm(X % m3, pb3, m3);
                    u64 dc = (u64)((u128)b * c / m3);
                    u64 cs2 = (u64)((u128)(x2 % m2) * pb2 % m2);
                    u64 ds = (u64)((u128)b * cs2 / m2);
                    if (dc != ds) { printf("BAD high M=%llu x'=%u\n", (unsigned long long)M, xp); return 4; }
                    ok++;
                }
            }
            if ((n == 2 && !(cp == 1 && cm == 1)) || (n == 6 && !(cp == 3 && cm == 3))) { printf("ERROR signs\n"); return 3; }
            if (samp) fprintf(sf, "\n");
        }
    }
    if (pos + 40 != blen || memcmp(buf + pos, "XII12END", 8)) { printf("ERROR trailer/extra\n"); return 3; }
    fclose(sf);
    printf("B %llu %llu primes %llu sumM %llu sumM2 %llu digits %llu ends_ok %llu fails %llu modpow_checked %llu OK\n",
           (unsigned long long)Mlo, (unsigned long long)Mhi, (unsigned long long)np, (unsigned long long)sumM,
           (unsigned long long)sumM2, (unsigned long long)nd, (unsigned long long)ok, (unsigned long long)nf,
           (unsigned long long)nmp);
    return 0;
}
