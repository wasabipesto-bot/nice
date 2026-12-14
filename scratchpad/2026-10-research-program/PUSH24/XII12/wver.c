/* wver.c -- XII-12 independent witness verifier (shares no code with wit.c / k3.h).
 * Usage: wver BLOCK.bin   -> one line  "V Mlo Mhi primes P digits D ends_ok E fails F first_fail_M last_fail_M status"
 * Checks, for the block [Mlo, Mhi) of the header:
 *  (1) completeness: the records list exactly the primes 5 <= M < Mhi, M >= Mlo, in increasing order (own sieve of
 *      Eratosthenes on the segment, own trial division for the small primes);
 *  (2) the class: for M = 2 (mod 3) exactly 2 digits, one with 3x'^3 = 1 and one with 3x'^3 = -1 (mod M) (cubing is a
 *      bijection, so this is all of K3); for M = 1 (mod 3) exactly 6 distinct x' with 3x'^3 = +-1 when
 *      3^((M-1)/3) = 1 (mod M) (each cubic 3X^3 -+ 1 has at most 3 roots, so 6 distinct roots are all of them), and 0
 *      digits otherwise (then +-1/3 is not a cube); 0 < x' < M;
 *  (3) every witness: positions inside the windows of U = ceil(13m/100) (U <= L-1, U >= 8), and the two digits equal,
 *      computed from the definitions:
 *        high: digit i+1 after the point of x^e/m^e = floor(b * (x^e b^i mod m^e) / m^e), e = 2, 3; the leading-zero
 *              counts z2, z3 computed the same way; windows: square index in [z2, U-4], cube index in [z3, U-5];
 *        low : position j of the b-adic x^2/m^2 (j >= 2):  floor(b c / m^2), c = -x^2 b^-(j+1) mod m^2;
 *              position j of the b-adic -x^3/m^3 (j >= 3): floor((b (c + [c=0] m^3) - 1)/m^3), c = x^3 b^-(j+1) mod m^3
 *              (PROOF.md Lemma 1); windows: square position in [2, U-1], cube position in [3, U-1];
 *  (4) the trailer: counts and the FNV-1a hash of the record bytes. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned __int128 U128;
typedef uint64_t W64;

static W64 mm64(W64 a, W64 b, W64 n) { return (W64)((U128)a * b % n); }
static W64 pw64(W64 a, W64 e, W64 n) { W64 r = 1 % n; a %= n; while (e) { if (e & 1) r = mm64(r, a, n); a = mm64(a, a, n); e >>= 1; } return r; }
/* a*b mod n for n < 2^100, a, b < n: binary double-and-add */
static U128 mm128(U128 a, U128 b, U128 n) {
    U128 r = 0; int top = 127; while (top >= 0 && !((b >> top) & 1)) top--;
    for (int i = top; i >= 0; i--) {
        r <<= 1; if (r >= n) r -= n;
        if ((b >> i) & 1) { r += a; if (r >= n) r -= n; }
    }
    return r;
}
static U128 pw128(U128 a, W64 e, U128 n) { U128 r = 1 % n; a %= n; while (e) { if (e & 1) r = mm128(r, a, n); a = mm128(a, a, n); e >>= 1; } return r; }

static W64 h = 1469598103934665603ULL;
static const unsigned char *buf; static size_t blen, pos;
static void need(size_t n) { if (pos + n > blen) { printf("V ERROR truncated\n"); exit(2); } }
static void rd(void *p, size_t n) { need(n); memcpy(p, buf + pos, n); for (size_t i = 0; i < n; i++) { h ^= buf[pos + i]; h *= 1099511628211ULL; } pos += n; }

static int isprime_small(W64 p) { if (p < 2) return 0; for (W64 d = 2; d * d <= p; d++) if (p % d == 0) return 0; return 1; }

int main(int argc, char **argv) {
    if (argc < 2) { fprintf(stderr, "usage: wver file\n"); return 1; }
    FILE *f = fopen(argv[1], "rb"); if (!f) { perror("open"); return 1; }
    fseek(f, 0, SEEK_END); blen = (size_t)ftell(f); fseek(f, 0, SEEK_SET);
    unsigned char *b0 = malloc(blen); if (fread(b0, 1, blen, f) != blen) { printf("V ERROR read\n"); return 2; } fclose(f);
    buf = b0; pos = 0;
    if (blen < 24 || memcmp(buf, "XII12W1\0", 8)) { printf("V ERROR magic\n"); return 2; }
    W64 Mlo, Mhi; memcpy(&Mlo, buf + 8, 8); memcpy(&Mhi, buf + 16, 8); pos = 24;
    /* own sieve of [Mlo, Mhi) */
    W64 n = Mhi - Mlo; unsigned char *comp = calloc(n + 1, 1);
    W64 r = 1; while (r * r < Mhi) r++;
    for (W64 p = 2; p <= r; p++) {
        if (!isprime_small(p)) continue;
        W64 st = ((Mlo + p - 1) / p) * p; if (st < p * p) st = p * p;
        for (W64 q = st; q < Mhi; q += p) comp[q - Mlo] = 1;
    }
    W64 np = 0, nd = 0, ok = 0, fails = 0, ff = 0, lf = 0, bad = 0;
    for (W64 M = Mlo; M < Mhi; M++) {
        if (M < 5 || comp[M - Mlo] || M < 2) continue;
        if (M < 1000 && !isprime_small(M)) continue;
        uint32_t M32; uint8_t nn; rd(&M32, 4); rd(&nn, 1);
        if (M32 != M) { printf("V ERROR prime list: expected %llu got %u\n", (unsigned long long)M, M32); return 3; }
        np++;
        int expect;
        if (M % 3 == 2) expect = 2; else expect = (pw64(3, (M - 1) / 3, M) == 1) ? 6 : 0;
        if (nn != expect) { printf("V ERROR digit count M=%llu got %u expect %d\n", (unsigned long long)M, nn, expect); return 3; }
        W64 xs[6]; int np1 = 0, nm1 = 0;
        W64 m = 3 * M, bb = m + 1, L = (bb + 4) / 5, U = (13 * m + 99) / 100;
        if (!(U + 1 <= L && U >= 8)) { printf("V ERROR U M=%llu\n", (unsigned long long)M); return 3; }
        U128 m2 = (U128)m * m, m3 = m2 * m;
        W64 binv2 = (W64)((m2 + 1 - m) % m2);                   /* 1 - m mod m^2 */
        U128 binv3 = (m3 + 1 - m + m2) % m3;                     /* 1 - m + m^2 mod m^3 */
        if (mm64(bb % (W64)m2, binv2, (W64)m2) != 1 % (W64)m2 || mm128(bb, binv3, m3) != 1) { printf("V ERROR binv\n"); return 3; }
        for (int i = 0; i < nn; i++) {
            uint32_t xp; int8_t t; int32_t rec[4];
            rd(&xp, 4); rd(&t, 1); rd(rec, 16);
            nd++;
            if (xp == 0 || xp >= M) { printf("V ERROR x' range M=%llu\n", (unsigned long long)M); return 3; }
            for (int k = 0; k < i; k++) if (xs[k] == xp) { printf("V ERROR dup x' M=%llu\n", (unsigned long long)M); return 3; }
            xs[i] = xp;
            W64 v = mm64(3, mm64(mm64(xp, xp, M), xp, M), M);
            if (t == 1 && v == 1) np1++; else if (t == -1 && v == M - 1) nm1++;
            else { printf("V ERROR class M=%llu x'=%u\n", (unsigned long long)M, xp); return 3; }
            W64 x = 3 * (W64)xp;
            U128 x2 = (U128)x * x, X = x2 * x;
            /* ---- low end ---- */
            if (rec[0] < 0 || rec[1] < 0) { fails++; if (!ff) ff = M; lf = M; printf("F %llu %u %d J\n", (unsigned long long)M, xp, t); }
            else {
                W64 jc = (W64)rec[0], js = (W64)rec[1];
                if (jc < 3 || jc > U - 1 || js < 2 || js > U - 1) { printf("V ERROR low window M=%llu\n", (unsigned long long)M); return 3; }
                U128 cc = mm128(X % m3, pw128(binv3, jc + 1, m3), m3);
                W64 dc = (W64)(((U128)bb * (cc == 0 ? m3 : cc) - 1) / m3);
                W64 c2 = mm64((W64)((m2 - x2 % m2) % m2), pw64(binv2, js + 1, (W64)m2), (W64)m2);
                W64 ds = (W64)(((U128)bb * c2) / m2);
                if (dc != ds || dc > m) { printf("V BAD low M=%llu x'=%u %llu %llu\n", (unsigned long long)M, xp, (unsigned long long)dc, (unsigned long long)ds); bad++; }
                else ok++;
            }
            /* ---- high end ---- */
            if (rec[2] < 0 || rec[3] < 0) { fails++; if (!ff) ff = M; lf = M; printf("F %llu %u %d K\n", (unsigned long long)M, xp, t); }
            else {
                W64 ic = (W64)rec[2], is = (W64)rec[3];
                W64 z2 = 0, z3 = 0;
                while (z2 < 3 && (W64)(((U128)bb * mm64((W64)(x2 % m2), pw64(bb, z2, (W64)m2), (W64)m2)) / m2) == 0) z2++;
                while (z3 < 4 && (W64)(((U128)bb * mm128(X % m3, pw128(bb, z3, m3), m3)) / m3) == 0) z3++;
                if (z2 > 1 || z3 > 2) { printf("V ERROR leading zeros M=%llu\n", (unsigned long long)M); return 3; }
                if (ic < z3 || ic + 5 > U || is < z2 || is + 4 > U) { printf("V ERROR high window M=%llu\n", (unsigned long long)M); return 3; }
                U128 cc = mm128(X % m3, pw128(bb, ic, m3), m3);
                W64 dc = (W64)(((U128)bb * cc) / m3);
                W64 c2 = mm64((W64)(x2 % m2), pw64(bb, is, (W64)m2), (W64)m2);
                W64 ds = (W64)(((U128)bb * c2) / m2);
                if (dc != ds) { printf("V BAD high M=%llu x'=%u\n", (unsigned long long)M, xp); bad++; }
                else ok++;
            }
        }
        if ((nn == 2 && !(np1 == 1 && nm1 == 1)) || (nn == 6 && !(np1 == 3 && nm1 == 3))) { printf("V ERROR signs M=%llu\n", (unsigned long long)M); return 3; }
    }
    W64 hh = h;
    need(40);
    if (memcmp(buf + pos, "XII12END", 8)) { printf("V ERROR trailer magic / extra records\n"); return 3; }
    W64 tnp, tnd, tnf, th; memcpy(&tnp, buf + pos + 8, 8); memcpy(&tnd, buf + pos + 16, 8); memcpy(&tnf, buf + pos + 24, 8); memcpy(&th, buf + pos + 32, 8);
    if (pos + 40 != blen) { printf("V ERROR trailing bytes\n"); return 3; }
    int status = (tnp == np && tnd == nd && tnf == fails && th == hh && bad == 0);
    printf("V %llu %llu primes %llu digits %llu ends_ok %llu fails %llu first_fail %llu last_fail %llu bad %llu %s\n",
           (unsigned long long)Mlo, (unsigned long long)Mhi, (unsigned long long)np, (unsigned long long)nd,
           (unsigned long long)ok, (unsigned long long)fails, (unsigned long long)ff, (unsigned long long)lf,
           (unsigned long long)bad, status ? "OK" : "MISMATCH");
    return status ? 0 : 4;
}
