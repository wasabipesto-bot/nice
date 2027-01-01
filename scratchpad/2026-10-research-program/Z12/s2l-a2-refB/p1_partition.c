/* Referee B, independent partition test for S2L-A2 section 2.2.
   Toy: b = 22 (l = 11, in F2), words X_j = n^j mod b^3 (L2 = L3 = 3), guard G = 1 at both ends,
   core width W = 1.  Band: n in [N0, N0+LEN) with n^2 (n+1) = 0 mod (b-1).
   D direct (A1 Part 1 formula, P_Theta from its definition), D by the Lean kernel form, and
   D as the sum over all k in Z/D2 x Z/D3 of C^(k) N(k), split into cleared / Case A / Case B / minor
   by this referee's own enumeration of the boxes of A1 Lemma 2.
   Three box configurations (w, B) = (0,5), (1,3), (0,7); H in {1,3,5}; four tests.
   Transforms by brute-force DFT (no use of the product formula).  */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <complex.h>

#define BB 22
#define LJ 3
#define D 10648            /* 22^3 */
#define G 1
#define W 1
#define N0 1234
#define LEN 630
#define NT 4
#define NH 3
#define NC 3
typedef double complex cx;

static const int Hs[NH] = {1, 3, 5};
static const int cw[NC] = {0, 1, 0}, cB[NC] = {5, 3, 7};
static cx E[D];                      /* e(x/D) */
static cx f[NT][2][LJ][BB];          /* masks: test, word (0: n^2, 1: n^3), position, digit */
static int nA, X2[LEN], X3[LEN];
static cx Phi[NT][2][D], Psi[NT][NH][2][D];
static cx Phh[NT][2][D], Psh[NT][NH][2][D];
static unsigned char *code[NC];
static long overlap[NC], ncentres[NC], inbox[NC];

static cx ee(double x) { return cexp(2.0 * M_PI * I * x); }
static int gcd(int a, int c) { a = abs(a); c = abs(c); while (c) { int t = a % c; a = c; c = t; } return a; }
static double urand(void) { return rand() / (RAND_MAX + 1.0); }

/* Theta_H: u/q, 0<=u<q<=H, gcd(u,q)=1, gcd(q,b)=1 */
static int theta(int H, double *th) {
  int m = 0;
  for (int q = 1; q <= H; q++) if (gcd(q, BB) == 1)
    for (int u = 0; u < q; u++) if (gcd(u, q) == 1) th[m++] = (double)u / q;
  return m;
}
static int dig(long X, int i) { for (int t = 0; t < i; t++) X /= BB; return (int)(X % BB); }

/* core mask M_j(y), y < b^W (W = 1: the single core digit) and its projection */
static cx Mt(int t, int j, double x) { cx s = 0; for (int z = 0; z < BB; z++) s += f[t][j][1][z] * ee(-x * z); return s / BB; }
static cx PM(int t, int j, int h, int y) {
  double th[64]; int m = theta(Hs[h], th); cx s = 0;
  for (int i = 0; i < m; i++) s += Mt(t, j, th[i]) * ee(th[i] * y);
  return s;
}
static cx PhiX(int t, int j, long X) { cx p = 1; for (int i = 0; i < LJ; i++) p *= f[t][j][i][dig(X, i)]; return p; }
static cx PsiX(int t, int h, int j, long X) {
  return f[t][j][0][dig(X, 0)] * PM(t, j, h, dig(X, 1)) * f[t][j][2][dig(X, 2)];
}

static void setmasks(void) {
  srand(20270101);
  for (int t = 0; t < NT; t++) for (int j = 0; j < 2; j++) for (int i = 0; i < LJ; i++) for (int z = 0; z < BB; z++) f[t][j][i][z] = 1;
  /* T1: one common phased character, T empty */
  for (int j = 0; j < 2; j++) for (int i = 0; i < LJ; i++) for (int z = 0; z < BB; z++) f[0][j][i][z] = ee(0.1) * ee(0.2718 * z);
  /* T2: common chi with beta = 1/(2b); exceptional: n^2 pos 0 (low guard), n^3 pos 1 (core): random in unit disc */
  for (int j = 0; j < 2; j++) for (int i = 0; i < LJ; i++) for (int z = 0; z < BB; z++) f[1][j][i][z] = ee(z / (2.0 * BB));
  for (int z = 0; z < BB; z++) { double r = sqrt(urand()); f[1][0][0][z] = r * ee(urand()); r = sqrt(urand()); f[1][1][1][z] = r * ee(urand()); }
  /* T3: per-position phased (class C*), exceptional: n^3 pos 2 (high guard) chirp e(z^2/2b) */
  for (int j = 0; j < 2; j++) for (int i = 0; i < LJ; i++) { double be = urand(), xi = urand(); for (int z = 0; z < BB; z++) f[2][j][i][z] = ee(xi) * ee(be * z); }
  for (int z = 0; z < BB; z++) f[2][1][2][z] = ee(z * (double)z / (2.0 * BB));
  /* T4: chi = 1; exceptional: n^2 pos 1 (core), n^3 pos 1 (core), n^2 pos 2 (high guard): random unimodular */
  for (int z = 0; z < BB; z++) { f[3][0][1][z] = ee(urand()); f[3][1][1][z] = ee(urand()); f[3][0][2][z] = ee(urand()); }
}

/* mark every box of configuration c; code = 1 + 4*qi + d ; qi index of q in the odd list */
static void boxes(int c) {
  int w = cw[c], B = cB[c], bw = (w ? BB : 1), dmax = 0; while ((1 << (dmax + 1)) <= B) dmax++;
  long Dw = D / bw;
  code[c] = calloc((size_t)D * D, 1);
  int qi = -1;
  for (int q = 1; q <= B; q++) {
    if (gcd(q, BB) != 1) continue;
    qi++;
    for (int u2 = 0; u2 < q; u2++) for (int u3 = 0; u3 < q; u3++) {
      if (gcd(gcd(u2, u3), q) != 1) continue;          /* lcd exactly q */
      for (int l2 = 0; l2 < bw; l2++) for (int l3 = 0; l3 < bw; l3++)
        for (int d = 0; d <= dmax; d++) {
          int P = 1 << d;
          for (int a2 = 0; a2 < P; a2++) for (int a3 = 0; a3 < P; a3++) {
            if (d > 0 && (a2 % 2 == 0) && (a3 % 2 == 0)) continue;
            long den = (long)q * P;
            long Nn[2]; int uu[2] = {u2, u3}, ll[2] = {l2, l3}, aa[2] = {a2, a3};
            for (int j = 0; j < 2; j++) Nn[j] = (long)D * uu[j] * P + Dw * ((long)ll[j] * P + aa[j]) * q;
            ncentres[c]++;
            long lo[2], hi[2];
            for (int j = 0; j < 2; j++) {   /* integers k with |k*den - N| <= B*den */
              long A = Nn[j] - (long)B * den, Z = Nn[j] + (long)B * den;
              lo[j] = (A >= 0) ? (A + den - 1) / den : -((-A) / den);
              hi[j] = (Z >= 0) ? Z / den : -((-Z + den - 1) / den);
            }
            for (long k2 = lo[0]; k2 <= hi[0]; k2++) for (long k3 = lo[1]; k3 <= hi[1]; k3++) {
              long m2 = ((k2 % D) + D) % D, m3 = ((k3 % D) + D) % D;
              size_t id = (size_t)m2 * D + m3;
              if (code[c][id]) overlap[c]++; else { code[c][id] = (unsigned char)(1 + 4 * qi + d); inbox[c]++; }
            }
          }
        }
    }
  }
}
static const int oddq[4] = {1, 3, 5, 7};
/* piece: 0 cleared, 1 Case A, 2 Case B, 3 minor */
static int piece(int c, int h, unsigned char cd) {
  if (!cd) return 3;
  int qi = (cd - 1) / 4, d = (cd - 1) % 4, q = oddq[qi];
  if (q > Hs[h]) return 1;
  if (d <= G - cw[c]) return 0;
  return 2;
}

int main(void) {
  for (int x = 0; x < D; x++) E[x] = ee((double)x / D);
  setmasks();
  nA = 0;
  for (long n = N0; n < N0 + LEN; n++) if ((n * n % (BB - 1)) * ((n + 1) % (BB - 1)) % (BB - 1) == 0) {
    X2[nA] = (int)(n * n % D); X3[nA] = (int)(n * n % D * n % D); nA++;
  }
  printf("toy: b=%d L2=L3=%d D=%d G=%d W=%d band [%d,%d) |A|=%d\n", BB, LJ, D, G, W, N0, N0 + LEN, nA);
  /* direct D: A1 Part 1 formula, and the Lean kernel form */
  double Ddir_re[NT][NH], Ddir_im[NT][NH];
  for (int t = 0; t < NT; t++) for (int h = 0; h < NH; h++) {
    cx s = 0, sl = 0; double th[64]; int m = theta(Hs[h], th);
    for (int i = 0; i < nA; i++) {
      long Xs[2] = {X2[i], X3[i]};
      cx O = 1; int y[2];
      for (int j = 0; j < 2; j++) { O *= f[t][j][0][dig(Xs[j], 0)] * f[t][j][2][dig(Xs[j], 2)]; y[j] = dig(Xs[j], 1); }
      s += O * (f[t][0][1][y[0]] * f[t][1][1][y[1]] - PM(t, 0, h, y[0]) * PM(t, 1, h, y[1]));
      /* Lean form: sum_z weight(n,z) F(rewritten n z) */
      cx mod = 0;
      for (int z2 = 0; z2 < BB; z2++) for (int z3 = 0; z3 < BB; z3++) {
        double wt = 0;
        for (int a = 0; a < m; a++) for (int c2 = 0; c2 < m; c2++) wt += cos(2 * M_PI * (th[a] * (y[0] - z2) + th[c2] * (y[1] - z3)));
        wt /= (double)BB * BB;
        mod += wt * O * f[t][0][1][z2] * f[t][1][1][z3];
      }
      sl += O * f[t][0][1][y[0]] * f[t][1][1][y[1]] - mod;
    }
    s /= nA; sl /= nA; Ddir_re[t][h] = creal(s); Ddir_im[t][h] = cimag(s);
    printf("test %d H=%d  D_direct = %+.15f %+.15fi   D_lean = %+.15f %+.15fi   |diff| = %.2e\n",
           t + 1, Hs[h], creal(s), cimag(s), creal(sl), cimag(sl), cabs(s - sl));
  }
  /* brute-force DFTs */
  static cx vals[D];
  for (int t = 0; t < NT; t++) for (int j = 0; j < 2; j++) {
    for (long X = 0; X < D; X++) vals[X] = PhiX(t, j, X);
    for (int k = 0; k < D; k++) { cx s = 0; long id = 0; for (long X = 0; X < D; X++) { s += vals[X] * conj(E[id]); id += k; if (id >= D) id -= D; } Phh[t][j][k] = s / D; }
    for (int h = 0; h < NH; h++) {
      for (long X = 0; X < D; X++) vals[X] = PsiX(t, h, j, X);
      for (int k = 0; k < D; k++) { cx s = 0; long id = 0; for (long X = 0; X < D; X++) { s += vals[X] * conj(E[id]); id += k; if (id >= D) id -= D; } Psh[t][h][j][k] = s / D; }
    }
  }
  (void)Phi; (void)Psi;
  for (int c = 0; c < NC; c++) {
    boxes(c);
    printf("config %d: w=%d B=%d centres=%ld frequencies in boxes=%ld overlaps=%ld minor=%ld (total %ld)\n",
           c, cw[c], cB[c], ncentres[c], inbox[c], overlap[c], (long)D * D - inbox[c], (long)D * D);
  }
  fflush(stdout);
  /* main pass */
  static double acc[NC][NT][NH][4][2], cmp[NC][NT][NH][4][2];   /* Kahan over rows */
  static double tot[NT][NH][2], totc[NT][NH][2];
  static double l1min[NC][NT][NH], maxN[NC];
  static int idx[LEN]; static cx v[LEN];
  for (int k2 = 0; k2 < D; k2++) {
    double racc[NC][NT][NH][4][2]; memset(racc, 0, sizeof racc);
    double rtot[NT][NH][2]; memset(rtot, 0, sizeof rtot);
    for (int i = 0; i < nA; i++) { v[i] = E[(long)k2 * X2[i] % D]; idx[i] = 0; }
    for (int k3 = 0; k3 < D; k3++) {
      cx Nk = 0;
      for (int i = 0; i < nA; i++) { Nk += v[i] * E[idx[i]]; idx[i] += X3[i]; if (idx[i] >= D) idx[i] -= D; }
      size_t id = (size_t)k2 * D + k3;
      unsigned char cd[NC]; for (int c = 0; c < NC; c++) { cd[c] = code[c][id]; if (!cd[c] && cabs(Nk) > maxN[c]) maxN[c] = cabs(Nk); }
      for (int t = 0; t < NT; t++) {
        cx ph = Phh[t][0][k2] * Phh[t][1][k3];
        for (int h = 0; h < NH; h++) {
          cx C = ph - Psh[t][h][0][k2] * Psh[t][h][1][k3];
          cx term = C * Nk;
          rtot[t][h][0] += creal(term); rtot[t][h][1] += cimag(term);
          for (int c = 0; c < NC; c++) {
            int p = piece(c, h, cd[c]);
            racc[c][t][h][p][0] += creal(term); racc[c][t][h][p][1] += cimag(term);
            if (p == 3) l1min[c][t][h] += cabs(C);
          }
        }
      }
    }
    for (int t = 0; t < NT; t++) for (int h = 0; h < NH; h++) {
      for (int r = 0; r < 2; r++) { double y = rtot[t][h][r] - totc[t][h][r], s = tot[t][h][r] + y; totc[t][h][r] = (s - tot[t][h][r]) - y; tot[t][h][r] = s; }
      for (int c = 0; c < NC; c++) for (int p = 0; p < 4; p++) for (int r = 0; r < 2; r++) {
        double y = racc[c][t][h][p][r] - cmp[c][t][h][p][r], s = acc[c][t][h][p][r] + y;
        cmp[c][t][h][p][r] = (s - acc[c][t][h][p][r]) - y; acc[c][t][h][p][r] = s;
      }
    }
  }
  /* l1 masses (brute DFT values) */
  printf("\nLemma 1 (full sum / |A| against D_direct) and the four pieces (each / |A|):\n");
  for (int t = 0; t < NT; t++) for (int h = 0; h < NH; h++) {
    cx full = (tot[t][h][0] + I * tot[t][h][1]) / nA, dd = Ddir_re[t][h] + I * Ddir_im[t][h];
    double mPhi = 1, mPsi = 1;
    for (int j = 0; j < 2; j++) { double s1 = 0, s2 = 0; for (int k = 0; k < D; k++) { s1 += cabs(Phh[t][j][k]); s2 += cabs(Psh[t][h][j][k]); } mPhi *= s1; mPsi *= s2; }
    printf("test %d H=%d: D_direct=%+.12f%+.12fi  full-sum=%+.12f%+.12fi  |diff|=%.2e  massPhi=%.4g massPsi=%.4g\n",
           t + 1, Hs[h], creal(dd), cimag(dd), creal(full), cimag(full), cabs(full - dd), mPhi, mPsi);
    for (int c = 0; c < NC; c++) {
      cx pc[4], sum = 0;
      for (int p = 0; p < 4; p++) { pc[p] = (acc[c][t][h][p][0] + I * acc[c][t][h][p][1]) / nA; sum += pc[p]; }
      double dm = cabs(pc[3]), chain1 = l1min[c][t][h] * maxN[c] / nA, chain2 = (mPhi + mPsi) * maxN[c] / nA;
      printf("   config %d (w=%d,B=%d): |cl|=%.4e |A|=%.4e |B|=%.4e |minor|=%.4e  |sum-D_direct|=%.2e  chain %s (|D_M|=%.3g <= Sum_M|C|max|N|/|A|=%.3g <= %.3g)\n",
             c, cw[c], cB[c], cabs(pc[0]), cabs(pc[1]), cabs(pc[2]), dm, cabs(sum - dd),
             (dm <= chain1 * (1 + 1e-12) && chain1 <= chain2 * (1 + 1e-12)) ? "ok" : "FAIL", dm, chain1, chain2);
    }
  }
  for (int c = 0; c < NC; c++) printf("config %d: max over minor k of |N(k)|/|A| = %.4f\n", c, maxN[c] / nA);
  printf("DONE\n");
  return 0;
}
