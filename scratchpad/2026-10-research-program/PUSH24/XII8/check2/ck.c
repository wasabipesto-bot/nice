/* XII-8 independent check (check2).  Written from PROOF.md only (not from restab.c / lib8.py).
 *
 *   ck tab G Mlo Mhi [stride]      per-prime line "P M nd npairs maxB Phi" (format of restab 'all'), classes by cube roots
 *                                  (each root verified; complete because a cubic has <= 3 roots mod p), B from PROOF Lemma 5(b)
 *   ck brute G Mlo Mhi stride      classes by brute force over every x in (0, m) from the definition; compare with cube roots
 *   ck direct G seed nbases Mlo Mhi nsplit   fresh bases b = G M + 1: class digits, every ordered pair (capped), splits with
 *                                  w >= theta m; exact digits of n^2, n^3 (long division of m^p n^p by m^p, remainder checked 0);
 *                                  Phi of every designated segment (Theorem 2) and the collision window P x window Q.
 *   ck exc G tau theta m0 nsample seed   random (M prime, m = G M >= m0, w) for the family a + c = m: exact Phi of Theorem 2
 *                                  for the segment of section 7 (from real class digits), max over the sample
 *   ck excfull G tau theta mlo mhi       every prime M with G M in [mlo, mhi), every admissible w: max Phi (same segment)
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128;
typedef __int128 i128;
typedef uint64_t u64;
typedef int64_t i64;

static u64 mm(u64 a, u64 b, u64 n) { return (u64)((u128)a * b % n); }
static u64 pw(u64 a, u64 e, u64 n) { u64 r = 1 % n; a %= n; while (e) { if (e & 1) r = mm(r, a, n); a = mm(a, a, n); e >>= 1; } return r; }
static u64 gcdu(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
static int isprime(u64 n) {
    if (n < 2) return 0;
    static const u64 sp[] = {2,3,5,7,11,13,17,19,23,29,31,37};
    for (int i = 0; i < 12; i++) { if (n % sp[i] == 0) return n == sp[i]; }
    u64 d = n - 1; int s = 0; while (!(d & 1)) { d >>= 1; s++; }
    for (int i = 0; i < 12; i++) {
        u64 x = pw(sp[i], d, n); if (x == 1 || x == n - 1) continue;
        int ok = 0; for (int r = 1; r < s; r++) { x = mm(x, x, n); if (x == n - 1) { ok = 1; break; } }
        if (!ok) return 0;
    }
    return 1;
}
static u64 md(i64 t, u64 n) { i64 r = t % (i64)n; return (u64)(r < 0 ? r + (i64)n : r); }

/* cube roots of r mod prime p > 3.  Method: for p = 2 mod 3 the unique root r^((2p-1)/3).  For p = 1 mod 3, if r is a
 * cubic residue: search x = r^k * zeta3^i over the 3-Sylow part by brute-force descent (own code).  Every returned root is
 * verified; the set is complete when its size is 3 (a cubic has at most 3 roots), or 1 for p = 2 mod 3. */
static int croots(u64 r, u64 p, u64 *out) {
    r %= p; if (r == 0) return 0;
    if (p % 3 == 2) { u64 x = pw(r, (2 * p - 1) / 3, p); if (pw(x, 3, p) != r) { fprintf(stderr, "croot fail\n"); exit(3); } out[0] = x; return 1; }
    if (pw(r, (p - 1) / 3, p) != 1) return 0;
    u64 q = p - 1; int s = 0; while (q % 3 == 0) { q /= 3; s++; }
    /* nonresidue z, generator h = z^q of the 3-Sylow subgroup (order 3^s) */
    u64 z = 2; while (pw(z, (p - 1) / 3, p) == 1) z++;
    u64 h = pw(z, q, p);
    /* x0 = r^k with 3k = 1 mod q  =>  x0^3 / r = r^(3k-1) lies in the 3-Sylow subgroup, and is a cube there */
    u64 k = 0; if (q > 1) { for (u64 t = 1; t < 3; t++) if ((t * q + 1) % 3 == 0) { k = (t * q + 1) / 3; break; } }
    u64 x = pw(r, k, p);
    /* find y in <h> with (x y)^3 = r, i.e. y^3 = r / x^3 =: e.  e = h^(3l).  Find l digit by digit:
     * write e = (h^3)^l, order of h^3 is 3^(s-1). */
    u64 e = mm(r, pw(pw(x, 3, p), p - 2, p), p);
    u64 h3 = pw(h, 3, p), ord = 1; for (int i = 0; i < s - 1; i++) ord *= 3;
    /* baby-step giant-step on the cyclic group <h3> of order ord */
    u64 l = (u64)-1;
    if (ord == 1) l = 0;
    else {
        u64 msz = (u64)ceil(sqrt((double)ord)) + 1;
        /* small tables only: ord <= 3^(s-1), and s is small for p < 2^32 (3^20 > 2^31): msz <= 3^10 ~ 59049 */
        u64 *bv = malloc(msz * sizeof(u64)), *bi = malloc(msz * sizeof(u64));
        u64 cur = 1;
        for (u64 j = 0; j < msz; j++) { bv[j] = cur; bi[j] = j; cur = mm(cur, h3, p); }
        u64 fac = pw(pw(h3, msz, p), p - 2, p), g = e;
        for (u64 i = 0; i <= msz && l == (u64)-1; i++) {
            for (u64 j = 0; j < msz; j++) if (bv[j] == g) { l = i * msz + bi[j]; break; }
            g = mm(g, fac, p);
        }
        free(bv); free(bi);
    }
    if (l == (u64)-1) { fprintf(stderr, "croot: log fail p=%llu\n", (unsigned long long)p); exit(3); }
    u64 x0 = mm(x, pw(h, l, p), p);
    u64 zeta = pw(h, ord, p);            /* order 3 */
    out[0] = x0; out[1] = mm(x0, zeta, p); out[2] = mm(out[1], zeta, p);
    for (int i = 0; i < 3; i++) if (pw(out[i], 3, p) != r) { fprintf(stderr, "croot verify fail p=%llu\n", (unsigned long long)p); exit(3); }
    if (out[0] == out[1] || out[1] == out[2] || out[0] == out[2]) { fprintf(stderr, "croot not distinct\n"); exit(3); }
    return 3;
}

/* class definition (PROOF section 0 table) */
static int G_g(int G) { return G == 3 ? 3 : G == 9 ? 9 : 4; }
static int in_class(int G, u64 m, u64 x, int *tau) {
    int g = G_g(G); u64 gm = (u64)g * m;
    if (x == 0 || x >= m) return 0;
    u64 x3 = mm(mm(x, x, gm), x, gm); if (G == 9) x3 = mm(2, x3, gm);
    { u64 r = x3 % (u64)g; if (r != 0) return 0; }          /* every tau below is divisible by g: cheap prefilter */
    if (gcdu(mm(x, x, m), m) != (u64)g) return 0;
    static const int T3[] = {9, -9}, T9[] = {27, -27}, T8[] = {8, -8, 24, -24}, T4[] = {8,-8,16,-16,24,-24,32,-32};
    const int *T; int nt;
    if (G == 3) { T = T3; nt = 2; } else if (G == 9) { T = T9; nt = 2; } else if (G == 8) { T = T8; nt = 4; } else { T = T4; nt = 8; }
    for (int i = 0; i < nt; i++) if (x3 == md(T[i], gm)) { *tau = T[i]; return 1; }
    return 0;
}

typedef struct { u64 x; int tau; } dg;
/* classes from cube roots: x = lam x', x' = root + k M, then the definition is checked (so only completeness rests on the
 * normal form: every class digit is lam*x' with x'^3 = rhs (mod M), which holds because lam | x (g | x^2)) */
static int classes(int G, u64 M, dg *D) {
    u64 m = (u64)G * M; int nd = 0; int lam = (G == 3 || G == 9) ? 3 : 2;
    u64 span = (G == 3) ? 1 : (G == 9) ? 3 : (G == 8) ? 4 : 2;      /* x' < span*M  (x < m) */
    /* x'^3 mod M takes the value tau/lam^3 (G=3: tau/27 *... ) ; just collect all x' with lam^3 x'^3 (times q) = tau mod M */
    int ts[8], nt; int q = (G == 9) ? 2 : 1;
    if (G == 3) { ts[0] = 9; ts[1] = -9; nt = 2; } else if (G == 9) { ts[0] = 27; ts[1] = -27; nt = 2; }
    else if (G == 8) { int t[4] = {8, -8, 24, -24}; memcpy(ts, t, sizeof t); nt = 4; }
    else { int t[8] = {8,-8,16,-16,24,-24,32,-32}; memcpy(ts, t, sizeof t); nt = 8; }
    u64 l3 = (u64)lam * lam * lam * q;
    for (int i = 0; i < nt; i++) {
        /* q lam^3 x'^3 = tau (mod M)  =>  x'^3 = tau / (q lam^3) mod M */
        u64 rhs = mm(md(ts[i], M), pw(l3 % M, M - 2, M), M);
        u64 R[3]; int nr = croots(rhs, M, R);
        for (int k = 0; k < nr; k++) for (u64 xp = R[k]; xp < span * M; xp += M) {
            u64 x = lam * xp; int tau;
            if (in_class(G, m, x, &tau) && tau == ts[i]) {
                int dup = 0; for (int j = 0; j < nd; j++) if (D[j].x == x) dup = 1;
                if (!dup) { D[nd].x = x; D[nd].tau = tau; nd++; }
            }
        }
    }
    return nd;
}

static double Fh(double t) { t = fabs(t); return t <= 2 ? (2 - t + sin(M_PI * t) / M_PI) / 4 : 0; }

/* the four cubes modulo Gm, exact (i128) */
static void cubes(u64 a, u64 c, u64 Gm, u64 *X) {
    i128 A = a, C = c;
    i128 x1 = 3 * A * C * C - 2 * C * C * C;
    i128 x7 = 3 * A * A * C - 2 * A * A * A;
    i128 x5 = A * A * A + 3 * A * C * C - 6 * A * A * C;
    i128 x3 = C * C * C - 6 * A * C * C + 3 * A * A * C;
    i128 v[4] = {x1, x3, x5, x7};
    for (int i = 0; i < 4; i++) { i128 r = v[i] % (i128)Gm; if (r < 0) r += Gm; X[i] = (u64)r; }   /* X[0]=X1, X[1]=X3, X[2]=X5, X[3]=X7 */
}

/* B(X) of Lemma 5(b) */
static double Bof(int G, u64 M, u64 X, double theta, u64 *dmin) {
    u64 m = (u64)G * M, b = m + 1, Gm = (u64)G * m;
    if (X % M == 0) { *dmin = 0; return 1e9; }
    double cG = (double)G * m / (theta * m - 5.0), s = 0; u64 dm = (u64)-1;
    for (int j = 1; j < 2 * G; j++) {
        u64 r = (u64)((u128)j * X % Gm); u64 d = r < Gm - r ? r : Gm - r; if (d < dm) dm = d;
        double t = (d == 0) ? 1.0 : cG / (double)d; t *= t; if (t > 1) t = 1;
        s += 2 * Fh((double)j * M / (double)b) * t;
    }
    *dmin = dm; return s;
}

static int cmd_tab(int G, u64 Mlo, u64 Mhi, u64 stride, int brute) {
    double theta = 0.07; u64 cnt = 0;
    for (u64 M = Mlo; M < Mhi; M++) {
        if (!isprime(M)) continue;
        if (stride > 1 && (cnt++ % stride)) continue;
        u64 m = (u64)G * M, b = m + 1, L = (b + 4) / 5, Gm = (u64)G * m;
        static dg D[4096]; int nd = classes(G, M, D);
        if (brute) {
            /* every x in (0, m) */
            int nb = 0, bad = 0;
            for (u64 x = 1; x < m; x++) { int tau; if (in_class(G, m, x, &tau)) { nb++; int f = 0; for (int i = 0; i < nd; i++) if (D[i].x == x) f = 1; if (!f) bad++; } }
            printf("BR %llu %d %d %d\n", (unsigned long long)M, nd, nb, bad);
            continue;
        }
        double E = 8.0 * sqrt((double)M) * b / ((theta * m - 4.0) * ((double)L - theta * m - 4.0));
        double eps = 3 * M_PI * M_PI / (4.0 * (double)b * b * b);
        double maxB = 0; u64 np = 0, mind = (u64)-1;
        for (int i = 0; i < nd; i++) for (int k = 0; k < nd; k++) {
            u64 a = D[i].x, c = D[k].x; if (a == c || a + c == m) continue;
            np++;
            u64 X[4], dm[4]; double B[4]; cubes(a, c, Gm, X);
            for (int s = 0; s < 4; s++) B[s] = Bof(G, M, X[s], theta, &dm[s]);
            /* u >= v: X1, X5, X7 ; u < v: X1, X3, X7 */
            double bge = fmin(B[0], fmin(B[2], B[3])), blt = fmin(B[0], fmin(B[1], B[3]));
            double bp = fmax(bge, blt); if (bp > maxB) maxB = bp;
            u64 dge = dm[0]; if (dm[2] > dge) dge = dm[2]; if (dm[3] > dge) dge = dm[3];
            u64 dlt = dm[0]; if (dm[1] > dlt) dlt = dm[1]; if (dm[3] > dlt) dlt = dm[3];
            u64 dp = dge < dlt ? dge : dlt; if (dp < mind) mind = dp;
        }
        printf("P %llu %d %llu %.12e %.12e %llu\n", (unsigned long long)M, nd, (unsigned long long)np, maxB, maxB + E + eps, (unsigned long long)mind);
    }
    return 0;
}

/* ---------- exact digits ---------- */
static u64 *exact_pow(u64 b, u64 a, u64 c, u64 u, u64 v, int p, u64 *len) {
    u64 m = b - 1, L = u + v, N = (u64)p * L + 6;
    i128 *S = calloc(N, sizeof(i128));
    u64 ex[3] = {L, v, 0}; i128 co[3] = {(i128)a, (i128)c - (i128)a, -(i128)c};
    if (p == 2) { for (int i = 0; i < 3; i++) for (int j = 0; j < 3; j++) S[ex[i] + ex[j]] += co[i] * co[j]; }
    else { for (int i = 0; i < 3; i++) for (int j = 0; j < 3; j++) for (int k = 0; k < 3; k++) S[ex[i] + ex[j] + ex[k]] += co[i] * co[j] * co[k]; }
    /* normalise to base-b digits (signed floor carries) */
    i128 B = b;
    for (u64 k = 0; k + 1 < N; k++) {
        i128 q = S[k] / B, r = S[k] % B; if (r < 0) { r += B; q -= 1; }
        S[k] = r; S[k + 1] += q;
    }
    if (S[N - 1] != 0) { fprintf(stderr, "top carry\n"); exit(4); }
    /* divide by m^p from the top */
    i128 D = (i128)m * m; if (p == 3) D *= m;
    u64 *Q = calloc(N, sizeof(u64)); i128 r = 0;
    for (u64 kk = N; kk-- > 0;) {
        r = r * B + S[kk];
        i128 q = r / D; r -= q * D; Q[kk] = (u64)q;
        if (q >= B) { fprintf(stderr, "digit overflow\n"); exit(4); }
    }
    if (r != 0) { fprintf(stderr, "nonzero remainder: m^p does not divide\n"); exit(4); }
    free(S);
    u64 n = N; while (n > 0 && Q[n - 1] == 0) n--;
    *len = n; return Q;
}

static double DT(u64 T, u64 num, u64 den) {     /* D_T(num/den) */
    u64 r = num % den; if (r == 0) return 1.0;
    double z = (double)r / (double)den;
    double s = sin(M_PI * T * z) / (T * sin(M_PI * z));
    return s * s;
}
static double PhiOf(int G, u64 M, u64 X, u64 T1, u64 n2) {
    u64 m = (u64)G * M, b = m + 1, Gm = (u64)G * m;
    double res = 0;
    for (int j = 1; j < 2 * G; j++) res += 2 * Fh((double)j * M / (double)b) * DT(T1, (u64)((u128)j * X % Gm), Gm);
    u64 d = gcdu(X % m, m); if (X % m == 0) d = m;
    double err = sqrt((double)m / d) / T1 * ((double)b / n2 - 0.5);
    return res + err + 3 * M_PI * M_PI / (4.0 * (double)b * b * b);
}

/* in scope of Theorem 3 (returns 0 if not; sets *which to 'a' or 'b') */
static int in_scope(int G, u64 M, u64 a, u64 c, int ta, u64 w, char *which) {
    u64 m = (u64)G * M;
    if (a + c != m) {
        *which = 'a';
        if (100 * w < 7 * m) return 0;
        if (G == 3) { return M > 343543; } if (G == 8) { return M > 48313; } if (G == 9) { return M > 38183; } return 0;
    }
    *which = 'b';
    if (G == 3) return 100 * w >= 7 * m && m >= 1101000;
    if (G == 8) return (ta == 24 || ta == -24) && 100 * w >= 7 * m && m >= 447000;
    if (G == 9) return (double)w >= 0.0885 * m && m >= 949000;
    return 0;
}

static u64 rng = 88172645463325252ULL;
static u64 xr(void) { rng ^= rng << 13; rng ^= rng >> 7; rng ^= rng << 17; return rng; }

static int cmd_direct(int G, u64 seed, int nbases, u64 Mlo, u64 Mhi, int nsplit, int maxpairs) {
    rng ^= seed * 0x9E3779B97F4A7C15ULL;
    static unsigned char *seenQ = 0; static u64 seencap = 0;
    int done = 0; long words = 0, inscope = 0, nocol = 0, phifail = 0; double maxphi = 0; long minshared = 1L << 60;
    while (done < nbases) {
        u64 M = Mlo + xr() % (Mhi - Mlo); while (!isprime(M)) M++;
        u64 m = (u64)G * M, b = m + 1, L = (b + 4) / 5, Gm = (u64)G * m;
        static dg D[4096]; int nd = classes(G, M, D);
        if (nd < 2) continue;
        done++;
        if (seencap < b) { free(seenQ); seenQ = malloc(b); seencap = b; }
        /* pairs: all ordered pairs, shuffled, capped */
        int npairs = 0; static int PA[16384][2];
        for (int i = 0; i < nd; i++) for (int k = 0; k < nd; k++) if (i != k) { PA[npairs][0] = i; PA[npairs][1] = k; npairs++; }
        for (int i = npairs - 1; i > 0; i--) { int j = xr() % (i + 1); int t0 = PA[i][0], t1 = PA[i][1]; PA[i][0] = PA[j][0]; PA[i][1] = PA[j][1]; PA[j][0] = t0; PA[j][1] = t1; }
        if (npairs > maxpairs) npairs = maxpairs;
        for (int pi = 0; pi < npairs; pi++) {
            u64 a = D[PA[pi][0]].x, c = D[PA[pi][1]].x; int ta = D[PA[pi][0]].tau;
            u64 wlo = (7 * m + 99) / 100; if (a + c == m && G == 9) wlo = (u64)ceil(0.0885 * m);
            u64 whi = L / 2;
            for (int sp = 0; sp < nsplit; sp++) {
                u64 w = sp == 0 ? wlo : sp == 1 ? whi : wlo + xr() % (whi - wlo + 1);
                int orient = (sp < 2) ? (int)(xr() & 1) : (int)(xr() & 1);
                u64 u = orient ? L - w : w, v = L - u;     /* orient 1: u >= v */
                char which; if (!in_scope(G, M, a, c, ta, w, &which)) continue;
                words++; inscope++;
                u64 W = L - w, T1 = (w - 3) / 2, T2 = (W - 3) / 2, n2 = (T2 + 1) / 2;
                u64 X[4]; cubes(a, c, Gm, X);
                /* designated segments */
                u64 lo[3]; u64 Xs[3]; int segid[3];
                if (u >= v) { lo[0] = v; Xs[0] = X[0]; segid[0] = 1; lo[1] = L + v; Xs[1] = X[2]; segid[1] = 5; lo[2] = 2 * L; Xs[2] = X[3]; segid[2] = 7; }
                else { lo[0] = v; Xs[0] = X[0]; segid[0] = 1; lo[1] = 2 * v; Xs[1] = X[1]; segid[1] = 3; lo[2] = L + 2 * v; Xs[2] = X[3]; segid[2] = 7; }
                double ph[3]; int best = 0;
                for (int s = 0; s < 3; s++) { ph[s] = (Xs[s] % M == 0) ? 1e9 : PhiOf(G, M, Xs[s], T1, n2); if (ph[s] < ph[best]) best = s; }
                /* the segment the proof designates: (a) least B(X) in this orientation; (b) centre (G=3,8) or X1 (G=9) */
                int pro = best;
                if (which == 'a') { double bb[3]; u64 dd; for (int s = 0; s < 3; s++) bb[s] = Bof(G, M, Xs[s], 0.07, &dd); pro = 0; for (int s = 1; s < 3; s++) if (bb[s] < bb[pro]) pro = s; }
                else pro = (G == 9) ? 0 : 1;
                if (ph[pro] > maxphi) maxphi = ph[pro];
                if (ph[pro] >= 0.5) { phifail++; printf("PHIFAIL G=%d M=%llu a=%llu c=%llu u=%llu v=%llu seg=X%d Phi=%.6f\n", G, (unsigned long long)M, (unsigned long long)a, (unsigned long long)c, (unsigned long long)u, (unsigned long long)v, segid[pro], ph[pro]); }
                /* exact digits */
                u64 l2, l3; u64 *sq = exact_pow(b, a, c, u, v, 2, &l2), *cb = exact_pow(b, a, c, u, v, 3, &l3);
                u64 p0 = (u >= v) ? L + v + 3 : 3, p1 = (u >= v) ? L + v + 2 * T2 + 1 : 2 * T2 + 1;
                if (p1 >= l2 || p1 > 2 * L - 2) { printf("WINDOW P out of n^2\n"); exit(5); }
                int collide[3] = {0, 0, 0}; long shared[3] = {0, 0, 0}; int sqrep = 0;
                for (int s = 0; s < 3; s++) {
                    memset(seenQ, 0, b);
                    u64 q0 = lo[s] + 4, q1 = lo[s] + 2 * T1 + 2;
                    if (q1 >= lo[s] + w || q1 >= l3) { printf("WINDOW Q out\n"); exit(5); }
                    for (u64 k = q0; k <= q1; k++) seenQ[cb[k]] |= 1;
                    for (u64 k = p0; k <= p1; k++) { if (seenQ[sq[k]] & 1) { shared[s]++; collide[s] = 1; } if (s == 0) { if (seenQ[sq[k]] & 2) sqrep = 1; seenQ[sq[k]] |= 2; } }
                    if (s == 0) {   /* recount shared without the square marks interfering */ }
                }
                if (!collide[pro] && !sqrep) { nocol++; printf("NOCOLLISION G=%d M=%llu a=%llu c=%llu u=%llu v=%llu seg=X%d Phi=%.6f\n", G, (unsigned long long)M, (unsigned long long)a, (unsigned long long)c, (unsigned long long)u, (unsigned long long)v, segid[pro], ph[pro]); }
                if (shared[pro] < minshared) minshared = shared[pro];
                printf("W G=%d M=%llu a=%llu c=%llu ta=%d u=%llu v=%llu case=%c seg=X%d Phi=%.6f shared=%ld,%ld,%ld sqrep=%d\n", G, (unsigned long long)M, (unsigned long long)a, (unsigned long long)c, ta,
                       (unsigned long long)u, (unsigned long long)v, which, segid[pro], ph[pro], shared[0], shared[1], shared[2], sqrep);
                free(sq); free(cb);
            }
        }
        fflush(stdout);
    }
    printf("SUMMARY G=%d bases=%d words=%ld inscope=%ld maxPhi=%.6f phifail=%ld nocollision=%ld minshared=%ld\n", G, done, words, inscope, maxphi, phifail, nocol, minshared);
    return 0;
}

/* family a + c = m: exact Phi of Theorem 2 with real class digits, the segment of section 7 */
static double exc_phi(int G, u64 M, u64 a, u64 w, int orient) {
    u64 m = (u64)G * M, b = m + 1, L = (b + 4) / 5, Gm = (u64)G * m, c = m - a;
    u64 u = orient ? L - w : w, v = L - u, W = L - w, T1 = (w - 3) / 2, T2 = (W - 3) / 2, n2 = (T2 + 1) / 2;
    u64 X[4]; cubes(a, c, Gm, X);
    u64 Xs = (G == 9) ? X[0] : (u >= v ? X[2] : X[1]);
    return PhiOf(G, M, Xs, T1, n2);
}
static int pick_exc_digit(int G, int tau, u64 M, u64 *a) {
    static dg D[4096]; int nd = classes(G, M, D);
    for (int i = 0; i < nd; i++) if (D[i].tau == tau) { *a = D[i].x; return 1; }
    return 0;
}
static int cmd_exc(int G, int tau, double theta, u64 m0, long ns, u64 seed, u64 mhi) {
    rng ^= seed * 0x9E3779B97F4A7C15ULL;
    double worst = 0; long n = 0; u64 wm = 0, ww = 0;
    while (n < ns) {
        u64 M = (m0 + G - 1) / G + xr() % ((mhi - m0) / G); while (!isprime(M)) M++;
        u64 a; if (!pick_exc_digit(G, tau, M, &a)) continue;
        u64 m = (u64)G * M, b = m + 1, L = (b + 4) / 5;
        u64 wlo = (u64)ceil(theta * m), whi = L / 2;
        for (int t = 0; t < 50 && n < ns; t++) {
            u64 w = (t == 0) ? wlo : (t == 1) ? whi : wlo + xr() % (whi - wlo + 1);
            for (int o = 0; o < 2; o++) { double ph = exc_phi(G, M, a, w, o); n++; if (ph > worst) { worst = ph; wm = m; ww = w; } }
        }
    }
    printf("EXC G=%d tau=%d theta=%.4f m0=%llu samples=%ld maxPhi=%.6f at m=%llu w=%llu (y=%.5f)\n", G, tau, theta, (unsigned long long)m0, n, worst, (unsigned long long)wm, (unsigned long long)ww, (double)ww / wm);
    return 0;
}
static int cmd_excfull(int G, int tau, double theta, u64 mlo, u64 mhi) {
    double worst = 0; long n = 0, np = 0; u64 wm = 0, ww = 0;
    for (u64 M = (mlo + G - 1) / G; (u64)G * M < mhi; M++) {
        if (!isprime(M)) continue;
        u64 a; if (!pick_exc_digit(G, tau, M, &a)) continue;
        np++;
        u64 m = (u64)G * M, b = m + 1, L = (b + 4) / 5;
        u64 wlo = (u64)ceil(theta * m), whi = L / 2;
        for (u64 w = wlo; w <= whi; w++) for (int o = 0; o < 2; o++) { double ph = exc_phi(G, M, a, w, o); n++; if (ph > worst) { worst = ph; wm = m; ww = w; } }
    }
    printf("EXCFULL G=%d tau=%d theta=%.4f m in [%llu,%llu): primes=%ld evals=%ld maxPhi=%.6f at m=%llu w=%llu (y=%.5f)\n", G, tau, theta, (unsigned long long)mlo, (unsigned long long)mhi, np, n, worst, (unsigned long long)wm, (unsigned long long)ww, wm ? (double)ww / wm : 0);
    return 0;
}

int main(int argc, char **argv) {
    if (argc < 2) return 1;
    if (!strcmp(argv[1], "tab")) return cmd_tab(atoi(argv[2]), strtoull(argv[3], 0, 10), strtoull(argv[4], 0, 10), argc > 5 ? strtoull(argv[5], 0, 10) : 1, 0);
    if (!strcmp(argv[1], "brute")) return cmd_tab(atoi(argv[2]), strtoull(argv[3], 0, 10), strtoull(argv[4], 0, 10), strtoull(argv[5], 0, 10), 1);
    if (!strcmp(argv[1], "direct")) return cmd_direct(atoi(argv[2]), strtoull(argv[3], 0, 10), atoi(argv[4]), strtoull(argv[5], 0, 10), strtoull(argv[6], 0, 10), atoi(argv[7]), argc > 8 ? atoi(argv[8]) : 6);
    if (!strcmp(argv[1], "exc")) return cmd_exc(atoi(argv[2]), atoi(argv[3]), atof(argv[4]), strtoull(argv[5], 0, 10), atol(argv[6]), strtoull(argv[7], 0, 10), strtoull(argv[8], 0, 10));
    if (!strcmp(argv[1], "excfull")) return cmd_excfull(atoi(argv[2]), atoi(argv[3]), atof(argv[4]), strtoull(argv[5], 0, 10), strtoull(argv[6], 0, 10));
    return 1;
}
