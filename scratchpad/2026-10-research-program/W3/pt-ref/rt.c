// rt.c -- referee's exact tree for b = 2q (q an odd prime), written from the definitions:
//   a node of depth i is r mod b^i such that the low i digits of r^2 and of r^3 are 2i distinct values.
// Every new digit is read off x^2 mod b^(i+1) and x^3 mod b^(i+1) computed by direct 128-bit products
// (no linear digit formula).  Not derived from W3/pt/ptree.c.
//
// usage: rt B K [strict]
//   enumerates all nodes of depth 1..K and the children of every one of them (so T_1..T_{K+1} are exact).
//   strict: also checks at every child that the low i digits of x^2, x^3 are those of the parent.
// output lines:
//   T i T_i
//   C i r0 m N CH        nodes of depth i above r0 in class m (m = 0: unit residue), and the sum of their children
//   G i r0 ngroups sumL minL maxL nEq      class-1 groups {R + u b^i/4} (canonical R < b^i/4), i >= 4
//   H i violLetters violFormula violDigits  (Lemma A, per depth)
//   V i nEven viol3p violParity violPa nRange violClaim1 nExc nExcEq nOut violOut viol11 violHalf violUnit violLow
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned __int128 u128;
typedef uint64_t u64;

#define MAXD 16
#define MAXB 64
static int b, q, K, strict;
static u64 pw[MAXD + 3];
static int ordd[MAXB];
static u64 Ncnt[MAXD + 1][MAXB][MAXD + 2], CHs[MAXD + 1][MAXB][MAXD + 2];
static u64 T[MAXD + 3];
static u64 Gn[MAXD + 1][MAXB], GsumL[MAXD + 1][MAXB], Geq[MAXD + 1][MAXB], GminL[MAXD + 1][MAXB], GmaxL[MAXD + 1][MAXB];
static u64 HviolLet[MAXD + 1], HviolForm[MAXD + 1], HviolDig[MAXD + 1];
static u64 Vn[MAXD + 1], V3p[MAXD + 1], Vpar[MAXD + 1], VPa[MAXD + 1], Vrange[MAXD + 1], Vcl1[MAXD + 1], Vexc[MAXD + 1],
    VexcEq[MAXD + 1], Vout[MAXD + 1], VoutViol[MAXD + 1], V11[MAXD + 1], Vhalf[MAXD + 1], Vunit[MAXD + 1], Vlow[MAXD + 1];

static inline void newdig(u64 x, int i, int *d2, int *d3, u64 *sqlow, u64 *culow) {
    u64 M = pw[i + 1];
    u64 sq = (u64)(((u128)x * x) % M);
    u64 cu = (u64)(((u128)sq * x) % M);
    *d2 = (int)(sq / pw[i]);
    *d3 = (int)(cu / pw[i]);
    if (sqlow) { *sqlow = sq % pw[i]; *culow = cu % pw[i]; }
}

static int v2cap(u64 x, int cap) {
    if (x == 0) return cap;
    int v = __builtin_ctzll(x);
    return v > cap ? cap : v;
}

static void group(u64 R, int i, u64 mask, int r0) {
    u64 J = pw[i] / 4, Mi = pw[i];
    u64 sqR = (u64)(((u128)R * R) % Mi), cuR = (u64)(((u128)sqR * R) % Mi);
    int c, cp, d2, d3;
    newdig(R, i, &c, &cp, NULL, NULL);
    int Ab = (int)((R / 2) % (u64)b);
    int sumch = 0, badlet = 0, baddig = 0;
    for (int u = 0; u < 4; u++) {
        u64 Ru = R + (u64)u * J;
        u64 s = (u64)(((u128)Ru * Ru) % Mi), cc = (u64)(((u128)s * Ru) % Mi);
        if (s != sqR || cc != cuR) badlet = 1;
        for (int t = 0; t < b; t++) {
            u64 x = Ru + (u64)t * pw[i];
            newdig(x, i, &d2, &d3, NULL, NULL);
            int al = !((mask >> d2) & 1) && !((mask >> d3) & 1) && d2 != d3;
            sumch += al;
            long n = u + 4L * t;
            int p2 = (int)((c + (long)Ab * n) % b);
            int p3 = (int)((cp + 3L * Ab * Ab % b * (n % b)) % b);
            if (p2 != d2 || p3 != d3) baddig = 1;
        }
    }
    int cnt = 0;
    for (int x = 0; x < b; x++) {
        int psi = (int)((cp + 3L * Ab * ((x - c + b) % b)) % b);
        if (!((mask >> x) & 1) && !((mask >> psi) & 1) && psi != x) cnt++;
    }
    if (badlet) HviolLet[i]++;
    if (baddig) HviolDig[i]++;
    if (sumch != 4 * cnt) HviolForm[i]++;
    u64 L = 4 * (u64)b - sumch;
    if (Gn[i][r0] == 0) { GminL[i][r0] = L; GmaxL[i][r0] = L; }
    Gn[i][r0]++;
    GsumL[i][r0] += L;
    if (L < GminL[i][r0]) GminL[i][r0] = L;
    if (L > GmaxL[i][r0]) GmaxL[i][r0] = L;
    if (L == 8 * (u64)i) Geq[i][r0]++;
}

static void node(u64 R, int i, u64 mask, int e, int o) {
    int r0 = (int)(R % (u64)b);
    int even = (r0 % 2 == 0);
    int m = even ? v2cap(R, i) : 0;
    Ncnt[i][r0][m]++;
    int alive[MAXB], D2[MAXB], D3[MAXB], ch = 0;
    u64 sqR = 0, cuR = 0;
    if (strict) {
        sqR = (u64)(((u128)R * R) % pw[i]);
        cuR = (u64)(((u128)sqR * R) % pw[i]);
    }
    for (int t = 0; t < b; t++) {
        u64 x = R + (u64)t * pw[i];
        if (strict) {
            u64 sl, cl;
            newdig(x, i, &D2[t], &D3[t], &sl, &cl);
            if (sl != sqR || cl != cuR) Vlow[i]++;
        } else
            newdig(x, i, &D2[t], &D3[t], NULL, NULL);
        alive[t] = !((mask >> D2[t]) & 1) && !((mask >> D3[t]) & 1) && D2[t] != D3[t];
        ch += alive[t];
    }
    CHs[i][r0][m] += ch;
    T[i + 1] += ch;
    if (!even) {
        if (b - ch < 2 * i) Vunit[i]++;
    } else {
        Vn[i]++;
        int P2 = D2[0] & 1, P3 = D3[0] & 1;
        int bad = 0, badp = 0;
        for (int t = 0; t < q; t++) {
            if (D2[t] != D2[t + q] || D3[t] != D3[t + q]) bad = 1;
        }
        for (int t = 0; t < b; t++)
            if ((D2[t] & 1) != P2 || (D3[t] & 1) != P3) badp = 1;
        if (bad) V3p[i]++;
        if (badp) Vpar[i]++;
        int f0 = q - e, f1 = q - o;
        int fP2 = P2 ? f1 : f0, fP3 = P3 ? f1 : f0;
        if (ch > 2 * fP2 || ch > 2 * fP3) VPa[i]++;
        int d = ordd[r0];
        if (P2 == P3) {
            int exc = (P2 == 1 && o == 1);
            int bound = 2 * (fP2 - 1);
            if (d >= 2 && d >= 2 * i) {
                Vrange[i]++;
                if (exc) {
                    Vexc[i]++;
                    if (ch == 2 * f1) VexcEq[i]++;
                    if (ch > 2 * f1) Vcl1[i]++;
                } else if (ch > bound)
                    Vcl1[i]++;
            } else if (d >= 2) {
                Vout[i]++;
                if (!exc && ch > bound) VoutViol[i]++;
            }
        }
        // (1.1): classes of the children
        int c0 = 0, c1 = 0, badc = 0;
        for (int t = 0; t < b; t++) {
            if (!alive[t]) continue;
            u64 x = R + (u64)t * pw[i];
            int mc = v2cap(x, i + 1);
            if (t & 1) c1++; else c0++;
            if (m < i) {
                if (mc != m) badc = 1;
            } else {
                int a = (int)((R >> i) & 1);
                int want = ((t & 1) == a) ? i + 1 : i;
                if (mc != want) badc = 1;
            }
        }
        if (badc) V11[i]++;
        if (c0 != c1) Vhalf[i]++;
        if (m == 1 && i >= 4 && R < pw[i] / 4) group(R, i, mask, r0);
    }
    if (i < K) {
        for (int t = 0; t < b; t++) {
            if (!alive[t]) continue;
            int ee = e + !(D2[t] & 1) + !(D3[t] & 1);
            node(R + (u64)t * pw[i], i + 1, mask | (1ULL << D2[t]) | (1ULL << D3[t]), ee, 2 * (i + 1) - ee);
        }
    }
}

int main(int argc, char **argv) {
    if (argc < 3) { fprintf(stderr, "usage: rt B K [strict]\n"); return 2; }
    b = atoi(argv[1]);
    K = atoi(argv[2]);
    strict = argc > 3;
    q = b / 2;
    if (b % 2 || b >= MAXB || K > MAXD - 1) { fprintf(stderr, "bad arguments\n"); return 2; }
    pw[0] = 1;
    for (int i = 1; i <= K + 2; i++) {
        u128 z = (u128)pw[i - 1] * b;
        if (i <= K + 1 && z >= ((u128)1 << 62)) { fprintf(stderr, "b^(K+1) too large\n"); return 2; }
        pw[i] = (z >= ((u128)1 << 63)) ? 0 : (u64)z;
    }
    for (int r0 = 0; r0 < b; r0 += 2) {
        int s = (r0 / 2) % q, lam = (3 * s) % q;
        ordd[r0] = 0;
        if (lam == 0) continue;
        int d = 1, x = lam;
        while (x != 1) { x = x * lam % q; d++; }
        ordd[r0] = d;
    }
    for (int r0 = 0; r0 < b; r0++) {
        int d2 = (r0 * r0) % b, d3 = (int)(((long)r0 * r0 * r0) % b);
        if (d2 == d3) continue;
        T[1]++;
        int ee = !(d2 & 1) + !(d3 & 1);
        node((u64)r0, 1, (1ULL << d2) | (1ULL << d3), ee, 2 - ee);
    }
    printf("# rt b=%d q=%d K=%d strict=%d\n", b, q, K, strict);
    for (int i = 1; i <= K + 1; i++) printf("T %d %llu\n", i, (unsigned long long)T[i]);
    for (int i = 1; i <= K; i++)
        for (int r0 = 0; r0 < b; r0++)
            for (int m = 0; m <= i; m++)
                if (Ncnt[i][r0][m])
                    printf("C %d %d %d %llu %llu\n", i, r0, m, (unsigned long long)Ncnt[i][r0][m],
                           (unsigned long long)CHs[i][r0][m]);
    for (int i = 4; i <= K; i++)
        for (int r0 = 0; r0 < b; r0++)
            if (Gn[i][r0])
                printf("G %d %d %llu %llu %llu %llu %llu\n", i, r0, (unsigned long long)Gn[i][r0],
                       (unsigned long long)GsumL[i][r0], (unsigned long long)GminL[i][r0],
                       (unsigned long long)GmaxL[i][r0], (unsigned long long)Geq[i][r0]);
    for (int i = 4; i <= K; i++)
        printf("H %d %llu %llu %llu\n", i, (unsigned long long)HviolLet[i], (unsigned long long)HviolForm[i],
               (unsigned long long)HviolDig[i]);
    for (int i = 1; i <= K; i++)
        printf("V %d %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu\n", i,
               (unsigned long long)Vn[i], (unsigned long long)V3p[i], (unsigned long long)Vpar[i],
               (unsigned long long)VPa[i], (unsigned long long)Vrange[i], (unsigned long long)Vcl1[i],
               (unsigned long long)Vexc[i], (unsigned long long)VexcEq[i], (unsigned long long)Vout[i],
               (unsigned long long)VoutViol[i], (unsigned long long)V11[i], (unsigned long long)Vhalf[i],
               (unsigned long long)Vunit[i], (unsigned long long)Vlow[i]);
    return 0;
}
