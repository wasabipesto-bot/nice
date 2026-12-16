/* reading B: exact ends J, K from the definitions (b-adic iteration and long division), C version.
   usage: ends m [gmin [gmax [xlo xhi]]]  -> prints "E m x J/K e g" for every end >= ceil(m/10)
          ends1 mode: ends m -x X  -> prints J and K of the single digit X                         */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned long long u64; typedef __int128 i128; typedef unsigned __int128 u128;
static u64 gcd(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
static u64 m, b, L, h; static unsigned *stamp; static unsigned cur = 0;
static i128 modb(i128 n) { i128 r = n % (i128)b; return r < 0 ? r + b : r; }
static u64 inv_mod(u64 a, u64 n) { i128 t = 0, nt = 1, r = n, nr = a % n; while (nr) { i128 q = r / nr, tmp; tmp = t - q * nt; t = nt; nt = tmp; tmp = r - q * nr; r = nr; nr = tmp; } return (u64)(t < 0 ? t + n : t); }
static u64 inv2, inv3; static i128 m2, m3;
static int mark(u64 v) { if (stamp[v] == cur) return 0; stamp[v] = cur; return 1; }
static u64 Jend(u64 x) {
    cur++; i128 Ns = (i128)x * x, Nc = -((i128)x * x * x);
    u64 v = 0;
    while (v < L - 1) {
        u64 ds = (u64)((modb(Ns) * inv2) % b); Ns = (Ns - (i128)ds * m2) / (i128)b;
        u64 dc = (u64)((modb(Nc) * inv3) % b); Nc = (Nc - (i128)dc * m3) / (i128)b;
        if (!mark(ds)) return v; if (!mark(dc)) return v;
        v++;
    }
    return v;
}
static u64 Kend(u64 x) {
    cur++;
    u128 rs = (u128)x * x, rc = (u128)x * x * x;
    /* digit arrays generated lazily: square digit j at step j, cube digit j at step j */
    u64 z2 = 0, z3 = 0; int f2 = 0, f3 = 0;
    /* we need digits in order: at u we add square digit u-3 and cube digit u-4 */
    u64 sqbuf_j = 0, cubuf_j = 0; u128 RS = rs, RC = rc;
    u64 best = 0;
    /* find z2, z3 first */
    { u128 r = rs; u64 z = 0; for (;;) { r *= b; u64 d = (u64)(r / (u128)m2); r %= (u128)m2; if (d) break; z++; } z2 = z; }
    { u128 r = rc; u64 z = 0; for (;;) { r *= b; u64 d = (u64)(r / (u128)m3); r %= (u128)m3; if (d) break; z++; } z3 = z; }
    for (u64 u = 1; u <= L - 1; u++) {
        int ok = 1;
        if (u >= 3 + 1) { /* square digit u-3 */
            u64 js = u - 3; RS *= b; u64 d = (u64)(RS / (u128)m2); RS %= (u128)m2; sqbuf_j = js;
            if (js >= z2 + 1) { if (!mark(d)) ok = 0; }
        }
        if (ok && u >= 4 + 1) {
            u64 jc = u - 4; RC *= b; u64 d = (u64)(RC / (u128)m3); RC %= (u128)m3; cubuf_j = jc;
            if (jc >= z3 + 1) { if (!mark(d)) ok = 0; }
        }
        if (!ok) break;
        best = u;
    }
    (void)f2; (void)f3; (void)sqbuf_j; (void)cubuf_j;
    return best < 7 ? 7 : best;
}
int main(int argc, char **argv) {
    m = strtoull(argv[1], 0, 10); b = m + 1; L = (b + 4) / 5; h = (m + 9) / 10;
    m2 = (i128)m * m; m3 = m2 * m;
    inv2 = inv_mod((u64)(m2 % b), b); inv3 = inv_mod((u64)(m3 % b), b);
    stamp = calloc(b + 1, sizeof(unsigned));
    if (argc > 2 && !strcmp(argv[2], "-x")) {
        for (int i = 3; i < argc; i++) { u64 x = strtoull(argv[i], 0, 10); printf("m=%llu x=%llu g=%llu J=%llu K=%llu h=%llu\n", m, x, gcd((u64)((u128)x * x % m), m), Jend(x), Kend(x), h); }
        return 0;
    }
    u64 gmin = argc > 2 ? strtoull(argv[2], 0, 10) : 1, gmax = argc > 3 ? strtoull(argv[3], 0, 10) : ~0ULL;
    u64 xlo = argc > 4 ? strtoull(argv[4], 0, 10) : 1, xhi = argc > 5 ? strtoull(argv[5], 0, 10) : m - 1;
    u64 cnt = 0; u64 step = getenv("STEP") ? strtoull(getenv("STEP"),0,10) : 1;
    for (u64 x = xlo; x <= xhi; x += step) {
        u64 g = gcd((u64)((u128)x * x % m), m);
        if (g < gmin || g > gmax) continue;
        cnt++;
        u64 j = Jend(x), k = Kend(x);
        if (j >= h) printf("E %llu %llu J %llu %llu\n", m, x, j, g);
        if (k >= h) printf("E %llu %llu K %llu %llu\n", m, x, k, g);
    }
    printf("DONE m=%llu digits=%llu\n", m, cnt);
    return 0;
}
