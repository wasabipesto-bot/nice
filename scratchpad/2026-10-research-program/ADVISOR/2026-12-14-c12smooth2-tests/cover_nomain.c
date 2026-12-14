/* cover.c -- XII-11: the reflection-progression cover check (Lemma 1A + Theorem 2, PROOF-NOTES.md) per base,
 * its soundness tests against exact ends, and the cheap exact treatment of uncertified digits.
 * Includes bridge_core.c (= XII6/bridge.c verbatim, sha256 20209ec8...) for the closed-form digits and the exact sieve.
 *
 * Modes:
 *   cover run LO HI             per base: class of m, per d-class cover result at N = h-6, uncertified count; then the
 *                               exact treatment (bridge sieve at h + exact ends) of the uncertified g<=9 digits when
 *                               their number is <= m/4.  One line per base (format in NOTES.md).
 *   cover killA LO HI EFILE     A1 + A2 of SKETCH.md against E lines "E b x J|K e" (sorted by b) in EFILE.
 *   cover stress b NSAMP        test B of SKETCH.md at base b (minimal certified window N* per class, cube-only runs).
 *   cover one b N               print the cover check of every class of base b at window N (debug).
 */
#define main bridge_main_unused
#include "bridge_core.c"
#undef main

#include <math.h>
#define INF UINT64_MAX

/* ---------------- factorisation, divisors, classes ---------------- */
typedef struct { u64 m; int np; u64 p[16]; int e[16]; int nd; u64 *dv; } fac_t;

static void factor(fac_t *F, u64 m) {
    F->m = m; F->np = 0; u64 r = m;
    for (u64 p = 2; p * p <= r; p += (p == 2 ? 1 : 2)) if (r % p == 0) { int e = 0; while (r % p == 0) { r /= p; e++; } F->p[F->np] = p; F->e[F->np++] = e; }
    if (r > 1) { F->p[F->np] = r; F->e[F->np++] = 1; }
    /* divisors, sorted */
    static u64 buf[20000]; int nd = 1; buf[0] = 1;
    for (int i = 0; i < F->np; i++) { int cur = nd; u64 pk = 1; for (int k = 1; k <= F->e[i]; k++) { pk *= F->p[i]; for (int t = 0; t < cur; t++) buf[nd++] = buf[t] * pk; } }
    for (int i = 1; i < nd; i++) { u64 v = buf[i]; int k = i - 1; while (k >= 0 && buf[k] > v) { buf[k + 1] = buf[k]; k--; } buf[k + 1] = v; }
    F->nd = nd; F->dv = buf;
}
static u64 ipow(u64 p, int e) { u64 r = 1; while (e-- > 0) r *= p; return r; }

/* class of m: 0 prime, 1 GP (m/P in 2..9), 2 2a3b, 3 R>2/3, 4 R 1/3..2/3, 5 R<1/3 */
static const char *CLS[] = { "prime", "GP", "2a3b", "R>2/3", "R13-23", "R<1/3" };
static int mclass(const fac_t *F) {
    u64 m = F->m, P = F->p[F->np - 1];
    if (F->np == 1 && F->e[0] == 1) return 0;
    if (m / P <= 9 && F->e[F->np - 1] == 1) return 1;   /* P^2 does not divide m when m/P <= 9 < P */
    int only23 = 1; for (int i = 0; i < F->np; i++) if (F->p[i] != 2 && F->p[i] != 3) only23 = 0;
    if (only23) return 2;
    long double lm = logl((long double)m), lp = logl((long double)P);
    if (3 * lp > 2 * lm) return 3;
    if (3 * lp >= lm) return 4;
    return 5;
}

/* digit classes with g <= 9: valuations e_p (capped at ceil(v/2)) at p in {2,3,7}, x coprime to the other primes */
typedef struct { u64 g, d, cnt; int ev[16]; } dcls_t;
static int classes(const fac_t *F, dcls_t *out) {
    int n = 0; int ev[16] = {0}; int idx[3] = {-1, -1, -1}; const u64 sp[3] = {2, 3, 7};
    for (int i = 0; i < F->np; i++) for (int s = 0; s < 3; s++) if (F->p[i] == sp[s]) idx[s] = i;
    int lim[3]; for (int s = 0; s < 3; s++) lim[s] = idx[s] < 0 ? 0 : (F->e[idx[s]] + 1) / 2;
    for (int e0 = 0; e0 <= lim[0]; e0++) for (int e1 = 0; e1 <= lim[1]; e1++) for (int e2 = 0; e2 <= lim[2]; e2++) {
        int es[3] = {e0, e1, e2}; u64 g = 1, d = 1; u128 cnt = 1;
        for (int i = 0; i < F->np; i++) ev[i] = 0;
        for (int s = 0; s < 3; s++) if (idx[s] >= 0) {
            int v = F->e[idx[s]], e = es[s]; u64 p = sp[s];
            g *= ipow(p, 2 * e < v ? 2 * e : v); d *= ipow(p, 3 * e < v ? 3 * e : v); ev[idx[s]] = e;
            /* residues mod p^v with valuation exactly e (e < ceil(v/2)) or >= e (e == ceil(v/2), the cap) */
            if (e == (v + 1) / 2) cnt *= ipow(p, v - e);           /* valuation >= e: p^(v-e) residues */
            else cnt *= ipow(p, v - e) - ipow(p, v - e - 1);
        }
        if (g > 9) continue;
        for (int i = 0; i < F->np; i++) { u64 p = F->p[i]; if (p == 2 || p == 3 || p == 7) continue; cnt *= ipow(p, F->e[i]) - ipow(p, F->e[i] - 1); }
        out[n].g = g; out[n].d = d; out[n].cnt = (u64)cnt; memcpy(out[n].ev, ev, sizeof ev); n++;
    }
    return n;
}

/* ---------------- the cover check (Theorem 2 with Lemma 1A) ---------------- */
typedef struct { u64 a, D, M, r, u; unsigned mask; } cand_t;
static u64 g_steps;
static int g_refine = 1;
static int g_notreat = 0;
static int g_compact = 0;  /* COVER_COMPACT: one short line per base: b cls status unc tot steps tc_us tt_us uncert-classes [long digits] */  /* COVER_NOTREAT: skip the exact treatment (status SMALL instead of TREAT/LONG) */   /* 1: gamma >= u/r with u from the cube-residue exclusion (16); 0: generic gamma >= 1/r (15) */

static u64 powmod(u64 a, u64 e, u64 n) { u128 r = 1 % n, x = a % n; while (e) { if (e & 1) r = r * x % n; x = x * x % n; e >>= 1; } return (u64)r; }
/* is c (a unit mod r) the cube of a unit mod r?  r | m, primes from F */
static int is_unit_cube(const fac_t *F, u64 c, u64 r) {
    for (int i = 0; i < F->np; i++) {
        u64 p = F->p[i]; if (r % p) continue;
        u64 pk = 1; int k = 0; while (r % (pk * p) == 0) { pk *= p; k++; }
        if (p == 2) continue;                                   /* unit group a 2-group: cubing bijective */
        if (p == 3) { if (k == 1) continue; if (powmod(c, 2 * ipow(3, k - 2), pk) != 1) return 0; continue; }
        if (p % 3 == 2) continue;                               /* 3 does not divide phi(p^k) */
        if (powmod(c, ipow(p, k - 1) * (p - 1) / 3, pk) != 1) return 0;
    }
    return 1;
}
/* lower bound u on the numerator of gamma = ||Y M / a|| = ||Y M' / r|| over the class d (PROOF-NOTES.md, (16)) */
static u64 umin(const fac_t *F, u64 d, u64 M, u64 a, u64 r) {
    if (!g_refine || gcd64(r, d) != 1 || r <= 2) return 1;
    u64 Mp = M / gcd64(a, M);                                   /* M' coprime to r */
    u64 c0 = (u64)((u128)(d % r) * inv64(Mp % r, r) % r);      /* x^3 == u d M'^{-1} (mod r) */
    for (u64 u = 1; 2 * u <= r && u <= 64; u++) {
        if (gcd64(u, r) != 1) continue;
        if (is_unit_cube(F, (u64)((u128)u * c0 % r), r)) return u;
    }
    u64 U = 64; if (2 * (U + 1) > r) U = r / 2;                 /* all u <= U excluded */
    return U + 1 <= r / 2 ? U + 1 : r / 2;
}

/* returns J >= 1 on pass, 0 on fail */
static u64 cover_par(const fac_t *F, u64 d, u64 N, int par) {
    u64 m = F->m, b = m + 1, n = m / d;
    static cand_t C[20000]; int nc = 0;
    for (int i = 0; i < F->nd; i++) {
        u64 a = F->dv[i];
        if (a < 2 || n % a || (a & 1) != (u64)par) continue;
        u64 D = d * a, M = m / D;
        if (a + 3 * M > N) continue;                        /* S >= 3 impossible even at j = 1 */
        u64 r = a / gcd64(a, M); if (r == 1) continue;
        unsigned mask = 0; for (int k = 0; k < F->np; k++) if (M % F->p[k] == 0) mask |= 1u << k;
        C[nc].a = a; C[nc].D = D; C[nc].M = M; C[nc].r = r; C[nc].mask = mask; C[nc].u = umin(F, d, M, a, r); nc++;
    }
    if (!nc) return 0;
    u64 runmax = 0;
    for (u64 j = 1;; j++) {
        unsigned jm = 0; for (int k = 0; k < F->np; k++) if (j % F->p[k] == 0) jm |= 1u << k;
        u64 need = INF;
        for (int i = 0; i < nc; i++) {
            g_steps++;
            const cand_t *c = &C[i];
            if (c->mask & jm) continue;
            if (c->a * j + 3 * c->M > N) continue;
            u64 S = (N - c->a * j) / c->M; u128 H = (u128)(S - 1) * (S - 1) / 4;
            /* floor(b max(4DHu, 2Dr)/(mHu)) = max(floor(4bD/m), floor(2bDr/(mHu))) (floor is monotone) */
            u128 q1 = (u128)4 * b * c->D / m, q2 = (u128)2 * b * c->D * c->r / ((u128)m * H * c->u);
            u128 q = q1 > q2 ? q1 : q2;
            if (q < need) need = (u64)q;
        }
        if (need == INF) return 0;
        if (need > runmax) runmax = need;
        if (runmax <= j) return j;
    }
}
/* certified iff some parity passes; *Jp = J, *par = parity used */
static int cover_d(const fac_t *F, u64 d, u64 N, u64 *Jp, int *parp) {
    for (int par = 0; par < 2; par++) { u64 J = cover_par(F, d, N, par); if (J) { *Jp = J; *parp = par; return 1; } }
    return 0;
}

/* ---------------- digits of a class ---------------- */
static int digit_class(const fac_t *F, u64 x, const dcls_t *K, int nk) {   /* index of class or -1 (g > 9) */
    int ev[16];
    for (int i = 0; i < F->np; i++) {
        u64 p = F->p[i]; int v = F->e[i], e = 0; u64 y = x;
        while (e < (v + 1) / 2 && y % p == 0) { y /= p; e++; }
        if (e > 0 && p != 2 && p != 3 && p != 7) return -1;
        ev[i] = e;
    }
    for (int c = 0; c < nk; c++) { int ok = 1; for (int i = 0; i < F->np; i++) if (K[c].ev[i] != ev[i]) { ok = 0; break; } if (ok) return c; }
    return -1;
}

/* ---------------- mode run ---------------- */
static double now_cpu(void) { struct timespec t; clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &t); return t.tv_sec + 1e-9 * t.tv_nsec; }

static void run_base(u64 b) {
    if (b % 5 == 1) return;
    u64 m = b - 1, L = (b + 4) / 5, h = (L + 1) / 2, N = h - 6;
    double t0 = now_cpu();
    fac_t F; factor(&F, m); int cl = mclass(&F);
    dcls_t K[64]; int nk = classes(&F, K);
    g_steps = 0;
    int cert[64]; u64 unc = 0, tot = 0, ncert = 0; char det[1024]; int dl = 0; det[0] = 0;
    for (int c = 0; c < nk; c++) {
        u64 J = 0; int par = 0;
        cert[c] = cover_d(&F, K[c].d, N, &J, &par);
        tot += K[c].cnt;
        if (cert[c]) ncert++; else unc += K[c].cnt;
        if (dl < 900) dl += snprintf(det + dl, sizeof det - dl, " %llu/%llu:%s", (unsigned long long)K[c].g, (unsigned long long)K[c].d,
                                     cert[c] ? (par ? "E" : "O") : "-");
        if (cert[c] && dl < 900) dl += snprintf(det + dl, sizeof det - dl, "%llu", (unsigned long long)J);
    }
    double t1 = now_cpu();
    /* exact treatment */
    const char *st; u64 nlong = 0; double t2 = t1; char lng[512]; int ll = 0; lng[0] = 0;
    if (unc == 0) st = "CERT";
    else if (unc * 4 > m) st = "WEAK";
    else if (g_notreat) st = "SMALL";
    else {
        base_t B; base_init(&B, b);
        for (u64 x = 1; x < m; x++) {
            int c = digit_class(&F, x, K, nk);
            if (c < 0 || cert[c]) continue;
            if (sieve_low(&B, x, h)) { u64 e = J_exact(&B, x); if (e >= h) { nlong++; if (ll < 400) ll += snprintf(lng + ll, sizeof lng - ll, " %lluJ%llu", (unsigned long long)x, (unsigned long long)e); } }
            if (sieve_high(&B, x, h)) { u64 e = K_exact(&B, x); if (e >= h) { nlong++; if (ll < 400) ll += snprintf(lng + ll, sizeof lng - ll, " %lluK%llu", (unsigned long long)x, (unsigned long long)e); } }
        }
        base_free(&B);
        t2 = now_cpu();
        st = nlong ? "LONG" : "TREAT";
    }
    if (g_compact) {
        char ucl[512]; int ul = 0; ucl[0] = 0;
        for (int c = 0; c < nk; c++) if (!cert[c] && ul < 480) ul += snprintf(ucl + ul, sizeof ucl - ul, "%s%llu/%llu", ul ? "," : "", (unsigned long long)K[c].g, (unsigned long long)K[c].d);
        printf("%llu %d %c %llu %llu %llu %.0f %.0f %s%s\n", (unsigned long long)b, cl, st[0], (unsigned long long)unc, (unsigned long long)tot,
               (unsigned long long)g_steps, (t1 - t0) * 1e6, (t2 - t1) * 1e6, ul ? ucl : "-", lng);
        return;
    }
    printf("B %llu %s %s P=%llu np=%d nd=%d cls=%d cert=%llu unc=%llu/%llu steps=%llu tc=%.5f tt=%.5f%s%s%s\n",
           (unsigned long long)b, CLS[cl], st, (unsigned long long)F.p[F.np - 1], F.np, F.nd, nk, (unsigned long long)ncert,
           (unsigned long long)unc, (unsigned long long)tot, (unsigned long long)g_steps, t1 - t0, t2 - t1, det, nlong ? " long:" : "", lng);
}

/* ---------------- mode killA ---------------- */
static void killA(u64 lo, u64 hi, const char *efile) {
    FILE *f = fopen(efile, "r"); if (!f) { perror(efile); exit(2); }
    char line[256]; u64 eb = 0, ex = 0, ee = 0; char es = 0; int have = 0;
    u64 nb = 0, ncertb = 0, nEline = 0, nE9 = 0, nA1 = 0, nA2 = 0, nA2cert = 0, viol = 0, certdig = 0;
    for (u64 b = lo; b < hi; b++) {
        if (b % 5 == 1) continue;
        nb++;
        u64 m = b - 1, L = (b + 4) / 5, h = (L + 1) / 2, N = h - 6;
        fac_t F; factor(&F, m); dcls_t K[64]; int nk = classes(&F, K);
        int cert[64]; int all = 1;
        for (int c = 0; c < nk; c++) { u64 J; int par; cert[c] = cover_d(&F, K[c].d, N, &J, &par); if (cert[c]) certdig += K[c].cnt; else all = 0; }
        ncertb += all;
        /* E lines of this base */
        for (;;) {
            if (!have) {
                if (!fgets(line, sizeof line, f)) break;
                unsigned long long B_, X_, E_; char S_;
                if (sscanf(line, "E %llu %llu %c %llu", &B_, &X_, &S_, &E_) != 4) continue;
                eb = B_; ex = X_; es = S_; ee = E_; have = 1;
            }
            if (eb < b) { have = 0; continue; }
            if (eb > b) break;
            have = 0; nEline++;
            int c = digit_class(&F, ex, K, nk);
            if (c < 0) continue;            /* g > 9 */
            nE9++;
            nA1++;
            if (ee >= h && cert[c]) { viol++; printf("VIOLATION-A1 b=%llu x=%llu %c=%llu h=%llu class g=%llu d=%llu\n", (unsigned long long)b, (unsigned long long)ex, es, (unsigned long long)ee, (unsigned long long)h, (unsigned long long)K[c].g, (unsigned long long)K[c].d); }
            u64 N2 = es == 'J' ? ee : (ee >= 6 ? ee - 6 : 0);
            if (N2 < 4) continue;
            nA2++;
            u64 J; int par;
            if (cover_d(&F, K[c].d, N2, &J, &par)) { nA2cert++; viol++; printf("VIOLATION-A2 b=%llu x=%llu %c=%llu N=%llu class g=%llu d=%llu J=%llu par=%d\n", (unsigned long long)b, (unsigned long long)ex, es, (unsigned long long)ee, (unsigned long long)N2, (unsigned long long)K[c].g, (unsigned long long)K[c].d, (unsigned long long)J, par); }
        }
    }
    printf("killA %llu..%llu: bases %llu, all-certified bases %llu, certified g<=9 digits %llu, E lines read %llu (g<=9: %llu), A1 checks %llu, A2 checks %llu, violations %llu\n",
           (unsigned long long)lo, (unsigned long long)hi, (unsigned long long)nb, (unsigned long long)ncertb, (unsigned long long)certdig, (unsigned long long)nEline, (unsigned long long)nE9,
           (unsigned long long)nA1, (unsigned long long)nA2, (unsigned long long)viol);
    fclose(f);
}

/* ---------------- mode stress ---------------- */
static u64 xs = 0x9E3779B97F4A7C15ULL;
static u64 rnd(void) { xs ^= xs << 13; xs ^= xs >> 7; xs ^= xs << 17; return xs; }

static void stress(u64 b, u64 nsamp) {
    u64 m = b - 1, L = (b + 4) / 5, h = (L + 1) / 2;
    fac_t F; factor(&F, m); dcls_t K[64]; int nk = classes(&F, K);
    base_t B; base_init(&B, b);

    int *last = malloc(sizeof(int) * (b + 1)); for (u64 i = 0; i <= b; i++) last[i] = -1;
    u64 totdig = 0, viol = 0;
    for (int c = 0; c < nk; c++) {
        /* minimal certified N in [4, h-6] by bisection (pass is monotone in N) */
        u64 J, lo = 4, hi = h - 6; int par;
        if (!cover_d(&F, K[c].d, hi, &J, &par)) { printf("S b=%llu class g=%llu d=%llu not certified at h-6\n", (unsigned long long)b, (unsigned long long)K[c].g, (unsigned long long)K[c].d); continue; }
        while (lo < hi) { u64 mid = (lo + hi) / 2; if (cover_d(&F, K[c].d, mid, &J, &par)) hi = mid; else lo = mid + 1; }
        u64 Ns = lo; cover_d(&F, K[c].d, Ns, &J, &par);
        /* all digits of the class: cube-only runs from k = -1 down and from k = 0 up */
        u64 nd = 0, maxlo = 0, maxhi = 0, maxwin = 0, nwin = 0;
        for (u64 x = 1; x < m; x++) {
            if (digit_class(&F, x, K, nk) != c) continue;
            nd++;
            for (int side = 0; side < 2; side++) {
                ph_t R, D; u64 Ds;
                if (side == 0) lcu_init(&B, x, &R, &D, &Ds); else hcu_init(&B, x, &R, &D, &Ds);
                u64 run = 0; int nu = 0;
                for (;;) {
                    u64 dg = ph_digit(&B, R);
                    if (B.seen[dg]) break;
                    B.seen[dg] = 1; B.used[nu++] = (int)dg; run++;
                    if (run >= Ns) break;
                    ph_add(&B, &R, D); D.al += Ds; if (D.al >= m) D.al -= m;
                }
                for (int i = 0; i < nu; i++) B.seen[B.used[i]] = 0;
                if (side == 0 && run > maxlo) maxlo = run;
                if (side == 1 && run > maxhi) maxhi = run;
                if (run >= Ns) { viol++; printf("VIOLATION-B b=%llu x=%llu side=%s run>=%llu N*=%llu\n", (unsigned long long)b, (unsigned long long)x, side ? "high" : "low", (unsigned long long)run, (unsigned long long)Ns); }
            }
        }
        /* sampled digits: longest distinct window over 4 N* positions on each side */
        for (u64 s = 0; s < nsamp && nd; s++) {
            u64 x; do x = 1 + rnd() % (m - 1); while (digit_class(&F, x, K, nk) != c);
            nwin++;
            for (int side = 0; side < 2; side++) {
                ph_t R, D; u64 Ds;
                if (side == 0) lcu_init(&B, x, &R, &D, &Ds); else hcu_init(&B, x, &R, &D, &Ds);
                u64 W = 4 * Ns, start = 0, best = 0; static int *hist; static u64 hcap;
                if (hcap < W) { hcap = W; hist = realloc(hist, sizeof(int) * W); }
                for (u64 k = 0; k < W; k++) {
                    u64 dg = ph_digit(&B, R); hist[k] = (int)dg;
                    if (last[dg] >= (int)start) start = last[dg] + 1;
                    last[dg] = (int)k;
                    if (k + 1 - start > best) best = k + 1 - start;
                    ph_add(&B, &R, D); D.al += Ds; if (D.al >= m) D.al -= m;
                }
                for (u64 k = 0; k < W; k++) last[hist[k]] = -1;
                if (best > maxwin) maxwin = best;
                if (best >= Ns) { viol++; printf("VIOLATION-Bwin b=%llu x=%llu side=%s window=%llu N*=%llu\n", (unsigned long long)b, (unsigned long long)x, side ? "high" : "low", (unsigned long long)best, (unsigned long long)Ns); }
            }
        }
        totdig += nd;
        printf("S b=%llu class g=%llu d=%llu digits=%llu N*=%llu (h-6=%llu) J=%llu par=%d maxrun low=%llu high=%llu; %llu sampled digits, max window in 4N*: %llu\n",
               (unsigned long long)b, (unsigned long long)K[c].g, (unsigned long long)K[c].d, (unsigned long long)nd, (unsigned long long)Ns, (unsigned long long)(h - 6),
               (unsigned long long)J, par, (unsigned long long)maxlo, (unsigned long long)maxhi, (unsigned long long)nwin, (unsigned long long)maxwin);
    }
    printf("STRESS b=%llu digits %llu violations %llu\n", (unsigned long long)b, (unsigned long long)totdig, (unsigned long long)viol);
    free(last); base_free(&B);
}


/* ---------------- mode lemma: direct instances of Lemma 1A ---------------- */
/* cube digit at any integer position k (PROOF-NOTES.md (N)): R = X (1 + k m + C(k,2) m^2) mod m^3, digit floor(b R / m^3).
 * Computed with base-m digits of X and of T = 1 + k m + C(k,2) m^2 (m < 2^24). */
static u64 cdig(u64 m, u64 x, i64 k) {
    u64 X0, X1, X2; { u128 X = (u128)x * x * x; X0 = (u64)(X % m); X = X / m; X1 = (u64)(X % m); X2 = (u64)((X / m) % m); }
    i128 kk = k, c2 = kk * (kk - 1) / 2;
    i128 mm = (i128)m;
    i128 m2 = mm * mm; u128 m3_ = (u128)m * m * m;
    u128 T = ((u128)1 + (u128)((kk % m2 + m2) % m2) * m + (u128)((c2 % mm + mm) % mm) * m * m) % m3_;
    u64 T0 = (u64)(T % m), T1 = (u64)((T / m) % m), T2 = (u64)(T / ((u128)m * m));
    /* R = X0 T0 + (X0 T1 + X1 T0) m + (X0 T2 + X1 T1 + X2 T0) m^2 mod m^3 */
    u128 r0 = (u128)X0 * T0, r1 = (u128)X0 * T1 + (u128)X1 * T0, r2 = (u128)X0 * T2 + (u128)X1 * T1 + (u128)X2 * T0;
    u128 c = r0 / m; r0 %= m; r1 += c; c = r1 / m; r1 %= m; r2 = (r2 + c) % m;
    u128 R = r0 + (u128)r1 * m + (u128)r2 * m * m, m3 = (u128)m * m * m;
    return (u64)((u128)(m + 1) * R / m3);
}

static u64 g_lbest; static double g_lratio;
static void lemma(u64 b, u64 ntr) {
    u64 m = b - 1; fac_t F; factor(&F, m);
    u64 tried = 0, ok = 0, fail = 0, ctl = 0, ctlnoc = 0, zc = 0;
    /* self-check of cdig against the bridge closed forms at k in [-300, 300) */
    { base_t B; base_init(&B, b); u64 bad = 0;
      for (int s = 0; s < 20; s++) { u64 x = 1 + rnd() % (m - 1); ph_t R, D; u64 Ds;
        lcu_init(&B, x, &R, &D, &Ds); for (i64 k = -1; k >= -300; k--) { if (ph_digit(&B, R) != cdig(m, x, k)) bad++; ph_add(&B, &R, D); D.al += Ds; if (D.al >= m) D.al -= m; }
        hcu_init(&B, x, &R, &D, &Ds); for (i64 k = 0; k < 300; k++) { if (ph_digit(&B, R) != cdig(m, x, k)) bad++; ph_add(&B, &R, D); D.al += Ds; if (D.al >= m) D.al -= m; } }
      base_free(&B); if (bad) { printf("CDIG-MISMATCH b=%llu %llu\n", (unsigned long long)b, (unsigned long long)bad); return; } }
    for (u64 tr = 0; tr < ntr; tr++) {
        u64 x = 1 + rnd() % (m - 1);
        u128 Xf = (u128)x * x * x; u64 Xm = (u64)(Xf % m), d = gcd64(Xm, m), n = m / d;
        /* t: half the time structured (a | n, best Dirichlet j), half random */
        u64 t;
        if (tr & 1) { t = 1 + rnd() % (m / 4); }
        else {
            u64 a; int guard = 0; do { a = F.dv[rnd() % F.nd]; } while ((a < 2 || n % a) && ++guard < 50);
            if (a < 2 || n % a) continue;
            u64 M = n / a, Y2 = (u64)((Xf / d) % (2 * m));     /* Y mod 2m */
            /* alpha = Y/m + Y(a-1)/2 : 2m alpha = 2Y + m Y (a-1) mod 2m */
            u64 best = UINT64_MAX, bj = 0, jmax = 1 + rnd() % 4000;
            for (u64 j = 1; j <= jmax; j++) {
                if (gcd64(j, M) != 1) continue;
                u64 v = (u64)(((u128)j * ((2 * (u128)Y2 + (u128)m * Y2 * ((a - 1) % 2)) % (2 * m))) % (2 * m));
                u64 dist = v < 2 * m - v ? v : 2 * m - v;
                if (dist < best) { best = dist; bj = j; }
            }
            if (!bj) continue;
            t = a * bj;
        }
        /* Lemma 1A data, exact */
        u64 tXm = (u64)((u128)(t % m) * Xm % m), E = gcd64(tXm, m), L = m / E;   /* E = gcd(tX, m) */
        u128 q2 = (u128)2 * m * L;
        /* B = tX/E mod 2mL: tX mod (2mL E) then / E */
        u128 modE = (u128)E * q2;
        u128 tX;
        { /* tX mod modE (modE < 2^72), product by 16-bit chunks of t */
          u128 acc = 0, xx = Xf % modE; u64 tt = t; u128 pw = xx;
          while (tt) { acc = (acc + (u128)(tt & 0xFFFF) * pw) % modE; pw = (pw << 16) % modE; tt >>= 16; }
          tX = acc; }
        u128 Bm = tX / E;                                                           /* B mod 2mL */
        u128 W = (Bm * (((u128)m * ((t - 1) % (2 * L)) + 2) % q2)) % q2;          /* 2m w mod 2mL */
        u128 A = (W + m) / (2 * m);                                                 /* nearest integer to w (mod L) */
        i128 e = (i128)W - (i128)(2 * m) * (i128)A;                                 /* 2m eps */
        u64 ae = (u64)(e < 0 ? -e : e);
        u64 XL = (u64)((Xf % E) * (L % E) % E), cv = XL < E - XL ? XL : E - XL;    /* gamma = cv / E */
        if (cv == 0) { zc++; continue; }
        /* rho = b ae / (2 m L); need 2 rho < 1 - gamma: b ae E < m L (E - cv) */
        if (!((u128)b * ae * E < (u128)m * L * (E - cv))) continue;
        /* smallest S >= 3 with 2 rho <= H_S gamma: b ae E <= m L H cv  (non-strict suffices in the proof) */
        u64 S = 3; for (;; S++) { u64 H = (S - 1) * (S - 1) / 4; if ((u128)b * ae * E <= (u128)m * L * H * cv) break; if (S > 100000) break; }
        if (S > 100000) continue;
        if (S * L + t > (u64)1 << 40) continue;
        /* class: B k0 + A == 0 (mod L) */
        u64 Bl = (u64)(Bm % L), Al = (u64)(A % L);
        u64 k0 = L == 1 ? 0 : (u64)((u128)((L - Al) % L) * inv64(Bl, L) % L);
        i64 shift = (i64)(rnd() % 2000) - 1000;
        i64 K0 = (i64)k0 + shift * (i64)L;
        tried++;
        /* scan W consecutive class members: the longest run of consecutive non-colliding pairs must be < S */
        u64 Wn = 50 * S < 2000 ? 2000 : 50 * S, run = 0, best = 0;
        if (Wn > 200000) Wn = 200000;
        for (u64 i = 0; i < Wn; i++) {
            i64 k = K0 + (i64)(i * L);
            if (cdig(m, x, k) == cdig(m, x, k + (i64)t)) run = 0; else { run++; if (run > best) best = run; }
        }
        if (best < S) ok++; else { fail++; printf("LEMMA-FAIL b=%llu x=%llu t=%llu E=%llu L=%llu S=%llu k0=%lld ae=%llu cv=%llu run=%llu\n", (unsigned long long)b, (unsigned long long)x, (unsigned long long)t, (unsigned long long)E, (unsigned long long)L, (unsigned long long)S, (long long)K0, (unsigned long long)ae, (unsigned long long)cv, (unsigned long long)best); }
        ctl++; if (best + 1 >= S) ctlnoc++;       /* tight: a run of S-1 non-colliding pairs occurred */
        if (best >= 1) zc += 0;
        if (best > g_lbest) g_lbest = best;
        if ((double)best / S > g_lratio) g_lratio = (double)best / S;
    }
    printf("LEMMA b=%llu trials %llu instances %llu collisions %llu failures %llu zero-curvature skipped %llu; tight (a run of S-1 non-colliding pairs seen) %llu of %llu; longest run %llu, max run/S %.3f\n",
           (unsigned long long)b, (unsigned long long)ntr, (unsigned long long)tried, (unsigned long long)ok, (unsigned long long)fail, (unsigned long long)zc, (unsigned long long)ctlnoc, (unsigned long long)ctl, (unsigned long long)g_lbest, g_lratio);
}

/* ---------------- mode sample: random bases in [LO, HI), cover only ---------------- */
static void sample(u64 lo, u64 hi, u64 cnt, u64 seed) {
    xs ^= seed * 0x9E3779B97F4A7C15ULL; g_notreat = 1;
    for (u64 i = 0; i < cnt; ) { u64 b = lo + rnd() % (hi - lo); if (b % 5 == 1) continue; run_base(b); fflush(stdout); i++; }
}

static void one(u64 b, u64 N) {
    u64 m = b - 1; fac_t F; factor(&F, m); dcls_t K[64]; int nk = classes(&F, K);
    printf("b=%llu m=%llu cls=%s primes:", (unsigned long long)b, (unsigned long long)m, CLS[mclass(&F)]);
    for (int i = 0; i < F.np; i++) printf(" %llu^%d", (unsigned long long)F.p[i], F.e[i]);
    printf(" divisors=%d N=%llu\n", F.nd, (unsigned long long)N);
    for (int c = 0; c < nk; c++) {
        for (int par = 0; par < 2; par++) { g_steps = 0; u64 J = cover_par(&F, K[c].d, N, par);
            printf("  class g=%llu d=%llu digits=%llu parity=%s: %s J=%llu steps=%llu\n", (unsigned long long)K[c].g, (unsigned long long)K[c].d, (unsigned long long)K[c].cnt, par ? "odd" : "even", J ? "PASS" : "fail", (unsigned long long)J, (unsigned long long)g_steps); }
    }
}

static int cover_main(int argc, char **argv) {
    if (argc < 3) { fprintf(stderr, "usage: see header\n"); return 2; }
    if (getenv("COVER_GENERIC")) g_refine = 0;
    if (getenv("COVER_NOTREAT")) g_notreat = 1;
    if (getenv("COVER_COMPACT")) g_compact = 1;
#define AR(i) strtoull(argv[i], 0, 10)
    if (!strcmp(argv[1], "run") && argc >= 4) { for (u64 b = AR(2); b < AR(3); b++) { run_base(b); fflush(stdout); } printf("DONE %llu %llu\n", (unsigned long long)AR(2), (unsigned long long)AR(3)); return 0; }
    if (!strcmp(argv[1], "killA") && argc >= 5) { killA(AR(2), AR(3), argv[4]); return 0; }
    if (!strcmp(argv[1], "stress") && argc >= 4) { stress(AR(2), AR(3)); return 0; }
    if (!strcmp(argv[1], "lemma") && argc >= 4) { lemma(AR(2), AR(3)); return 0; }
    if (!strcmp(argv[1], "sample") && argc >= 6) { sample(AR(2), AR(3), AR(4), AR(5)); return 0; }
    if (!strcmp(argv[1], "one") && argc >= 4) { one(AR(2), AR(3)); return 0; }
    return 2;
}
