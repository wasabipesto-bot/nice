/* cov2.c -- turn-1 proposals of the c12smooth2 dialogue on top of the XII-11 cover check (cover_nomain.c = XII11/cover.c
 * with main renamed).  For a class d and parity pi, with N the window:
 *   R_j = max over admissible a (gcd(j,M)=1, r>1, S=floor((N-aj)/M)>=3) of (m/b) * min(1/(4D), H u_a/(2 D r)),
 *   stored as Q_j = H u / max(4 D H u, 2 D r) so that R_j = (m/b) Q_j  (0 if no admissible a).
 * Tests (each certifies the class; proofs in the answer, checked in the log):
 *   T0 rectangle (= Theorem 2, must agree with cover_par): some J with R_j > 1/(J+1) for all j <= J.
 *   T1 rectangle + determinant-one neighbour (Prop. 5 with the conservative prefix-minimum form (15)).
 *   T2 diamond (Prop. 3): some integer A with A^2 R_j > 2 (A - j) for all 1 <= j < A.
 *   T3 diamond + neighbour (section 1.3).
 * Modes:
 *   cov2 scan FILE          per base listed: per class the four results, per base closed by T0 / T1 / T2 / T3 / any.
 *   cov2 one b N            per class and parity, all four with J or A (debug, regression examples).
 *   cov2 killA LO HI EFILE  soundness against exact long ends (as cover killA, A1 + A2) for the union of T1-T3.
 *   cov2 stress b NSAMP     newly certified classes: minimal window by bisection, cube-only runs of every class digit.
 */
#include "cover_nomain.c"

static u64 *Qn_; static u128 *Qd_; static u64 qcap;   /* Q_j = Qn/Qd, j = 1..jmax */
static unsigned char *nb_;
static u64 g_m, g_b;
static int g_pair = 0;   /* turn 3 (a): fold paired-curvature radii (35)-(37) into Q for the unit class */

/* build Q table; returns jmax (0: no admissible a at any j) */
static u64 build_Q(const fac_t *F, u64 d, u64 N, int par) {
    u64 m = F->m, n = m / d;
    static cand_t C[20000]; int nc = 0; u64 jmax = 0;
    for (int i = 0; i < F->nd; i++) {
        u64 a = F->dv[i];
        if (a < 2 || n % a || (a & 1) != (u64)par) continue;
        u64 D = d * a, M = m / D;
        if (a + 3 * M > N) continue;
        u64 r = a / gcd64(a, M); if (r == 1) continue;
        unsigned mask = 0; for (int k = 0; k < F->np; k++) if (M % F->p[k] == 0) mask |= 1u << k;
        C[nc].a = a; C[nc].D = D; C[nc].M = M; C[nc].r = r; C[nc].mask = mask; C[nc].u = umin(F, d, M, a, r); nc++;
        u64 jm = (N - 3 * M) / a; if (jm > jmax) jmax = jm;
    }
    if (!nc) return 0;
    if (jmax + 2 > qcap) { qcap = jmax + 2; Qn_ = realloc(Qn_, 8 * qcap); Qd_ = realloc(Qd_, 16 * qcap); nb_ = realloc(nb_, qcap); }
    for (u64 j = 1; j <= jmax; j++) {
        unsigned jm = 0; for (int k = 0; k < F->np; k++) if (j % F->p[k] == 0) jm |= 1u << k;
        u64 bn = 0; u128 bd = 1;
        for (int i = 0; i < nc; i++) {
            const cand_t *c = &C[i];
            if (c->mask & jm) continue;
            if (c->a * j + 3 * c->M > N) continue;
            u64 S = (N - c->a * j) / c->M; u64 H = (S - 1) * (S - 1) / 4;
            u64 Hu = H * c->u; u128 t1 = (u128)4 * c->D * Hu, t2 = (u128)2 * c->D * c->r; u128 den = t1 > t2 ? t1 : t2;
            if ((u128)Hu * bd > (u128)bn * den) { bn = Hu; bd = den; }    /* Hu/den > bn/bd */
        }
        Qn_[j] = bn; Qd_[j] = bd;
    }
    if (g_pair && d == 1) {
        /* per candidate: w = M / gcd(a, M); minv[key] over v with z = v w^{-1} mod r a unit cube, key = dist_{g0}(z) */
        static u64 mv1[20000], mv2[20000];
        for (int x = 0; x < nc; x++) for (int y = x + 1; y < nc; y++) {
            const cand_t *A = &C[x], *Bc = &C[y];
            if (A->a > 5000 || Bc->a > 5000) continue;
            u64 g0 = gcd64(A->r, Bc->r); if (g0 == 1) continue;
            u64 nk = g0 / 2 + 1;
            for (int t = 0; t < 2; t++) {
                const cand_t *c = t ? Bc : A; u64 *mv = t ? mv2 : mv1;
                for (u64 q = 0; q < nk; q++) mv[q] = 0;
                u64 w = c->M / gcd64(c->a, c->M), wi = inv64(w % c->r, c->r);
                for (u64 v = 1; 2 * v <= c->r; v++) {
                    if (gcd64(v, c->r) != 1) continue;
                    u64 z = (u64)((u128)v * wi % c->r);
                    if (!is_unit_cube(F, z, c->r)) continue;
                    u64 zg = z % g0, key = zg < g0 - zg ? zg : g0 - zg;
                    if (!mv[key]) mv[key] = v;
                }
            }
            /* frontier (unpruned is fine: min over a superset of max(...) only decreases P? no -- use all joined pairs, which is exact) */
            static u64 fv1[20000], fv2[20000]; int nf = 0;
            for (u64 q = 0; q < nk; q++) if (mv1[q] && mv2[q]) { fv1[nf] = mv1[q]; fv2[nf] = mv2[q]; nf++; }
            if (!nf) continue;
            for (u64 j = 1; j <= jmax; j++) {
                unsigned jm = 0; for (int k = 0; k < F->np; k++) if (j % F->p[k] == 0) jm |= 1u << k;
                if ((A->mask & jm) || (Bc->mask & jm)) continue;
                if (A->a * j + 3 * A->M > N || Bc->a * j + 3 * Bc->M > N) continue;
                u64 S1 = (N - A->a * j) / A->M, H1 = (S1 - 1) * (S1 - 1) / 4, S2 = (N - Bc->a * j) / Bc->M, H2 = (S2 - 1) * (S2 - 1) / 4;
                /* P = min over joined pairs of max(F1(v1), F2(v2)), F(v) = Hv / max(4 D H v, 2 D r) */
                u64 Pn = 0; u128 Pd = 1; int have = 0;
                for (int f = 0; f < nf; f++) {
                    u64 n1 = H1 * fv1[f]; u128 t1 = (u128)4 * A->D * n1, t2 = (u128)2 * A->D * A->r; u128 d1 = t1 > t2 ? t1 : t2;
                    u64 n2 = H2 * fv2[f]; u128 s1 = (u128)4 * Bc->D * n2, s2 = (u128)2 * Bc->D * Bc->r; u128 d2 = s1 > s2 ? s1 : s2;
                    u64 mn; u128 md; if ((u128)n1 * d2 >= (u128)n2 * d1) { mn = n1; md = d1; } else { mn = n2; md = d2; }
                    if (!have || (u128)mn * Pd < (u128)Pn * md) { Pn = mn; Pd = md; have = 1; }
                }
                if (have && (u128)Pn * Qd_[j] > (u128)Qn_[j] * Pd) { Qn_[j] = Pn; Qd_[j] = Pd; }
            }
        }
    }
    return jmax;
}
/* R_j > 1/q  <=>  m Qn q > b Qd */
static inline int R_gt_inv(u64 j, u64 q) { return (u128)g_m * Qn_[j] * q > (u128)g_b * Qd_[j]; }

/* neighbour flags (15): nb[j] = 1 iff j >= 2 and min over i < j with gcd(gcd(i,m), j) = 1 of R_i > 1/j */
static void build_nb(const fac_t *F, u64 jmax) {
    static u64 Tn[20000]; static u128 Td[20000]; static int used[20000]; int nu = 0;
    static int seen_init = 0; static unsigned char isset[20000];
    if (!seen_init) { memset(isset, 0, sizeof isset); seen_init = 1; }
    nb_[1] = 0;
    for (u64 j = 1; j <= jmax; j++) {
        if (j >= 2) {
            int ok = 1, any = 0;
            for (int k = 0; k < nu && ok; k++) {
                u64 c = F->dv[used[k]]; if (gcd64(c, j) != 1) continue;
                any = 1;
                if (!((u128)g_m * Tn[used[k]] * j > (u128)g_b * Td[used[k]])) ok = 0;
            }
            nb_[j] = ok && any;
        }
        /* add i = j to T_{gcd(j, m)} */
        u64 c = gcd64(j, F->m); int lo = 0, hi = F->nd - 1; while (lo < hi) { int mid = (lo + hi) / 2; if (F->dv[mid] < c) lo = mid + 1; else hi = mid; }
        if (!isset[lo]) { isset[lo] = 1; used[nu++] = lo; Tn[lo] = Qn_[j]; Td[lo] = Qd_[j]; }
        else if ((u128)Qn_[j] * Td[lo] < (u128)Tn[lo] * Qd_[j]) { Tn[lo] = Qn_[j]; Td[lo] = Qd_[j]; }
    }
    for (int k = 0; k < nu; k++) isset[used[k]] = 0;
}
/* rectangle (T0 if usenb = 0, T1 if 1); returns J or 0 */
static u64 t_rect(u64 jmax, int usenb) {
    int have = 0; u64 mn = 0; u128 md = 1;
    for (u64 J = 1; J <= jmax; J++) {
        if (!(usenb && nb_[J])) {
            if (!have || (u128)Qn_[J] * md < (u128)mn * Qd_[J]) { mn = Qn_[J]; md = Qd_[J]; have = 1; }
        }
        if (!have) return J;                      /* every j <= J rescued (cannot happen: j = 1 is never rescued) */
        if ((u128)g_m * mn * (J + 1) > (u128)g_b * md) return J;
    }
    return 0;
}
/* diamond (T2 if usenb = 0, T3 if 1): geometric grid of A in [2, jmax+1]; returns A or 0 */
static u64 t_diam(u64 jmax, int usenb) {
    u64 lastA = 0;
    for (double x = 2; ; x *= 1.01) {
        u64 A = (u64)x; if (A <= lastA) continue; if (A > jmax + 1) A = jmax + 1; lastA = A;
        int ok = 1;
        for (u64 j = 1; j < A && ok; j++) {
            if (usenb && nb_[j]) continue;
            /* A^2 R_j > 2 (A - j):  A^2 m Qn > 2 (A - j) b Qd */
            if (!((u128)A * A * g_m * Qn_[j] > (u128)2 * (A - j) * g_b * Qd_[j])) ok = 0;
        }
        if (ok) return A;
        if (A == jmax + 1) break;
    }
    return 0;
}
/* res[t] for t = 0..3: J/A (0 = fail) for this class and parity */
static void tests(const fac_t *F, u64 d, u64 N, int par, u64 res[4]) {
    g_m = F->m; g_b = F->m + 1;
    u64 jmax = build_Q(F, d, N, par);
    for (int t = 0; t < 4; t++) res[t] = 0;
    if (!jmax) return;
    build_nb(F, jmax);
    res[0] = t_rect(jmax, 0); res[1] = t_rect(jmax, 1); res[2] = t_diam(jmax, 0); res[3] = t_diam(jmax, 1);
}
/* class certified by test t (either parity): bitmask over t */
static unsigned cls_cert(const fac_t *F, u64 d, u64 N) {
    unsigned mk = 0; u64 r[4];
    for (int par = 0; par < 2; par++) { tests(F, d, N, par, r); for (int t = 0; t < 4; t++) if (r[t]) mk |= 1u << t; }
    return mk;
}

static long g_t0mismatch;
static void scan2(const char *fn) {
    FILE *f = fopen(fn, "r"); if (!f) { perror(fn); exit(2); }
    unsigned long long bb;
    while (fscanf(f, "%llu", &bb) == 1) {
        u64 b = bb; if (b % 5 == 1) continue;
        u64 m = b - 1, L = (b + 4) / 5, h = (L + 1) / 2, N = h - 6;
        fac_t F; factor(&F, m); int cl = mclass(&F); dcls_t K[64]; int nk = classes(&F, K);
        unsigned all = 15; char det[1024]; int dl = 0; det[0] = 0; unsigned mks[64];
        double t0 = now_cpu();
        for (int c = 0; c < nk; c++) {
            unsigned mk = cls_cert(&F, K[c].d, N); mks[c] = mk;
            u64 J; int par; int old = cover_d(&F, K[c].d, N, &J, &par);
            if (old != (int)(mk & 1)) { g_t0mismatch++; printf("T0MISMATCH b=%llu d=%llu\n", (unsigned long long)b, (unsigned long long)K[c].d); }
            all &= mk;
            if (dl < 900) dl += snprintf(det + dl, sizeof det - dl, " %llu/%llu:%c%c%c%c", (unsigned long long)K[c].g, (unsigned long long)K[c].d,
                                         mk & 1 ? 'R' : '-', mk & 2 ? 'N' : '-', mk & 4 ? 'D' : '-', mk & 8 ? 'B' : '-');
        }
        /* any = every class certified by at least one test */
        int any = 1;
        for (int c = 0; c < nk && any; c++) if (!mks[c]) any = 0;
        printf("C %llu %s T0=%d T1=%d T2=%d T3=%d any=%d us=%.0f%s\n", (unsigned long long)b, CLS[cl], !!(all & 1), !!(all & 2), !!(all & 4), !!(all & 8), any, (now_cpu() - t0) * 1e6, det);
        fflush(stdout);
    }
    printf("DONE T0 mismatches %ld\n", g_t0mismatch);
    fclose(f);
}

static void one2(u64 b, u64 N) {
    u64 m = b - 1; fac_t F; factor(&F, m); dcls_t K[64]; int nk = classes(&F, K);
    if (!N) { u64 L = (b + 4) / 5, h = (L + 1) / 2; N = h - 6; }
    printf("b=%llu m=%llu N=%llu primes:", (unsigned long long)b, (unsigned long long)m, (unsigned long long)N);
    for (int i = 0; i < F.np; i++) printf(" %llu^%d", (unsigned long long)F.p[i], F.e[i]);
    printf("\n");
    for (int c = 0; c < nk; c++) for (int par = 0; par < 2; par++) {
        u64 r[4]; tests(&F, K[c].d, N, par, r);
        printf("  class g=%llu d=%llu %s: rect J=%llu  rect+nb J=%llu  diamond A=%llu  diamond+nb A=%llu\n", (unsigned long long)K[c].g, (unsigned long long)K[c].d, par ? "odd " : "even",
               (unsigned long long)r[0], (unsigned long long)r[1], (unsigned long long)r[2], (unsigned long long)r[3]);
    }
}

static void killA2(u64 lo, u64 hi, const char *efile) {
    FILE *f = fopen(efile, "r"); if (!f) { perror(efile); exit(2); }
    char line[256]; u64 eb = 0, ex = 0, ee = 0; char es = 0; int have = 0;
    u64 nb = 0, nE = 0, nA2 = 0, viol = 0, newcert = 0, certb = 0;
    for (u64 b = lo; b < hi; b++) {
        if (b % 5 == 1) continue;
        nb++;
        u64 m = b - 1, L = (b + 4) / 5, h = (L + 1) / 2, N = h - 6;
        fac_t F; factor(&F, m); dcls_t K[64]; int nk = classes(&F, K);
        unsigned mk[64]; int all = 1;
        for (int c = 0; c < nk; c++) { mk[c] = cls_cert(&F, K[c].d, N); if (mk[c] & 14) { if (!(mk[c] & 1)) newcert++; } if (!(mk[c] & 15)) all = 0; }
        certb += all;
        for (;;) {
            if (!have) {
                if (!fgets(line, sizeof line, f)) break;
                unsigned long long B_, X_, E_; char S_;
                if (sscanf(line, "E %llu %llu %c %llu", &B_, &X_, &S_, &E_) != 4) continue;
                eb = B_; ex = X_; es = S_; ee = E_; have = 1;
            }
            if (eb < b) { have = 0; continue; }
            if (eb > b) break;
            have = 0;
            int c = digit_class(&F, ex, K, nk);
            if (c < 0) continue;
            nE++;
            if (ee >= h && (mk[c] & 14)) { viol++; printf("VIOLATION-A1 b=%llu x=%llu %c=%llu tests=%x\n", (unsigned long long)b, (unsigned long long)ex, es, (unsigned long long)ee, mk[c]); }
            u64 N2 = es == 'J' ? ee : (ee >= 6 ? ee - 6 : 0);
            if (N2 < 4) continue;
            nA2++;
            unsigned m2 = cls_cert(&F, K[c].d, N2);
            if (m2 & 14) { viol++; printf("VIOLATION-A2 b=%llu x=%llu %c=%llu N=%llu tests=%x\n", (unsigned long long)b, (unsigned long long)ex, es, (unsigned long long)ee, (unsigned long long)N2, m2); }
        }
    }
    printf("killA2 %llu..%llu: bases %llu, bases closed by some test %llu, classes certified by T1-T3 but not T0 %llu, E lines g<=9 %llu, A2 checks %llu, violations %llu\n",
           (unsigned long long)lo, (unsigned long long)hi, (unsigned long long)nb, (unsigned long long)certb, (unsigned long long)newcert, (unsigned long long)nE, (unsigned long long)nA2, (unsigned long long)viol);
    fclose(f);
}

/* stress: for every class certified by T1-T3 but not by T0 at h-6: minimal window N* (bisection on the union), then the
 * cube-only runs of every digit of the class from k = -1 down and k = 0 up must stay < N*. */
static void stress2(u64 b, u64 nsamp) {
    u64 m = b - 1, L = (b + 4) / 5, h = (L + 1) / 2;
    fac_t F; factor(&F, m); dcls_t K[64]; int nk = classes(&F, K);
    base_t B; base_init(&B, b); u64 viol = 0, tot = 0;
    (void)nsamp;
    for (int c = 0; c < nk; c++) {
        unsigned mk = cls_cert(&F, K[c].d, h - 6);
        if (!(mk & 14) || (mk & 1)) continue;
        u64 lo = 4, hi = h - 6;
        while (lo < hi) { u64 mid = (lo + hi) / 2; if (cls_cert(&F, K[c].d, mid) & 14) hi = mid; else lo = mid + 1; }
        u64 Ns = lo; unsigned mks = cls_cert(&F, K[c].d, Ns);
        if (!(mks & 14)) { printf("S b=%llu d=%llu: not monotone, skip\n", (unsigned long long)b, (unsigned long long)K[c].d); continue; }
        u64 nd = 0, maxlo = 0, maxhi = 0;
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
                if (run >= Ns) { viol++; printf("VIOLATION-S b=%llu x=%llu side=%d N*=%llu\n", (unsigned long long)b, (unsigned long long)x, side, (unsigned long long)Ns); }
            }
        }
        tot += nd;
        printf("S b=%llu class g=%llu d=%llu digits=%llu N*=%llu (h-6=%llu) tests@N*=%x maxrun low=%llu high=%llu\n", (unsigned long long)b, (unsigned long long)K[c].g, (unsigned long long)K[c].d,
               (unsigned long long)nd, (unsigned long long)Ns, (unsigned long long)(h - 6), mks, (unsigned long long)maxlo, (unsigned long long)maxhi);
    }
    printf("STRESS2 b=%llu digits %llu violations %llu\n", (unsigned long long)b, (unsigned long long)tot, (unsigned long long)viol);
    base_free(&B);
}


/* why: for the unit class and each parity, after T1 fails: the first j with R_j = 0 that the neighbour does not rescue,
 * and the smallest i < j coprime to j with R_i <= 1/j (the neighbour's obstruction). */
static void why(const char *fn) {
    FILE *f = fopen(fn, "r"); unsigned long long bb;
    while (fscanf(f, "%llu", &bb) == 1) {
        u64 b = bb, m = b - 1, L = (b + 4) / 5, h = (L + 1) / 2, N = h - 6;
        fac_t F; factor(&F, m); g_m = m; g_b = b;
        printf("W %llu", (unsigned long long)b);
        for (int par = 0; par < 2; par++) {
            u64 jmax = build_Q(&F, 1, N, par);
            if (!jmax) { printf(" | par%d: no a", par); continue; }
            build_nb(&F, jmax);
            u64 z = 0, nz = 0, nresc = 0;
            for (u64 j = 1; j <= jmax; j++) if (Qn_[j] == 0) { nz++; if (nb_[j]) nresc++; else if (!z) z = j; }
            printf(" | par%d jmax=%llu zeroR=%llu rescued=%llu first_unrescued_zero_j=%llu", par, (unsigned long long)jmax, (unsigned long long)nz, (unsigned long long)nresc, (unsigned long long)z);
            if (z >= 2) {
                for (u64 i = 1; i < z; i++) if (gcd64(i, z) == 1 && !R_gt_inv(i, z)) {
                    printf(" obstructing_i=%llu (gcd(i,m)=%llu, R_i %s)", (unsigned long long)i, (unsigned long long)gcd64(i, m), Qn_[i] ? ">0" : "=0"); break; }
                printf(" gcd(j,m)=%llu", (unsigned long long)gcd64(z, m));
            }
        }
        printf("\n"); fflush(stdout);
    }
}


/* direct: for each class certified at h-6 by T1-T3 and not by T0, and each parity whose T1-T3 passes: every digit x of the
 * class must have some j <= jmax with ||j alpha_pi|| < R_j (the number-theoretic conclusion of Prop. 3 / Prop. 5). */
static void direct(u64 b) {
    u64 m = b - 1, L = (b + 4) / 5, h = (L + 1) / 2, N = h - 6;
    fac_t F; factor(&F, m); dcls_t K[64]; int nk = classes(&F, K); g_m = m; g_b = b;
    u64 tot = 0, bad = 0;
    for (int c = 0; c < nk; c++) {
        for (int par = 0; par < 2; par++) {
            u64 r[4]; tests(&F, K[c].d, N, par, r);
            if (r[0] || !(r[1] || r[2] || r[3])) continue;
            u64 jmax = build_Q(&F, K[c].d, N, par); build_nb(&F, jmax);
            u64 nd = 0, nbad = 0, worstj = 0;
            for (u64 x = 1; x < m; x++) {
                if (digit_class(&F, x, K, nk) != c) continue;
                nd++;
                u128 X = (u128)x * x * x; u64 d = K[c].d; u64 Y2 = (u64)((X / d) % (2 * m));
                u64 A2 = (u64)((2 * (u128)Y2 + (par == 0 ? (u128)m * Y2 : 0)) % (2 * m));
                int ok = 0; u64 j;
                for (j = 1; j <= jmax; j++) {
                    if (!Qn_[j]) continue;
                    u64 v = (u64)((u128)j * A2 % (2 * m)); u64 dist = v < 2 * m - v ? v : 2 * m - v;
                    if ((u128)dist * b * Qd_[j] < (u128)2 * m * m * Qn_[j]) { ok = 1; break; }
                }
                if (!ok) { nbad++; if (nbad <= 3) printf("  NOJ b=%llu x=%llu class d=%llu par=%d\n", (unsigned long long)b, (unsigned long long)x, (unsigned long long)d, par); }
                else if (j > worstj) worstj = j;
            }
            tot += nd; bad += nbad;
            printf("D b=%llu class g=%llu d=%llu par=%d tests J/A=%llu/%llu/%llu digits=%llu without_j=%llu max_j_used=%llu\n", (unsigned long long)b, (unsigned long long)K[c].g, (unsigned long long)K[c].d, par,
                   (unsigned long long)r[1], (unsigned long long)r[2], (unsigned long long)r[3], (unsigned long long)nd, (unsigned long long)nbad, (unsigned long long)worstj);
        }
    }
    printf("DIRECT b=%llu digits %llu without %llu\n", (unsigned long long)b, (unsigned long long)tot, (unsigned long long)bad);
}


/* T4 (turn 2, Lemma 7 + error grid (28)-(29)), unit class only, alpha = y/m with y a unit (odd parity, or even parity
 * with 4 | m).  For a primitive Dirichlet approximant j alpha = p + delta, 0 < delta <= 1/(J+1) (sign of alpha normalised),
 * delta = f s / m with f = gcd(j, m), gcd(s, m/f) = 1, and i s == m/f (mod j/f) where i p == -1 (mod j), 1 <= i < j.
 * Every k == i (mod j), 0 < |k| <= jmax, has ||k alpha|| <= |1 - k delta| / j, so the digit is served if
 * |1 - k delta| < j R_|k| for one such k (or delta < R_j directly).
 * thr(j) = the least grid delta >= R_j (and <= 1/(j+1)) that is not served (INF if none).  Pass at J iff
 * 1/(J+1) < thr(j) for all j <= J.  Returns J or 0. */
static int served(u64 j, u64 i, u64 fs, u64 jmax) {   /* some k == i mod j, 0 < |k| <= jmax: |m - k fs| b Qd_k < j m^2 Qn_k */
    i64 lmin = -(((i64)jmax + (i64)i) / (i64)j), lmax = ((i64)jmax - (i64)i) / (i64)j;   /* all k = i + l j in [-jmax, jmax] */
    for (i64 l = lmin; l <= lmax; l++) {
        i64 k = (i64)i + l * (i64)j; u64 ak = (u64)(k < 0 ? -k : k);
        if (k == 0 || ak > jmax || !Qn_[ak]) continue;
        i128 diff = (i128)g_m - (i128)k * (i128)fs; u128 ad = (u128)(diff < 0 ? -diff : diff);
        if (ad * g_b * Qd_[ak] < (u128)j * g_m * g_m * Qn_[ak]) return 1;
    }
    return 0;
}
static u64 g_t4work; static u64 g_fj, g_fs, g_fi;
static u64 t_ext(const fac_t *F, u64 jmax) {
    u64 m = g_m; u64 minthr = UINT64_MAX;    /* thresholds as numerators over m: delta = fs/m */
    for (u64 J = 1; J <= jmax; J++) {
        u64 j = J, thr = UINT64_MAX;
        /* direct for all J >= j iff R_j > 1/(j+1) */
        if (!R_gt_inv(j, j + 1)) {
            u64 f = gcd64(j, m), jf = j / f, mf = m / f;
            /* s_lo: least s with f s b Qd >= m^2 Qn (delta >= R_j);  s_hi: f s (j+1) <= m */
            u64 slo; { u128 num = (u128)m * m * Qn_[j], den = (u128)f * g_b * Qd_[j]; slo = (u64)((num + den - 1) / den); if (slo < 1) slo = 1; }
            u64 shi = m / (f * (j + 1));
            for (u64 s = slo; s <= shi && thr == UINT64_MAX; s++) {
                if (gcd64(s, mf) != 1) continue;
                if (j == 1) { thr = f * s; break; }
                u64 i0 = jf == 1 ? 0 : (u64)((u128)(mf % jf) * inv64(s % jf, jf) % jf);
                for (u64 i = i0 ? i0 : jf; i < j; i += jf) {
                    if (gcd64(i, j) != 1) continue;
                    g_t4work++;
                    if (!served(j, i, f * s, jmax)) { thr = f * s; g_fj = j; g_fs = s; g_fi = i; break; }
                }
            }
        }
        if (getenv("COV2_J") && J <= strtoull(getenv("COV2_J"), 0, 10) && thr != UINT64_MAX && (u128)thr * (strtoull(getenv("COV2_J"), 0, 10) + 1) <= m)
            printf("  at J=%s: j=%llu (gcd(j,m)=%llu, R_j=1/%.1f) unserved delta=fs/m=1/%.1f i=%llu\n", getenv("COV2_J"), (unsigned long long)j, (unsigned long long)gcd64(j, m), Qn_[j] ? (double)g_b * Qd_[j] / ((double)m * Qn_[j]) : -1.0, (double)m / thr, (unsigned long long)g_fi);
        if (thr < minthr) minthr = thr;
        if (getenv("COV2_WHY4") && J == jmax) printf("  T4 fail: binding j=%llu f=%llu s=%llu i=%llu thr=fs/m=1/%.1f\n", (unsigned long long)g_fj, (unsigned long long)gcd64(g_fj, m), (unsigned long long)g_fs, (unsigned long long)g_fi, minthr ? (double)m / minthr : 0.0);
        if (minthr == UINT64_MAX || (u128)minthr * (J + 1) > m) {
            /* 1/(J+1) < minthr/m */
            return J;
        }
    }
    return 0;
}
static u64 unit_t4(const fac_t *F, u64 N, int *parp) {
    for (int par = 1; par >= 0; par--) {
        if (par == 0 && F->m % 4) continue;
        if (getenv("COV2_PAR") && par != atoi(getenv("COV2_PAR"))) continue;
        g_m = F->m; g_b = F->m + 1;
        u64 jmax = build_Q(F, 1, N, par); if (!jmax) continue;
        u64 J = t_ext(F, jmax); if (J) { *parp = par; return J; }
    }
    return 0;
}
static void scan4(const char *fn) {
    FILE *f = fopen(fn, "r"); unsigned long long bb;
    while (fscanf(f, "%llu", &bb) == 1) {
        u64 b = bb; if (b % 5 == 1) continue;
        u64 m = b - 1, L = (b + 4) / 5, h = (L + 1) / 2, N = h - 6;
        fac_t F; factor(&F, m); int cl = mclass(&F); dcls_t K[64]; int nk = classes(&F, K);
        if (cl < 3) continue;
        double t0 = now_cpu(); g_t4work = 0;
        int oldall = 1, newall = 1, unit_old = 0, unit_new = 0; int par = -1; u64 J4 = 0;
        for (int c = 0; c < nk; c++) {
            unsigned mk = cls_cert(&F, K[c].d, N);
            if (!(mk & 1)) oldall = 0;
            int ok = mk != 0;
            if (K[c].d == 1) { unit_old = ok; if (!ok) { J4 = unit_t4(&F, N, &par); ok = J4 != 0; } unit_new = ok; }
            if (!ok) newall = 0;
        }
        printf("E %llu %s m%%4=%llu old=%d T0-3unit=%d unit_with_T4=%d J4=%llu par=%d closed_T0=%d closed_T0-4=%d work=%llu us=%.0f\n", (unsigned long long)b, CLS[cl], (unsigned long long)(m % 4),
               oldall, unit_old, unit_new, (unsigned long long)J4, par, oldall, newall, (unsigned long long)g_t4work, (now_cpu() - t0) * 1e6);
        fflush(stdout);
    }
}


/* direct1 b par: every unit digit must have some k <= jmax with ||k alpha_par|| < R_k (the conclusion T4 claims). */
static void direct1(u64 b, int par) {
    u64 m = b - 1, L = (b + 4) / 5, h = (L + 1) / 2, N = h - 6; fac_t F; factor(&F, m); g_m = m; g_b = b;
    u64 jmax = build_Q(&F, 1, N, par); u64 nd = 0, bad = 0, kmaxused = 0;
    for (u64 x = 1; x < m; x++) {
        if (gcd64(x, m) != 1) continue;
        nd++;
        u128 X = (u128)x * x * x; u64 Y2 = (u64)(X % (2 * m));
        u64 A2 = (u64)((2 * (u128)Y2 + (par == 0 ? (u128)m * Y2 : 0)) % (2 * m));
        int ok = 0; u64 k;
        for (k = 1; k <= jmax; k++) {
            if (!Qn_[k]) continue;
            u64 v = (u64)((u128)k * A2 % (2 * m)); u64 dist = v < 2 * m - v ? v : 2 * m - v;
            if ((u128)dist * b * Qd_[k] < (u128)2 * m * m * Qn_[k]) { ok = 1; break; }
        }
        if (!ok) { bad++; if (bad <= 5) printf("  NOK x=%llu\n", (unsigned long long)x); } else if (k > kmaxused) kmaxused = k;
    }
    printf("DIRECT1 b=%llu par=%d jmax=%llu unit digits %llu without k %llu, largest k used %llu\n", (unsigned long long)b, par, (unsigned long long)jmax, (unsigned long long)nd, (unsigned long long)bad, (unsigned long long)kmaxused);
}


static void direct2(u64 b, int par) {
    u64 m = b - 1, L = (b + 4) / 5, h = (L + 1) / 2, N = h - 6; fac_t F; factor(&F, m); u64 n = m;
    static cand_t C[2000]; int nc = 0; u64 jmax = 0;
    for (int i = 0; i < F.nd; i++) { u64 a = F.dv[i]; if (a < 2 || (a & 1) != (u64)par) continue; u64 M = m / a; if (a + 3 * M > N) continue; u64 r = a / gcd64(a, M); if (r == 1) continue;
        unsigned mask = 0; for (int k = 0; k < F.np; k++) if (M % F.p[k] == 0) mask |= 1u << k; C[nc].a = a; C[nc].D = a; C[nc].M = M; C[nc].r = r; C[nc].mask = mask; nc++; u64 jm = (N - 3 * M) / a; if (jm > jmax) jmax = jm; }
    (void)n; u64 nd = 0, bad = 0; u64 vv[2000];
    for (u64 x = 1; x < m; x++) {
        if (gcd64(x, m) != 1) continue;
        nd++;
        u128 X = (u128)x * x * x; u64 Y2 = (u64)(X % (2 * m)); u64 A2 = (u64)((2 * (u128)Y2 + (par == 0 ? (u128)m * Y2 : 0)) % (2 * m));
        for (int i = 0; i < nc; i++) { u64 w = C[i].M / gcd64(C[i].a, C[i].M); u64 z = (u64)(X % C[i].r * (w % C[i].r) % C[i].r); vv[i] = z < C[i].r - z ? z : C[i].r - z; }
        int ok = 0;
        for (u64 k = 1; k <= jmax && !ok; k++) {
            u64 v2 = (u64)((u128)k * A2 % (2 * m)); u64 dist = v2 < 2 * m - v2 ? v2 : 2 * m - v2;
            unsigned km = 0; for (int q = 0; q < F.np; q++) if (k % F.p[q] == 0) km |= 1u << q;
            for (int i = 0; i < nc && !ok; i++) {
                if ((C[i].mask & km) || C[i].a * k + 3 * C[i].M > N || !vv[i]) continue;
                u64 S = (N - C[i].a * k) / C[i].M, H = (S - 1) * (S - 1) / 4; u64 Hv = H * vv[i];
                u128 t1 = (u128)4 * C[i].a * Hv, t2 = (u128)2 * C[i].a * C[i].r; u128 den = t1 > t2 ? t1 : t2;
                /* ||k alpha|| = dist/(2m) < (m/b) Hv/den */
                if ((u128)dist * b * den < (u128)2 * m * m * Hv) ok = 1;
            }
        }
        if (!ok) { bad++; if (bad <= 3) printf("  NOK x=%llu\n", (unsigned long long)x); }
    }
    printf("DIRECT2 b=%llu par=%d unit digits %llu without a per-digit Theorem-2 witness %llu\n", (unsigned long long)b, par, (unsigned long long)nd, (unsigned long long)bad);
}

int main(int argc, char **argv) {
    if (getenv("COV2_PAIR")) g_pair = 1;
    if (argc >= 3 && !strcmp(argv[1], "scan")) { scan2(argv[2]); return 0; }
    if (argc >= 4 && !strcmp(argv[1], "direct2")) { direct2(strtoull(argv[2], 0, 10), atoi(argv[3])); return 0; }
    if (argc >= 4 && !strcmp(argv[1], "direct1")) { direct1(strtoull(argv[2], 0, 10), atoi(argv[3])); return 0; }
    if (argc >= 3 && !strcmp(argv[1], "scan4")) { scan4(argv[2]); return 0; }
    if (argc >= 3 && !strcmp(argv[1], "direct")) { direct(strtoull(argv[2], 0, 10)); return 0; }
    if (argc >= 3 && !strcmp(argv[1], "why")) { why(argv[2]); return 0; }
    if (argc >= 3 && !strcmp(argv[1], "one")) { one2(strtoull(argv[2], 0, 10), argc > 3 ? strtoull(argv[3], 0, 10) : 0); return 0; }
    if (argc >= 5 && !strcmp(argv[1], "killA")) { killA2(strtoull(argv[2], 0, 10), strtoull(argv[3], 0, 10), argv[4]); return 0; }
    if (argc >= 4 && !strcmp(argv[1], "stress")) { stress2(strtoull(argv[2], 0, 10), strtoull(argv[3], 0, 10)); return 0; }
    fprintf(stderr, "usage: see header\n"); return 2;
}
