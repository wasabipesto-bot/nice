/* PR 62 referee A: own enumerator + certifier (written from the mathematics; not derived from bridge.cpp).
 *
 * Digit formulas (XII2 Lemma N(i), XII5 Lemma 1), x < m, b = m + 1:
 *   cube digit at k:  R(k) = X (1 + k m + C(k,2) m^2) mod m^3 = r2 m^2 + r1 m + r0,
 *                     D(k) = floor(b R / m^3) = r2 + [r1 + r2 + [r0 + r1 >= m] >= m].
 *     high end: digit j >= 1 of (x/m)^3 is D(j-1); window j in [3, E-4], i.e. k in [2, E-5];
 *     low end : digit j >= 0 of -x^3/m^3 is D(-j-1); window j in [0, E-1], i.e. k in [-E, -1].
 *   square digit at p: N = [alpha + p s]_m, y = N + [N >= cut]
 *     high: alpha = B - s, cut = m - s, p in [2, E-3];  low: alpha = s - B - 1, cut = s, p in [2, E-1].
 * A certificate for one end = two equal digits at two distinct places of the window (square-cube, cube-cube or
 * square-square); every certificate is re-evaluated digit by digit before it is counted.
 *
 * Modes:
 *   cert L < genfile          : enumerate the generator's lists, certify both ends of every listed digit.
 *   cert A m [x0 x1]          : all digits x in [x0, x1) (default 1..m-1): certify; an end that resists every
 *                               search is checked exactly (full window, sort) and printed as LONG if all distinct.
 *   cert D m x side k1 k2 ... : print cube digits (side c) or square digits (side s) for validation.
 *   cert R m x                : print all cube roots data (lifting test): list y < m with y^3 = x^3 mod m via lifting.
 */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef uint64_t u64;
typedef unsigned __int128 u128;
typedef __int128 i128;

static u64 M, E;
static int LT; static i128 LA, LB; static u64 SAMPLE;
static int I2, J3;
static u64 P2, P3; /* 2^i, 3^j */

static u64 gcd64(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
static u64 mulm(u64 a, u64 b, u64 m) { return (u64)((u128)a * b % m); }
static u64 modi(i128 a, u64 m) { i128 r = a % (i128)m; if (r < 0) r += m; return (u64)r; }
static i128 floordiv(i128 a, u64 m) { i128 q = a / (i128)m; if (a % (i128)m < 0) q -= 1; return q; }
/* inverse of a modulo n (gcd 1), n >= 1 */
static u64 inv(u64 a, u64 n) {
    if (n == 1) return 0;
    i128 r0 = n, r1 = a % n, t0 = 0, t1 = 1;
    while (r1) { i128 q = r0 / r1, t; t = r0 - q * r1; r0 = r1; r1 = t; t = t0 - q * t1; t0 = t1; t1 = t; }
    if (r0 != 1) { fprintf(stderr, "inv fail\n"); exit(3); }
    if (t0 < 0) t0 += n;
    return (u64)t0;
}

typedef struct {
    u64 x, a0, a1, a2, B, s, g, mg, sinv;
} Dig;

static void setup(Dig *d, u64 x) {
    u64 m = M;
    d->x = x;
    u128 x2 = (u128)x * x;
    d->B = (u64)(x2 / m);
    d->s = (u64)(x2 % m);
    u128 t = (u128)x * d->s; /* x^3 = x B m + x s */
    u64 c0 = (u64)(t % m), c1 = (u64)(t / m);
    u128 h = (u128)x * d->B + c1; /* < m^2 */
    d->a0 = c0;
    d->a1 = (u64)(h % m);
    d->a2 = (u64)(h / m);
    d->g = gcd64(d->s, m);
    if (d->s == 0) d->g = m;
    d->mg = m / d->g;
    d->sinv = d->s ? inv((d->s / d->g) % d->mg, d->mg) : 0;
}

static u64 cubeD(const Dig *d, i128 k) {
    u64 m = M;
    i128 t1 = (i128)d->a1 + (i128)d->a0 * k;
    u64 r1 = modi(t1, m);
    i128 c1 = floordiv(t1, m);
    u64 kk = modi(k, m);
    i128 Ck = k * (k - 1) / 2;
    u64 r2 = (u64)(((u128)d->a2 + mulm(d->a1, kk, m) + mulm(d->a0, modi(Ck, m), m) + modi(c1, m)) % m);
    u64 r0 = d->a0;
    u64 c = ((u128)r0 + r1 >= m) ? 1 : 0;
    return r2 + (((u128)r1 + r2 + c >= m) ? 1 : 0);
}

static u64 alphaOf(const Dig *d, int low) {
    u64 m = M;
    if (!low) return (d->B + m - d->s) % m;
    return (u64)(((u128)d->s + 2 * (u128)m - d->B - 1) % m);
}
static u64 cutOf(const Dig *d, int low) { return low ? d->s : M - d->s; }

static u64 squareD(const Dig *d, int low, u64 p) {
    u64 N = (u64)(((u128)alphaOf(d, low) + mulm(p % M, d->s, M)) % M);
    return N + (N >= cutOf(d, low) ? 1 : 0);
}

/* windows */
static void cubeWin(int low, i128 *lo, i128 *hi) {
    if (low) { *lo = -(i128)E; *hi = -1; } else { *lo = 2; *hi = (i128)E - 5; }
}
static void sqWin(int low, u64 *lo, u64 *hi) { *lo = 2; *hi = low ? E - 1 : E - 3; }

/* square positions in window with digit v; returns one (or 0) */
static u64 sqFind(const Dig *d, int low, u64 v) {
    u64 cut = cutOf(d, low), N;
    if (v < cut) N = v; else if (v > cut) N = v - 1; else return 0;
    if (N >= M) return 0;
    u64 al = alphaOf(d, low);
    u64 rhs = (N + M - al) % M;
    if (rhs % d->g) return 0;
    u64 p0 = mulm(rhs / d->g, d->sinv, d->mg);
    u64 lo, hi;
    sqWin(low, &lo, &hi);
    /* smallest p >= lo with p = p0 mod mg */
    u64 p = p0;
    if (p < lo) p += ((lo - p + d->mg - 1) / d->mg) * d->mg;
    if (p > hi) return 0;
    return p;
}

static u64 sm_state;
static u64 splitmix(void) {
    u64 z = (sm_state += 0x9e3779b97f4a7c15ULL);
    z = (z ^ (z >> 30)) * 0xbf58476d1ce4e5b9ULL;
    z = (z ^ (z >> 27)) * 0x94d049bb133111ebULL;
    return z ^ (z >> 31);
}

typedef struct { u64 v; i128 k; } VK;
static int cmpvk(const void *a, const void *b) {
    const VK *x = a, *y = b;
    return x->v < y->v ? -1 : x->v > y->v;
}

/* divisors of M */
static u64 divs[4096];
static int ndivs;
static void mkdivs(void) {
    ndivs = 0;
    for (u64 a = 1; a <= P2; a *= 2)
        for (u64 c = 1; c <= P3; c *= 3) divs[ndivs++] = a * c;
}

/* statistics */
typedef struct { u64 ends, sc, cc, ss, ctr, unc; } St;

/* verify a certificate exactly; type 0 sc (k, p), 1 cc (k, k2), 2 ss (p, p2) */
static int verifyCert(const Dig *d, int low, int type, i128 a, i128 b) {
    i128 clo, chi; u64 slo, shi;
    cubeWin(low, &clo, &chi); sqWin(low, &slo, &shi);
    if (type == 0) {
        if (a < clo || a > chi || b < (i128)slo || b > (i128)shi) return 0;
        return cubeD(d, a) == squareD(d, low, (u64)b);
    } else if (type == 1) {
        if (a == b || a < clo || a > chi || b < clo || b > chi) return 0;
        return cubeD(d, a) == cubeD(d, b);
    } else {
        if (a == b || a < (i128)slo || a > (i128)shi || b < (i128)slo || b > (i128)shi) return 0;
        return squareD(d, low, (u64)a) == squareD(d, low, (u64)b);
    }
}

#define NFIRST 96
#define NRAND 4096
static VK buf[NFIRST + NRAND];

/* centre search: pairs k2 = n, k1 = n + Delta, Delta = q*D */
static int centre(const Dig *d, int low, int qmax) {
    i128 clo, chi;
    cubeWin(low, &clo, &chi);
    u64 m = M;
    i128 len = chi - clo;
    for (int di = 0; di < ndivs; di++) {
        u64 D = divs[di];
        for (int q = 1; q <= qmax; q++) {
            u128 Dl = (u128)D * q;
            if ((i128)Dl > len) break;
            u64 Del = (u64)Dl;
            u128 pr = (u128)d->a0 * Del;
            u64 e0 = (u64)(pr % m);
            u64 e1 = (u64)(((u128)d->a1 * Del + (u64)(pr / m)) % m);
            u64 G = gcd64(e0, m);
            if (e0 == 0) G = m;
            u64 mG = m / G;
            /* C(Delta,2) mod m */
            u64 CD = modi((i128)Del * ((i128)Del - 1) / 2, m);
            u64 base = mulm(d->a0, CD, m);
            for (int tt = 0; tt < 2; tt++) {
                u64 target = (u64)(((u128)2 * m - e1 - tt) % m);
                u64 rhs = (target + m - base) % m;
                if (rhs % G) continue;
                u64 n0 = (mG == 1) ? 0 : mulm(rhs / G, inv((e0 / G) % mG, mG), mG);
                /* n in [clo, chi - Del], n = n0 mod mG */
                i128 lo = clo, hi = chi - (i128)Del;
                i128 n = lo + (i128)modi((i128)n0 - lo, mG);
                for (int c = 0; c < 6 && n <= hi; c++, n += mG) {
                    if (verifyCert(d, low, 1, n, n + (i128)Del)) { LT = 3; LA = n; LB = n + (i128)Del; return 1; }
                }
            }
        }
    }
    return 0;
}

/* exact full-window distinctness test; returns 1 if all distinct (long end) */
static int fullcheck(const Dig *d, int low) {
    i128 clo, chi; u64 slo, shi;
    cubeWin(low, &clo, &chi); sqWin(low, &slo, &shi);
    size_t n = (size_t)(chi - clo + 1) + (shi - slo + 1);
    u64 *a = malloc(n * sizeof(u64));
    size_t t = 0;
    for (i128 k = clo; k <= chi; k++) a[t++] = cubeD(d, k);
    for (u64 p = slo; p <= shi; p++) a[t++] = squareD(d, low, p);
    int cmp(const void *x, const void *y);
    qsort(a, n, sizeof(u64), (int (*)(const void *, const void *))cmp);
    int dist = 1;
    for (size_t i = 1; i < n; i++) if (a[i] == a[i - 1]) { dist = 0; break; }
    free(a);
    return dist;
}
int cmp(const void *x, const void *y) { u64 a = *(const u64 *)x, b = *(const u64 *)y; return a < b ? -1 : a > b; }

/* returns 1 certified, 0 not */
static int certEnd(const Dig *d, int low, St *st, int allowFull, int *longEnd) {
    i128 clo, chi; u64 slo, shi;
    cubeWin(low, &clo, &chi); sqWin(low, &slo, &shi);
    st->ends++;
    *longEnd = 0;
    /* square-square: window longer than the period m/g */
    if (shi - slo + 1 > d->mg) {
        if (verifyCert(d, low, 2, slo, slo + d->mg)) { st->ss++; LT = 2; LA = slo; LB = slo + d->mg; return 1; }
    }
    sm_state = d->x * 0x2545F4914F6CDD1DULL + (u64)low * 0x9E3779B97F4A7C15ULL + M;
    u64 span = (u64)(chi - clo + 1);
    int nb = 0;
    for (int j = 0; j < NFIRST + NRAND; j++) {
        i128 k = (j < NFIRST) ? clo + j : clo + (i128)(splitmix() % span);
        if (k > chi) continue;
        u64 v = cubeD(d, k);
        u64 p = sqFind(d, low, v);
        if (p) {
            if (!verifyCert(d, low, 0, k, p)) { fprintf(stderr, "BADSC %llu %llu %d\n", (unsigned long long)M, (unsigned long long)d->x, low); exit(4); }
            st->sc++; LT = 0; LA = k; LB = p;
            return 1;
        }
        buf[nb].v = v; buf[nb].k = k; nb++;
        if (j == NFIRST - 1 || j == NFIRST + NRAND - 1) {
            qsort(buf, nb, sizeof(VK), cmpvk);
            for (int i = 1; i < nb; i++)
                if (buf[i].v == buf[i - 1].v && buf[i].k != buf[i - 1].k) {
                    if (!verifyCert(d, low, 1, buf[i].k, buf[i - 1].k)) { fprintf(stderr, "BADCC\n"); exit(4); }
                    st->cc++; LT = 1; LA = buf[i].k; LB = buf[i - 1].k;
                    return 1;
                }
        }
    }
    if (centre(d, low, 64)) { st->ctr++; return 1; }
    if (allowFull) {
        if (fullcheck(d, low)) { *longEnd = 1; st->unc++; return 0; }
        st->cc++; /* a repeat exists (found by the exact full scan) */
        return 1;
    }
    st->unc++;
    return 0;
}

/* ---------- cube roots modulo M = 2^i 3^j ---------- */
static u64 powmod64(u64 a, u64 e, u64 m) {
    u64 r = 1 % m; a %= m;
    while (e) { if (e & 1) r = mulm(r, a, m); a = mulm(a, a, m); e >>= 1; }
    return r;
}
static u64 E2;      /* exponent: cube root on odd residues mod 2^i */
static u64 INV3J;   /* (3^j)^{-1} mod 2^i */

static void rootsetup(void) {
    /* group exponent of (Z/2^i)^* is 2^(i-2) (i >= 3) */
    u64 ord = P2 / 4;
    E2 = inv(3 % ord, ord);
    if (ord == 2) E2 = 1;
    INV3J = inv(P3 % P2, P2);
}

/* all y in [0, M) with y^3 = Z mod M, y prime to 3, and (odd, or (allowEven and even)); returns count */
static int roots(u64 Z, int allowEven, u64 *out) {
    if (Z % 3 == 0) return 0;
    u64 z9 = Z % 9;
    if (z9 != 1 && z9 != 8) return 0;
    u64 r2[4]; int n2 = 0;
    if (Z & 1) {
        r2[n2++] = powmod64(Z % P2, E2, P2);
    } else {
        if (!(allowEven && P2 == 8 && Z % 8 == 0)) return 0;
        r2[n2++] = 0; r2[n2++] = 2; r2[n2++] = 4; r2[n2++] = 6;
    }
    /* 3-part: Hensel from mod 9 */
    u64 a = (z9 == 1) ? 1 : 2;
    u64 pw = 9; /* a^3 = Z mod pw */
    for (int h = 2; h < J3; h++) {
        u64 np = pw * 3;
        u64 c = mulm(mulm(a, a, np), a, np);
        u64 diff = (Z % np + np - c) % np;
        if (diff % pw) { fprintf(stderr, "hensel\n"); exit(5); }
        u64 t = diff / pw; /* t * a^2 * 3^h: a^2 = 1 mod 3 */
        a = (a + t * (pw / 3)) % np;
        pw = np;
    }
    int n = 0;
    for (int u = 0; u < 3; u++) {
        u64 y3 = (a + u * (P3 / 3)) % P3;
        for (int v = 0; v < n2; v++) {
            u64 y2 = r2[v];
            u64 k = mulm((y2 + P2 - y3 % P2) % P2, INV3J, P2);
            u64 y = y3 + P3 * k;
            if (mulm(mulm(y, y, M), y, M) != Z % M) { fprintf(stderr, "rootcheck %llu\n", (unsigned long long)Z); exit(5); }
            out[n++] = y;
        }
    }
    return n;
}

/* ---------- list mode ---------- */
static u64 *xs; static size_t nxs, capxs;
static void push(u64 x) {
    if (nxs == capxs) { capxs = capxs ? capxs * 2 : 1 << 20; xs = realloc(xs, capxs * sizeof(u64)); }
    xs[nxs++] = x;
}
static void addZ(u64 Z, int e) {
    u64 r[16];
    int n = roots(Z, e == 2, r);
    for (int i = 0; i < n; i++) {
        u128 x = (u128)e * r[i];
        if (x == 0 || x >= M) continue;
        push((u64)x);
    }
}
static void interval(u64 q, u64 H, u64 t, int e) {
    /* all Z in [0, M) with |q Z - M H| <= t */
    u128 c = (u128)M * H;
    u128 lo = c > t ? (c - t + q - 1) / q : 0;
    u128 hi = (c + t) / q;
    if (hi > M - 1) hi = M - 1;
    for (u128 z = lo; z <= hi; z++) addZ((u64)z, e);
}

static u64 hashx(u64 x) { u64 s = sm_state; sm_state = x; u64 h = splitmix(); sm_state = s; return h; }

static void runList(int e, int direct, St *st, u64 *cnt, u64 *hs, u64 *hx) {
    Dig d;
    int lg;
    u64 gexp = (e == 1) ? 1 : (e == 2 ? 4 : 9);
    if (direct) {
        for (u64 x = 1; x < M; x += 2) {
            if (x % 3 == 0) continue;
            setup(&d, x);
            (*cnt)++; *hs += x; *hx ^= hashx(x);
            for (int low = 0; low < 2; low++) {
                if (!certEnd(&d, low, st, 0, &lg)) printf("UNC %llu %llu %d\n", (unsigned long long)M, (unsigned long long)x, low);
                else if (SAMPLE && (LT != 0 || hashx(x ^ (u64)low) % (SAMPLE * 64) == 0))
                    fprintf(stderr, "W %llu %llu %d %d %lld %lld\n", (unsigned long long)M, (unsigned long long)x, low, LT, (long long)LA, (long long)LB);
            }
        }
        return;
    }
    /* sort unique */
    int cmp(const void *, const void *);
    qsort(xs, nxs, sizeof(u64), cmp);
    size_t w = 0;
    for (size_t i = 0; i < nxs; i++) if (!w || xs[i] != xs[w - 1]) xs[w++] = xs[i];
    nxs = w;
    for (size_t i = 0; i < nxs; i++) {
        u64 x = xs[i];
        setup(&d, x);
        u64 g = d.g;
        int ok = (g == gexp) || (e == 2 && g == 8 && P2 == 8);
        if (!ok) { fprintf(stderr, "gbad %llu %llu %llu\n", (unsigned long long)M, (unsigned long long)x, (unsigned long long)g); exit(6); }
        (*cnt)++; *hs += x; *hx ^= hashx(x);
        for (int low = 0; low < 2; low++) {
            if (!certEnd(&d, low, st, 0, &lg)) printf("UNC %llu %llu %d\n", (unsigned long long)M, (unsigned long long)x, low);
            else if (SAMPLE && (LT != 0 || hashx(x ^ (u64)low) % SAMPLE == 0))
                fprintf(stderr, "W %llu %llu %d %d %lld %lld\n", (unsigned long long)M, (unsigned long long)x, low, LT, (long long)LA, (long long)LB);
        }
    }
    nxs = 0;
}

static void setbase(u64 m) {
    M = m; E = (888 * (u128)m + 9999) / 10000;
    P2 = m & (~m + 1); P3 = m / P2;
    I2 = 0; for (u64 t = P2; t > 1; t /= 2) I2++;
    J3 = 0; for (u64 t = P3; t > 1; t /= 3) J3++;
    mkdivs(); rootsetup();
}

static void modeL(void) {
    char tag[8];
    while (scanf("%7s", tag) == 1) {
        if (strcmp(tag, "B")) { fprintf(stderr, "format\n"); exit(2); }
        unsigned long long m, E0; int i, j, n; char mode[4]; double gam; unsigned long long zc;
        if (scanf("%llu %d %d %llu %3s %d %lf %llu", &m, &i, &j, &E0, mode, &n, &gam, &zc) != 8) exit(2);
        setbase(m);
        if (E != E0 || I2 != i || J3 != j) { fprintf(stderr, "base mismatch\n"); exit(2); }
        St st[4]; memset(st, 0, sizeof st);
        u64 cnt[4] = {0}, hs[4] = {0}, hx[4] = {0};
        int direct = mode[0] == 'A';
        for (int r = 0; r < n; r++) {
            unsigned long long q, par, t;
            if (scanf("%llu %llu %llu", &q, &par, &t) != 3) exit(2);
            if (!(q > 0 && q < M && t < M)) exit(7);
            for (u64 H = par ? 1 : 0; H <= q; H += par ? 2 : 1) interval(q, H, t, 1);
        }
        runList(1, direct, &st[1], &cnt[1], &hs[1], &hx[1]);
        for (int ee = 0; ee < 2; ee++) {
            unsigned long long e, dd, D, P, K0, W0, t;
            if (scanf("%7s %llu %llu %llu %llu %llu %llu %llu", tag, &e, &dd, &D, &P, &K0, &W0, &t) != 8 || strcmp(tag, "N")) exit(2);
            for (u64 k = 2; k <= K0; k++) {
                if (k % 2 && k % 3) continue;
                for (u64 A = 0; A <= k; A++) {
                    if (gcd64(A, k) != 1) continue;
                    u64 lhs;
                    if (P % 2 == 0) lhs = (2 * A > k) ? 2 * A - k : k - 2 * A;
                    else lhs = 2 * (A < k - A ? A : k - A);
                    if (lhs > W0) continue;
                    interval(k, A, t, (int)e);
                }
            }
            runList((int)e, 0, &st[e], &cnt[e], &hs[e], &hx[e]);
        }
        printf("ROW %llu %d %d %s", m, i, j, mode);
        for (int e = 1; e <= 3; e++)
            printf(" | %llu %llu %llu %llu %llu %llu %llu %016llx %016llx", (unsigned long long)cnt[e],
                   (unsigned long long)st[e].ends, (unsigned long long)st[e].sc, (unsigned long long)st[e].cc,
                   (unsigned long long)st[e].ss, (unsigned long long)st[e].ctr, (unsigned long long)st[e].unc,
                   (unsigned long long)hs[e], (unsigned long long)hx[e]);
        printf("\n");
        fflush(stdout);
    }
}

static void modeA(u64 m, u64 x0, u64 x1) {
    setbase(m);
    St st; memset(&st, 0, sizeof st);
    Dig d; int lg;
    u64 nlong = 0;
    for (u64 x = x0; x < x1; x++) {
        setup(&d, x);
        for (int low = 0; low < 2; low++) {
            if (!certEnd(&d, low, &st, 1, &lg) && lg) {
                nlong++;
                printf("LONG %llu %llu %d g=%llu\n", (unsigned long long)m, (unsigned long long)x, low, (unsigned long long)d.g);
            }
        }
    }
    printf("ALL %llu E=%llu x=[%llu,%llu) ends %llu sc %llu cc %llu ss %llu ctr %llu long %llu\n", (unsigned long long)m,
           (unsigned long long)E, (unsigned long long)x0, (unsigned long long)x1, (unsigned long long)st.ends,
           (unsigned long long)st.sc, (unsigned long long)st.cc, (unsigned long long)st.ss, (unsigned long long)st.ctr,
           (unsigned long long)nlong);
}

int main(int argc, char **argv) {
    if (argc < 2) return 1;
    if (argv[1][0] == 'L') { SAMPLE = argc > 2 ? strtoull(argv[2], 0, 10) : 0; modeL(); return 0; }
    if (argv[1][0] == 'A') {
        u64 m = strtoull(argv[2], 0, 10);
        u64 x0 = argc > 3 ? strtoull(argv[3], 0, 10) : 1, x1 = argc > 4 ? strtoull(argv[4], 0, 10) : m;
        modeA(m, x0, x1);
        return 0;
    }
    if (argv[1][0] == 'D') { /* D m x side(c|s) low k... */
        u64 m = strtoull(argv[2], 0, 10), x = strtoull(argv[3], 0, 10);
        setbase(m);
        Dig d; setup(&d, x);
        char side = argv[4][0]; int low = atoi(argv[5]);
        for (int i = 6; i < argc; i++) {
            long long k = strtoll(argv[i], 0, 10);
            printf("%llu ", (unsigned long long)(side == 'c' ? cubeD(&d, k) : squareD(&d, low, (u64)k)));
        }
        printf("\n");
        return 0;
    }
    if (argv[1][0] == 'R') { /* R m e : all x = e*y < m via lifting over every Z, printed */
        u64 m = strtoull(argv[2], 0, 10); int e = atoi(argv[3]);
        setbase(m);
        for (u64 Z = 0; Z < m; Z++) addZ(Z, e);
        int cmp(const void *, const void *);
        qsort(xs, nxs, sizeof(u64), cmp);
        for (size_t i = 0; i < nxs; i++) printf("%llu\n", (unsigned long long)xs[i]);
        return 0;
    }
    return 1;
}
