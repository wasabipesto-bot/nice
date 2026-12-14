/* endsdet.c -- exact ends J, K of chosen class digits with the details of the FIRST collision (c12sharp liaison).
 * Definitions exactly as J_exact / K_exact of PUSH24/XII6/bridge.c (carry sequences for the low end, long division for
 * the forced high digits).  Usage:  endsdet CLASS < list_of_M
 *   CLASS = K3 : m = 3M, x = 3x', 3x'^3 = +-1 (mod M)          (x^3 = +-9 mod 3m), g = 3
 *   CLASS = E8 : m = 8M, x = 2x', x'^3 = t (mod 4M), t in {+-1, +-3}   (x^3 = 8t mod 4m), g = 4
 * Output, one line per digit-end:
 *   R side b M x t E E/m kind posNew posOld val val%g entryC entryS sqmask
 *   side J|K; kind SS (new square = old square), SC (new square = old cube), CS (new cube = old square),
 *   CC (new cube = old cube), S=C (square and cube digit of the same step equal); posNew/posOld: step indices
 *   (low end: digit position j >= 0; high end: digit number counted from the first forced digit, 0-based);
 *   entryC = first step at which a cube digit has a residue mod g already taken by a square digit (-1 none);
 *   entryS = first step at which a square digit has a residue mod g already taken by a cube digit;
 *   sqmask = residues mod g taken by square digits up to the collision (bit mask). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned __int128 u128;
typedef uint64_t u64;

static int32_t *posS, *posC;      /* step+1 at which value was taken (0 = free), stamped */
static uint32_t *stamp; static uint32_t cur = 0;
static u64 cap = 0;

static void ensure(u64 b) {
    if (b + 1 <= cap) return;
    free(posS); free(posC); free(stamp);
    cap = b + 1;
    posS = calloc(cap, 4); posC = calloc(cap, 4); stamp = calloc(cap, 4);
    if (!posS || !posC || !stamp) { fprintf(stderr, "oom\n"); exit(2); }
}
#define GETS(v) (stamp[v] == cur ? posS[v] : 0)
#define GETC(v) (stamp[v] == cur ? posC[v] : 0)
static inline void touch(u64 v) { if (stamp[v] != cur) { stamp[v] = cur; posS[v] = 0; posC[v] = 0; } }

typedef struct { u64 E; const char *kind; long pn, po; u64 val; long entC, entS; unsigned mask; long entQ, nQ; } res_t;
/* compatibility of a cube digit d with the square progression: squares take exactly the values A + [A m + w b >= m^2],
 * A = 0..m-1, A = a0 (mod g) (w = beta for the low end, s for the high end).  Exact closed form of bridge.c. */
static int compat(u64 d, u64 m, u64 b, u64 a0, u64 w, unsigned g) {
    u128 m2 = (u128)m * m;
    if (d < m && d % g == a0 % g && (u128)d * m + (u128)w * b < m2) return 1;
    if (d >= 1 && (d - 1) % g == a0 % g && (u128)(d - 1) * m + (u128)w * b >= m2) return 1;
    return 0;
}
static long g_entQ, g_nQ;

/* generic driver: digit generators supplied as state machines */
static void finish(res_t *r, u64 E, const char *kind, long pn, long po, u64 val, long eC, long eS, unsigned mask) {
    r->E = E; r->kind = kind; r->pn = pn; r->po = po; r->val = val; r->entC = eC; r->entS = eS; r->mask = mask; r->entQ = g_entQ; r->nQ = g_nQ;
}

static res_t lowend(u64 b, u64 x, unsigned g) {
    u64 L = (b + 4) / 5; res_t r; cur++; ensure(b);
    u128 x2 = (u128)x * x, x3 = x2 * x, k2 = 0, k3 = 0;
    long eC = -1, eS = -1; unsigned mS = 0, mC = 0;
    u64 m = b - 1; u128 N0 = (u128)m * m - x2; u64 a0 = (u64)(N0 / m), beta = (u64)(N0 % m);
    g_entQ = -1; g_nQ = 0;
    for (u64 j = 0; j + 1 <= L - 1; j++) {
        u128 t = x2 * (j + 1) + k2; u64 s = (u64)(t % b); k2 = t / b;
        t = x3 * ((u128)(j + 1) * (j + 2) / 2) + k3; u64 q = (u64)(t % b); k3 = t / b;
        unsigned rs = s % g, rq = q % g;
        if (compat(q, m, b, a0, beta, g)) { if (g_entQ < 0) g_entQ = (long)j; g_nQ++; }
        if (eS < 0 && (mC >> rs & 1)) eS = (long)j;
        mS |= 1u << rs;
        if (eC < 0 && (mS >> rq & 1)) eC = (long)j;
        if (s == q) { finish(&r, j, "S=C", j, j, s, eC, eS, mS); return r; }
        touch(s); touch(q);
        if (posS[s]) { finish(&r, j, "SS", j, posS[s] - 1, s, eC, eS, mS); return r; }
        if (posC[s]) { finish(&r, j, "SC", j, posC[s] - 1, s, eC, eS, mS); return r; }
        if (posS[q]) { finish(&r, j, "CS", j, posS[q] - 1, q, eC, eS, mS); return r; }
        if (posC[q]) { finish(&r, j, "CC", j, posC[q] - 1, q, eC, eS, mS); return r; }
        posS[s] = (int32_t)j + 1; posC[q] = (int32_t)j + 1;
        mC |= 1u << rq;
    }
    finish(&r, L - 1, "none", -1, -1, 0, eC, eS, mS); return r;
}

/* high end: forced square digits z2+1..u-3, cube digits z3+1..u-4 (1-indexed); K = 7 if a repeat at u = 8.
 * Steps: step 0 = u = 8 block (square digits z2+1..5, cube z3+1..4, entered in that order), step u-8 for u >= 9:
 * square digit u-3 then cube digit u-4.  posNew/posOld reported as 1-indexed digit numbers with a prefix sign:
 * squares positive, cubes negative (so the reader sees which expansion). */
static res_t highend(u64 b, u64 x, unsigned g) {
    u64 m = b - 1, L = (b + 4) / 5; res_t r; cur++; ensure(b);
    u128 m2 = (u128)m * m, m3 = m2 * m, r2 = (u128)x * x, r3 = r2 * x;
    long eC = -1, eS = -1; unsigned mS = 0, mC = 0;
    u64 qq = (u64)(r2 / m), ss = (u64)(r2 % m);
    g_entQ = -1; g_nQ = 0;
    /* produce digits lazily */
    u64 sdig[8], cdig[8];
    for (int i = 0; i < 8; i++) { r2 *= b; sdig[i] = (u64)(r2 / m2); r2 %= m2; }
    for (int i = 0; i < 8; i++) { r3 *= b; cdig[i] = (u64)(r3 / m3); r3 %= m3; }
    int z2 = 0, z3 = 0;
    while (z2 < 8 && sdig[z2] == 0) z2++;
    while (z3 < 8 && cdig[z3] == 0) z3++;
    if (z2 > 1 || z3 > 2) { finish(&r, 0, "lead0", -1, -1, 0, -1, -1, 0); return r; }
    int is = z2, ic = z3;   /* next 0-based digit index */
    u64 u = 8;
    /* helper macros */
#define SQ_NEXT(ds) do { if (is < 8) ds = sdig[is]; else { r2 *= b; ds = (u64)(r2 / m2); r2 %= m2; } is++; } while (0)
#define CU_NEXT(dc) do { if (ic < 8) dc = cdig[ic]; else { r3 *= b; dc = (u64)(r3 / m3); r3 %= m3; } ic++; } while (0)
    for (;;) {
        int ns = (u == 8) ? 5 - z2 : 1, nc = (u == 8) ? 4 - z3 : 1;
        for (int i = 0; i < ns; i++) {
            u64 ds; SQ_NEXT(ds); unsigned rs = ds % g; long step = (long)u - 8;
            if (eS < 0 && (mC >> rs & 1)) eS = step;
            mS |= 1u << rs;
            touch(ds);
            if (posS[ds]) { finish(&r, u - 1, "SS", is, posS[ds], ds, eC, eS, mS); return r; }
            if (posC[ds]) { finish(&r, u - 1, "SC", is, -(long)posC[ds], ds, eC, eS, mS); return r; }
            posS[ds] = is;  /* 1-indexed digit number */
        }
        for (int i = 0; i < nc; i++) {
            u64 dc; CU_NEXT(dc); unsigned rq = dc % g; long step = (long)u - 8;
            if (compat(dc, m, b, qq, ss, g)) { if (g_entQ < 0) g_entQ = step; g_nQ++; }
            if (eC < 0 && (mS >> rq & 1)) eC = step;
            touch(dc);
            if (posS[dc]) { finish(&r, u - 1, "CS", -(long)ic, posS[dc], dc, eC, eS, mS); return r; }
            if (posC[dc]) { finish(&r, u - 1, "CC", -(long)ic, -(long)posC[dc], dc, eC, eS, mS); return r; }
            posC[dc] = ic; mC |= 1u << rq;
        }
        if (u == L - 1) { finish(&r, L - 1, "none", -1, -1, 0, eC, eS, mS); return r; }
        u++;
    }
}

static void emit(const char *side, u64 b, u64 M, u64 x, long t, res_t r, unsigned g) {
    u64 m = b - 1;
    printf("R %s %llu %llu %llu %ld %llu %.6f %s %ld %ld %llu %llu %ld %ld %u %ld %ld\n", side, (unsigned long long)b,
           (unsigned long long)M, (unsigned long long)x, t, (unsigned long long)r.E, (double)r.E / m, r.kind, r.pn, r.po,
           (unsigned long long)r.val, (unsigned long long)(r.val % g), r.entC, r.entS, r.mask, r.entQ, r.nQ);
}

int main(int argc, char **argv) {
    if (argc < 2) { fprintf(stderr, "usage\n"); return 1; }
    int k3 = strcmp(argv[1], "K3") == 0;
    unsigned long long Mi;
    while (scanf("%llu", &Mi) == 1) {
        u64 M = Mi;
        if (k3) {
            u64 m = 3 * M, b = m + 1;
            for (u64 xp = 1; xp < M; xp++) {
                u64 c = (u64)((u128)xp * xp % M * xp % M);
                u64 v = (3 * c) % M; long t;
                if (v == 1) t = 1; else if (v == M - 1) t = -1; else continue;
                u64 x = 3 * xp;
                emit("J", b, M, x, t, lowend(b, x, 3), 3);
                emit("K", b, M, x, t, highend(b, x, 3), 3);
            }
        } else {
            u64 m = 8 * M, b = m + 1, N = 4 * M;
            for (u64 xp = 1; xp < N; xp += 2) {
                u64 c = (u64)((u128)xp * xp % N * xp % N); long t;
                if (c == 1) t = 1; else if (c == N - 1) t = -1; else if (c == 3) t = 3; else if (c == N - 3) t = -3; else continue;
                u64 x = 2 * xp;
                emit("J", b, M, x, t, lowend(b, x, 4), 4);
                emit("K", b, M, x, t, highend(b, x, 4), 4);
            }
        }
        fflush(stdout);
    }
    return 0;
}
