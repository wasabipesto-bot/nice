/* Referee B, PR 62: independent certifier (own code, written from the mathematics).
   Input: a list file from mylist.py (units entries + nonunit parameters).
   1. Enumerates the listed digits: units (entries |qZ-mH|<=u, or all units at direct bases), nonunits e=2 (d=8) and
      e=3 (d=27) from k<=K0, gcd(k,6)>1, gcd(A,k)=1, |kZ-mA|<=tnu, W0 restriction; Z -> y with y^3 = Z (mod m) by
      2-adic power and 3-adic Hensel lifting, CRT; x = e*y < m.
   2. For every listed digit and each end, finds two equal digits inside the window:
        low : squares j in [2,E-3] (digits of x^2/m^2), cubes k in [-E,-1]
        high: squares j in [2,E-3] (digits of (x/m)^2),  cubes k in [2,E-5]
      by (a) cube positions + inversion of the square progression, (b) cube-cube repeats among the probed positions,
      (c) reflection walls (own search over q, D), (d) full window scan if m < 2^31.
   Digits: cube at k: floor(b*[b^k x^3]_{m^3}/m^3), b^k = 1 + k m + C(k,2) m^2 (mod m^3), base-m limbs, 128-bit.
   Modes: cert LISTFILE [stride]   (certify all listed digits; prints a witness sample line every stride digits)
          sample LISTFILE n seed  (certify n random listed digits)
          listcheck LISTFILE      (m < 2^31: compare the root enumeration with direct enumeration of all y)
          dig m x k               (cube digit at k, squares at j=|k| high/low: for validation against Python)  */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>
typedef uint64_t u64; typedef int64_t i64; typedef __int128 i128; typedef unsigned __int128 u128;

static u64 m, b, E; static int I2, J3; static u64 P2, P3; /* 2^i, 3^j */
typedef struct { u64 a0, a1, a2; } L3;     /* value a0 + a1 m + a2 m^2 */

static u64 mulmod(u64 a, u64 c, u64 md) { return (u64)((u128)a * c % md); }
static i64 fmod_(i128 a, i64 md) { i128 r = a % md; if (r < 0) r += md; return (i64)r; }
static u64 gcdu(u64 a, u64 c) { while (c) { u64 t = a % c; a = c; c = t; } return a; }
static i64 inv_mod(i64 a, i64 md) {  /* a coprime to md */
    i128 t = 0, nt = 1, r = md, nr = fmod_(a, md);
    while (nr) { i128 q = r / nr, tmp = t - q * nt; t = nt; nt = tmp; tmp = r - q * nr; r = nr; nr = tmp; }
    if (r != 1) { fprintf(stderr, "inv fail\n"); exit(2); }
    return fmod_(t, md);
}
static L3 norm(u128 r0, u128 r1, u128 r2) {
    L3 g; u128 c = r0 / m; g.a0 = (u64)(r0 % m); r1 += c; c = r1 / m; g.a1 = (u64)(r1 % m); r2 += c; g.a2 = (u64)(r2 % m);
    return g;
}
static L3 mul3(L3 x, L3 y) {
    u128 r0 = (u128)x.a0 * y.a0;
    u128 r1 = (u128)x.a0 * y.a1 + (u128)x.a1 * y.a0;
    u128 r2 = (u128)x.a0 * y.a2 + (u128)x.a1 * y.a1 + (u128)x.a2 * y.a0;
    return norm(r0, r1, r2);   /* each r < 3 m^2 < 2^108 */
}
static L3 powb(i64 k) {  /* b^k mod m^3 */
    i128 kk = k;
    i64 l1 = fmod_(kk, (i64)m); i128 car = (kk - l1) / (i64)m;     /* floor(k/m) */
    i128 c2 = kk * (kk - 1) / 2;                                     /* C(k,2), exact */
    i64 l2 = fmod_(fmod_(car, (i64)m) + fmod_(c2, (i64)m), (i64)m);
    L3 g = { 1 % m, (u64)l1, (u64)l2 };
    return g;
}
static L3 Xl; static u64 Bq, Sr;   /* x^3 limbs; x^2 = Bq m + Sr */
static void setx(u64 x) {
    u128 x2 = (u128)x * x; Bq = (u64)(x2 / m); Sr = (u64)(x2 % m);
    u128 xs = (u128)x * Sr; u64 q1 = (u64)(xs / m), r0 = (u64)(xs % m);
    u128 T = (u128)x * Bq + q1;
    Xl.a2 = (u64)(T / m); Xl.a1 = (u64)(T % m); Xl.a0 = r0;
}
static u64 cdig(i64 k) {
    L3 g = mul3(powb(k), Xl);
    u64 c1 = (g.a1 + g.a0 >= m);
    u64 c2 = (g.a2 + g.a1 + c1 >= m);
    return g.a2 + c2;
}
static u64 sqhigh(u64 j) { u64 A = (u64)(((u128)Bq + mulmod((j - 1) % m, Sr, m)) % m); return A + ((u128)A + Sr >= m); }
static u64 sqlow(u64 j) {  /* j >= 2 */
    u64 t = mulmod((j + 1) % m, Sr, m); u64 A = (Bq >= t) ? Bq - t : Bq + m - t;
    return m - A - ((u128)A + Sr >= m);
}
/* invert: smallest square position j in [2, E-3] with square digit v; 0 if none */
static u64 sqinv(u64 v, int high) {
    u64 Astar; i128 rhs;
    if (high) {
        if ((u128)v + Sr < m) Astar = v; else if (v >= 1 && (u128)v - 1 + Sr >= m) Astar = v - 1; else return 0;
        rhs = (i128)Astar - Bq;                 /* (j-1) s = Astar - B */
    } else {
        if (Sr < v) Astar = m - v; else if (Sr >= v + 1) Astar = m - v - 1; else return 0;
        rhs = (i128)Bq - Astar;                 /* (j+1) s = B - Astar */
    }
    u64 g = gcdu(Sr, m); if (Sr == 0) g = m;
    i64 r = fmod_(rhs, (i64)m);
    if (r % g) return 0;
    u64 mp = m / g;
    u64 a = (mp == 1) ? 0 : mulmod((u64)(r / g) % mp, (u64)inv_mod((i64)((Sr / g) % mp), (i64)mp), mp);
    i128 j = high ? (i128)a + 1 : (i128)a - 1;
    j = fmod_(j, (i64)mp);
    while (j < 2) j += mp;
    if (j > (i128)E - 3) return 0;
    u64 jj = (u64)j;
    u64 chk = high ? sqhigh(jj) : sqlow(jj);
    if (chk != v) { fprintf(stderr, "INVERSION MISMATCH m=%llu\n", (unsigned long long)m); exit(3); }
    return jj;
}
static u64 rs = 88172645463325252ULL;
static u64 rnd(void) { rs ^= rs << 13; rs ^= rs >> 7; rs ^= rs << 17; return rs; }

/* ----- witness search ----- */
typedef struct { int type; i64 k1, k2; } Wit;   /* type 1 sq-cube (k1 cube, k2 square j), 2 cube-cube */
#define HS 8192
static u64 hv[HS]; static i64 hk[HS]; static int hused[HS]; static int hn; static int hlist[HS];
static void hclear(void) { for (int i = 0; i < hn; i++) hused[hlist[i]] = 0; hn = 0; }
static int hfind(u64 v, i64 k, i64 *other) {
    u64 h = (v * 0x9E3779B97F4A7C15ULL) >> 51;
    while (hused[h]) { if (hv[h] == v && hk[h] != k) { *other = hk[h]; return 1; } if (hv[h] == v) return 0; h = (h + 1) & (HS - 1); }
    if (hn < HS / 2) { hused[h] = 1; hv[h] = v; hk[h] = k; hlist[hn++] = (int)h; }
    return 0;
}
static i64 clo, chi;  /* cube window */
static int tryk(i64 k, int high, Wit *w) {
    u64 v = cdig(k); i64 o;
    u64 j = sqinv(v, high);
    if (j) { w->type = 1; w->k1 = k; w->k2 = (i64)j; return 1; }
    if (hfind(v, k, &o)) { w->type = 2; w->k1 = k; w->k2 = o; return 1; }
    return 0;
}
static u64 divs[4096]; static int ndiv;
static int dcmp(const void *a, const void *c) { u64 x = *(const u64 *)a, y = *(const u64 *)c; return x < y ? -1 : x > y; }
static void mkdivs(void) { ndiv = 0; for (u64 p2 = 1; m % p2 == 0 && p2 <= m; p2 *= 2) for (u64 d = p2; m % d == 0 && d <= m; d *= 3) { divs[ndiv++] = d; if (d > m / 3) break; }
    qsort(divs, ndiv, sizeof(u64), dcmp); }
static u64 Xmodm(void) { /* x^3 mod m */ return Xl.a0; }
static int walls(int high, Wit *w) {
    u64 Xm = Xmodm();
    u128 Xm2 = (u128)Xl.a1 * m + Xl.a0;   /* X mod m^2 */
    u128 m2 = (u128)m * m;
    for (u64 q = 1; q <= 40; q++) {
        u64 tm = mulmod(q, Xm, m); i128 tau = tm; if (tm > m / 2) tau = (i128)tm - m;
        if (tau == 0) continue;
        u128 qX2 = (u128)((q * Xm2) % m2);
        for (int di = 0; di < ndiv; di++) {
            u64 D = divs[di];
            u64 N = m / D;
            if ((i128)q * D > (i128)(chi - clo)) break;
            u128 mN = (u128)m * N;
            i128 V = (i128)((qX2 % mN)) - tau; V %= (i128)mN; if (V < 0) V += mN;
            u64 zeta = (u64)(V / m);            /* zeta mod N */
            for (int type = 0; type < 2; type++) {
                i64 c0, step; i128 a, rhs;
                if (type == 0) { a = 2 * tau; rhs = tau - 2 * (i128)zeta; }  /* 2 tau c = tau - 2 zeta (mod N) */
                else { if ((q * D) % 2 == 0) continue; a = tau; rhs = -(i128)zeta; } /* tau c = -zeta (mod N) */
                i64 an = fmod_(a, (i64)N), rn = fmod_(rhs, (i64)N);
                u64 g = gcdu((u64)an, N); if (an == 0) g = N;
                if (rn % (i64)g) continue;
                u64 Np = N / g;
                c0 = (Np == 1) ? 0 : (i64)mulmod((u64)(rn / (i64)g) % Np, (u64)inv_mod(an / (i64)g % (i64)Np, (i64)Np), Np);
                step = (i64)Np;
                static const int mI[4] = {1, 2, 3, 5}, mH[4] = {1, 3, 5, 7};
                for (int t = 0; t < 4; t++) {
                    i128 qD = (i128)q * D;
                    i128 half = (type == 0) ? mI[t] * qD : (mH[t] * qD + 1) / 2;  /* c - k1 */
                    if (2 * half > (i128)(chi - clo)) continue;
                    i64 c = (i64)(clo + half); i64 rr = fmod_((i128)c - c0, step); if (rr) c += step - rr;
                    for (int nc = 0; nc < 3; nc++, c += step) {
                        i64 k1, k2;
                        if (type == 0) { k1 = c - (i64)(mI[t] * qD); k2 = c + (i64)(mI[t] * qD); }
                        else { k1 = c + (i64)((1 - mH[t] * qD) / 2); k2 = c + (i64)((1 + mH[t] * qD) / 2); }
                        if (k2 > chi) break;
                        if (k1 < clo || k1 == k2) continue;
                        if (cdig(k1) == cdig(k2)) { w->type = 3; w->k1 = k1; w->k2 = k2; return 1; }
                    }
                }
            }
        }
    }
    return 0;
}
/* full scan (m < 2^31): 1 if a repeat exists among the window digits */
static u64 *bits; static u64 *usedw; static u64 nusedw;
static int fullscan(u64 x, int high) {
    if (m >= (1ULL << 31)) return -1;
    if (!bits) { bits = calloc((b >> 6) + 2, 8); usedw = malloc(sizeof(u64) * (4 * E + 16)); }
    int rep = 0;
#define INS(v) do { u64 _v = (v), _w = _v >> 6, _b = 1ULL << (_v & 63); if (bits[_w] & _b) rep = 1; else { bits[_w] |= _b; usedw[nusedw++] = _w; } } while (0)
    for (u64 j = 2; j + 3 <= E && !rep; j++) INS(high ? sqhigh(j) : sqlow(j));
    for (i64 k = clo; k <= chi && !rep; k++) INS(cdig(k));
    for (u64 i = 0; i < nusedw; i++) bits[usedw[i]] = 0; nusedw = 0;
    return rep;
}

static long cnt[8];   /* 1 sq-cube seq, 2 sq-cube rand, 3 cube-cube probe, 4 wall, 5 fullscan, 6 uncert */
static int certify_end(u64 x, int high, Wit *w) {
    if (high) { clo = 2; chi = (i64)E - 5; } else { clo = -(i64)E; chi = -1; }
    int ok = 0;
    for (int t = 0; t < 64 && !ok; t++) { i64 k = high ? clo + t : chi - t; if (tryk(k, high, w)) { ok = 1; cnt[w->type == 1 ? 1 : 3]++; } }
    for (int t = 0; t < 6000 && !ok; t++) { i64 k = clo + (i64)(rnd() % (u64)(chi - clo + 1)); if (tryk(k, high, w)) { ok = 1; cnt[w->type == 1 ? 2 : 3]++; } }
    hclear();
    if (!ok && walls(high, w)) { ok = 1; cnt[4]++; }
    if (!ok) { int f = fullscan(x, high); if (f == 1) { ok = 1; w->type = 5; cnt[5]++; } }
    if (!ok) cnt[6]++;
    return ok;
}

/* ----- listed digits ----- */
typedef struct { u64 lo, hi; } Iv;
static Iv *iv; static size_t niv, civ;
static void addiv(i128 lo, i128 hi) {
    if (lo < 0) lo = 0; if (hi > (i128)m - 1) hi = m - 1; if (lo > hi) return;
    if (niv == civ) { civ = civ ? 2 * civ : 1 << 16; iv = realloc(iv, civ * sizeof(Iv)); }
    iv[niv].lo = (u64)lo; iv[niv].hi = (u64)hi; niv++;
}
static int ivcmp(const void *a, const void *c) { const Iv *x = a, *y = c; return x->lo < y->lo ? -1 : x->lo > y->lo; }
static void mergeiv(void) {
    qsort(iv, niv, sizeof(Iv), ivcmp); size_t o = 0;
    for (size_t i = 0; i < niv; i++) { if (o && iv[i].lo <= iv[o - 1].hi + 1) { if (iv[i].hi > iv[o - 1].hi) iv[o - 1].hi = iv[i].hi; } else iv[o++] = iv[i]; }
    niv = o;
}
static i128 cdiv(i128 a, i128 c) { i128 q = a / c; if ((a % c) && ((a < 0) == (c > 0))) q--; return q; } /* floor */
static i128 cceil(i128 a, i128 c) { return -cdiv(-a, c); }

static u64 pow2m(u64 a, u64 e) { u64 r = 1; while (e) { if (e & 1) r *= a; a *= a; e >>= 1; } return r; } /* mod 2^64 */
static u64 pmod(u64 a, u64 e, u64 md) { u64 r = 1 % md; a %= md; while (e) { if (e & 1) r = mulmod(r, a, md); a = mulmod(a, a, md); e >>= 1; } return r; }
/* all y in [0,m) with y^3 = Z (mod m), y prime to 3, and (y odd) or (allow_even and i=3, y even). returns count */
static int roots(u64 Z, int allow_even, u64 *ys) {
    u64 z9 = Z % 9; if (z9 != 1 && z9 != 8) return 0;
    u64 r2[4]; int n2 = 0; u64 mask = (I2 >= 64) ? ~0ULL : (P2 - 1);
    if (Z & 1) {
        u64 e3 = 0; /* inverse of 3 mod 2^(i-1) */
        u64 ord = P2 >> 1;
        e3 = (u64)inv_mod(3, (i64)ord);
        u64 y = pow2m(Z, e3) & mask;
        if ((((y * y) & mask) * y & mask) != (Z & mask)) { fprintf(stderr, "2-root fail\n"); exit(4); }
        r2[n2++] = y;
    } else if (allow_even && I2 == 3 && Z % 8 == 0) { r2[0] = 0; r2[1] = 2; r2[2] = 4; r2[3] = 6; n2 = 4; }
    else return 0;
    /* 3-adic: a mod 9 with a^3 = Z mod 9, then Hensel */
    u64 a = (z9 == 1) ? 1 : 2, p = 9;
    for (int h = 2; h < J3; h++) {
        u64 p3 = p * 3; int found = 0;
        for (u64 r = 0; r < 3; r++) { u64 c = a + r * (p / 3); if (pmod(c, 3, p3) == Z % p3) { a = c; found = 1; break; } }
        if (!found) { fprintf(stderr, "3-lift fail\n"); exit(4); }
        p = p3;
    }
    if (pmod(a, 3, P3) != Z % P3) { fprintf(stderr, "3-root fail\n"); exit(4); }
    u64 inv3j = (u64)inv_mod((i64)(P3 % P2), (i64)P2);
    int n = 0;
    for (int t = 0; t < 3; t++) {
        u64 w = (a + t * (P3 / 3)) % P3;
        for (int s2 = 0; s2 < n2; s2++) {
            u64 d = (u64)fmod_((i128)r2[s2] - (i128)(w % P2), (i64)P2);
            u64 y = w + P3 * mulmod(d, inv3j, P2);
            if (pmod(y, 3, m) != Z % m) { fprintf(stderr, "crt fail\n"); exit(4); }
            ys[n++] = y;
        }
    }
    return n;
}
static u64 *xs; static size_t nx, cx;
static void addx(u64 x) { if (nx == cx) { cx = cx ? 2 * cx : 1 << 16; xs = realloc(xs, cx * sizeof(u64)); } xs[nx++] = x; }
static int u64cmp(const void *a, const void *c) { u64 x = *(const u64 *)a, y = *(const u64 *)c; return x < y ? -1 : x > y; }
static void dedup(size_t from) {
    qsort(xs + from, nx - from, sizeof(u64), u64cmp); size_t o = from;
    for (size_t i = from; i < nx; i++) if (o == from || xs[i] != xs[o - 1]) xs[o++] = xs[i];
    nx = o;
}
static int direct; static u64 nuP[2], nuQ[2], nuD[2], nuK0[2], nuW0[2], nut[2];
typedef struct { u64 q; int odd; u64 u; } Ent; static Ent *ents; static int nent;
static size_t estart[4]; static int countonly;
static void enumerate(void) {
    u64 ys[16];
    /* units */
    estart[1] = nx;
    if (direct && countonly) { }
    else if (direct) { for (u64 x = 1; x < m; x++) if ((x & 1) && x % 3) addx(x); }
    else {
        niv = 0;
        for (int t = 0; t < nent; t++) {
            u64 q = ents[t].q, u = ents[t].u;
            for (u64 H = 0; H <= q; H++) {
                if (ents[t].odd && !(H & 1)) continue;
                addiv(cceil((i128)m * H - u, q), cdiv((i128)m * H + u, q));
            }
        }
        mergeiv();
        for (size_t t = 0; t < niv; t++) for (u64 Z = iv[t].lo; Z <= iv[t].hi; Z++) {
            int n = roots(Z, 0, ys); for (int s = 0; s < n; s++) if (ys[s] % 3 && (ys[s] & 1)) addx(ys[s]);
        }
    }
    dedup(estart[1]);
    for (int e = 0; e < 2; e++) {  /* e=0: x=2y (d=8), e=1: x=3y (d=27) */
        estart[2 + e] = nx; niv = 0;
        u64 ee = e ? 3 : 2; u64 K0 = nuK0[e], W0 = nuW0[e], t = nut[e]; int Podd = nuP[e] & 1;
        for (u64 k = 2; k <= K0; k++) {
            if (k % 2 && k % 3) continue;
            for (u64 A = 1; A < k; A++) {
                i64 dA = (i64)(2 * A) - (i64)k;
                if (!Podd) { if (dA > (i64)W0 || -dA > (i64)W0) continue; }
                else { u64 mn = A < k - A ? A : k - A; if (2 * mn > W0) continue; }
                if (gcdu(A, k) != 1) continue;
                addiv(cceil((i128)m * A - t, k), cdiv((i128)m * A + t, k));
            }
        }
        mergeiv();
        for (size_t s = 0; s < niv; s++) for (u64 Z = iv[s].lo; Z <= iv[s].hi; Z++) {
            int n = roots(Z, e == 0, ys);
            for (int r = 0; r < n; r++) { u64 y = ys[r]; if ((u128)ee * y < m && y % 3) addx(ee * y); }
        }
        dedup(estart[2 + e]);
    }
    estart[0] = nx;
}
static void readlist(const char *fn) {
    FILE *f = fopen(fn, "r"); unsigned long long a, c, d, e2, g, h, k;
    if (fscanf(f, "%llu %llu %llu %llu %llu", &a, &c, &d, &e2, &g) != 5) exit(5);
    m = a; b = m + 1; I2 = (int)c; J3 = (int)d; E = e2; direct = (int)g;
    P2 = 1ULL << I2; P3 = 1; for (int t = 0; t < J3; t++) P3 *= 3;
    if (P2 * P3 != m || E != (888 * (u128)m + 9999) / 10000) { fprintf(stderr, "bad header\n"); exit(5); }
    for (int e = 0; e < 2; e++) {
        if (fscanf(f, "%llu %llu %llu %llu %llu %llu %llu", &a, &c, &d, &e2, &g, &h, &k) != 7) exit(5);
        nuP[e] = c; nuQ[e] = d; nuD[e] = e2; nuK0[e] = g; nuW0[e] = h; nut[e] = k;
    }
    if (fscanf(f, "%d", &nent) != 1) exit(5);
    ents = malloc(sizeof(Ent) * (nent + 1));
    for (int t = 0; t < nent; t++) { if (fscanf(f, "%llu %llu %llu", &a, &c, &d) != 3) exit(5); ents[t].q = a; ents[t].odd = (int)c; ents[t].u = d; }
    fclose(f);
}

int main(int argc, char **argv) {
    if (!strcmp(argv[1], "dig")) {
        m = strtoull(argv[2], 0, 10); b = m + 1; E = (888 * (u128)m + 9999) / 10000;
        u64 x = strtoull(argv[3], 0, 10); i64 k = strtoll(argv[4], 0, 10); setx(x);
        u64 j = (u64)(k < 0 ? -k : k); if (j < 2) j = 2;
        printf("%llu %llu %llu\n", (unsigned long long)cdig(k), (unsigned long long)sqhigh(j), (unsigned long long)sqlow(j));
        return 0;
    }
    readlist(argv[2]);
    mkdivs();
    countonly = !strcmp(argv[1], "count");
    time_t t0 = time(0);
    enumerate();
    printf("BASE m=%llu i=%d j=%d E=%llu direct=%d listed units=%zu e2=%zu e3=%zu enum_secs=%ld\n", (unsigned long long)m, I2, J3,
           (unsigned long long)E, direct, estart[2] - estart[1], estart[3] - estart[2], estart[0] - estart[3], (long)(time(0) - t0));
    fflush(stdout);
    if (countonly) return 0;
    if (!strcmp(argv[1], "listcheck")) {
        /* direct: all y < m/e, Z = y^3 mod m in the merged intervals?  compare with the root enumeration */
        size_t bad = 0;
        for (int e = 0; e < 3; e++) {
            u64 ee = e == 0 ? 1 : (e == 1 ? 2 : 3);
            /* rebuild the interval union for this class */
            niv = 0;
            if (e == 0) {
                if (direct) { addiv(0, m - 1); }
                else for (int t = 0; t < nent; t++) for (u64 H = 0; H <= ents[t].q; H++) { if (ents[t].odd && !(H & 1)) continue;
                    addiv(cceil((i128)m * H - ents[t].u, ents[t].q), cdiv((i128)m * H + ents[t].u, ents[t].q)); }
            } else {
                int c = e - 1; int Podd = nuP[c] & 1;
                for (u64 k = 2; k <= nuK0[c]; k++) { if (k % 2 && k % 3) continue;
                    for (u64 A = 1; A < k; A++) { i64 dA = (i64)(2 * A) - (i64)k;
                        if (!Podd) { if (dA > (i64)nuW0[c] || -dA > (i64)nuW0[c]) continue; } else { u64 mn = A < k - A ? A : k - A; if (2 * mn > nuW0[c]) continue; }
                        if (gcdu(A, k) != 1) continue; addiv(cceil((i128)m * A - nut[c], k), cdiv((i128)m * A + nut[c], k)); } }
            }
            mergeiv();
            unsigned char *in = calloc(m, 1);
            for (size_t s = 0; s < niv; s++) for (u64 Z = iv[s].lo; Z <= iv[s].hi; Z++) in[Z] = 1;
            size_t cntd = 0;
            for (u64 y = 1; ee * y < m; y++) {
                if (y % 3 == 0) continue;
                if (e == 0 && !(y & 1)) continue;
                if (e == 1 && !(y & 1) && I2 != 3) continue;
                if (e == 2 && !(y & 1)) continue;
                u64 Z = pmod(y, 3, m);
                if (in[Z]) {
                    cntd++;
                    u64 x = ee * y; size_t lo = estart[e + 1], hi = (e == 2) ? estart[0] : estart[e + 2];
                    if (!bsearch(&x, xs + lo, hi - lo, sizeof(u64), u64cmp)) bad++;
                }
            }
            size_t hi = (e == 2) ? estart[0] : estart[e + 2];
            printf("LISTCHECK e=%llu direct_count=%zu root_count=%zu missing=%zu\n", (unsigned long long)ee, cntd, hi - estart[e + 1], bad);
            free(in);
        }
        return 0;
    }
    size_t nsel = nx; u64 *sel = xs; u64 stride = 0;
    if (!strcmp(argv[1], "only")) {   /* certify the digits given on the command line */
        nsel = (size_t)(argc - 3); sel = malloc(nsel * sizeof(u64));
        for (size_t t = 0; t < nsel; t++) sel[t] = strtoull(argv[3 + t], 0, 10);
        stride = 1;
    } else if (!strcmp(argv[1], "sample")) {
        size_t n = strtoull(argv[3], 0, 10); rs = strtoull(argv[4], 0, 10) | 1;
        if (n < nx) { sel = malloc(n * sizeof(u64)); for (size_t t = 0; t < n; t++) sel[t] = xs[rnd() % nx]; nsel = n; }
        stride = 1000;
    } else if (argc > 3) stride = strtoull(argv[3], 0, 10);
    long ends = 0;
    for (size_t t = 0; t < nsel; t++) {
        u64 x = sel[t]; setx(x);
        for (int high = 0; high < 2; high++) {
            Wit w; ends++;
            if (!certify_end(x, high, &w)) printf("UNCERT m=%llu x=%llu side=%s\n", (unsigned long long)m, (unsigned long long)x, high ? "high" : "low");
            else if (w.type == 3 || w.type == 2 || (stride && t % stride == 0))
                printf("W %llu %llu %s %d %lld %lld\n", (unsigned long long)m, (unsigned long long)x, high ? "high" : "low", w.type, (long long)w.k1, (long long)w.k2);
        }
    }
    printf("DONE m=%llu digits=%zu ends=%ld sqcube_seq=%ld sqcube_rand=%ld cubecube_probe=%ld wall=%ld fullscan=%ld UNCERT=%ld secs=%ld\n",
           (unsigned long long)m, nsel, ends, cnt[1], cnt[2], cnt[3], cnt[4], cnt[5], cnt[6], (long)(time(0) - t0));
    return 0;
}
