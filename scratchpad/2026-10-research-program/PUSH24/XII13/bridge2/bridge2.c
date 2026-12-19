/* bridge2.c -- second, independent run of the bridge of Theorem R(c) and of Computation X2 (XII-13, C12.16).
 *
 * b = 3M + 1, m = 3M, M prime, E = ceil(7m/100).  Digits, windows and the decision of an end exactly as in
 * ../rangeA2/ra2.c (written from XII-5 Lemma 1 and the definitions of J, K), with arithmetic valid for m < 2^37:
 *   low end decided by a cube digit j in [0, E-1] of -x^3/m^3 (b-adic) equal to a square digit p in [2, E-1] of x^2/m^2;
 *   high end by a cube digit d in [3, E-4] of (x/m)^3 equal to a square digit j in [2, E-3] of (x/m)^2.
 *
 * Bridge set, prime M in [10,819,336, 44,184,955): every x, 0 < x < m, 3 !| x, with x^3 = sigma*tau (mod m),
 *   sigma = +-1, tau in T15 with M < thr(tau), x not in {1, 2, m-1, m-2}.
 * X2 set, every prime M >= 10,819,336: every x of the 49 classes listed at 7,875,024 (q0 = 1, 2) that violates P*
 *   (|nu_M(r)| < P*_r for some r <= 60, nu_M(r) = centred residue of r x^2 mod M), x not in {1, 2, m-1, m-2}.
 *   Found by: M | D = q0^2 nu^3 - r^3 tau0^2 (nonzero), every D factored completely by trial division.
 *
 * Modes:
 *   bridge LO HI [w]         lines "P M n undL undH cubes", "U ...", "W ..." with w; END totals
 *   bbrute M                 bridge list by brute force over every x in (0, m) vs. the cube-root list
 *   x2gen CLASSFILE          all D, complete factorisation; prints "X q0 tau r nu P" for each prime factor P >= 10,819,336,
 *                            then the digit lines "b n x1 .. xn" (sorted by M), summary on stderr
 *   x2probe [w]              reads digit lines "b n x.." on stdin, probes; "P M n undL undH cubes"
 *   x2brute CLASSFILE        reads primes M on stdin; for each: the violators by direct enumeration of the class digits:
 *                            "b n x1 .. xn" (n may be 0)
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

typedef unsigned long long u64;
typedef long long i64;
typedef unsigned __int128 u128;
typedef __int128 i128;

#define MLOW 10819336ULL
#define MHIGH 44184955ULL
static const int TAU[15] = {1, 2, 4, 5, 7, 8, 10, 11, 13, 14, 16, 17, 19, 20, 22};
static const u64 THR[15] = {13462067, 15909335, 23376453, 28974204, 37509678, 40438505, 44184955,
                            40292185, 27908346, 23825265, 18214206, 16286252, 13562574, 12610727, 11272682};
static const int NV[24] = {2085, 1619, 1405, 994, 510, 290, 230, 174, 143, 121, 102, 91, 79, 72, 64, 59, 54, 50, 46, 43, 40, 38, 36, 34};
static int PSTAR[61];
static void setpstar(void) { for (int r = 1; r <= 60; r++) { int v = r <= 24 ? NV[r - 1] : 0; PSTAR[r] = v > 100 ? v : 100; } }

static int NC; static int CQ[100]; static i64 CT[100];
static void readclasses(const char *fn) {
    FILE *f = fopen(fn, "r"); if (!f) { perror(fn); exit(2); }
    int q; long long t; NC = 0; while (fscanf(f, "%d %lld", &q, &t) == 2) { CQ[NC] = q; CT[NC] = t; NC++; }
    fclose(f); if (NC != 49) { fprintf(stderr, "class file has %d lines\n", NC); exit(2); }
}

static u64 mulmod(u64 a, u64 b, u64 n) { return (u64)((u128)a * b % n); }
static u64 powmod(u64 a, u64 e, u64 n) { u64 r = 1 % n; a %= n; while (e) { if (e & 1) r = mulmod(r, a, n); a = mulmod(a, a, n); e >>= 1; } return r; }
static i64 inv(i64 a, i64 n) { i64 t = 0, nt = 1, r = n, nr = ((a % n) + n) % n;
    while (nr) { i64 q = r / nr, tmp; tmp = t - q * nt; t = nt; nt = tmp; tmp = r - q * nr; r = nr; nr = tmp; }
    if (r != 1) return -1; if (t < 0) t += n; return t; }
static i64 gcdl(i64 a, i64 b) { if (a < 0) a = -a; if (b < 0) b = -b; while (b) { i64 t = a % b; a = b; b = t; } return a; }
static int isprime64(u64 n) {   /* deterministic Miller-Rabin for n < 3.3e24 */
    if (n < 2) return 0; static const u64 sp[12] = {2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37};
    for (int i = 0; i < 12; i++) { if (n == sp[i]) return 1; if (n % sp[i] == 0) return 0; }
    u64 d = n - 1; int s = 0; while (!(d & 1)) { d >>= 1; s++; }
    for (int i = 0; i < 12; i++) { u64 x = powmod(sp[i], d, n); if (x == 1 || x == n - 1) continue;
        int ok = 0; for (int j = 1; j < s; j++) { x = mulmod(x, x, n); if (x == n - 1) { ok = 1; break; } } if (!ok) return 0; }
    return 1;
}

static int cuberoots(u64 y, u64 M, u64 *out) {
    y %= M; if (y == 0) return -9;
    if (M % 3 == 2) { out[0] = powmod(y, (2 * M - 1) / 3, M); return 1; }
    if (powmod(y, (M - 1) / 3, M) != 1) return 0;
    u64 t = M - 1; int s = 0; while (t % 3 == 0) { t /= 3; s++; }
    u64 z = 2; while (powmod(z, (M - 1) / 3, M) == 1) z++;
    u64 g = powmod(z, t, M), w = (t == 1) ? 0 : (u64)inv(3, (i64)t), r0 = powmod(y, w, M);
    u64 e = mulmod(mulmod(mulmod(r0, r0, M), r0, M), (u64)inv((i64)y, (i64)M), M);
    u64 p3[64]; p3[0] = 1; for (int i = 1; i <= s; i++) p3[i] = p3[i - 1] * 3;
    u64 om = powmod(g, p3[s - 1], M), om2 = mulmod(om, om, M), gi = (u64)inv((i64)g, (i64)M), L = 0;
    for (int i = 0; i < s; i++) {
        u64 v = powmod(mulmod(e, powmod(gi, L, M), M), p3[s - 1 - i], M);
        int li = v == 1 ? 0 : v == om ? 1 : v == om2 ? 2 : -1; if (li < 0) return -1; L += (u64)li * p3[i];
    }
    if (L % 3) return -2;
    u64 r = mulmod(r0, powmod(gi, L / 3, M), M); if (mulmod(mulmod(r, r, M), r, M) != y) return -3;
    out[0] = r; out[1] = mulmod(r, om, M); out[2] = mulmod(r, om2, M); return 3;
}

static int cmpu(const void *a, const void *b) { u64 x = *(const u64 *)a, y = *(const u64 *)b; return x < y ? -1 : x > y; }
static int uniq(u64 *d, int k) { qsort(d, k, sizeof *d, cmpu); int w = 0; for (int i = 0; i < k; i++) if (!w || d[w - 1] != d[i]) d[w++] = d[i]; return w; }
static int special(u64 x, u64 m) { return x == 1 || x == 2 || x == m - 1 || x == m - 2; }

/* ---- digits, m < 2^37 ---- */
typedef struct { u64 M, m, b, E; u128 m2, m3, X, Xm2; u64 Xm, q2, s, g, mp, sinv; } dctx;
static void setdigit(dctx *c, u64 M, u64 x) {
    c->M = M; c->m = 3 * M; c->b = c->m + 1; c->E = (7 * c->m + 99) / 100;
    c->m2 = (u128)c->m * c->m; c->m3 = c->m2 * c->m; c->X = (u128)x * x * x;
    c->Xm = (u64)(c->X % c->m); c->Xm2 = c->X % c->m2;
    u128 x2 = (u128)x * x; c->q2 = (u64)(x2 / c->m); c->s = (u64)(x2 % c->m);
    c->g = (u64)gcdl((i64)c->s, (i64)c->m); c->mp = c->m / c->g;
    i64 iv = inv((i64)(c->s / c->g), (i64)c->mp); if (iv < 0) { fprintf(stderr, "s/g not unit M=%llu x=%llu\n", M, x); exit(3); }
    c->sinv = (u64)iv;
}
static u64 Zc(const dctx *c, i64 k) {
    i128 Ck = (i128)k * (k - 1) / 2; i128 mm = c->m; u64 Cm = (u64)(((Ck % mm) + mm) % mm);
    u64 A = (u64)((u128)c->Xm * Cm % c->m);
    u64 ak = (u64)(k < 0 ? -k : k);
    u128 B = c->Xm2 * (u128)ak % c->m2; if (k < 0 && B) B = c->m2 - B;
    u128 N = ((u128)A * c->m2 + B * c->m + c->X) % c->m3;
    u128 q = N / c->m2, r = N % c->m2;
    return (u64)q + (r * c->m + N >= c->m3);        /* floor((m+1)N/m^3) */
}
static u64 solveLow(const dctx *c, u64 D) {
    if (D == c->s) return 0; u64 N = D < c->s ? D : D - 1;
    u64 R = (u64)(((u128)N + c->q2 + 1) % c->m); if (R % c->g) return 0;
    u64 v = (u64)((u128)(R / c->g) * c->sinv % c->mp), p = (v + c->mp - 1) % c->mp;
    return (p >= 2 && p <= c->E - 1) ? p : 0;
}
static u64 solveHigh(const dctx *c, u64 D) {
    u64 thr = c->m - c->s; if (D == thr) return 0; u64 N = D < thr ? D : D - 1;
    u64 R = (N + c->m - c->q2) % c->m; if (R % c->g) return 0;
    u64 j = (u64)((u128)(R / c->g) * c->sinv % c->mp) + 1;
    return (j >= 2 && j <= c->E - 3) ? j : 0;
}
static u64 cubes;
static int probe(u64 M, u64 x, int wit) {
    dctx c; setdigit(&c, M, x); int und = 0; u64 j, d, p = 0, D = 0;
    for (j = 0; j <= c.E - 1; j++) { D = Zc(&c, -(i64)j - 1); cubes++; if ((p = solveLow(&c, D))) break; }
    if (j > c.E - 1) und |= 1; else if (wit) printf("W %llu %llu L %llu %llu %llu\n", M, x, j, p, D);
    for (d = 3; d <= c.E - 4; d++) { D = Zc(&c, (i64)d - 1); cubes++; if ((p = solveHigh(&c, D))) break; }
    if (d > c.E - 4) und |= 2; else if (wit) printf("W %llu %llu H %llu %llu %llu\n", M, x, d, p, D);
    return und;
}

/* bridge list by cube roots */
static int blist(u64 M, u64 *d) {
    u64 m = 3 * M; int k = 0;
    for (int i = 0; i < 15; i++) { if (M >= THR[i]) continue;
        for (int sg = -1; sg <= 1; sg += 2) {
            i64 t = sg * TAU[i]; u64 tm = (u64)(((t % (i64)M) + (i64)M) % (i64)M), r3 = (u64)(((t % 3) + 3) % 3);
            u64 rts[3]; int nr = cuberoots(tm, M, rts); if (nr < 0) { fprintf(stderr, "cuberoot %d M=%llu\n", nr, M); exit(3); }
            for (int a = 0; a < nr; a++) {
                u64 x = rts[a]; while (x % 3 != r3) x += M;
                u64 X0 = (u64)((u128)x * x % m * x % m), want = (u64)(((t % (i64)m) + (i64)m) % (i64)m);
                if (x >= m || x % 3 == 0 || X0 != want) { fprintf(stderr, "bridge def check M=%llu\n", M); exit(3); }
                if (!special(x, m)) d[k++] = x;
            }
        } }
    return k;
}

static unsigned char *sieve(u64 n) { unsigned char *s = malloc(n + 1); memset(s, 1, n + 1); s[0] = s[1] = 0;
    for (u64 i = 2; i * i <= n; i++) if (s[i]) for (u64 j = i * i; j <= n; j += i) s[j] = 0; return s; }

/* the violators of the 49 classes at M, by direct enumeration (cube roots of every class residue, then nu for r <= 60) */
static int x2direct(u64 M, u64 *d) {
    u64 m = 3 * M; int k = 0;
    for (int c = 0; c < NC; c++) for (int sg = -1; sg <= 1; sg += 2) {
        i64 q = CQ[c], tau = sg * CT[c];
        i64 X0 = (i64)((u128)(u64)(((tau % (i64)m) + (i64)m) % (i64)m) * (u64)inv(q, (i64)m) % m);
        i64 a = (i64)(((i128)q * X0 - tau) / (i128)m); if ((i128)q * X0 - tau != (i128)a * m) exit(5);
        if (gcdl(a, q) != 1) continue;
        u64 rts[3]; int nr = cuberoots((u64)X0 % M, M, rts); if (nr < 0) exit(6);
        for (int i = 0; i < nr; i++) {
            u64 x = rts[i]; while (x % 3 != (u64)X0 % 3) x += M;
            if (x >= m || x % 3 == 0 || (u64)((u128)x * x % m * x % m) != (u64)X0) exit(7);
            if (special(x, m)) continue;
            u64 x2 = mulmod(x % M, x % M, M); int viol = 0;
            for (int r = 1; r <= 60 && !viol; r++) { u64 v = mulmod(r, x2, M); i64 nu = v > M / 2 ? (i64)v - (i64)M : (i64)v; if ((nu < 0 ? -nu : nu) < PSTAR[r]) viol = 1; }
            if (viol) d[k++] = x;
        }
    }
    return uniq(d, k);
}

typedef struct { u64 M; u64 x; } mx_t;
static int cmpmx(const void *a, const void *b) { const mx_t *p = a, *q = b; if (p->M != q->M) return p->M < q->M ? -1 : 1; return p->x < q->x ? -1 : p->x > q->x; }

int main(int argc, char **argv) {
    setpstar(); if (argc < 2) return 1;
    if (!strcmp(argv[1], "bridge")) {
        u64 lo = strtoull(argv[2], 0, 10), hi = strtoull(argv[3], 0, 10); int wit = argc > 4 && argv[4][0] == 'w';
        if (lo < MLOW || hi > MHIGH) { fprintf(stderr, "range\n"); return 2; }
        unsigned char *s = sieve(hi); u64 d[128]; u64 tp = 0, tn = 0, t0 = 0, tu = 0, tc = 0;
        for (u64 M = lo; M < hi; M++) { if (!s[M]) continue;
            int k = uniq(d, blist(M, d)); cubes = 0; int uL = 0, uH = 0;
            for (int i = 0; i < k; i++) { int u = probe(M, d[i], wit);
                if (u & 1) { uL++; printf("U %llu %llu L\n", M, d[i]); } if (u & 2) { uH++; printf("U %llu %llu H\n", M, d[i]); } }
            printf("P %llu %d %d %d %llu\n", M, k, uL, uH, cubes);
            tp++; tn += k; t0 += (k == 0); tu += uL + uH; tc += cubes; }
        printf("END bridge lo %llu hi %llu primes %llu digits %llu nodigit %llu undecided %llu cubes %llu\n", lo, hi, tp, tn, t0, tu, tc);
        return 0;
    }
    if (!strcmp(argv[1], "bbrute")) {
        u64 M = strtoull(argv[2], 0, 10), m = 3 * M; u64 a[128], f[128]; int ka = 0;
        for (u64 x = 1; x < m; x++) { if (x % 3 == 0 || special(x, m)) continue;
            u64 X0 = (u64)((u128)x * x % m * x % m); i64 t = X0 > m / 2 ? (i64)X0 - (i64)m : (i64)X0; i64 at = t < 0 ? -t : t;
            for (int i = 0; i < 15; i++) if (at == TAU[i] && M < THR[i]) { if (ka >= 128) return 4; a[ka++] = x; } }
        ka = uniq(a, ka); int kf = uniq(f, blist(M, f));
        int same = ka == kf; for (int i = 0; same && i < ka; i++) same = a[i] == f[i];
        printf("BB %llu brute %d formula %d %s\n", M, ka, kf, same ? "AGREE" : "DIFFER"); return 0;
    }
    if (!strcmp(argv[1], "x2gen")) {
        readclasses(argv[2]);
        u64 L = 200000; unsigned char *s = sieve(L); u64 *pl = malloc(sizeof(u64) * 20000); int np = 0; for (u64 i = 2; i <= L; i++) if (s[i]) pl[np++] = i;
        u64 nint = 0, nzero = 0, ntrip = 0, maxD = 0; mx_t *out = malloc(sizeof(mx_t) * 2000000); u64 nout = 0;
        u64 perq[3] = {0, 0, 0};
        for (int c = 0; c < NC; c++) for (int r = 1; r <= 60; r++) for (i64 nu = -(PSTAR[r] - 1); nu <= PSTAR[r] - 1; nu++) {
            if (nu == 0) continue; nint++;
            i64 q = CQ[c], t0 = CT[c];
            i128 D = (i128)q * q * nu * nu * nu - (i128)r * r * r * t0 * t0;
            if (D == 0) { nzero++; if (!(q == 1 && ((t0 == 1 && nu == r) || (t0 == 8 && nu == 4 * r)))) { fprintf(stderr, "unexpected zero\n"); return 3; } continue; }
            u64 ad = (u64)(D < 0 ? -D : D); if (ad > maxD) maxD = ad;
            u64 rem = ad;   /* complete factorisation by trial division */
            for (int i = 0; i < np && pl[i] * pl[i] <= rem; i++) while (rem % pl[i] == 0) rem /= pl[i];
            if (ad > L * L) { fprintf(stderr, "D too large\n"); return 3; }
            u64 P = rem;    /* the largest prime factor if > 1, all smaller ones stripped */
            if (P < MLOW) continue;
            if (!isprime64(P)) { fprintf(stderr, "not prime\n"); return 3; }
            ntrip++; printf("X %lld %lld %d %lld %llu\n", q, t0, r, nu, P);
            u64 M = P, m = 3 * M;
            for (int sg = -1; sg <= 1; sg += 2) {
                i64 tau = sg * t0;
                u64 qn = (u64)((((i128)q * nu) % (i128)M + M) % M);
                u64 x0 = (u64)(((((i128)tau * r) % (i128)M + M) % M) * (u128)(u64)inv((i64)qn, (i64)M) % M);
                if (mulmod(r, mulmod(x0, x0, M), M) != (u64)(((nu % (i64)M) + (i64)M) % (i64)M)) { fprintf(stderr, "nu check\n"); return 3; }
                for (int i = 0; i < 3; i++) { u64 x = x0 + i * M; if (x == 0 || x % 3 == 0) continue;
                    u64 X = (u64)((u128)x * x % m * x % m); i128 num = (i128)q * X - tau; if (num % (i128)m) continue;
                    i64 a = (i64)(num / (i128)m); if (gcdl(a, q) != 1) continue;
                    if (special(x, m)) { fprintf(stderr, "special digit from nonzero D\n"); return 3; }
                    out[nout].M = M; out[nout].x = x; nout++; perq[q]++; }
            }
        }
        qsort(out, nout, sizeof *out, cmpmx);
        u64 hs = 1469598103934665603ULL, nd = 0, nprime = 0, minM = 0, maxM = 0; char buf[64];
        for (u64 i = 0; i < nout;) {
            u64 j = i, M = out[i].M; u64 xs[256]; int n = 0;
            while (j < nout && out[j].M == M) { if (!n || xs[n - 1] != out[j].x) xs[n++] = out[j].x; j++; }
            char line[8192]; int len = snprintf(line, sizeof line, "%llu %d", 3 * M + 1, n);
            for (int a = 0; a < n; a++) len += snprintf(line + len, sizeof line - len, " %llu", xs[a]);
            len += snprintf(line + len, sizeof line - len, "\n");
            for (int a = 0; a < len; a++) { hs ^= (unsigned char)line[a]; hs *= 1099511628211ULL; }
            fputs(line, stdout); nd += n; nprime++; if (!minM) minM = M; maxM = M; i = j; (void)buf;
        }
        fprintf(stderr, "integers %llu zero %llu triples %llu max|D| %llu primes %llu digits %llu (per q0 before dedupe: 1 %llu, 2 %llu) smallest M %llu largest M %llu FNV %016llx\n",
                nint, nzero, ntrip, maxD, nprime, nd, perq[1], perq[2], minM, maxM, hs);
        return 0;
    }
    if (!strcmp(argv[1], "x2probe")) {
        int wit = argc > 2 && argv[2][0] == 'w'; u64 b; int n; u64 tp = 0, tn = 0, tu = 0, tc = 0;
        while (scanf("%llu %d", &b, &n) == 2) { u64 M = (b - 1) / 3; cubes = 0; int uL = 0, uH = 0;
            for (int i = 0; i < n; i++) { u64 x; if (scanf("%llu", &x) != 1) return 1; int u = probe(M, x, wit);
                if (u & 1) { uL++; printf("U %llu %llu L\n", M, x); } if (u & 2) { uH++; printf("U %llu %llu H\n", M, x); } }
            printf("P %llu %d %d %d %llu\n", M, n, uL, uH, cubes); tp++; tn += n; tu += uL + uH; tc += cubes; }
        printf("END x2probe primes %llu digits %llu undecided %llu cubes %llu\n", tp, tn, tu, tc); return 0;
    }
    if (!strcmp(argv[1], "dig")) {   /* added after the runs, for defcheck.py cmp: stdin "M x kind pos" */
        u64 M, x, pos; char kind[8]; i64 k;
        while (scanf("%llu %llu %7s", &M, &x, kind) == 3) { dctx c; setdigit(&c, M, x);
            if (!strcmp(kind, "C")) { if (scanf("%lld", &k) != 1) return 1; printf("%llu\n", Zc(&c, k)); continue; }
            if (scanf("%llu", &pos) != 1) return 1;
            if (!strcmp(kind, "SL")) { u64 N = (u64)(((u128)(pos + 1) * c.s + 2 * (u128)c.m - c.q2 - 1) % c.m); printf("%llu\n", N + (N >= c.s)); }
            else { u64 N = (u64)(((u128)(pos - 1) * c.s + c.q2) % c.m); printf("%llu\n", N + (N + c.s >= c.m)); } }
        return 0;
    }
    if (!strcmp(argv[1], "x2brute")) {
        readclasses(argv[2]); u64 M, d[1024];
        while (scanf("%llu", &M) == 1) { if (!isprime64(M)) { printf("NOTPRIME %llu\n", M); continue; }
            int k = x2direct(M, d); printf("%llu %d", 3 * M + 1, k); for (int i = 0; i < k; i++) printf(" %llu", d[i]); printf("\n"); }
        return 0;
    }
    return 1;
}
