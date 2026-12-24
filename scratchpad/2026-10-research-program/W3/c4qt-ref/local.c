/* Local tests at one prime p (my own program, from the definition).
 * Part C: Theorem C at p.  b is replaced by its p-part times a unit cofactor c: b = c p^a, z = b^s x.
 *   The congruence at p: p^N | z (z^2 + 3 z y + 3 y^2) = (z + y)^3 - y^3, N = a(3s + e), computed mod p^N.
 *   Vertices: x = p^xi x', y = p^eta y' (and y = 0), xi <= a(s+e)+1, eta <= a(2s+e)+1, x', y' running over the
 *   units below min(p^(a+1), CAP) (all residues mod p^a when p^a <= CAP).  Prediction: (S)_p or (L)_p as written.
 *   Mutants: (L) without eta = a s + xi (y' := y stripped of p); (L) modulus p^(a-3xi-1); (L) without 3 xi < a
 *   (affects only "never both").
 * Part K: the class lemma of Theorem R, exhaustively for units mod p^k, p = 1 mod 3, k = 1..kmax:
 *   (i) for every unit u, #{v unit : Q(u, v) = 0 mod p^k} (Theorem R: <= 2);
 *   (ii) for every pair of units v1 != v2, #{w unit : Q(w, v1) = Q(w, v2) = 0} (Theorem R: <= 1), and how often it is 1
 *        (then a rectangle with |V| = 2, |W| = 1 gives (|W| + 1)|V| = 4: the mutant "<= 3" fails).
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 ipow(u64 x, int k) { u64 r = 1; while (k--) r *= x; return r; }
static u64 mulm(u64 a, u64 b, u64 m) { return (u64)(((u128)a * b) % m); }
static int vp(u64 n, u64 p) { if (!n) return 1000; int k = 0; while (n % p == 0) { n /= p; k++; } return k; }
#define CAP 2600

static void partC(u64 p, int a, int s, int e, u64 c) {
    int N = a * (3 * s + e);
    long double lg = N * logl((long double)p) / logl(2.0L);
    if (lg > 62) { printf("C p=%llu a=%d s=%d e=%d skipped (p^N too big)\n", (unsigned long long)p, a, s, e); return; }
    u64 P = ipow(p, N), bs = ipow(c * ipow(p, a) % P, 1); u64 bsp = 1; for (int j = 0; j < s; j++) bsp = mulm(bsp, bs, P);
    int t = (p == 3);
    u64 lim = ipow(p, a + 1); if (lim > CAP) lim = CAP;
    static u64 un[CAP]; int nu = 0; for (u64 u = 1; u < lim; u++) if (u % p) un[nu++] = u;
    int ximax = a * (s + e) + 1, etamax = a * (2 * s + e) + 1;
    long pairs = 0, mism = 0, both = 0, m1 = 0, m2 = 0, m3both = 0, nL = 0;
    for (int xi = 0; xi <= ximax; xi++) {
        u64 pxi = ipow(p, xi) % P;
        for (int ix = 0; ix < nu; ix++) {
            u64 x = mulm(pxi, un[ix], P);         /* x mod P; valuation xi (xi < N) */
            u64 z = mulm(bsp, x, P);
            for (int eta = -1; eta <= etamax; eta++) {
                int ny = (eta < 0) ? 1 : nu;
                for (int iy = 0; iy < ny; iy++) {
                    u64 y = (eta < 0) ? 0 : mulm(ipow(p, eta) % P, un[iy], P);
                    int E = (eta < 0) ? 1000 : eta;
                    u64 Qv = (u64)(((u128)z * z % P + (u128)3 * z % P * y % P + (u128)3 * y % P * y % P) % P);
                    int cong = mulm(z, Qv, P) == 0;
                    int S = 3 * xi >= a * e && 2 * xi + E + t >= a * (s + e) && xi + 2 * E + t >= a * (2 * s + e);
                    int L = 0, L1 = 0, L2 = 0, L3 = 0;
                    if (e == 1 && p % 3 == 1 && eta >= 0) {
                        u64 cs = 1; for (int j = 0; j < s; j++) cs *= c;  /* c^s, a p-unit */
                        for (int md = 0; md < 4; md++) {
                            int okv = (md == 3) ? 1 : (3 * xi < a);
                            int oke = (md == 1) ? 1 : (E == a * s + xi);
                            if (!okv || !oke) continue;
                            int k = a - 3 * xi - (md == 2 ? 1 : 0);
                            int r;
                            if (k <= 0) r = 1;
                            else { u64 m = ipow(p, k); u64 u = mulm(cs % m, un[ix] % m, m), v = un[iy] % m;
                                   r = ((u128)u * u + (u128)3 * u * v + (u128)3 * v * v) % m == 0; }
                            if (md == 0) L = r; else if (md == 1) L1 = r; else if (md == 2) L2 = r; else L3 = r;
                        }
                    }
                    pairs++;
                    if ((S || L) != cong) { if (mism < 5) printf("MISMATCH p=%llu a=%d s=%d e=%d xi=%d eta=%d x'=%llu y'=%llu cong=%d S=%d L=%d\n", (unsigned long long)p, a, s, e, xi, eta, (unsigned long long)un[ix], (unsigned long long)(eta < 0 ? 0 : un[iy]), cong, S, L); mism++; }
                    if (S && L) both++;
                    if (L) nL++;
                    if ((S || L1) != cong) m1++;
                    if ((S || L2) != cong) m2++;
                    if (S && L3) m3both++;
                }
            }
        }
    }
    printf("C p=%llu a=%d s=%d e=%d c=%llu units<%llu: pairs=%ld (L)=%ld mismatches=%ld both=%ld | mutants: no eta-cond %ld, modulus-1 %ld, no 3xi<a -> both %ld\n",
           (unsigned long long)p, a, s, e, (unsigned long long)c, (unsigned long long)lim, pairs, nL, mism, both, m1, m2, m3both);
    fflush(stdout);
}

static void partK(u64 p, int k) {
    u64 m = ipow(p, k); long maxroots = 0, minroots = 1 << 30, maxcommon = 0, ones = 0;
    /* roots: for each unit u list the v */
    for (u64 u = 1; u < m; u++) { if (u % p == 0) continue; long r = 0;
        for (u64 v = 1; v < m; v++) { if (v % p == 0) continue; if (((u128)u * u + (u128)3 * u * v + (u128)3 * v * v) % m == 0) r++; }
        if (r > maxroots) maxroots = r; if (r < minroots) minroots = r; }
    /* common w for pairs v1 < v2: for each w, its two roots v; count pairs (v1, v2) sharing w */
    /* build for each w the list of v; a pair (v1, v2) shares w iff both in list(w) */
    long *cnt = calloc(m * 4, sizeof(long)); /* hashed by v1*?; simple: count via map from pair to count using array of size m*m only if small */
    if (m <= 4000) {
        unsigned short *pc = calloc((size_t)m * m, sizeof(unsigned short));
        for (u64 w = 1; w < m; w++) { if (w % p == 0) continue; u64 vs[8]; int nv = 0;
            for (u64 v = 1; v < m; v++) { if (v % p == 0) continue; if (((u128)w * w + (u128)3 * w * v + (u128)3 * v * v) % m == 0 && nv < 8) vs[nv++] = v; }
            for (int i = 0; i < nv; i++) for (int j = i + 1; j < nv; j++) pc[vs[i] * m + vs[j]]++; }
        for (u64 i = 0; i < m * m; i++) { if (pc[i] > maxcommon) maxcommon = pc[i]; if (pc[i] == 1) ones++; }
        free(pc);
    }
    free(cnt);
    printf("K p=%llu k=%d: roots v per unit u: min %ld max %ld; pairs v1<v2 with a common w: %ld, max common w per pair: %ld\n",
           (unsigned long long)p, k, minroots, maxroots, ones, maxcommon);
    fflush(stdout);
}

int main(void) {
    u64 ps[] = {2, 3, 5, 7, 13, 19};
    for (int ip = 0; ip < 6; ip++) for (int a = 1; a <= 5; a++) for (int s = 1; s <= 2; s++) for (int e = 0; e <= 1; e++) {
        u64 p = ps[ip]; u64 c = (p == 2) ? 3 : 2;
        partC(p, a, s, e, c);
        if (p == 7 && a == 4 && s == 1 && e == 1) partC(p, a, s, e, 10);  /* another cofactor */
    }
    u64 kp[] = {7, 13, 19, 31, 37};
    for (int i = 0; i < 5; i++) for (int k = 1; k <= 4; k++) if (ipow(kp[i], k) <= 4000) partK(kp[i], k);
    return 0;
}
