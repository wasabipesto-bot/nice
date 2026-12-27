# Referee A, PR 192: own recomputation of the §3 products, the H sieve and the displayed constants.
# Written from the NOTES' definitions only; standard library; run on the M4 with nice -n 19.
from fractions import Fraction as Fr
from math import isqrt
import sys, time

def primes_upto(N):
    s = bytearray([1]) * (N + 1); s[0] = s[1] = 0
    for i in range(2, isqrt(N) + 1):
        if s[i]: s[i*i::i] = bytearray(len(s[i*i::i]))
    return [i for i in range(N + 1) if s[i]]

def a_p(p):  # unit cube roots
    return 3 if (p == 3 or p % 3 == 1) else 1

def Lf(p, k):
    c = -(-k // 3); a = a_p(p)
    return a * sum(Fr(1, p**w) for w in range(c)) + Fr(1, p**c)

def Ff(p, k):
    c = -(-k // 3); a = a_p(p)
    r = 3 if p == 3 else 1
    s = 3 if p == 3 else min(2, a)
    return s + 2*c*r + (Fr(a, p*p - 1) if k > 1 else 0)

def tf(p, k):
    return Fr(k + 1)

FUN = {'L': Lf, 'F': Ff, 'tau': tf}
CLAIM = {3: {'L': 7, 'F': 410, 'tau': 4}, 4: {'L': 33, 'F': 235000, 'tau': 9}}

def products(Pmax, Kmax):
    out = {}
    ps = primes_upto(Pmax)
    for r in (3, 4):
        for name, f in FUN.items():
            prod = Fr(1); last_p_contrib = None
            for p in ps:
                best = Fr(1); bestk = 0
                for k in range(1, Kmax + 1):
                    v = f(p, k)**r / Fr(p)**k
                    if v > best: best, bestk = v, k
                if best > 1: last_p_contrib = (p, bestk)
                prod *= best
            out[(r, name)] = (prod, last_p_contrib)
    return out

def main():
    t0 = time.time()
    print("== products, p<=256, k<=40 (the notes' finite part)")
    A = products(256, 40)
    for (r, name), (prod, last) in A.items():
        bound = CLAIM[r][name]
        root = float(prod) ** (1.0 / r)
        print(f"r={r} {name}: sup ratio^(1/r) ~ {root:.4f} (claimed < {bound}); exact prod < bound^r: {prod < Fr(bound)**r}; last p with factor>1: {last}")
    print("== same with p<=3000, k<=120 (tails must add nothing)")
    B = products(3000, 120)
    for key in A:
        print(key, "unchanged:", A[key][0] == B[key][0])
    print("== tail lemmas")
    ok = all(Ff(p, k) <= 2*k + 8 and Lf(p, k) <= 2*k + 8 for p in primes_upto(200) for k in range(1, 200))
    print("F,L <= 2k+8 for p<200,k<200:", ok)
    print("(2k+8)^4 <= 2^k for 40<=k<=2000:", all((2*k+8)**4 <= 2**k for k in range(40, 2001)))
    ok = all(max(Ff(p, 1), Lf(p, 1), 2) <= 4 for p in primes_upto(3000) if p > 256)
    print("k=1 factors <=4 for 256<p<3000:", ok, " 4^4=256 < 257")
    ok = all(max(Ff(p, k), Lf(p, k), k + 1) <= 5*k <= 4**k for p in primes_upto(3000) if p > 256 for k in range(2, 60))
    print("k>=2 factors <=5k<=4^k for p>256:", ok)

    print("== §3 consequences")
    worst = max((max(52*n, n*(56 + Fr(17*410, 16*(n-1)**2))), n) for n in range(2, 161))
    print("max over 2<=n<=160 of ratio:", float(worst[0]), "at n=", worst[1], " n=2 value:",
          float(max(104, 2*(56 + Fr(17*410, 16)))))
    v = 264 + Fr(17*235000, 16*160**2); print("second row T<=sqrt b:", float(v), "<274:", v < 274)
    print("10000/274 =", 10000/274, " 10000/112 =", 10000/112)
    print("sqrt(500^3*4) =", (500**3*4)**0.5, "<= 1e6")

    print("== §4")
    print("2*9^(1/3) <= 5:", 8*9 <= 125, "  terms 5*640+4+4*640 =", 5*640+4+4*640)
    # 20 + 2 sqrt(b/3) <= 4 sqrt b  <=> 20 <= sqrt b (4 - 2/sqrt3); at b=210:
    print("20+2sqrt(b/3)<=4sqrt(b) at b=210:", 20 + 2*(210/3)**0.5 <= 4*210**0.5, " (monotone in b)")
    print("1/sqrt(3b)<=1/24 iff b>=192:", 3*192 >= 576)

    print("== §5")
    print("R_i: 2/(3*400) <= 1/400:", Fr(2, 1200) <= Fr(1, 400), "  eps R <1/24:", Fr(2, 1200) < Fr(1, 576))
    print("9600^(1/3) <= 21.5:", 9600 <= Fr(43, 2)**3, " 0.8*21.5 =", 0.8*21.5, " sum", 21.5 + 17.2)
    print("8(1+8/70) =", float(8*(1 + Fr(8, 70))))
    print("T>sqrt b endpoint:", float(Fr(63, 178) + Fr(7, 161)), " T<=sqrt b:", float(Fr(15, 72) + Fr(21, 161)))
    print("n >= 8^(16/7) needed for 39-14log8 n <= 7:", 8**(16/7))
    print("elapsed", time.time() - t0)

def sieve(N):
    # G(i) = i*H(i) is an integer: prod p^(a-1)(p + a(p-1)), and 3^a(1+2a) at 3.
    t0 = time.time()
    spf = list(range(N + 1))
    for p in range(2, isqrt(N) + 1):
        if spf[p] == p:
            for q in range(p*p, N + 1, p):
                if spf[q] == q: spf[q] = p
    G = [0, 1] + [0] * (N - 1)
    first = None; viol = 0
    for i in range(2, N + 1):
        p = spf[i]; j = i; a = 0
        while j % p == 0: j //= p; a += 1
        loc = 3**a * (1 + 2*a) if p == 3 else p**(a - 1) * (p + a*(p - 1))
        G[i] = G[j] * loc
        if G[i] > 249 * i:
            viol += 1
            if first is None: first = i
    print("first i with H(i) > 249:", first, " H =", Fr(G[first], first), " count of i<=N with H>249:", viol)
    hmax = max(range(210, first), key=lambda i: Fr(G[i], i))
    print("max H on [210, first):", hmax, Fr(G[hmax], hmax), float(Fr(G[hmax], hmax)))
    print("H(2162160) direct:", Fr(G[2162160], 2162160))
    print("sieve elapsed", time.time() - t0)

if __name__ == "__main__":
    main()
    sieve(2162160)
    print("DONE")
