/* ra2.c -- second, independent run of "range A" of C12.16 (XII-13, Theorem R(a)).
 *
 * Written from the definitions only:
 *   b = 3M + 1, m = 3M, E = ceil(7m/100).
 *   Classes, 3 !| x : (q, tau) with q*(x^3 mod m) = a*m + tau, gcd(a, q) = 1   (tau = +-tau0, tau0 from the class file)
 *   Classes, 3 | x  : x = 3x', 0 < x' < M, y = 3x'^3 mod M, q*y = a*M + t, gcd(a, q) = 1
 *                     (q, |t|) in {(2,1),(2,3),(2,5),(3,1),(3,2),(3,4)}; only for M < 7,875,024.
 *   Cube digit (Lemma N(i) of XII-2 = XII-5 Lemma 1(c)): Z(k) = floor(b * {F(k)/m}),
 *       F(k)/m = X*C(k,2)/m + X*k/m^2 + X/m^3, X = x^3;
 *       low cube digit j >= 0 (of the b-adic -X/m^3) = Z(-j-1); high cube digit d >= 1 (of (x/m)^3) = Z(d-1).
 *   Square digits (XII-5 Lemma 1(a),(b)), x^2 = q2*m + s:
 *       low digit p >= 2 of the b-adic x^2/m^2:  N + [N >= s],     N = [(p+1)s - q2 - 1]_m
 *       high digit j >= 1 of (x/m)^2:            N + [N + s >= m], N = [q2 + (j-1)s]_m
 *   Windows of an end (XII-13 section 1): a low cube digit j in [0, E-1] equal to a low square digit p in [2, E-1]
 *   proves J(x) <= E-1; a high cube digit d in [3, E-4] equal to a high square digit j in [2, E-3] proves K(x) <= E-1.
 *
 * For each cube digit in turn the program solves for the unique square position (if any) with the same value,
 * so a digit-end is decided by the first cube position whose value is taken by a square digit inside the window.
 *
 * Usage:
 *   ra2 run LO HI CLASSFILE [w]    one line per prime M in [LO, HI):
 *        P M b E n1 chk1 n3 chk3 undL undH cubes dup
 *      (n3/chk3 = 0/- when M >= 7,875,024), "U M x end" for an undecided digit-end, and with w the witnesses
 *        "W M x L j p D" (low: cube digit j, square digit p) and "W M x H d j D" (high: cube digit d, square digit j).
 *   ra2 brute M CLASSFILE           lists by brute force over every x in (0, m) (no cube roots): "B M n1 chk1 n3 chk3"
 *   ra2 dig M x K                    for Python cross-checks: "C k Z(k)" for given k's on stdin; "SL p y" "SH j y"
 *   ra2 primes LO HI                 count, first, last prime
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

typedef unsigned long long u64;
typedef long long i64;
typedef unsigned __int128 u128;
typedef __int128 i128;

#define M_T3 7875024ULL

static int NC; static int CQ[400]; static i64 CT[400];
static const int Q3[6] = {2, 2, 2, 3, 3, 3};
static const int T3[6] = {1, 3, 5, 1, 2, 4};

static void readclasses(const char *fn) {
    FILE *f = fopen(fn, "r"); if (!f) { perror(fn); exit(2); }
    int q; long long t; NC = 0;
    while (fscanf(f, "%d %lld", &q, &t) == 2) { CQ[NC] = q; CT[NC] = t; NC++; }
    fclose(f);
    if (NC != 158) { fprintf(stderr, "class file has %d lines\n", NC); exit(2); }
}

static unsigned char *isp; static u64 isp_n;
static void sieve(u64 n) {
    isp_n = n; isp = malloc(n + 1); memset(isp, 1, n + 1); isp[0] = 0; if (n >= 1) isp[1] = 0;
    for (u64 i = 2; i * i <= n; i++) if (isp[i]) for (u64 j = i * i; j <= n; j += i) isp[j] = 0;
}

static u64 mulmod(u64 a, u64 b, u64 n) { return (u64)((u128)a * b % n); }
static u64 powmod(u64 a, u64 e, u64 n) { u64 r = 1 % n; a %= n; while (e) { if (e & 1) r = mulmod(r, a, n); a = mulmod(a, a, n); e >>= 1; } return r; }
static i64 egcd_inv(i64 a, i64 n) { /* inverse of a mod n, gcd must be 1; returns -1 otherwise */
    i64 t = 0, nt = 1, r = n, nr = ((a % n) + n) % n;
    while (nr) { i64 q = r / nr, tmp; tmp = t - q * nt; t = nt; nt = tmp; tmp = r - q * nr; r = nr; nr = tmp; }
    if (r != 1) return -1; if (t < 0) t += n; return t;
}
static i64 gcdl(i64 a, i64 b) { if (a < 0) a = -a; if (b < 0) b = -b; while (b) { i64 t = a % b; a = b; b = t; } return a; }

/* all cube roots of y (1 <= y < M) modulo the prime M; returns their number (0, 1 or 3) */
static int cuberoots(u64 y, u64 M, u64 *out) {
    if (M % 3 == 2) { out[0] = powmod(y, (2 * M - 1) / 3, M); return 1; }
    if (powmod(y, (M - 1) / 3, M) != 1) return 0;
    u64 t = M - 1; int s = 0; while (t % 3 == 0) { t /= 3; s++; }
    u64 z = 2; while (powmod(z, (M - 1) / 3, M) == 1) z++;
    u64 g = powmod(z, t, M);                       /* order 3^s */
    u64 w = (t == 1) ? 0 : (u64)egcd_inv(3, (i64)t); /* 3w = 1 mod t */
    u64 r0 = powmod(y, w, M);
    u64 e = mulmod(mulmod(mulmod(r0, r0, M), r0, M), (u64)egcd_inv((i64)y, (i64)M), M); /* e = r0^3 / y in H */
    u64 p3[64]; p3[0] = 1; for (int i = 1; i <= s; i++) p3[i] = p3[i - 1] * 3;
    u64 omega = powmod(g, p3[s - 1], M), omega2 = mulmod(omega, omega, M);
    u64 ginv = (u64)egcd_inv((i64)g, (i64)M);
    u64 L = 0;                                       /* e = g^L */
    for (int i = 0; i < s; i++) {
        u64 cur = mulmod(e, powmod(ginv, L, M), M);
        u64 v = powmod(cur, p3[s - 1 - i], M);
        int li; if (v == 1) li = 0; else if (v == omega) li = 1; else if (v == omega2) li = 2; else return -1;
        L += (u64)li * p3[i];
    }
    if (L % 3) return -2;
    u64 h = powmod(ginv, L / 3, M);                  /* h^3 = e^-1 */
    u64 r = mulmod(r0, h, M);
    if (mulmod(mulmod(r, r, M), r, M) != y) return -3;
    out[0] = r; out[1] = mulmod(r, omega, M); out[2] = mulmod(r, omega2, M);
    return 3;
}

static int cmpu(const void *a, const void *b) { u64 x = *(const u64 *)a, y = *(const u64 *)b; return x < y ? -1 : x > y; }
static u64 fnv(const u64 *d, int k) {
    u64 h = 1469598103934665603ULL; char t[40];
    for (int i = 0; i < k; i++) { snprintf(t, sizeof t, "%llu ", d[i]); for (char *p = t; *p; p++) { h ^= (unsigned char)*p; h *= 1099511628211ULL; } }
    return h;
}
static int uniq(u64 *d, int k, int *dup) { qsort(d, k, sizeof *d, cmpu); int w = 0; for (int i = 0; i < k; i++) { if (w && d[w - 1] == d[i]) { (*dup)++; continue; } d[w++] = d[i]; } return w; }

/* class digits by the formula: cube roots modulo M, lifted; each checked against the definition */
static int list1(u64 M, u64 *d) {
    u64 m = 3 * M; int k = 0;
    for (int c = 0; c < NC; c++) for (int sg = -1; sg <= 1; sg += 2) {
        i64 q = CQ[c], tau = sg * CT[c];
        i64 qi = egcd_inv(q, (i64)m); if (qi < 0) { fprintf(stderr, "q not unit\n"); exit(3); }
        i64 X0 = (i64)(((i128)(((tau % (i64)m) + (i64)m) % (i64)m) * qi) % (i64)m);
        i64 num = q * X0 - tau; if (num % (i64)m) { fprintf(stderr, "bad X0\n"); exit(3); }
        i64 a = num / (i64)m; if (gcdl(a, q) != 1) continue;
        if (X0 % 3 == 0 || X0 % (i64)M == 0) continue;
        u64 rts[3]; int nr = cuberoots((u64)X0 % M, M, rts);
        if (nr < 0) { fprintf(stderr, "cuberoot failure %d M=%llu\n", nr, M); exit(3); }
        for (int i = 0; i < nr; i++) {
            u64 x = rts[i]; while (x % 3 != (u64)X0 % 3) x += M;
            if (x == 0 || x >= m || x % 3 == 0) { fprintf(stderr, "lift\n"); exit(3); }
            u64 X0c = (u64)((u128)x * x % m * x % m);
            if (X0c != (u64)X0 || (i64)((i128)q * X0c - tau) != a * (i64)m) { fprintf(stderr, "def check fails\n"); exit(3); }
            d[k++] = x;
        }
    }
    return k;
}
static int list3(u64 M, u64 *d) {
    int k = 0; i64 inv3 = egcd_inv(3, (i64)M);
    for (int c = 0; c < 6; c++) for (int sg = -1; sg <= 1; sg += 2) {
        i64 q = Q3[c], t = sg * T3[c];
        i64 y = (i64)((((t % (i64)M) + (i64)M) % (i64)M) * egcd_inv(q, (i64)M) % (i64)M);
        if (y == 0) continue;
        i64 num = q * y - t; if (num % (i64)M) { fprintf(stderr, "bad y\n"); exit(3); }
        i64 a = num / (i64)M; if (gcdl(a, q) != 1) continue;
        u64 rts[3]; int nr = cuberoots((u64)((i128)y * inv3 % (i64)M), M, rts);
        if (nr < 0) { fprintf(stderr, "cuberoot failure %d\n", nr); exit(3); }
        for (int i = 0; i < nr; i++) {
            u64 xp = rts[i]; if (xp == 0 || xp >= M) { fprintf(stderr, "x'\n"); exit(3); }
            u64 yc = (u64)((u128)3 * xp % M * xp % M * xp % M);
            if (yc != (u64)y) { fprintf(stderr, "def3 fails\n"); exit(3); }
            d[k++] = 3 * xp;
        }
    }
    return k;
}

/* ---- digits ---- */
typedef struct { u64 M, m, b, E; u128 m2, m3; u64 x; u128 X; u64 Xm; u128 Xm2; u64 q2, s, g, mp, sinv; } dctx;
static void setdigit(dctx *c, u64 M, u64 x) {
    c->M = M; c->m = 3 * M; c->b = c->m + 1; c->E = (7 * c->m + 99) / 100;
    c->m2 = (u128)c->m * c->m; c->m3 = c->m2 * c->m; c->x = x; c->X = (u128)x * x * x;
    c->Xm = (u64)(c->X % c->m); c->Xm2 = c->X % c->m2;
    u64 x2 = x * x; c->q2 = x2 / c->m; c->s = x2 % c->m;
    c->g = (u64)gcdl((i64)c->s, (i64)c->m); c->mp = c->m / c->g;
    i64 iv = egcd_inv((i64)(c->s / c->g), (i64)c->mp); if (iv < 0) { fprintf(stderr, "s/g not unit\n"); exit(3); }
    c->sinv = (u64)iv;
}
static u64 Zc(const dctx *c, i64 k) {
    i64 mm = (i64)c->m;
    i128 Ck = (i128)k * (k - 1) / 2; u64 Cm = (u64)(((Ck % mm) + mm) % mm);
    u64 A = (u64)((u128)c->Xm * Cm % c->m);
    i128 km2 = (i128)k % (i128)c->m2; if (km2 < 0) km2 += (i128)c->m2;
    u128 B = c->Xm2 * (u128)km2 % c->m2;
    u128 N = ((u128)A * c->m2 + B * c->m + c->X) % c->m3;
    return (u64)(N * c->b / c->m3);
}
/* direct forms for cross-checks */
static u64 SLow(const dctx *c, u64 p) { u64 N = (u64)(((u128)(p + 1) * c->s + 2 * c->m - c->q2 - 1) % c->m); return N + (N >= c->s); }
static u64 SHigh(const dctx *c, u64 j) { u64 N = (u64)(((u128)(j - 1) * c->s + c->q2) % c->m); return N + (N + c->s >= c->m); }
/* the square position (low, in [2, E-1]) with digit D, or 0 */
static u64 solveLow(const dctx *c, u64 D) {
    if (D == c->s) return 0;
    u64 N = D < c->s ? D : D - 1;
    u64 R = (N + c->q2 + 1) % c->m; if (R % c->g) return 0;
    u64 v = (u64)((u128)(R / c->g) * c->sinv % c->mp);  /* p + 1 mod mp */
    u64 p = (v + c->mp - 1) % c->mp;
    return (p >= 2 && p <= c->E - 1) ? p : 0;
}
static u64 solveHigh(const dctx *c, u64 D) {
    u64 thr = c->m - c->s; if (D == thr) return 0;
    u64 N = D < thr ? D : D - 1;
    u64 R = (N + c->m - c->q2 % c->m) % c->m; if (R % c->g) return 0;
    u64 v = (u64)((u128)(R / c->g) * c->sinv % c->mp);  /* j - 1 mod mp */
    u64 j = v + 1;
    return (j >= 2 && j <= c->E - 3) ? j : 0;
}

static u64 cubes;
static int probe(u64 M, u64 x, int wit, FILE *o) {   /* returns number of undecided ends (bit0 low, bit1 high) */
    dctx c; setdigit(&c, M, x); int und = 0;
    u64 j, p = 0, D = 0;
    for (j = 0; j <= c.E - 1; j++) { D = Zc(&c, -(i64)j - 1); cubes++; if ((p = solveLow(&c, D))) break; }
    if (j > c.E - 1) und |= 1; else if (wit) fprintf(o, "W %llu %llu L %llu %llu %llu\n", M, x, j, p, D);
    u64 d;
    for (d = 3; d <= c.E - 4; d++) { D = Zc(&c, (i64)d - 1); cubes++; if ((p = solveHigh(&c, D))) break; }
    if (d > c.E - 4) und |= 2; else if (wit) fprintf(o, "W %llu %llu H %llu %llu %llu\n", M, x, d, p, D);
    return und;
}

int main(int argc, char **argv) {
    if (argc < 2) return 1;
    if (!strcmp(argv[1], "primes")) {
        u64 lo = strtoull(argv[2], 0, 10), hi = strtoull(argv[3], 0, 10); sieve(hi);
        u64 n = 0, f = 0, l = 0; for (u64 M = lo; M < hi; M++) if (isp[M]) { if (!n) f = M; l = M; n++; }
        printf("primes [%llu, %llu): %llu first %llu last %llu\n", lo, hi, n, f, l); return 0;
    }
    if (!strcmp(argv[1], "run")) {
        u64 lo = strtoull(argv[2], 0, 10), hi = strtoull(argv[3], 0, 10); readclasses(argv[4]);
        int wit = argc > 5 && argv[5][0] == 'w';
        sieve(hi);
        u64 *d1 = malloc(sizeof(u64) * 4096), *d3 = malloc(sizeof(u64) * 256);
        u64 tp = 0, tn1 = 0, tn3 = 0, tund = 0, tcub = 0;
        for (u64 M = lo; M < hi; M++) {
            if (!isp[M]) continue;
            int dup = 0;
            int k1 = uniq(d1, list1(M, d1), &dup);
            int k3 = (M < M_T3) ? uniq(d3, list3(M, d3), &dup) : 0;
            cubes = 0; int uL = 0, uH = 0;
            for (int i = 0; i < k1 + k3; i++) {
                u64 x = i < k1 ? d1[i] : d3[i - k1];
                int u = probe(M, x, wit, stdout);
                if (u & 1) { uL++; printf("U %llu %llu L\n", M, x); }
                if (u & 2) { uH++; printf("U %llu %llu H\n", M, x); }
            }
            char c3[32]; if (M < M_T3) snprintf(c3, sizeof c3, "%016llx", fnv(d3, k3)); else strcpy(c3, "-");
            printf("P %llu %llu %llu %d %016llx %d %s %d %d %llu %d\n", M, 3 * M + 1, (7 * 3 * M + 99) / 100,
                   k1, fnv(d1, k1), k3, c3, uL, uH, cubes, dup);
            tp++; tn1 += k1; tn3 += k3; tund += uL + uH; tcub += cubes;
        }
        printf("END lo %llu hi %llu primes %llu t1digits %llu t3digits %llu undecided %llu cubes %llu\n", lo, hi, tp, tn1, tn3, tund, tcub);
        return 0;
    }
    if (!strcmp(argv[1], "brute")) {
        u64 M = strtoull(argv[2], 0, 10); readclasses(argv[3]); u64 m = 3 * M;
        static char want1[6][200]; memset(want1, 0, sizeof want1);
        for (int c = 0; c < NC; c++) want1[CQ[c]][CT[c]] = 1;
        u64 *d1 = malloc(sizeof(u64) * 4096), *d3 = malloc(sizeof(u64) * 256); int k1 = 0, k3 = 0;
        for (u64 x = 1; x < m; x++) {
            u64 X0 = (x * x % m) * x % m;
            if (x % 3) {
                static const int qs[4] = {1, 2, 4, 5};
                for (int qi = 0; qi < 4; qi++) {
                    i64 q = qs[qi]; i64 v = q * (i64)X0;
                    i64 a = (v + (i64)m / 2) / (i64)m; i64 tau = v - a * (i64)m;  /* nearest multiple */
                    i64 at = tau < 0 ? -tau : tau;
                    if (at < 200 && want1[q][at] && gcdl(a, q) == 1) { if (k1 >= 4096) exit(4); d1[k1++] = x; break; }
                }
            } else if (M < M_T3) {
                u64 xp = x / 3; u64 y = 3 * (xp * xp % M) % M * xp % M;
                for (int c = 0; c < 6; c++) {
                    i64 q = Q3[c]; i64 v = q * (i64)y; i64 a = (v + (i64)M / 2) / (i64)M; i64 t = v - a * (i64)M;
                    if ((t == T3[c] || t == -T3[c]) && gcdl(a, q) == 1) { d3[k3++] = x; break; }
                }
            }
        }
        int dup = 0; k1 = uniq(d1, k1, &dup); k3 = uniq(d3, k3, &dup);
        u64 *e1 = malloc(sizeof(u64) * 4096), *e3 = malloc(sizeof(u64) * 256); int dd = 0;
        int f1 = uniq(e1, list1(M, e1), &dd), f3 = M < M_T3 ? uniq(e3, list3(M, e3), &dd) : 0;
        printf("B %llu brute n1 %d chk1 %016llx n3 %d chk3 %016llx | formula n1 %d chk1 %016llx n3 %d chk3 %016llx %s\n", M,
               k1, fnv(d1, k1), k3, fnv(d3, k3), f1, fnv(e1, f1), f3, fnv(e3, f3),
               (k1 == f1 && k3 == f3 && fnv(d1, k1) == fnv(e1, f1) && fnv(d3, k3) == fnv(e3, f3)) ? "AGREE" : "DIFFER");
        return 0;
    }
    if (!strcmp(argv[1], "dig")) {   /* stdin: lines "M x kind pos" kind in C(k) SL SH ; prints value */
        u64 M, x, pos; char kind[8]; i64 k;
        while (scanf("%llu %llu %7s", &M, &x, kind) == 3) {
            dctx c; setdigit(&c, M, x);
            if (!strcmp(kind, "C")) { if (scanf("%lld", &k) != 1) return 1; printf("%llu\n", Zc(&c, k)); }
            else { if (scanf("%llu", &pos) != 1) return 1; printf("%llu\n", !strcmp(kind, "SL") ? SLow(&c, pos) : SHigh(&c, pos)); }
        }
        return 0;
    }
    return 1;
}
