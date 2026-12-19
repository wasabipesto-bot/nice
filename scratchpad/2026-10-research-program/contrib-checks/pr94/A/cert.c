/* PR 94 §3: referee A's own exact certificate (written from the mathematics of §2, not from verify.cpp).
 *
 * For a row (h, Z, a, N0 mod D h^2, eps) and a shift n (multiple of step = gcd(u, h)), and for every
 * m in [M, 10^9 - 1], find k (window: 2..E-5 high, -E..-1 low) and i in {0,1} with, j = j_i:
 *    1/b < z < 1 - 1/b,  0 < z + t < 1,  7/m <= {R j/m} <= 1/10 - 7/m              ((1) of PROOF.md)
 * using the exact real expressions (my derivation, see CHECK-A.md):
 *    z  = frac( V/h^3 + delta ),  delta = a1 lam + a2 lam^2 + Z^3 lam^3,
 *         a1 = Z^3 C + 3Dak/h + 3Za^2/h^2 + eps D,  a2 = Z^3 k + 3Da/h
 *    t_i = tau - i + sigma,  tau = (P mod h^2)/h^2,  sigma = ((Z^3 k - eps D) + 3Da/h) lam + Z^3 lam^2
 *    {R j_i/m} = frac( (Y_i/h^3 + corr)/D + n/h ),  corr = (Z^3 C + 3Dak/h + 3Za^2/h^2 - 2 eps Z a/h - tau + i) lam
 * Real numbers are carried as integer intervals at scale 2^80 with outward rounding; lam = 1/m over an
 * interval of m is bounded by floor(2^80/m2), ceil(2^80/m1).  Everything else is exact integer arithmetic.
 *
 * usage: cert all P NPROC      (certify rows with index % NPROC == P)
 *        cert enum             (enumeration only: counts)
 *        cert one h Z a N eps  (one real (m = hN, x = Z + aN); prints the witness for the control)
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef __int128 i128;
typedef long long ll;
#define MLO 16000000LL
#define MHI 999999999LL
static const i128 ONE = ((i128)1) << 80;

static i128 fdiv(i128 a, i128 b) { i128 q = a / b; if ((a % b) != 0 && a < 0) q--; return q; } /* b > 0 */
static i128 cdiv(i128 a, i128 b) { return -fdiv(-a, b); }
static ll md(ll a, ll b) { ll r = a % b; return r < 0 ? r + b : r; }
static ll gcdl(ll a, ll b) { if (a < 0) a = -a; if (b < 0) b = -b; while (b) { ll t = a % b; a = b; b = t; } return a; }
static ll invmod(ll x, ll h) { /* gcd(x,h)=1, h>=1 */
    if (h == 1) return 0;
    ll r0 = h, r1 = md(x, h), s0 = 0, s1 = 1;
    while (r1) { ll q = r0 / r1, t = r0 - q * r1; r0 = r1; r1 = t; t = s0 - q * s1; s0 = s1; s1 = t; }
    if (r0 != 1) { fprintf(stderr, "no inverse\n"); exit(2); }
    return md(s0, h);
}

typedef struct { i128 lo, hi; } Iv;
/* num/den * L, den > 0, L = [lo,hi] with lo >= 0 */
static Iv term(i128 num, i128 den, Iv L) {
    Iv r;
    if (num >= 0) { r.lo = fdiv(num * L.lo, den); r.hi = cdiv(num * L.hi, den); }
    else { r.lo = fdiv(num * L.hi, den); r.hi = cdiv(num * L.lo, den); }
    return r;
}
static Iv add(Iv a, Iv b) { Iv r = { a.lo + b.lo, a.hi + b.hi }; return r; }
static Iv frac_exact(i128 num, i128 den) { Iv r = { fdiv(num * ONE, den), cdiv(num * ONE, den) }; return r; }

typedef struct {
    ll h, Z, a, N0, eps, D, h2, h3, Dh, Dh2, Dh3, Z3;
    ll c, psi, e, Xm, u, step;
} Row;

/* returns 0 on success; sets u, step */
static void row_init(Row *r, ll h, ll Z, ll a, ll N0, ll eps) {
    r->h = h; r->Z = Z; r->a = a; r->N0 = N0; r->eps = eps;
    r->D = Z * Z; r->h2 = h * h; r->h3 = h * h * h; r->Dh = r->D * h; r->Dh2 = r->D * r->h2; r->Dh3 = r->D * r->h3;
    r->Z3 = Z * Z * Z;
    ll c = 2 * Z * a + a * a * N0;                 /* exact, < 1e10 */
    ll psi = 3 * Z * a * a + a * a * a * N0;       /* < 2e12 */
    ll e = 3 * r->D * a + N0 * psi;                /* < 3e17 */
    ll x = Z + a * N0;
    r->c = md(c, r->Dh3); r->psi = md(psi, r->Dh3); r->e = md(e, r->Dh3);
    ll xm = md(x, r->Dh);
    r->Xm = (ll)((i128)xm * xm % r->Dh * xm % r->Dh);
    /* u mod Dh: D | 1 + u N and Dh | c + u x^2 (x^2 = D + cN exactly) */
    ll u0 = 0;
    if (r->D > 1) { for (u0 = 0; u0 < r->D; u0++) if (md(1 + u0 * N0, r->D) == 0) break; if (u0 == r->D) { fprintf(stderr, "u0\n"); exit(2); } }
    ll x2 = x * x;                                 /* exact, |x| < 2e7 */
    if (x2 != r->D + c * N0) { fprintf(stderr, "x2\n"); exit(2); }
    ll x2D = md(x2, r->Dh * r->D);                 /* x^2 mod D^2 h */
    ll num = md(c + u0 * x2D, r->D * r->Dh);
    if (num % r->D) { fprintf(stderr, "u num\n"); exit(2); }
    ll q0 = num / r->D;                           /* (c + u0 x^2)/D mod h */
    ll v = md(-md(q0, h) * invmod(md(x2D, h), h), h);
    r->u = u0 + r->D * v;
    /* independent assertions */
    if (md(1 + r->u * md(N0, r->D), r->D) != 0) { fprintf(stderr, "assert1\n"); exit(2); }
    if ((c + (i128)r->u * x2) % r->Dh != 0) { fprintf(stderr, "assert2\n"); exit(2); }
    r->step = gcdl(r->u, h);
}

static ll cnt_nodes = 0, cnt_try = 0, maxdepth = 0, maxk_ref = 0, unresolved = 0;

/* Evaluate one k for lam-interval L1 (lam), L2, L3.  On success of the z and t tests returns 1 and the
 * address base interval (before + n/h, before mod 1) in *A.  */
static int eval_k(const Row *r, ll k, Iv L1, Iv L2, Iv L3, Iv *A, int *iout) {
    ll h = r->h, D = r->D, Z = r->Z, a = r->a, eps = r->eps, h2 = r->h2, h3 = r->h3, Dh3 = r->Dh3, Dh = r->Dh, Z3 = r->Z3;
    i128 C = (i128)k * (k - 1) / 2;
    ll P = md((ll)(((i128)h * r->e % Dh3 * k + r->psi - (i128)eps * r->c * h) % Dh3), Dh3);
    ll taun = P % h2, fl = P / h2;               /* fl = floor(P/h^2) mod Dh */
    ll V = md((ll)(((i128)h2 * (r->e % Dh) % Dh3 * (C % Dh3) + (i128)h * r->psi % Dh3 * md(k, Dh3) + (i128)a * a * a + (i128)eps * r->c * h2) % Dh3), Dh3);
    /* delta */
    i128 A1 = (i128)Z3 * C * h2 + (i128)3 * D * a * k * h + 3 * Z * a * a + (i128)eps * D * h2;
    i128 A2 = (i128)Z3 * k * h + 3 * D * a;
    Iv del = add(add(term(A1, h2, L1), term(A2, h, L2)), term(Z3, 1, L3));
    Iv zr = add(frac_exact(V % h3, h3), del);
    i128 q = fdiv(zr.lo, ONE);
    if (fdiv(zr.hi, ONE) != q) return 0;
    Iv z = { zr.lo - q * ONE, zr.hi - q * ONE };
    if (!(z.lo > L1.hi && z.hi < ONE - L1.hi)) return 0;      /* 1/b < 1/m1 <= L1.hi */
    /* sigma */
    i128 S1 = (i128)(Z3 * k - eps * D) * h + 3 * D * a;
    Iv sig = add(term(S1, h, L1), term(Z3, 1, L2));
    Iv tau = frac_exact(taun, h2);
    int i;
    for (i = 0; i <= 1; i++) {
        i128 slo = z.lo + tau.lo - i * ONE + sig.lo, shi = z.hi + tau.hi - i * ONE + sig.hi;
        if (slo > 0 && shi < ONE) break;
    }
    if (i == 2) return 0;
    /* address: Y_i = V - eps(c h^2 + a^2 h) + u j_i h^2 mod Dh^3, j_i = X C + fl + i mod Dh */
    ll ji = md((ll)(((i128)r->Xm * md((ll)(C % Dh), Dh) + fl + i) % Dh), Dh);
    ll Y = md((ll)(((i128)V - (i128)eps * (((i128)r->c * h2 + (i128)a * a * h) % Dh3) + (i128)r->u * ji % Dh3 * h2) % Dh3), Dh3);
    /* corr = (Z^3 C + 3Dak/h + 3Za^2/h^2 - 2 eps Z a/h - tau + i) lam, over h^2 */
    i128 Cn = (i128)Z3 * C * h2 + (i128)3 * D * a * k * h + 3 * Z * a * a - (i128)2 * eps * Z * a * h - taun + (i128)i * h2;
    Iv corr = term(Cn, h2, L1);
    Iv base = frac_exact(Y, Dh3);                 /* Y/(D h^3) */
    Iv cd = { fdiv(corr.lo, D), cdiv(corr.hi, D) };
    *A = add(base, cd);
    *iout = i;
    return 1;
}

/* lam intervals for m in [m1, m2] */
static void lam(ll m1, ll m2, Iv *L1, Iv *L2, Iv *L3) {
    L1->lo = ONE / m2; L1->hi = cdiv(ONE, m1);
    L2->lo = fdiv(L1->lo * L1->lo, ONE); L2->hi = cdiv(L1->hi * L1->hi, ONE);
    L3->lo = fdiv(L2->lo * L1->lo, ONE); L3->hi = cdiv(L2->hi * L1->hi, ONE);
}

/* n' range such that frac(A + n'/h) in [7 lam, .1 - 7 lam] for all of A's interval */
static int nrange(const Row *r, Iv A, Iv L1, ll *n1, ll *n2) {
    i128 lo7 = 7 * L1.hi, up = ONE / 10 - 7 * L1.hi;
    if (A.hi - A.lo > up - lo7) return 0;
    i128 f = fdiv(A.lo, ONE) * ONE;               /* shift A to [0,1) at lo end */
    i128 Alo = A.lo - f, Ahi = A.hi - f;
    *n1 = (ll)cdiv((i128)r->h * (lo7 - Alo), ONE);
    *n2 = (ll)fdiv((i128)r->h * (up - Ahi), ONE);
    return *n1 <= *n2;
}

static ll klist[2000]; static int nk = 0;
static void build_klist(void) {
    for (ll j = 1; j <= 400; j++) klist[nk++] = j;
    for (ll j = 461; j <= 39000; j += 61) klist[nk++] = j;
}

/* one shift n on [m1, m2] */
static ll cnt_members = 0, cnt_member_ext = 0, maxk_member = 0;
/* the members of a group: m = h (N0 + D h^2 l), l >= 0, u a^3 l = n (mod h) */
static int member_params(const Row *r, ll n, i128 *m0, i128 *per) {
    ll h = r->h, g = r->step, hp = h / g;
    ll ua3 = (ll)((i128)r->u % h * r->a % h * r->a % h * r->a % h);
    if (n % g) return 0;
    ll lstar = hp == 1 ? 0 : md((n / g) % hp * invmod(md(ua3 / g, hp), hp), hp);
    if (md((ll)((i128)ua3 * lstar % h - n), h) != 0) { fprintf(stderr, "lstar\n"); exit(2); }
    *m0 = (i128)h * (r->N0 + (i128)r->D * h * h * lstar);
    *per = (i128)h * r->D * h * h * hp;
    return 1;
}
/* exact test at one real m: all j up to 300000 (inside every window since E - 5 > 1.5e6) */
static int test_member(const Row *r, ll n, ll m) {
    Iv L1, L2, L3; lam(m, m, &L1, &L2, &L3);
    cnt_members++;
    for (ll j = 1; j <= 300000; j++) {
        if (r->eps > 0 && j < 2) continue;
        Iv A; int i; ll n1, n2;
        if (!eval_k(r, r->eps * j, L1, L2, L3, &A, &i)) continue;
        if (!nrange(r, A, L1, &n1, &n2)) continue;
        for (ll np = n1; np <= n2; np++) if (md(np, r->h) == n) {
            if (j > 400) cnt_member_ext++;
            if (j > maxk_member) maxk_member = j;
            return 1;
        }
    }
    unresolved++;
    printf("UNRESOLVED-MEMBER h=%lld Z=%lld a=%lld N0=%lld eps=%lld n=%lld m=%lld\n", r->h, r->Z, r->a, r->N0, r->eps, n, m);
    fflush(stdout);
    return 0;
}

/* one shift n on [m1, m2] */
static int cover(const Row *r, ll n, ll m1, ll m2, int depth) {
    cnt_nodes++; if (depth > maxdepth) maxdepth = depth;
    i128 m0, per;
    if (!member_params(r, n, &m0, &per)) { fprintf(stderr, "bad n\n"); exit(2); }
    i128 first = m0 >= m1 ? m0 : m0 + ((m1 - m0 + per - 1) / per) * per;
    if (first > m2) return 1;                                  /* no real (m, x) here */
    Iv L1, L2, L3; lam(m1, m2, &L1, &L2, &L3);
    double wid = (double)(L1.hi - L1.lo) / (double)ONE;
    for (int t = 0; t < nk; t++) {
        ll j = klist[t];
        if (r->eps > 0 && j < 2) continue;
        ll k = r->eps * j;
        if ((double)abs((int)r->Z3) * (double)j * (double)(j + 1) / 2 * wid > 0.05) continue; /* cannot pass: speed only */
        cnt_try++;
        Iv A; int i; ll n1, n2;
        if (!eval_k(r, k, L1, L2, L3, &A, &i)) continue;
        if (!nrange(r, A, L1, &n1, &n2)) continue;
        int ok = 0;
        for (ll np = n1; np <= n2 && !ok; np++) if (md(np, r->h) == n) ok = 1;
        if (ok) { if (j > maxk_ref) maxk_ref = j; return 1; }
    }
    if ((m2 - first) / per < 3) {                              /* at most 3 members left: test each exactly */
        int ok = 1;
        for (i128 m = first; m <= m2; m += per) ok &= test_member(r, n, (ll)m);
        return ok;
    }
    ll mid = m1 + (m2 - m1) / 2;
    int a1 = cover(r, n, m1, mid, depth + 1);
    int a2 = cover(r, n, mid + 1, m2, depth + 1);
    return a1 && a2;
}

static ll bits_total = 0, bits_ref = 0;
static void certify_row(const Row *r) {
    ll q = r->h / r->step;
    unsigned char alive[256]; memset(alive, 1, sizeof alive);
    ll left = q;
    Iv L1, L2, L3; lam(MLO, MHI, &L1, &L2, &L3);
    for (ll j = 1; j <= 250 && left > 0; j++) {
        if (r->eps > 0 && j < 2) continue;
        Iv A; int i; ll n1, n2;
        if (!eval_k(r, r->eps * j, L1, L2, L3, &A, &i)) continue;
        if (!nrange(r, A, L1, &n1, &n2)) continue;
        for (ll np = n1; np <= n2; np++) {
            ll n = md(np, r->h);
            if (n % r->step) continue;
            ll b = n / r->step;
            if (alive[b]) { alive[b] = 0; left--; }
        }
    }
    bits_total += q;
    for (ll b = 0; b < q; b++) if (alive[b]) { bits_ref++; cover(r, b * r->step, MLO, MHI, 0); }
}

int main(int argc, char **argv) {
    build_klist();
    if (argc >= 7 && !strcmp(argv[1], "one")) {
        ll h = atoll(argv[2]), Z = atoll(argv[3]), a = atoll(argv[4]), N = atoll(argv[5]), eps = atoll(argv[6]);
        ll D = Z * Z, period = D * h * h; Row r; row_init(&r, h, Z, a, N % period, eps);
        ll l = N / period; ll n = md((ll)((i128)r.u * a % h * a % h * a % h * (l % h) % h), h);
        ll m = h * N; Iv L1, L2, L3; lam(m, m, &L1, &L2, &L3);
        for (int t = 0; t < nk; t++) {
            ll j = klist[t]; if (eps > 0 && j < 2) continue; ll k = eps * j;
            Iv A; int i; ll n1, n2;
            if (!eval_k(&r, k, L1, L2, L3, &A, &i)) continue;
            if (!nrange(&r, A, L1, &n1, &n2)) continue;
            for (ll np = n1; np <= n2; np++) if (md(np, h) == n) {
                /* print k, i, u, n, and the address interval incl. n/h as doubles */
                long double ad = (long double)A.lo / (long double)ONE + (long double)n / h;
                printf("%lld %d %lld %lld %.15Lf\n", k, i, r.u, n, ad - (long long)ad);
                return 0;
            }
        }
        printf("NONE\n"); return 0;
    }
    int doall = argc >= 4 && !strcmp(argv[1], "all");
    int P = doall ? atoi(argv[2]) : 0, NP = doall ? atoi(argv[3]) : 1;
    ll rows = 0, skip = 0, idx = 0, bits_sched = 0;
    for (ll h = 1; h <= 231; h++) {
        for (int zi = 0; zi < 4; zi++) {
            ll Z = (ll[]){1, -1, 2, -2}[zi];
            ll az = Z < 0 ? -Z : Z, D = Z * Z;
            ll cap = az == 1 ? 231 : 159, ord = az == 1 ? 100 : 64;
            if (h > cap) continue;
            if (az == 1 && h <= 9) continue;          /* Lemma T (h=1), C12.60 (2..9) */
            ll alo = (h == 1) ? (Z > 0 ? 0 : 1) : 1, ahi = (h == 1) ? alo : h - 1;
            for (ll a = alo; a <= ahi; a++) {
                if (h > 1 && gcdl(a, h) != 1) continue;
                for (ll N0 = 0; N0 < D * h * h; N0++) {
                    if (gcdl(N0, D) != 1) continue;
                    ll xh = md(Z + a * N0, h);
                    if (h > 1 && gcdl(xh, h) != 1) continue;
                    if (h > ord && md(xh * xh + Z * xh + Z * Z, h) != 0) continue;
                    for (ll eps = -1; eps <= 1; eps += 2) {
                        rows++;
                        Row r; row_init(&r, h, Z, a, N0, eps);
                        if (h > 1 && r.step == h) { skip++; continue; }
                        bits_sched += h / r.step;
                        if (doall && (idx++ % NP) == P) certify_row(&r);
                    }
                }
            }
        }
        if (doall && (h % 10 == 0 || h == 231)) {
            printf("h=%lld rows=%lld skip=%lld bits=%lld mybits=%lld refine=%lld nodes=%lld tries=%lld depth=%lld maxk=%lld unresolved=%lld\n",
                   h, rows, skip, bits_sched, bits_total, bits_ref, cnt_nodes, cnt_try, maxdepth, maxk_ref, unresolved); printf("   members=%lld ext=%lld maxk_member=%lld\n", cnt_members, cnt_member_ext, maxk_member);
            fflush(stdout);
        }
    }
    printf("FINAL rows=%lld skipped=%lld bits=%lld mybits=%lld refine=%lld nodes=%lld tries=%lld maxdepth=%lld maxk=%lld members=%lld members_ext=%lld maxk_member=%lld unresolved=%lld\n",
           rows, skip, bits_sched, bits_total, bits_ref, cnt_nodes, cnt_try, maxdepth, maxk_ref, cnt_members, cnt_member_ext, maxk_member, unresolved);
    return 0;
}
