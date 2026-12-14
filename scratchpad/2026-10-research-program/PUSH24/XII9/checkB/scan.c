/* Referee B: exact scan of the certificate's resonant part for one prime M (m = 9M), every residue.
   3 | x : for every y in [0,3M), M !| y:  R9(y) = sum_j w_j D_T(j y/(3M)),  w_j = 2F(jM/b) exact, T exact.
   3 !| x: for every X0 in [0,m), X0 = +-1 mod 9, M !| X0:
           R1(X0) = sum_j w_j r^-1/2 [D_T(rho_p/r) + (r-1) r^2/T^2],  rho_p = ||p X0/m||  (Lemma 3, 2nd form).
   A residue is "flagged" if R + exact non-resonant term >= 1/2 (Lemma 1 + Lemma 4 exact).  Every flagged residue
   must lie in a class listed by Proposition A; the program reports any that does not, and the largest value of
   R + Enr among residues outside every listed class.
   D_T computed exactly when T||z|| < 60, else bounded above by 1/(4 T^2 ||z||^2) (conservative).
   usage: scan M                                                                                       */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <stdint.h>
typedef long long ll;
static double T;
static double DT(double z) {            /* z in R, returns D_T(z) or an upper bound */
    z -= floor(z + 0.5); z = fabs(z);
    if (z < 1e-18) return 1.0;
    if (T * z < 60) { double s = sin(M_PI * T * z) / (T * sin(M_PI * z)); return s * s; }
    return 1.0 / (4 * T * T * z * z);
}
static double Ftr(double t) { t = fabs(t); return t >= 2 ? 0 : (2 - t + sin(M_PI * t) / M_PI) / 4; }
static ll gcdl(ll a, ll b) { if (a < 0) a = -a; if (b < 0) b = -b; while (b) { ll t = a % b; a = b; b = t; } return a; }
static ll cres(ll a, ll n) { a %= n; if (a < 0) a += n; return a > n / 2 ? a - n : a; }

/* listed classes */
static int L9q[] = {1,1,1,1,2,2,3,4,4,5,5,5,6,7,7,7,8};
static int L9t[] = {1,2,3,4,1,3,3,1,3,1,2,3,3,1,2,3,1};
static int L1q[78], L1t[78], nL1 = 0;
static void addL1(int q, const int *ts, int n) { for (int i = 0; i < n; i++) { L1q[nL1] = q; L1t[nL1++] = ts[i]; } }

static int in9(ll y, ll M3) {           /* class (q0; +-t): q0 y = 3M a + t, gcd(a,q0)=1 */
    for (int c = 0; c < 17; c++) for (int s = -1; s <= 1; s += 2) {
        ll q = L9q[c], t = s * L9t[c];
        ll num = q * y - t; if (num % M3) continue;
        ll a = num / M3; if (gcdl(a, q) == 1) return c + 1;
    }
    return 0;
}
static int in1(ll X0, ll m) {
    for (int c = 0; c < nL1; c++) for (int s = -1; s <= 1; s += 2) {
        ll q = L1q[c], t = s * L1t[c];
        ll num = q * X0 - t; if (num % m) continue;
        ll a = num / m; if (gcdl(a, q) == 1) return c + 1;
    }
    return 0;
}

int main(int argc, char **argv) {
    { int a[] = {1,8,10,17,19,26,28,35,37,44,46,53,55,62,64,71,73,80,82,89,91,98,100}; addL1(1, a, 23); }
    { int a[] = {7,11,25,29,43,47,61,65,79,83,97}; addL1(2, a, 11); }
    { int a[] = {5,13,23,31,41,49,59,67,77,85}; addL1(4, a, 10); }
    { int a[] = {4,13,14,22,23,31,32,41,49,58,59,67,68,76,77}; addL1(5, a, 15); }
    { int a[] = {2,11,16,20,25,29,34,38,43,47,52,61,65}; addL1(7, a, 13); }
    { int a[] = {1,17,19,35,37,53}; addL1(8, a, 6); }
    ll M = atoll(argv[1]), m = 9 * M, b = m + 1, M3 = 3 * M;
    ll E = (177 * m + 1999) / 2000; ll Ti = (E - 5) / 2; ll n2 = (Ti + 1) / 2; T = (double)Ti;
    double w[18];
    for (int j = 1; j <= 17; j++) w[j] = 2 * Ftr((double)j * M / (double)b);
    double Enr9 = sqrt((double)m / 9) / T * ((double)b / n2 - 0.5) + 3 * M_PI * M_PI / (4.0 * b * b * (double)b);
    double Enr1 = sqrt((double)m) / T * ((double)b / n2 - 0.5) + 3 * M_PI * M_PI / (4.0 * b * b * (double)b);
    printf("M=%lld m=%lld E=%lld T=%lld Enr9=%.6f Enr1=%.6f\n", M, m, E, Ti, Enr9, Enr1);
    /* 3 | x */
    ll flag9 = 0, bad9 = 0; double worst9 = 0; ll worsty = -1; int cnt9[18] = {0};
    for (ll y = 1; y < M3; y++) {
        if (y % M == 0) continue;
        double R = 0;
        for (int j = 1; j <= 17; j++) R += w[j] * DT((double)((j * y) % M3) / (double)M3);
        R += Enr9;
        int c = (R >= 0.5) ? in9(y, M3) : -1;
        if (R >= 0.5) { flag9++; if (!c) { bad9++; if (bad9 <= 10) printf("UNLISTED 3|x y=%lld R=%.5f\n", y, R); } else cnt9[c]++; }
        if (c <= 0 || R < 0.5) { int cc = in9(y, M3); if (!cc && R > worst9) { worst9 = R; worsty = y; } }
    }
    printf("3|x: flagged %lld, unlisted flagged %lld, largest value outside listed classes %.5f (y=%lld, nearest q0 t: ",
           flag9, bad9, worst9, worsty);
    { ll best = 1LL << 60; int bq = 0; ll bt = 0; for (int q = 1; q <= 17; q++) { ll t = cres(q * worsty, M3); if (llabs(t) * 1 < best) { best = llabs(t); bq = q; bt = t; } if (llabs(t) < 200) { printf("(%d;%lld) ", q, t); } } }
    printf(")\n  flagged per listed class:"); for (int c = 1; c <= 17; c++) printf(" (%d;%d):%d", L9q[c-1], L9t[c-1], cnt9[c]); printf("\n");
    /* 3 !| x */
    ll flag1 = 0, bad1 = 0; double worst1 = 0; ll worstX = -1;
    int pj[18], rj[18];
    for (int j = 1; j <= 17; j++) { int g = (int)gcdl(j, 9); pj[j] = j / g; rj[j] = 9 / g; }
    for (ll X0 = 1; X0 < m; X0++) {
        ll r9 = X0 % 9; if (r9 != 1 && r9 != 8) continue;
        if (X0 % M == 0) continue;
        double R = 0;
        for (int j = 1; j <= 17; j++) {
            int p = pj[j], r = rj[j];
            double rho = (double)((p * X0) % m) / (double)m; rho -= floor(rho + 0.5); rho = fabs(rho);
            R += w[j] / sqrt((double)r) * (DT(rho / r) + (double)(r - 1) * r * r / (T * T));
        }
        R += Enr1;
        int c = in1(X0, m);
        if (R >= 0.5) { flag1++; if (!c) { bad1++; if (bad1 <= 10) printf("UNLISTED 3!|x X0=%lld R=%.5f\n", X0, R); } }
        if (!c && R > worst1) { worst1 = R; worstX = X0; }
    }
    printf("3!|x: flagged %lld, unlisted flagged %lld, largest value outside listed classes %.5f (X0=%lld, small q0 X0 mod m: ",
           flag1, bad1, worst1, worstX);
    for (int q = 1; q <= 17; q++) { ll t = cres(q * worstX, m); if (llabs(t) < 400) printf("(%d;%lld) ", q, t); }
    printf(")\n");
    return 0;
}
