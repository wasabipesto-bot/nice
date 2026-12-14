/* wit.c -- XII-12 witness generator.  For every prime M in [Mlo, Mhi) (M >= 5), every class digit x = 3x' of
 * K3(3M) and both ends, find one cube digit and one square digit with equal values inside the end windows
 * (U = ceil(13 m / 100)):
 *   low end : cube position jc in [3, U-1], square position js in [2, U-1]         (b-adic x^2/m^2, -x^3/m^3)
 *   high end: cube index ic in [2, U-5], square index is in [1, U-4]  (0-based digit index after the point)
 * Such a pair shows J(x) <= U-1 (resp. K(x) <= U-1).  The generator is NOT trusted: every record is re-checked by
 * wver.c (separate program, own sieve, digits from the definitions).
 * Candidate search: scan cube positions outward from the one whose drift phase delta is nearest 0 (mod 3); for each
 * cube digit d, the at most two square indices with value d are found by inverting the square progression mod M.
 * Output (binary): header "XII12W1\0", u64 Mlo, u64 Mhi; per prime: u32 M, u8 n; per digit: u32 x', i8 t,
 * i32 lowC, i32 lowS, i32 highC, i32 highS (-1 = no witness); trailer "XII12END", u64 nprimes, u64 ndigits,
 * u64 nfail, u64 fnv.  Summary line on stdout.
 * Usage: wit Mlo Mhi out.bin */
#include <math.h>
#include <time.h>
#include "k3.h"

typedef struct {
    u64 M, m, b, x, t_is_pos, U;
    int t;
    u128 X, m2, m3, Xm3; u64 Xm2, Xm;
    u64 q, s, a0, be, r, rinv;
} ctx_t;

static inline u64 cube_high(const ctx_t *C, u64 i) {
    u64 m = C->m; u128 m2 = C->m2;
    u64 T1 = (u64)((u128)(i % m2) * C->Xm2 % m2);
    u64 h = (u64)(((u128)i * (i - 1) / 2) % m);
    u64 T2 = (u64)((u128)h * C->Xm % m);
    u128 c = (C->Xm3 + (u128)m * T1 + m2 * T2) % C->m3;
    return (u64)(((u128)C->b * c) / C->m3);
}
static inline u64 cube_low(const ctx_t *C, u64 j) {
    u64 m = C->m; u128 m2 = C->m2; u64 n = j + 1;
    u64 nx = (u64)((u128)n * C->Xm2 % m2);
    u64 T1 = (u64)((m2 - nx) % m2);
    u64 h = (u64)(((u128)n * (n + 1) / 2) % m);
    u64 T2 = (u64)((u128)h * C->Xm % m);
    u128 c = (C->Xm3 + (u128)m * T1 + m2 * T2) % C->m3;
    if (c == 0) return m;
    return (u64)(((u128)C->b * c - 1) / C->m3);
}
static inline u64 sq_high(const ctx_t *C, u64 i) {
    u64 A = (u64)((C->q + (u128)i * C->s) % C->m);
    return A + ((u128)A * C->m + (u128)C->s * C->b >= C->m2);
}
static inline u64 sq_low(const ctx_t *C, u64 j) {
    u64 A = (u64)((C->a0 + (u128)(j + 1) * C->s) % C->m);
    return A + ((u128)A * C->m + (u128)C->be * C->b >= C->m2);
}
/* square index with value d inside the window, or -1 */
static i64 lookup(const ctx_t *C, u64 d, int high) {
    u64 m = C->m, M = C->M, th = high ? C->q : C->a0, w = high ? C->s : C->be;
    for (int k = 0; k < 2; k++) {
        if (d < (u64)k) continue;
        u64 A = d - k;
        if (A >= m) continue;
        u64 car = ((u128)A * m + (u128)w * C->b >= C->m2);
        if (A + car != d) continue;
        if ((A % 3) != (th % 3)) continue;
        i64 e = ((i64)A - (i64)th) / 3;
        u64 em = (u64)(((e % (i64)M) + (i64)M) % (i64)M);
        u64 idx = mulmod(C->rinv, em, M);
        if (high) {                       /* index i in [1, U-4] */
            u64 i = idx; if (i < 1) i += M;
            if (i + 4 > C->U) continue;
            if (sq_high(C, i) != d) { fprintf(stderr, "lookup inconsistency H M=%llu\n", (unsigned long long)M); exit(6); }
            return (i64)i;
        } else {                          /* p = j+1 in [3, U] */
            u64 p = idx; if (p < 3) p += M;
            if (p > C->U) continue;
            u64 j = p - 1;
            if (sq_low(C, j) != d) { fprintf(stderr, "lookup inconsistency L M=%llu\n", (unsigned long long)M); exit(6); }
            return (i64)j;
        }
    }
    return -1;
}

static u64 g_cand = 0, g_maxscan = 0;
/* search one end; returns 1 and sets (*pc, *ps) on success */
static int search(const ctx_t *C, int high, i64 *pc, i64 *ps) {
    u64 M = C->M, m = C->m;
    i64 plo = high ? 2 : 3, phi = high ? (i64)C->U - 5 : (i64)C->U - 1;
    if (phi < plo) return 0;
    /* delta(pos) = h(k) mod 3, h(k) m^2 = Hc + 9 t k m;  high k = pos, low k = -pos-1 */
    i128 Hc;
    i128 xx = (i128)C->x * C->x;
    if (high) Hc = (i128)C->X - xx * (i128)m;
    else Hc = (i128)C->X - (i128)C->m3 + (i128)m * xx;
    i128 mod3 = (i128)3 * (i128)C->m2;
    i128 E0 = Hc % mod3; if (E0 < 0) E0 += mod3;
    double d0 = (double)E0 / (double)C->m2;            /* in [0,3) */
    double sl = 3.0 * C->t / (double)M;                 /* d delta / d k */
    double off, sg;
    if (high) { off = d0; sg = sl; } else { off = d0 - sl; sg = -sl; }   /* delta(pos) = off + sg*pos */
    /* zeros: pos = -off/sg + (3/|sg|) z = -off/sg + M z */
    double pc0 = fmod(-off / sg, (double)M); if (pc0 < 0) pc0 += (double)M;
    i64 start;
    double cand = pc0 + floor(((double)plo - pc0) / (double)M) * (double)M;
    while (cand < (double)plo) cand += (double)M;
    if (cand <= (double)phi) start = (i64)llround(cand);
    else {
        double dl = fmod(off + sg * plo, 3.0); if (dl < 0) dl += 3.0; dl = dl > 1.5 ? 3.0 - dl : dl;
        double dh = fmod(off + sg * phi, 3.0); if (dh < 0) dh += 3.0; dh = dh > 1.5 ? 3.0 - dh : dh;
        start = dl <= dh ? plo : phi;
    }
    if (start < plo) start = plo; if (start > phi) start = phi;
    u64 scanned = 0;
    for (i64 o = 0; ; o++) {
        int any = 0;
        for (int sgn = 0; sgn < 2; sgn++) {
            if (o == 0 && sgn == 1) continue;
            i64 pos = sgn ? start - o : start + o;
            if (pos < plo || pos > phi) continue;
            any = 1; scanned++;
            u64 d = high ? cube_high(C, (u64)pos) : cube_low(C, (u64)pos);
            i64 sp = lookup(C, d, high);
            if (sp >= 0) {
                *pc = pos; *ps = sp; g_cand += scanned; if (scanned > g_maxscan) g_maxscan = scanned;
                return 1;
            }
        }
        if (!any) break;
    }
    g_cand += scanned;
    return 0;
}

static u64 fnv_h = 1469598103934665603ULL;
static void fnv(const void *p, size_t n) { const unsigned char *c = p; for (size_t i = 0; i < n; i++) { fnv_h ^= c[i]; fnv_h *= 1099511628211ULL; } }
static void wr(FILE *f, const void *p, size_t n) { fnv(p, n); if (fwrite(p, 1, n, f) != n) { perror("write"); exit(7); } }

int main(int argc, char **argv) {
    if (argc < 4) { fprintf(stderr, "usage: wit Mlo Mhi out.bin\n"); return 1; }
    u64 Mlo = strtoull(argv[1], 0, 10), Mhi = strtoull(argv[2], 0, 10);
    if (Mlo < 5) Mlo = 5;
    if (Mhi > 2000000000ULL) { fprintf(stderr, "range too large for the 128-bit bounds\n"); return 1; }
    FILE *f = fopen(argv[3], "wb"); if (!f) { perror("open"); return 1; }
    char magic[8] = "XII12W1"; fwrite(magic, 1, 8, f); fwrite(&Mlo, 8, 1, f); fwrite(&Mhi, 8, 1, f);
    u64 np = 0, nd = 0, nfail = 0, n1 = 0, n2 = 0, n0 = 0;
    u64 SEG = 1 << 22; unsigned char *isp = malloc(SEG);
    time_t t0 = time(0);
    for (u64 lo = Mlo; lo < Mhi; lo += SEG) {
        u64 hi = lo + SEG < Mhi ? lo + SEG : Mhi;
        seg_sieve(lo, hi, isp);
        for (u64 M = lo; M < hi; M++) {
            if (!isp[M - lo] || M < 5) continue;
            u64 xp[6]; int tt[6];
            int n = class_digits(M, xp, tt);
            np++; if (M % 3 == 2) n2++; else if (n) n1++; else n0++;
            uint32_t M32 = (uint32_t)M; uint8_t n8 = (uint8_t)n;
            wr(f, &M32, 4); wr(f, &n8, 1);
            for (int di = 0; di < n; di++) {
                ctx_t C; memset(&C, 0, sizeof C);
                C.M = M; C.m = 3 * M; C.b = C.m + 1; C.x = 3 * xp[di]; C.t = tt[di];
                C.U = (13 * C.m + 99) / 100;
                C.m2 = (u128)C.m * C.m; C.m3 = C.m2 * C.m;
                C.X = (u128)C.x * C.x * C.x;
                C.Xm3 = C.X % C.m3; C.Xm2 = (u64)(C.X % C.m2); C.Xm = (u64)(C.X % C.m);
                u64 x2 = C.x * C.x;
                C.q = x2 / C.m; C.s = x2 % C.m;
                u64 nn = (u64)(C.m2 - x2); C.a0 = nn / C.m; C.be = nn % C.m;
                C.r = C.s / 3; C.rinv = invmod(C.r % M, M);
                i64 lc = -1, ls = -1, hc = -1, hs = -1;
                if (!search(&C, 0, &lc, &ls)) nfail++;
                if (!search(&C, 1, &hc, &hs)) nfail++;
                uint32_t x32 = (uint32_t)xp[di]; int8_t t8 = (int8_t)tt[di];
                int32_t rec[4] = { (int32_t)lc, (int32_t)ls, (int32_t)hc, (int32_t)hs };
                wr(f, &x32, 4); wr(f, &t8, 1); wr(f, rec, 16);
                nd++;
            }
        }
        fprintf(stderr, "progress %llu/%llu primes %llu digits %llu fails %llu cand %llu elapsed %ld\n",
                (unsigned long long)(hi - Mlo), (unsigned long long)(Mhi - Mlo), (unsigned long long)np,
                (unsigned long long)nd, (unsigned long long)nfail, (unsigned long long)g_cand, (long)(time(0) - t0));
    }
    u64 h = fnv_h;
    char em[8] = "XII12END"; fwrite(em, 1, 8, f);
    fwrite(&np, 8, 1, f); fwrite(&nd, 8, 1, f); fwrite(&nfail, 8, 1, f); fwrite(&h, 8, 1, f);
    if (fclose(f)) { perror("close"); return 7; }
    printf("W %llu %llu primes %llu (M=2mod3 %llu, 1mod3 with digits %llu, without %llu) digits %llu fails %llu cand %llu maxscan %llu fnv %016llx sec %ld\n",
           (unsigned long long)Mlo, (unsigned long long)Mhi, (unsigned long long)np, (unsigned long long)n2,
           (unsigned long long)n1, (unsigned long long)n0, (unsigned long long)nd, (unsigned long long)nfail,
           (unsigned long long)g_cand, (unsigned long long)g_maxscan, (unsigned long long)h, (long)(time(0) - t0));
    return 0;
}
