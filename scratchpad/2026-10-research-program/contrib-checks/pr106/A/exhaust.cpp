// Referee A, PR 106: own implementation of the exhaustion at the four prime families.
// Usage: exhaust G1 [G2 ...]   (G in {3,4,8,9}); writes totals to stdout, a witness sample to stderr.
// For each prime P with 16e6 < m = G P < 1e9, each sign of tau = +-T, ALL x in [1, m) with
// gcd(x^2, m) = g and Q x^3 = tau (mod g m) (found as x = r + jP, r a root of x^3 = tau/Q mod P, j < G,
// each candidate filtered by the full conditions), and for each x and each end a witness (p, k):
// square label y_p (XII5 Lemma 1, p in [2, E-3]) equal to the cube label Z(k) (k in [-E, -1] low,
// [2, E-5] high). The search visits the window in a full-period permutation k = lo + (i*S mod W),
// gcd(S, W) = 1, so a digit for which no k in the window gives a witness is reported, never skipped.
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <numeric>
#include <cmath>

typedef uint64_t u64;
typedef int64_t i64;
typedef unsigned __int128 u128;
typedef __int128 i128;

#define CHECK(c) do { if (!(c)) { fprintf(stderr, "CHECK FAILED line %d: %s\n", __LINE__, #c); exit(2); } } while (0)

static const u64 MLO = 16000000ULL, MHI = 1000000000ULL;

static u64 mulmod(u64 a, u64 b, u64 n) { return (u64)((u128)a * b % n); }
static u64 powmod(u64 a, u64 e, u64 n) {
    u64 r = 1 % n; a %= n;
    while (e) { if (e & 1) r = mulmod(r, a, n); a = mulmod(a, a, n); e >>= 1; }
    return r;
}
// inverse of a mod n (gcd(a, n) = 1), via signed extended Euclid in 128 bits
static u64 invmod(u64 a, u64 n) {
    i128 r0 = n, r1 = a % n, s0 = 0, s1 = 1;
    while (r1) { i128 q = r0 / r1, t;
        t = r0 - q * r1; r0 = r1; r1 = t;
        t = s0 - q * s1; s0 = s1; s1 = t; }
    CHECK(r0 == 1);
    i128 v = s0 % (i128)n; if (v < 0) v += n;
    CHECK(mulmod((u64)v, a % n, n) == 1 % n);
    return (u64)v;
}

// all roots of y^3 = t mod prime P (t a unit); returns count, certified
static int cuberoots(u64 t, u64 P, u64 out[3]) {
    if (P % 3 == 2) {
        // cubing is a bijection on units: exactly one root
        u64 y = powmod(t, (2 * P - 1) / 3, P);
        CHECK(mulmod(mulmod(y, y, P), y, P) == t);
        out[0] = y; return 1;
    }
    CHECK(P % 3 == 1);
    if (powmod(t, (P - 1) / 3, P) != 1) return 0;   // a cube u^3 would give u^(P-1) = 1
    u64 q = P - 1; int e = 0;
    while (q % 3 == 0) { q /= 3; e++; }
    u64 c = 2;
    while (powmod(c, (P - 1) / 3, P) == 1) c++;
    u64 z = powmod(c, q, P);                       // generator of the 3-Sylow subgroup, order 3^e
    u64 p3e1 = 1; for (int i = 0; i < e - 1; i++) p3e1 *= 3;
    u64 gam = powmod(z, p3e1, P);                  // primitive cube root of unity
    CHECK(gam != 1 && mulmod(mulmod(gam, gam, P), gam, P) == 1);
    u64 l = ((q % 3) == 1) ? 2 : 1;                // l q = -1 mod 3
    CHECK((l * q + 1) % 3 == 0);
    u64 x0 = powmod(t, (l * q + 1) / 3, P);
    u64 h = powmod(powmod(t, q, P), l, P);         // x0^3 = t h
    u64 hinv = invmod(h, P);
    // discrete log of hinv base z (Pohlig-Hellman in the cyclic 3-group)
    u64 L = 0, pw = 1;
    u64 zinv = invmod(z, P);
    for (int i = 0; i < e; i++) {
        // element = hinv * z^-L ; raise to 3^(e-1-i)
        u64 el = mulmod(hinv, powmod(zinv, L, P), P);
        u64 ex = 1; for (int j = 0; j < e - 1 - i; j++) ex *= 3;
        u64 v = powmod(el, ex, P);
        int d;
        if (v == 1) d = 0; else if (v == gam) d = 1; else { CHECK(v == mulmod(gam, gam, P)); d = 2; }
        L += d * pw; pw *= 3;
    }
    CHECK(powmod(z, L, P) == hinv);
    CHECK(L % 3 == 0);
    u64 w = powmod(z, L / 3, P);
    u64 y = mulmod(x0, w, P);
    out[0] = y; out[1] = mulmod(y, gam, P); out[2] = mulmod(out[1], gam, P);
    for (int i = 0; i < 3; i++) {
        CHECK(out[i] > 0 && out[i] < P);
        CHECK(mulmod(mulmod(out[i], out[i], P), out[i], P) == t);
        for (int j = 0; j < i; j++) CHECK(out[i] != out[j]);
    }
    return 3;   // a cubic over a field has at most 3 roots
}

struct Dig {
    u64 m, x, s, B, g, mg, inv, E, cut, off; // off = offset mod m in n = off + p s
    u128 X, m2, m3; u64 Xm; u64 Xm2;
};

// cube label Z(k) = floor(b * frac(F(k)/m)), exact
static inline u64 cubeZ(const Dig& D, i64 k) {
    u64 m = D.m;
    u128 kk = (u128)((i128)k * (k - 1) / 2);       // C(k,2) >= 0 for every integer k
    u64 a = (u64)((u128)D.Xm * (u64)(kk % m) % m);
    u64 m2 = (u64)D.m2;
    u64 km2 = (u64)(k >= 0 ? (u64)k % m2 : (m2 - ((u64)(-k) % m2)) % m2);
    u64 d = (u64)((u128)D.Xm2 * km2 % m2);
    u128 N = ((u128)a * D.m2 + (u128)d * m + D.X) % D.m3;
    return (u64)((u128)(m + 1) * N / D.m3);
}
// square label at position p (p >= 2), low or high
static inline u64 sqY(const Dig& D, bool high, i64 p) {
    u64 m = D.m, s = D.s, B = D.B;
    u64 n;
    if (high) n = (u64)(((u128)B + (u128)(p - 1) * s) % m);
    else n = (u64)((((u128)(p + 1) * s) + 2 * (u128)m - B - 1) % m);   // B < m
    u64 cut = high ? m - s : s;
    return n + (n >= cut ? 1 : 0);
}

struct Stat { u64 attempts = 0, maxatt = 0, nowit = 0; };

// returns true and (p,k) if a witness is found; att = number of k probed
static bool search(const Dig& D, bool high, i64& P_out, i64& K_out, u64& att) {
    i64 E = (i64)D.E;
    i64 lo = high ? 2 : -E, hi = high ? E - 5 : -1;
    u64 W = (u64)(hi - lo + 1);
    u64 S = (u64)llround((double)W * 0.6180339887498949);
    if (S == 0) S = 1;
    while (std::gcd(S, W) != 1) S++;
    u64 m = D.m, cut = high ? m - D.s : D.s;
    // offset: n = (off + p s) mod m;  low: off = -B-1 + s ; high: off = B - s
    u64 off = high ? (D.B + m - D.s) % m : (D.s + 2 * m - D.B - 1) % m;
    u64 pos = 0;
    for (u64 i = 0; i < W; i++) {
        i64 k = lo + (i64)pos;
        pos += S; if (pos >= W) pos -= W;
        u64 z = cubeZ(D, k);
        if (z == cut) continue;
        u64 n = z > cut ? z - 1 : z;
        u64 diff = (n + m - off) % m;
        if (diff % D.g) continue;
        u64 p = (u64)((u128)(diff / D.g) * D.inv % D.mg);
        if (p >= 2 && (i64)p <= E - 3) {
            att = i + 1;
            P_out = (i64)p; K_out = k;
            return true;
        }
    }
    att = W;
    return false;
}

int main(int argc, char** argv) {
    // sieve of odd numbers up to LIM = floor((1e9-1)/3)
    const u64 LIM = (MHI - 1) / 3;
    std::vector<uint8_t> comp(LIM / 16 + 2, 0);   // bit for odd n: index n>>1
    auto isc = [&](u64 n) { u64 i = n >> 1; return (comp[i >> 3] >> (i & 7)) & 1; };
    auto setc = [&](u64 n) { u64 i = n >> 1; comp[i >> 3] |= (uint8_t)(1u << (i & 7)); };
    for (u64 p = 3; p * p <= LIM; p += 2) if (!isc(p)) for (u64 j = p * p; j <= LIM; j += 2 * p) setc(j);
    auto isprime = [&](u64 n) { if (n < 2) return false; if (n == 2) return true; if (n % 2 == 0) return false; return !isc(n); };
    {   // sanity: known prime counts
        u64 c = 0, c1 = 0, c2 = 0, c3 = 0;
        for (u64 n = 2; n <= 300000000ULL; n++) { if (isprime(n)) c++;
            if (n == 100000000ULL) c1 = c; if (n == 200000000ULL) c2 = c; if (n == 300000000ULL) c3 = c; }
        printf("# pi(1e8)=%llu pi(2e8)=%llu pi(3e8)=%llu (known 5761455 11078937 16252325)\n",
               (unsigned long long)c1, (unsigned long long)c2, (unsigned long long)c3);
        CHECK(c1 == 5761455ULL && c2 == 11078937ULL && c3 == 16252325ULL);
    }
    printf("G first last primes positive_roots negative_roots digits_pos digits_neg lifts_not_one "
           "att_J att_K max_J max_K nowit_J nowit_K sumP sumK\n");
    for (int a = 1; a < argc; a++) {
        char* endp;
        u64 G = strtoull(argv[a], &endp, 10);
        u64 restrictLo = 0, restrictHi = ~0ULL;   // optional "G:Pa:Pb" for test slices
        if (*endp == ':') { restrictLo = strtoull(endp + 1, &endp, 10); restrictHi = strtoull(endp + 1, &endp, 10); }
        u64 g, Q, T;
        if (G == 3) { g = 3; Q = 1; T = 18; } else if (G == 4) { g = 4; Q = 1; T = 24; }
        else if (G == 8) { g = 4; Q = 1; T = 24; } else if (G == 9) { g = 9; Q = 4; T = 27; }
        else { fprintf(stderr, "bad G\n"); return 1; }
        u64 Plo = MLO / G + 1, Phi = (MHI - 1) / G;   // G P > 16e6 and G P < 1e9
        while (G * Plo <= MLO) Plo++;
        while (G * Phi >= MHI) Phi--;
        if (restrictLo > Plo) Plo = restrictLo;
        if (restrictHi < Phi) Phi = restrictHi;
        u64 nprimes = 0, first = 0, last = 0, rpos = 0, rneg = 0, dpos = 0, dneg = 0, liftbad = 0;
        Stat st[2]; unsigned long long sumP = 0, sumK = 0;
        u64 sample_every = 200000, dcount = 0;
        for (u64 P = Plo; P <= Phi; P++) {
            if (!isprime(P)) continue;
            CHECK(G * P > MLO && G * P < MHI);
            nprimes++; if (!first) first = P; last = P;
            u64 m = G * P;
            for (int sg = 0; sg < 2; sg++) {
                // t = tau / Q mod P
                u64 tauP = sg == 0 ? T % P : (P - T % P) % P;
                u64 t = mulmod(tauP, invmod(Q % P, P), P);
                u64 roots[3];
                int nr = cuberoots(t, P, roots);
                if (sg == 0) rpos += nr; else rneg += nr;
                for (int ri = 0; ri < nr; ri++) {
                    int nlift = 0;
                    for (u64 j = 0; j < G; j++) {
                        u64 x = roots[ri] + j * P;
                        CHECK(x >= 1 && x < m);
                        if (std::gcd((u64)((u128)x * x % m), m) != g) continue;
                        u128 X = (u128)x * x * x;
                        u128 gm = (u128)g * m;
                        // Q X - tau = 0 mod g m
                        u128 lhs = (u128)Q * (X % gm) % gm;
                        u128 rhs = sg == 0 ? (u128)T % gm : (gm - (u128)T % gm) % gm;
                        if (lhs != rhs) continue;
                        nlift++;
                        if (sg == 0) dpos++; else dneg++;
                        Dig D;
                        D.m = m; D.x = x; D.s = (u64)((u128)x * x % m); D.B = (u64)((u128)x * x / m);
                        D.g = g; CHECK(D.s % g == 0); D.mg = m / g;
                        D.inv = invmod(D.s / g, D.mg);
                        D.E = (m + 9) / 10; D.X = X; D.m2 = (u128)m * m; D.m3 = D.m2 * m;
                        D.Xm = (u64)(X % m); D.Xm2 = (u64)(X % D.m2);
                        dcount++;
                        for (int hh = 0; hh < 2; hh++) {
                            i64 pp = 0, kk = 0; u64 att = 0;
                            bool ok = search(D, hh, pp, kk, att);
                            st[hh].attempts += att; if (att > st[hh].maxatt) st[hh].maxatt = att;
                            if (!ok) {
                                st[hh].nowit++;
                                fprintf(stderr, "NOWITNESS G=%llu P=%llu m=%llu x=%llu tau=%s%llu end=%s\n",
                                        (unsigned long long)G, (unsigned long long)P, (unsigned long long)m,
                                        (unsigned long long)x, sg ? "-" : "+", (unsigned long long)T, hh ? "high" : "low");
                                continue;
                            }
                            // independent re-verification of the witness from (m, x, p, k)
                            i64 E = (i64)D.E;
                            CHECK(pp >= 2 && pp <= E - 3);
                            if (hh) CHECK(kk >= 2 && kk <= E - 5); else CHECK(kk >= -E && kk <= -1);
                            CHECK(sqY(D, hh, pp) == cubeZ(D, kk));
                            sumP += (unsigned long long)pp; sumK += (unsigned long long)(kk < 0 ? -kk : kk);
                            if (dcount % sample_every == 1 || att > 5000)
                                fprintf(stderr, "W %llu %llu %llu %s%llu %d %lld %lld %llu\n",
                                        (unsigned long long)G, (unsigned long long)P, (unsigned long long)x,
                                        sg ? "-" : "", (unsigned long long)T, hh, (long long)pp, (long long)kk,
                                        (unsigned long long)att);
                        }
                    }
                    if (nlift != 1) liftbad++;
                }
            }
        }
        printf("%llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu\n",
               (unsigned long long)G, (unsigned long long)first, (unsigned long long)last,
               (unsigned long long)nprimes, (unsigned long long)rpos, (unsigned long long)rneg,
               (unsigned long long)dpos, (unsigned long long)dneg, (unsigned long long)liftbad,
               (unsigned long long)st[0].attempts, (unsigned long long)st[1].attempts,
               (unsigned long long)st[0].maxatt, (unsigned long long)st[1].maxatt,
               (unsigned long long)st[0].nowit, (unsigned long long)st[1].nowit, sumP, sumK);
        fflush(stdout);
    }
    return 0;
}
