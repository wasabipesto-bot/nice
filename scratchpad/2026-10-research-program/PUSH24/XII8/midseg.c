/* XII-8 experiment (data, not a proof): where do the words of end-passing pairs collide?
 *
 *   cc -O2 -o midseg midseg.c ;  ./midseg < words_in.txt > out.txt
 *
 * Input lines:  b a c u v   (n = [a]^u [c]^v in base b, L = u + v).
 * For each word the exact digits of n^2 and n^3 are computed (the recurrence of PUSH24/XII6/bridge.c, copied:
 * m^p n^p is a sparse polynomial in b; each digit from one __int128 carry step; self-check that the expansion ends).
 * The digits are cut at the junction exponents into square segments (exponents 0, v, 2v, L, L+v, 2L) and cube
 * segments (0, v, 2v, 3v, L, L+v, L+2v, 2L, 2L+v, 3L).
 * Output per word:
 *   W b a c u v len2 len3 distinct
 *   Q i lo hi                        square segment i
 *   C j lo hi dup  s_0 s_1 ...       cube segment j: values repeated inside it, then for every square segment the
 *                                    number of distinct values of the cube segment that occur in that square segment
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef unsigned __int128 u128;
typedef __int128 i128;
typedef uint64_t u64;
typedef int64_t i64;

typedef struct { i64 e; i128 c; } term_t;
static int add_term(term_t *T, int n, i64 e, i128 c) {
    for (int i = 0; i < n; i++) if (T[i].e == e) { T[i].c += c; return n; }
    T[n].e = e; T[n].c = c; return n + 1;
}
static i128 floordiv(i128 a, i128 b) { i128 q = a / b; if ((a % b != 0) && ((a < 0) != (b < 0))) q--; return q; }

static int power_digits(u64 b, u64 L, u64 a, u64 c, u64 v, int deg, uint32_t *out) {
    term_t P[3] = { { (i64)L, (i128)a }, { (i64)v, -((i128)a - (i128)c) }, { 0, -(i128)c } };
    term_t T[32]; int n = 0;
    if (deg == 2) {
        for (int i = 0; i < 3; i++) for (int j = 0; j < 3; j++) n = add_term(T, n, P[i].e + P[j].e, P[i].c * P[j].c);
    } else {
        for (int i = 0; i < 3; i++) for (int j = 0; j < 3; j++) for (int k = 0; k < 3; k++)
            n = add_term(T, n, P[i].e + P[j].e + P[k].e, -(P[i].c * P[j].c * P[k].c));
    }
    u64 len = deg * L, extra = 4;
    i128 W = 0, Dd = 0, S0 = 0, carry = 0, bb = (i128)b;
    for (u64 t = 0; t < len + extra; t++) {
        if (t > 0) { if (deg == 2) W += S0; else { W += Dd; Dd += S0; } }
        for (int i = 0; i < n; i++) if ((u64)T[i].e == t) { W += T[i].c; if (deg == 3) Dd += 2 * T[i].c; S0 += T[i].c; }
        i128 tot = W + carry, qq = floordiv(tot, bb);
        u64 d = (u64)(tot - qq * bb); carry = qq;
        if (t < len) out[t] = (uint32_t)d;
        else if (d != 0) return 0;
    }
    if (S0 != 0) return 0;
    if (deg == 3 && Dd != 0) return 0;
    if (carry * (bb - 1) != W) return 0;
    return 1;
}

static int cmp64(const void *p, const void *q) { u64 a = *(const u64 *)p, b = *(const u64 *)q; return a < b ? -1 : a > b; }
static int uniq(u64 *e, int n) { qsort(e, n, sizeof(u64), cmp64); int k = 0; for (int i = 0; i < n; i++) if (k == 0 || e[i] != e[k - 1]) e[k++] = e[i]; return k; }

int main(void) {
    u64 b, a, c, u, v; size_t cap = 0, bcap = 0;
    uint32_t *d2 = NULL, *d3 = NULL; unsigned char *tag2 = NULL; uint32_t *st3 = NULL; unsigned char *seen = NULL;
    while (scanf("%llu %llu %llu %llu %llu", (unsigned long long *)&b, (unsigned long long *)&a, (unsigned long long *)&c,
                 (unsigned long long *)&u, (unsigned long long *)&v) == 5) {
        u64 L = u + v;
        if (cap < 3 * L + 8) { cap = 3 * L + 8; d2 = realloc(d2, 4 * cap); d3 = realloc(d3, 4 * cap); }
        if (bcap < b + 1) { bcap = b + 1; free(tag2); free(st3); free(seen); tag2 = calloc(bcap, 1); st3 = calloc(bcap, 4); seen = calloc(bcap, 1); }
        if (!power_digits(b, L, a, c, v, 2, d2) || !power_digits(b, L, a, c, v, 3, d3)) { printf("BAD %llu\n", (unsigned long long)b); return 1; }
        u64 l2 = 2 * L, l3 = 3 * L;
        while (l2 > 0 && d2[l2 - 1] == 0) l2--;
        while (l3 > 0 && d3[l3 - 1] == 0) l3--;
        u64 distinct = 0;
        for (u64 i = 0; i < l2; i++) if (!seen[d2[i]]) { seen[d2[i]] = 1; distinct++; }
        for (u64 i = 0; i < l3; i++) if (!seen[d3[i]]) { seen[d3[i]] = 1; distinct++; }
        memset(seen, 0, b + 1);
        printf("W %llu %llu %llu %llu %llu %llu %llu %llu\n", (unsigned long long)b, (unsigned long long)a, (unsigned long long)c,
               (unsigned long long)u, (unsigned long long)v, (unsigned long long)l2, (unsigned long long)l3, (unsigned long long)distinct);
        u64 e2[6] = { 0, v, 2 * v, L, L + v, 2 * L }; int n2 = uniq(e2, 6);
        u64 e3[10] = { 0, v, 2 * v, 3 * v, L, L + v, L + 2 * v, 2 * L, 2 * L + v, 3 * L }; int n3 = uniq(e3, 10);
        int ns2 = n2 - 1;
        for (int s = 0; s < ns2; s++) {
            u64 lo = e2[s], hi = e2[s + 1] < l2 ? e2[s + 1] : l2;
            printf("Q %d %llu %llu\n", s, (unsigned long long)lo, (unsigned long long)hi);
            for (u64 i = lo; i < hi; i++) tag2[d2[i]] |= (unsigned char)(1u << s);
        }
        for (int t = 0; t < n3 - 1; t++) {
            u64 lo = e3[t], hi = e3[t + 1] < l3 ? e3[t + 1] : l3; u64 cnt[8] = { 0 }, dup = 0;
            for (u64 i = lo; i < hi; i++) {
                uint32_t val = d3[i];
                if (st3[val] == (uint32_t)(t + 1)) { dup++; continue; }
                st3[val] = (uint32_t)(t + 1);
                unsigned char tg = tag2[val];
                for (int s = 0; s < ns2; s++) if (tg & (1u << s)) cnt[s]++;
            }
            printf("C %d %llu %llu %llu", t, (unsigned long long)lo, (unsigned long long)hi, (unsigned long long)dup);
            for (int s = 0; s < ns2; s++) printf(" %llu", (unsigned long long)cnt[s]);
            printf("\n");
        }
        for (u64 i = 0; i < l2; i++) tag2[d2[i]] = 0;
        for (u64 i = 0; i < l3; i++) st3[d3[i]] = 0;
    }
    return 0;
}
