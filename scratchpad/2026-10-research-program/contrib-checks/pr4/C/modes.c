/* Referee C, PR4 (c12-effective): exact-as-floating-point tests of the structural claims of PROOF.md section 3.
 * Own code.  Reads the block file written by gen.py (one word), and for every block computes the label
 * multiplicity function C on Z/b, its Fourier coefficients  Chat(h) = b^-1 sum_k e(+h d_k / b)  for all h
 * (Bluestein), W = sum_h |Chat(h)|, and for quadratic cube blocks, for the top modes h in [1, b/2]:
 *   - every bin term  t_j = c_j S_j,  S_j = b^-1 sum_k e((h + j b) x_k / m^3),  |j| <= J      (section 3.1)
 *   - the shift bound  H b |S_j| <= sqrt(N m H) + 2 H^2  for H <= d_j                        (section 3.1)
 *   - the drift bound  |S_j| <= r_j / |e0_j|,  e0 = signed least remainder of 2 p X mod m    (section 3.2)
 *   - the dominant bin j*, its share, the height (p, r) of z = (h + j* b)/m, the single-bin inequality
 *     |Chat(h)| <= 2 |c_j*| r / |e0|  and estimate (3)  z^2 |Chat(h)| <= 4K  with their premises.
 * Also: the forcing (Parseval) inequality between the anchor (longest square block) and every cube block.
 *
 * usage: modes blockfile K J J0 R0
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>

typedef __int128 i128;
typedef unsigned __int128 u128;
typedef long long ll;

#define PI 3.14159265358979323846264338327950288L

static ll gcdll(ll a, ll b) { if (a < 0) a = -a; if (b < 0) b = -b; while (b) { ll t = a % b; a = b; b = t; } return a; }
static ll modll(i128 x, ll m) { i128 r = x % m; if (r < 0) r += m; return (ll)r; }
static ll modsll(i128 x, ll m) { ll r = modll(x, m); return (2 * r > m) ? r - m : r; }

static void fft(double *re, double *im, int n, int inv) {
    for (int i = 1, j = 0; i < n; i++) {
        int bit = n >> 1;
        for (; j & bit; bit >>= 1) j ^= bit;
        j ^= bit;
        if (i < j) { double t = re[i]; re[i] = re[j]; re[j] = t; t = im[i]; im[i] = im[j]; im[j] = t; }
    }
    for (int len = 2; len <= n; len <<= 1) {
        double ang = 2 * (double)PI / len * (inv ? -1 : 1);
        for (int i = 0; i < n; i += len) {
            for (int k = 0; k < len / 2; k++) {
                double wr = cos(ang * k), wi = sin(ang * k);
                double ur = re[i + k], ui = im[i + k];
                double vr = re[i + k + len / 2] * wr - im[i + k + len / 2] * wi;
                double vi = re[i + k + len / 2] * wi + im[i + k + len / 2] * wr;
                re[i + k] = ur + vr; im[i + k] = ui + vi;
                re[i + k + len / 2] = ur - vr; im[i + k + len / 2] = ui - vi;
            }
        }
    }
    if (inv) for (int i = 0; i < n; i++) { re[i] /= n; im[i] /= n; }
}

/* Y[h] = sum_d C[d] e(+h d/b), h = 0..b-1 */
static void dft_all(const double *C, ll b, double *Yre, double *Yim) {
    int n2 = 1; while (n2 < 2 * b) n2 <<= 1;
    double *are = calloc(n2, 8), *aim = calloc(n2, 8), *gre = calloc(n2, 8), *gim = calloc(n2, 8);
    double *wre = malloc(b * 8), *wim = malloc(b * 8);
    for (ll d = 0; d < b; d++) {
        ll s = (ll)(((u128)d * d) % (2 * b));
        double ang = (double)(PI * (long double)s / (long double)b);
        wre[d] = cos(ang); wim[d] = sin(ang);            /* e(d^2/(2b)) */
        are[d] = C[d] * wre[d]; aim[d] = C[d] * wim[d];
        gre[d] = wre[d]; gim[d] = -wim[d];
        if (d) { gre[n2 - d] = wre[d]; gim[n2 - d] = -wim[d]; }
    }
    fft(are, aim, n2, 0); fft(gre, gim, n2, 0);
    for (int i = 0; i < n2; i++) {
        double r = are[i] * gre[i] - aim[i] * gim[i], q = are[i] * gim[i] + aim[i] * gre[i];
        are[i] = r; aim[i] = q;
    }
    fft(are, aim, n2, 1);
    for (ll h = 0; h < b; h++) {
        Yre[h] = are[h] * wre[h] - aim[h] * wim[h];
        Yim[h] = are[h] * wim[h] + aim[h] * wre[h];
    }
    free(are); free(aim); free(gre); free(gim); free(wre); free(wim);
}

typedef struct {
    char kind; int p; ll lo, hi, X, N, q, tau, g, nsub;
    ll *x; double *C; double *Yre, *Yim; double W, maxnz; int distinct; double dens;
} Block;

int main(int argc, char **argv) {
    if (argc < 6) { fprintf(stderr, "usage\n"); return 2; }
    int K = atoi(argv[2]), J = atoi(argv[3]), J0 = atoi(argv[4]); ll R0 = atoll(argv[5]);
    FILE *f = fopen(argv[1], "r"); if (!f) { perror("open"); return 2; }
    ll b, a, c, u, v; char tag[8];
    if (fscanf(f, "%7s %lld %lld %lld %lld %lld", tag, &b, &a, &c, &u, &v) != 6) return 2;
    ll m = b - 1; double L0 = 10 + log2((double)b);
    printf("WORD b=%lld m=%lld a=%lld c=%lld u=%lld v=%lld L0=%.3f\n", b, m, a, c, u, v, L0);
    Block *B = NULL; int nb = 0;
    while (fscanf(f, "%7s", tag) == 1 && tag[0] == 'B') {
        B = realloc(B, (nb + 1) * sizeof(Block)); Block *bl = &B[nb++];
        char kk[4];
        if (fscanf(f, "%3s %d %lld %lld %lld %lld %lld %lld %lld %lld", kk, &bl->p, &bl->lo, &bl->hi, &bl->X,
                   &bl->N, &bl->q, &bl->tau, &bl->g, &bl->nsub) != 10) return 2;
        bl->kind = kk[0]; bl->x = malloc(bl->N * sizeof(ll));
        for (ll i = 0; i < bl->N; i++) { ll k; if (fscanf(f, "%lld %lld", &k, &bl->x[i]) != 2) return 2; }
    }
    fclose(f);
    ll m2 = m * m, m3 = m2 * m;
    int anchor = -1;
    for (int i = 0; i < nb; i++) {
        Block *bl = &B[i]; ll Mp = bl->p == 2 ? m2 : m3;
        bl->C = calloc(b, 8); bl->Yre = malloc(b * 8); bl->Yim = malloc(b * 8); bl->distinct = 1;
        for (ll t = 0; t < bl->N; t++) {
            ll d = (ll)(((u128)b * (u128)bl->x[t]) / (u128)Mp);
            if (d < 0 || d >= b) { fprintf(stderr, "digit range\n"); return 3; }
            bl->C[d] += 1; if (bl->C[d] > 1.5) bl->distinct = 0;
        }
        dft_all(bl->C, b, bl->Yre, bl->Yim);
        bl->W = 0; bl->maxnz = 0;
        for (ll h = 0; h < b; h++) {
            bl->Yre[h] /= b; bl->Yim[h] /= b;
            double ab = hypot(bl->Yre[h], bl->Yim[h]); bl->W += ab; if (h && ab > bl->maxnz) bl->maxnz = ab;
        }
        bl->dens = (double)bl->N / b;
        if (bl->kind == 'L' && bl->p == 2 && (anchor < 0 || bl->N > B[anchor].N)) anchor = i;
        if (bl->kind == 'L')
            printf("LIN p=%d lo=%lld hi=%lld X=%lld N=%lld g=%lld nsub=%lld distinct=%d W=%.4f W/L0^2=%.5f maxnz=%.5f\n",
                   bl->p, bl->lo, bl->hi, bl->X, bl->N, bl->g, bl->nsub, bl->distinct, bl->W, bl->W / (L0 * L0), bl->maxnz);
    }
    /* quadratic blocks */
    for (int i = 0; i < nb; i++) {
        Block *bl = &B[i]; if (bl->kind != 'Q') continue;
        ll X = bl->X, N = bl->N, g = bl->g; ll Kr = llabs(bl->tau) > bl->q ? llabs(bl->tau) : bl->q;
        ll Xm = modll(X, m);
        printf("QUAD lo=%lld hi=%lld X=%lld Xmodm=%lld N=%lld g=%lld q=%lld tau=%lld K=%lld distinct=%d W=%.4f maxnz=%.6f gamma=%.5f\n",
               bl->lo, bl->hi, X, Xm, N, g, bl->q, bl->tau, Kr, bl->distinct, bl->W, bl->maxnz, bl->dens);
        /* (b) all modes with a small-height lift: statistic of (3) */
        {
            double mx = 0, mx02 = 0, mx005 = 0; ll hm = 0, cnt = 0, multi = 0;
            for (ll h = 1; h <= b / 2; h++) {
                ll bestr = 0, bestj = 0; int found = 0, nfound = 0;
                for (ll j = -J0; j <= J0; j++) {
                    ll nu = h + j * b; ll r = m / gcdll(nu % m, m);
                    if (r <= R0) { nfound++; if (!found || r < bestr) { found = 1; bestr = r; bestj = j; } }
                }
                if (nfound > 1) multi++;
                if (!found) continue;
                cnt++;
                double z = (double)(h + bestj * b) / (double)m; double ab = hypot(bl->Yre[h], bl->Yim[h]);
                double st = z * z * ab / (4.0 * (double)Kr);
                if (st > mx) { mx = st; hm = h; }
                if (ab >= 0.02 && st > mx02) mx02 = st;
                if (ab >= 0.005 && st > mx005) mx005 = st;
            }
            printf("  ALL3 J0=%d R0=%lld lifted=%lld multi=%lld max_z2C/4K=%.5f (h=%lld |C|=%.6f) max|C>=.02=%.5f max|C>=.005=%.5f\n",
                   J0, R0, cnt, multi, mx, hm, hypot(bl->Yre[hm], bl->Yim[hm]), mx02, mx005);
        }
        /* top-K modes */
        char *used = calloc(b, 1);
        ll shiftchk = 0, shiftviol = 0, driftchk = 0, driftviol = 0; double maxshift = 0, maxdrift = 0, maxdft = 0;
        ll prem_n = 0, single_viol = 0, three_n = 0, three_viol = 0; double max3prem = 0, maxsingle = 0;
        for (int t = 0; t < K; t++) {
            ll h = 0; double best = -1;
            for (ll hh = 1; hh <= b / 2; hh++) if (!used[hh]) { double ab = hypot(bl->Yre[hh], bl->Yim[hh]); if (ab > best) { best = ab; h = hh; } }
            if (h == 0) break; used[h] = 1;
            double Cre = bl->Yre[h], Cim = bl->Yim[h], Cabs = hypot(Cre, Cim);
            /* direct check of the DFT */
            { double sr = 0, si = 0; for (ll k = 0; k < N; k++) { ll d = (ll)(((u128)b * (u128)bl->x[k]) / (u128)m3);
                  double ang = 2 * (double)PI * (double)((h * d) % b) / (double)b; sr += cos(ang); si += sin(ang); }
              double df = hypot(sr / b - Cre, si / b - Cim); if (df > maxdft) maxdft = df; }
            double sumre = 0, sumim = 0, tbest = -1, tsecond = -1; ll jstar = 0;
            double tjre = 0, tjim = 0, cstar = 0; ll rstar = 0, pstar = 0, dstar = 0, estar = 0;
            for (ll j = -J; j <= J; j++) {
                ll nu = h + j * b; ll num = modll(nu, m3);
                double sr = 0, si = 0;
                for (ll k = 0; k < N; k++) {
                    ll rem = (ll)(((u128)num * (u128)bl->x[k]) % (u128)m3);
                    double ang = (double)(2 * PI * (long double)rem / (long double)m3);
                    sr += cos(ang); si += sin(ang);
                }
                sr /= b; si /= b; double Sabs = hypot(sr, si);
                long double th = (long double)j + (long double)h / (long double)b;
                long double mag = sinl(PI * th) / ((long double)m3 * sinl(PI * th / (long double)m3));
                long double ph = -PI * th * (1.0L - 1.0L / (long double)m3);
                double cre = (double)(mag * cosl(ph)), cim = (double)(mag * sinl(ph)), cabs = fabs((double)mag);
                if (cabs > 2.0 / (1 + llabs(j)) + 1e-12) { printf("  !! c_j envelope violated h=%lld j=%lld\n", h, j); }
                double tre = cre * sr - cim * si, tim = cre * si + cim * sr, tabs = hypot(tre, tim);
                sumre += tre; sumim += tim;
                ll gn = gcdll(nu % m, m); ll r = m / gn; ll p = nu / gn;
                ll dj = m / gcdll(modll((i128)modll(nu, m) * Xm, m), m);
                if (r > g * dj) printf("  !! r > g d_j  h=%lld j=%lld\n", h, j);
                ll e0 = modsll((i128)2 * p * X, m);
                /* shift bound: any integer 1 <= H <= d_j */
                { double bound = 1e300; for (ll H = 1;; H *= 2) { if (H > dj) H = dj;
                      double bd = (sqrt((double)N * (double)m * (double)H) + 2.0 * (double)H * (double)H) / ((double)H * (double)b);
                      if (bd < bound) bound = bd; if (H == dj) break; }
                  shiftchk++; if (Sabs > bound + 1e-9) { shiftviol++; printf("  !! shift bound violated h=%lld j=%lld S=%.6g bound=%.6g d=%lld\n", h, j, Sabs, bound, dj); }
                  if (Sabs / bound > maxshift) maxshift = Sabs / bound; }
                if (e0 != 0) { double bd = (double)r / (double)llabs(e0); driftchk++;
                    if (Sabs > bd + 1e-9) { driftviol++; printf("  !! drift bound violated h=%lld j=%lld S=%.6g bound=%.6g r=%lld e0=%lld\n", h, j, Sabs, bd, r, e0); }
                    if (Sabs / bd > maxdrift) maxdrift = Sabs / bd; }
                if (tabs > tbest) { tsecond = tbest; tbest = tabs; jstar = j; tjre = tre; tjim = tim; cstar = cabs; rstar = r; pstar = p; dstar = dj; estar = e0; }
                else if (tabs > tsecond) tsecond = tabs;
            }
            double resid = hypot(sumre - Cre, sumim - Cim);
            double rest = hypot(Cre - tjre, Cim - tjim);
            int prem = rest <= Cabs / 2;
            double z = (double)(h + jstar * b) / (double)m;
            double single = estar ? 2.0 * cstar * (double)rstar / (double)llabs(estar) : 1e300;
            int nowrap = ((i128)bl->q * estar == (i128)2 * pstar * bl->tau);
            double st3 = z * z * Cabs / (4.0 * (double)Kr);
            if (prem) { prem_n++; if (Cabs > single + 1e-9) single_viol++; if (Cabs / single > maxsingle) maxsingle = Cabs / single;
                if (nowrap) { three_n++; if (st3 > 1 + 1e-9) three_viol++; if (st3 > max3prem) max3prem = st3; } }
            printf("  MODE h=%lld |C|=%.6f resid=%.2e j*=%lld share=%.4f second=%.4f rest/|C|=%.4f r=%lld p=%lld d=%lld e0=%lld |c|=%.4f 2|c|r/|e0|=%.5f prem=%d nowrap=%d z=%.4f z2C/4K=%.5f\n",
                   h, Cabs, resid, jstar, tbest / Cabs, tsecond / Cabs, rest / Cabs, rstar, pstar, dstar, estar, cstar, single, prem, nowrap, z, st3);
        }
        printf("  SUM dftmaxerr=%.2e shift: checked=%lld viol=%lld maxratio=%.4f | drift: checked=%lld viol=%lld maxratio=%.4f | single-bin premise holds for %lld modes, viol=%lld maxratio=%.4f | (3) with premises: %lld modes, viol=%lld max=%.5f\n",
               maxdft, shiftchk, shiftviol, maxshift, driftchk, driftviol, maxdrift, prem_n, single_viol, maxsingle, three_n, three_viol, max3prem);
        free(used);
        /* forcing: anchor against this block */
        if (anchor >= 0) {
            Block *A = &B[anchor]; double inner = 0, pre = 0, pim = 0;
            for (ll d = 0; d < b; d++) inner += A->C[d] * bl->C[d];
            inner /= b;
            for (ll h = 0; h < b; h++) { pre += A->Yre[h] * bl->Yre[h] + A->Yim[h] * bl->Yim[h]; pim += A->Yim[h] * bl->Yre[h] - A->Yre[h] * bl->Yim[h]; }
            double bg = A->dens * bl->dens; double lhs = bl->maxnz * (A->W - A->dens), rhs = fabs(inner - bg);
            printf("  FORCE anchor(lo=%lld N=%lld beta=%.5f W=%.3f distinct=%d) inner=%.6f beta*gamma=%.6f parseval_err=%.2e  maxnz*(W-beta)=%.6f >= |inner-bg|=%.6f : %s ; bg/W=%.6f\n",
                   A->lo, A->N, A->dens, A->W, A->distinct, inner, bg, hypot(pre - inner, pim), lhs, rhs, lhs + 1e-9 >= rhs ? "ok" : "VIOLATED", bg / A->W);
        }
    }
    printf("END\n");
    return 0;
}
