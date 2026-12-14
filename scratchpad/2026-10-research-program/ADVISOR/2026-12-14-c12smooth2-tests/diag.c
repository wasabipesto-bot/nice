/* diag.c -- why the g = 1 (d = 1) class fails the XII-11 cover check, and what the worst g = 1 digit really does.
 * Built from cover_nomain.c = XII11/cover.c with its main renamed (sed), so the cover check is the audited one.
 *
 *   diag scan FILE         one line per base listed in FILE (one b per line): the d = 1 cover check, both parities,
 *                          instrumented (failure j, why no divisor is admissible there, the running max of need,
 *                          the minimal passing window N*, and the result with the coprimality condition dropped
 *                          (diagnostic only, not a certificate)).
 *   diag worst b           every unit digit x (gcd(x, m) = 1): exact full ends J, K (squares and cubes), cube-only runs;
 *                          the top digits with the colliding pair of their first collision.
 */
#include "cover_nomain.c"

typedef struct { int pass; u64 J, jf, runmax, jarg, aarg, nadm_jf, nblk_cop, nblk_S, ncand; u64 need_jf_prev; char prim[128]; } dg_t;

/* the cover check of cover_par, instrumented; nocop = 1 ignores gcd(j, M) = 1 (NOT sound; diagnostic) */
static u64 g_ufloor = 0;   /* diagnostic: pretend gamma >= max(u, ufloor)/r (NOT sound) */
static void cover_diag(const fac_t *F, u64 d, u64 N, int par, int nocop, dg_t *o) {
    u64 m = F->m, b = m + 1, n = m / d;
    static cand_t C[20000]; int nc = 0;
    memset(o, 0, sizeof *o);
    for (int i = 0; i < F->nd; i++) {
        u64 a = F->dv[i];
        if (a < 2 || n % a || (a & 1) != (u64)par) continue;
        u64 D = d * a, M = m / D;
        if (a + 3 * M > N) continue;
        u64 r = a / gcd64(a, M); if (r == 1) continue;
        unsigned mask = 0; for (int k = 0; k < F->np; k++) if (M % F->p[k] == 0) mask |= 1u << k;
        C[nc].a = a; C[nc].D = D; C[nc].M = M; C[nc].r = r; C[nc].mask = mask; C[nc].u = umin(F, d, M, a, r);
        if (g_ufloor && C[nc].u < g_ufloor) { C[nc].u = g_ufloor; if (2 * C[nc].u > r) C[nc].u = r / 2 ? r / 2 : 1; }
        nc++;
    }
    o->ncand = nc;
    if (!nc) { o->jf = 1; return; }
    u64 runmax = 0;
    for (u64 j = 1;; j++) {
        unsigned jm = 0; for (int k = 0; k < F->np; k++) if (j % F->p[k] == 0) jm |= 1u << k;
        u64 need = INF, besta = 0, nblkc = 0, nblks = 0;
        for (int i = 0; i < nc; i++) {
            const cand_t *c = &C[i];
            if (!nocop && (c->mask & jm)) { if (c->a * j + 3 * c->M <= N) nblkc++; continue; }
            if (c->a * j + 3 * c->M > N) { nblks++; continue; }
            u64 S = (N - c->a * j) / c->M; u128 H = (u128)(S - 1) * (S - 1) / 4;
            u128 q1 = (u128)4 * b * c->D / m, q2 = (u128)2 * b * c->D * c->r / ((u128)m * H * c->u);
            u128 q = q1 > q2 ? q1 : q2;
            if (q < need) { need = (u64)q; besta = c->a; }
        }
        if (need == INF) {
            o->jf = j; o->runmax = runmax; o->nblk_cop = nblkc; o->nblk_S = nblks;
            int pl = 0; o->prim[0] = 0;
            for (int k = 0; k < F->np; k++) if (j % F->p[k] == 0 && pl < 100) pl += snprintf(o->prim + pl, sizeof o->prim - pl, "%s%llu", pl ? "." : "", (unsigned long long)F->p[k]);
            if (!pl) snprintf(o->prim, sizeof o->prim, "none");
            return;
        }
        if (need > runmax) { runmax = need; o->jarg = j; o->aarg = besta; }
        if (runmax <= j) { o->pass = 1; o->J = j; o->runmax = runmax; return; }
    }
}

static void scan(const char *fn) {
    FILE *f = fopen(fn, "r"); if (!f) { perror(fn); exit(2); }
    unsigned long long bb;
    while (fscanf(f, "%llu", &bb) == 1) {
        u64 b = bb, m = b - 1, L = (b + 4) / 5, h = (L + 1) / 2, N = h - 6;
        fac_t F; factor(&F, m); int cl = mclass(&F);
        char fs[256]; int fl = 0; fs[0] = 0;
        for (int i = 0; i < F.np; i++) { fl += snprintf(fs + fl, sizeof fs - fl, "%s%llu", i ? "*" : "", (unsigned long long)F.p[i]); if (F.e[i] > 1) fl += snprintf(fs + fl, sizeof fs - fl, "^%d", F.e[i]); }
        /* divisors a of m in the window [3m/N, sqrt(N/4)] where a usable a must lie (a + 3M <= N and 4a * a <= N) */
        u64 lo = (3 * m + N - 1) / N, hi = (u64)sqrtl((long double)N / 4.0);
        int nwin = 0; char ws[512]; int wl = 0; ws[0] = 0;
        for (int i = 0; i < F.nd; i++) { u64 a = F.dv[i]; if (a >= lo && a <= hi) { nwin++; if (wl < 480) wl += snprintf(ws + wl, sizeof ws - wl, "%s%llu", wl ? "," : "", (unsigned long long)a); } }
        printf("B %llu m=%s cls=%s h=%llu N=%llu nd=%d win=[%llu,%llu] nwin=%d {%s}\n", (unsigned long long)b, fs, CLS[cl], (unsigned long long)h, (unsigned long long)N, F.nd,
               (unsigned long long)lo, (unsigned long long)hi, nwin, ws);
        for (int par = 0; par < 2; par++) {
            dg_t o, o2, o3, o4; cover_diag(&F, 1, N, par, 0, &o); cover_diag(&F, 1, N, par, 1, &o2);
            g_ufloor = 8; cover_diag(&F, 1, N, par, 0, &o3); cover_diag(&F, 1, N, par, 1, &o4); g_ufloor = 0;
            /* minimal passing N (bisection up to 8N; pass monotone in N) */
            u64 Ns = 0;
            if (o.pass) Ns = N; else {
                u64 hiN = 8 * N; if (hiN > m) hiN = m;
                if (cover_par(&F, 1, hiN, par)) { u64 a = N, c = hiN; while (a + 1 < c) { u64 mid = (a + c) / 2; if (cover_par(&F, 1, mid, par)) c = mid; else a = mid; } Ns = c; }
            }
            printf("  par=%s cand=%llu %s J=%llu jf=%llu runmax=%llu (set at j=%llu by a=%llu) at_jf: blocked_by_gcd=%llu out_of_range=%llu primes_of_jf_in_m=%s | nocop: %s J=%llu jf=%llu runmax=%llu | Nstar/N=%.3f | ufloor8: %s nocop+ufloor8: %s\n",
                   par ? "odd" : "even", (unsigned long long)o.ncand, o.pass ? "PASS" : "fail", (unsigned long long)o.J, (unsigned long long)o.jf, (unsigned long long)o.runmax,
                   (unsigned long long)o.jarg, (unsigned long long)o.aarg, (unsigned long long)o.nblk_cop, (unsigned long long)o.nblk_S, o.pass ? "-" : o.prim,
                   o2.pass ? "PASS" : "fail", (unsigned long long)o2.J, (unsigned long long)o2.jf, (unsigned long long)o2.runmax, Ns ? (double)Ns / N : -1.0, o3.pass ? "PASS" : "fail", o4.pass ? "PASS" : "fail");
        }
        fflush(stdout);
    }
    fclose(f);
}

/* ---- worst digit: exact ends and the first colliding pair ---- */
static int *g_pos;   /* value -> encoded (type, position) + 1, 0 = unseen */
static void first_coll_low(base_t *B, u64 x, char *out, size_t osz) {
    u64 b = B->b, L = B->L; u128 x2 = (u128)x * x, x3 = x2 * x, k2 = 0, k3 = 0; int nu = 0;
    snprintf(out, osz, "none");
    for (u64 j = 0; j + 1 <= L - 1; j++) {
        u128 t = x2 * (j + 1) + k2; u64 s = (u64)(t % b); k2 = t / b;
        t = x3 * ((u128)(j + 1) * (j + 2) / 2) + k3; u64 q = (u64)(t % b); k3 = t / b;
        u64 vals[2] = {s, q}; int bad = 0;
        for (int ty = 0; ty < 2; ty++) {
            u64 v = vals[ty];
            if (g_pos[v]) { int e = g_pos[v] - 1; snprintf(out, osz, "low: value %llu = %s digit %d and %s digit %llu (run %llu)", (unsigned long long)v, (e & 1) ? "cube" : "square", e >> 1, ty ? "cube" : "square", (unsigned long long)j, (unsigned long long)j); bad = 1; break; }
            g_pos[v] = (int)(2 * j + ty) + 1; B->used[nu++] = (int)v;
        }
        if (bad) break;
    }
    for (int i = 0; i < nu; i++) g_pos[B->used[i]] = 0;
}
static void first_coll_high(base_t *B, u64 x, char *out, size_t osz) {
    u64 b = B->b, L = B->L; u128 r2 = (u128)x * x, r3 = r2 * x, m2 = B->m2, m3 = B->m3; int nu = 0;
    snprintf(out, osz, "none");
    /* digits i >= 1 of (x/m)^2 and (x/m)^3; skip leading zeros as K_exact does (z2, z3) */
    u64 n = L + 8; u64 *S = malloc(8 * n), *Cc = malloc(8 * n);
    for (u64 i = 0; i < n; i++) { r2 *= b; S[i] = (u64)(r2 / m2); r2 %= m2; r3 *= b; Cc[i] = (u64)(r3 / m3); r3 %= m3; }
    int z2 = 0, z3 = 0; while (S[z2] == 0) z2++; while (Cc[z3] == 0) z3++;
    /* order of K_exact: forced digits for u: squares z2+1..u-3, cubes z3+1..u-4 ; add in increasing u */
    u64 is = z2, ic = z3;
    for (u64 u = 4; u <= n; u++) {
        while (is < u - 3 && is < n) { u64 v = S[is]; if (g_pos[v]) { int e = g_pos[v] - 1; snprintf(out, osz, "high: value %llu = %s digit %d and square digit %llu (u %llu)", (unsigned long long)v, (e & 1) ? "cube" : "square", (e >> 1) + 1, (unsigned long long)is + 1, (unsigned long long)u); goto done; } g_pos[v] = (int)(2 * is) + 1; B->used[nu++] = (int)v; is++; }
        while (ic < u - 4 && ic < n) { u64 v = Cc[ic]; if (g_pos[v]) { int e = g_pos[v] - 1; snprintf(out, osz, "high: value %llu = %s digit %d and cube digit %llu (u %llu)", (unsigned long long)v, (e & 1) ? "cube" : "square", (e >> 1) + 1, (unsigned long long)ic + 1, (unsigned long long)u); goto done; } g_pos[v] = (int)(2 * ic + 1) + 1; B->used[nu++] = (int)v; ic++; }
    }
done:
    for (int i = 0; i < nu; i++) g_pos[B->used[i]] = 0;
    free(S); free(Cc);
}

static void worst(u64 b) {
    u64 m = b - 1; fac_t F; factor(&F, m); base_t B; base_init(&B, b);
    g_pos = calloc(b + 1, sizeof(int));
    u64 h = B.h; u64 nd = 0, bestJ = 0, bestK = 0, xJ = 0, xK = 0, bestc = 0, xc = 0; double sJ = 0, sK = 0;
    u64 hist[64] = {0};
    for (u64 x = 1; x < m; x++) {
        if (gcd64(x, m) != 1) continue;
        nd++;
        u64 J = J_exact(&B, x), K = K_exact(&B, x);
        sJ += J; sK += K;
        if (J > bestJ) { bestJ = J; xJ = x; }
        if (K > bestK) { bestK = K; xK = x; }
        u64 e = J > K ? J : K; int bk = 0; while (bk < 63 && (1ULL << (bk + 1)) <= e) bk++; hist[bk]++;
        /* cube-only run, low side from k = -1 */
        ph_t R, D; u64 Ds; lcu_init(&B, x, &R, &D, &Ds); u64 run = 0; int nu = 0;
        for (;;) { u64 dg = ph_digit(&B, R); if (B.seen[dg]) break; B.seen[dg] = 1; B.used[nu++] = (int)dg; run++; if (run >= h) break; ph_add(&B, &R, D); D.al += Ds; if (D.al >= m) D.al -= m; }
        for (int i = 0; i < nu; i++) B.seen[B.used[i]] = 0;
        if (run > bestc) { bestc = run; xc = x; }
    }
    double sq = sqrt((double)m * log((double)m));
    printf("W b=%llu m=%llu h=%llu unit digits %llu; mean J %.1f mean K %.1f; sqrt(m ln m)=%.0f\n", (unsigned long long)b, (unsigned long long)m, (unsigned long long)h, (unsigned long long)nd, sJ / nd, sK / nd, sq);
    printf("  max J = %llu at x=%llu (%.3f sqrt(m ln m), %.4f m); max K = %llu at x=%llu (%.3f, %.4f m); longest cube-only low run %llu at x=%llu\n",
           (unsigned long long)bestJ, (unsigned long long)xJ, bestJ / sq, (double)bestJ / m, (unsigned long long)bestK, (unsigned long long)xK, bestK / sq, (double)bestK / m, (unsigned long long)bestc, (unsigned long long)xc);
    printf("  histogram of max(J,K) by powers of 2:"); for (int i = 0; i < 64; i++) if (hist[i]) printf(" [%llu,%llu):%llu", 1ULL << i, 2ULL << i, (unsigned long long)hist[i]); printf("\n");
    char s1[256], s2[256];
    first_coll_low(&B, xJ, s1, sizeof s1); first_coll_high(&B, xK, s2, sizeof s2);
    u128 X = (u128)xJ * xJ * xJ; printf("  worst low digit x=%llu: x^3 mod m = %llu; %s\n", (unsigned long long)xJ, (unsigned long long)(X % m), s1);
    X = (u128)xK * xK * xK; printf("  worst high digit x=%llu: x^3 mod m = %llu; %s\n", (unsigned long long)xK, (unsigned long long)(X % m), s2);
    free(g_pos); base_free(&B);
}


/* ---- per digit: the best window Lemma 1A gives with ANY displacement t (1 <= t < N), exact integers ---- */
static u64 best_window(u64 m, u64 x, u64 Nmax, u64 *tbest, u64 *Lbest, u64 *Ebest, u64 *Sbest) {
    u64 b = m + 1; u128 X = (u128)x * x * x; u64 Xm = (u64)(X % m); u64 best = UINT64_MAX;
    for (u64 t = 1; t + 3 <= Nmax; t++) {
        u64 E = gcd64((u64)((u128)t * Xm % m), m), L = m / E;
        if (3 * L + t >= best || 3 * L + t > Nmax) continue;
        u128 mod = (u128)2 * m * E; u128 tX = (u128)t * (u64)(X % mod) % mod; u64 B2m = (u64)(tX / E);
        u64 W = (u64)((u128)B2m * ((u128)m * ((t - 1) & 1) + 2) % ((u128)2 * m));
        u64 ae = W < 2 * m - W ? W : 2 * m - W;
        u64 c = (u64)((u128)(X % E) * (L % E) % E), cv = c < E - c ? c : E - c;
        if (cv == 0) continue;
        u128 lhs = (u128)b * ae * E;
        if (!(lhs < (u128)m * L * (E - cv))) continue;
        u128 den = (u128)m * L * cv; u128 Hn = (lhs + den - 1) / den;   /* need floor((S-1)^2/4) >= Hn */
        u64 s = 2; while ((u128)s * s / 4 < Hn) s++;                      /* s = S - 1 */
        u64 S = s + 1 < 3 ? 3 : s + 1;
        u128 win = (u128)S * L + t;
        if (win < best) { best = (u64)win; *tbest = t; *Lbest = L; *Ebest = E; *Sbest = S; }
    }
    return best;
}
static void perdigit(u64 b, u64 nsamp, u64 seed) {
    u64 m = b - 1, L = (b + 4) / 5, h = (L + 1) / 2, N = h - 6; base_t B; base_init(&B, b);
    xs = 0x2545F4914F6CDD1DULL ^ ((seed + 7) * 0x9E3779B97F4A7C15ULL ^ b); if (!xs) xs = 1;
    u64 ncert = 0, nfail = 0; double rmax = 0; u64 *ws = malloc(8 * nsamp);
    for (u64 i = 0; i < nsamp; i++) {
        u64 x; do x = 1 + rnd() % (m - 1); while (gcd64(x, m) != 1);
        u64 t = 0, Lb = 0, Eb = 0, Sb = 0; u64 cap = getenv("DIAG_CAP2") ? 2 * N : 8 * N; if (cap > m) cap = m; u64 w = best_window(m, x, cap, &t, &Lb, &Eb, &Sb);
        ws[i] = w; if (w <= N) ncert++; else nfail++;
        if (getenv("DIAG_VERBOSE")) printf("  x=%llu best window %llu = S %llu * Lambda %llu + t %llu, E=%llu\n", (unsigned long long)x, (unsigned long long)w, (unsigned long long)Sb, (unsigned long long)Lb, (unsigned long long)t, (unsigned long long)Eb);
        if (w <= 8 * N && (double)w / N > rmax) rmax = (double)w / N;
        if (w > N) {
            ph_t R, D; u64 Ds; lcu_init(&B, x, &R, &D, &Ds); u64 run = 0; int nu = 0;
            for (;;) { u64 dg = ph_digit(&B, R); if (B.seen[dg]) break; B.seen[dg] = 1; B.used[nu++] = (int)dg; run++; if (run >= h) break; ph_add(&B, &R, D); D.al += Ds; if (D.al >= m) D.al -= m; }
            for (int k = 0; k < nu; k++) B.seen[B.used[k]] = 0;
            printf("  FAIL x=%llu x3modm=%llu window=%s%.3fN (t=%llu E=%llu Lambda=%llu S=%llu) cube-only low run=%llu\n", (unsigned long long)x, (unsigned long long)((u128)x * x * x % m),
                   w == UINT64_MAX ? ">8N " : "", w == UINT64_MAX ? 0.0 : (double)w / N, (unsigned long long)t, (unsigned long long)Eb, (unsigned long long)Lb, (unsigned long long)Sb, (unsigned long long)run);
        }
    }
    /* quantiles of the best window */
    for (u64 i = 1; i < nsamp; i++) { u64 v = ws[i]; u64 k = i; while (k > 0 && ws[k - 1] > v) { ws[k] = ws[k - 1]; k--; } ws[k] = v; }
    printf("P b=%llu m=%llu N=%llu sampled unit digits %llu: Lemma 1A per digit (best t < 8N) certifies %llu, fails %llu; best window / N: median %.3f, p90 %.3f, p99 %.3f, max(finite) %.3f\n",
           (unsigned long long)b, (unsigned long long)m, (unsigned long long)N, (unsigned long long)nsamp, (unsigned long long)ncert, (unsigned long long)nfail,
           (double)ws[nsamp / 2] / N, (double)ws[nsamp * 9 / 10] / N, (double)ws[nsamp * 99 / 100] / N, rmax);
    free(ws); base_free(&B); fflush(stdout);
}

int main(int argc, char **argv) {
    if (argc >= 3 && !strcmp(argv[1], "scan")) { scan(argv[2]); return 0; }
    if (argc >= 5 && !strcmp(argv[1], "perdigit")) { perdigit(strtoull(argv[2], 0, 10), strtoull(argv[3], 0, 10), strtoull(argv[4], 0, 10)); return 0; }
    if (argc >= 3 && !strcmp(argv[1], "worst")) { worst(strtoull(argv[2], 0, 10)); return 0; }
    fprintf(stderr, "usage: diag scan FILE | diag worst b\n"); return 2;
}
