"""Referee B, PR 202: guard (a), summation (d), clearing criterion, M and density (f).
Standard library only; exact integers and fractions.  Mutants must fail."""
from fractions import Fraction as Fr
from math import gcd, comb
import sys

def guard_tests():
    print("== guard: a = G - w, w < floor(G/2)+1, G = floor(3*eta*floor((b+3)/5)) ==")
    for (n, d) in [(1, 20), (2, 43), (1, 137), (1, 1000), (3, 61)]:
        # eta = n/d; b from the first with eta*b >= 20 up to 2*10^5 beyond it
        b0 = -(-20 * d // n)
        bad = 0; worst = Fr(0); bad_m3 = 0; bad_full = 0; minthr = None
        for b in range(2, b0 + 200000):
            L = (b + 3) // 5
            G = (3 * n * L) // d
            amin = G - (G // 2)          # least a over the window
            ok = 4 * amin * d >= n * b   # 4a >= eta b
            if b >= b0:
                if not ok: bad += 1
                r = Fr(n * b, d * amin) if amin > 0 else None
                if r is not None and r > worst: worst = r
                if not (3 * amin * d >= n * b): bad_m3 += 1          # mutant: 3a >= eta b
                if not (4 * 1 * d >= n * b): bad_full += 1            # mutant: window w < G (a = 1)
            else:
                if not ok: minthr = b   # largest b below the threshold that fails
        thr = None if minthr is None else Fr(n * minthr, d)
        print(f"eta={n}/{d}: fails at cuts with eta*b>=20: {bad}; max eta*b/a_min = {float(worst):.5f} (<=4 needed);"
              f" mutant 3a: {bad_m3} fails; mutant full window: {bad_full} fails;"
              f" largest failing eta*b below 20: {None if thr is None else float(thr)}")

def clearing_small():
    print("== clearing criterion (exact, small): all q<=H have b-part | b^a  <=>  all p|b: p^(a e_p + 1) > H ==")
    def fac(x):
        f = {}; p = 2
        while p * p <= x:
            while x % p == 0: f[p] = f.get(p, 0) + 1; x //= p
            p += 1
        if x > 1: f[x] = f.get(x, 0) + 1
        return f
    mism = 0; suff_bad = 0; mut_bad = 0; cases = 0
    for b in range(2, 121):
        F = fac(b)
        for a in range(1, 4):
            ba = b ** a
            for H in range(1, 260, 3):
                cleared = True
                for q in range(1, H + 1):
                    # b-part of q
                    qq = q; q1 = 1
                    for p in F:
                        while qq % p == 0: qq //= p; q1 *= p
                    if ba % q1: cleared = False; break
                crit = all(p ** (a * e + 1) > H for p, e in F.items())
                cases += 1
                if cleared != crit: mism += 1
                suff = all(H <= (p ** e) ** a for p, e in F.items())     # the notes' sufficient form
                if suff and not cleared: suff_bad += 1
                mut = all(H <= (p ** e) ** a * p for p, e in F.items())  # mutant: allows p^(ae+1) <= H
                if mut and not cleared: mut_bad += 1
    print(f"cases {cases}: criterion mismatches {mism}; sufficient form H<=A^a fails {suff_bad}; mutant H<=p*A^a fails {mut_bad} (must be >0)")

def summation():
    print("== summation: E_i = 16^i*64*(c^-(m-1)/4 + b^-m/32), m=floor(i/6), i>=1153, b=2^120000, c=2^k ==")
    s = 120000
    for k in [96, 97, 110, 150, 200]:
        # log2 of each term, upper bound 4i+7-min(k(m-1)/4, s m/32)
        tot = Fr(0); first = None; nondecr = False; prev = None
        for i in range(1153, 1153 + 6 * 4000):
            m = i // 6
            ex = 4 * i + 7 - min(Fr(k * (m - 1), 4), Fr(s * m, 32))
            if first is None: first = ex
            if prev is not None and i % 6 == 5 and ex >= prev: nondecr = True
            if i % 6 == 5: prev = ex
            # 2^ex as float is fine for the comparison (ex rational, bounded)
            if ex > -1000: tot += Fr(2 ** float(ex)).limit_denominator(10 ** 30) if ex < 900 else Fr(10 ** 270)
        print(f"k={k}: log2 first term {float(first):.2f}; worst-subsequence non-decreasing: {nondecr};"
              f" partial sum (24000 steps) ~ {float(tot):.3e}  budget 1/1000 -> {'OK' if tot <= Fr(1,1000) else 'FAILS'}")
    # notes' telescoping at k=200: E_i <= 2^-4i needs 8i+7 <= 50(m-1)
    first_ok = min(i for i in range(1, 5000) if all(8 * j + 7 <= 50 * (j // 6 - 1) for j in range(i, i + 12)))
    print(f"8i+7 <= 50(m-1) holds for all i >= {first_ok} (notes need i >= 1153)")
    # mutant: per-step error constant eps (no geometric decay), summed over g ~ b/8 steps
    print("mutant 'constant per-step error times number of steps': eps*(g-1152) with g=b/8 exceeds 1/1000 once g > 1152+1/(1000 eps)")

def tv_divisor():
    print("== TV divisor charge per component: (1+e r)^16 <= A^m, r<=6m, m>=192 ==")
    bad = 0; lowest = {}
    for p in [2, 3, 5, 7, 11, 13, 101, 65537]:
        for e in range(1, 40):
            A = p ** e
            for m in (192, 193, 200, 500):
                r = 6 * m
                ok = (1 + e * r) ** 16 <= A ** m
                if A >= 2 ** 200 and not ok: bad += 1
                if ok: lowest[(p, m)] = min(lowest.get((p, m), A), A)
    print(f"failures with A >= 2^200: {bad}; smallest A that passes at m=192 per prime: "
          + ", ".join(f"p={p}:{lowest[(p,192)]}" for p in [2, 3, 5, 7, 11, 13]))
    # many components: b = product of primes p <= X each to least power >= X; check tau(b^r)^16 <= b^m exactly via logs-free ints
    X = 60
    ps = [p for p in range(2, X + 1) if all(p % q for q in range(2, int(p ** 0.5) + 1))]
    comps = []
    for p in ps:
        e = 1
        while p ** e < X: e += 1
        comps.append((p, e))
    m = 192; r = 6 * m
    tau = 1; bm = 1
    for p, e in comps: tau *= (1 + e * r); bm *= (p ** e) ** m
    print(f"b = prod over {len(comps)} primes <= {X} (components in [X, X^2)): tau(b^r)^16 <= b^m: {tau ** 16 <= bm}")

def density_and_M():
    print("== density of {admissible, c(b) >= K} over a full period, and multiples of M ==")
    def primes_below(K): return [p for p in range(2, K) if all(p % q for q in range(2, int(p ** 0.5) + 1))]
    for K in [6, 7, 8, 9, 10]:
        ps = primes_below(K); D = {}
        for p in ps:
            x = p
            while x < K: x *= p
            D[p] = x
        per = 1
        for p in ps: per = per * D[p] // gcd(per, D[p])
        per = per * 20 // gcd(per, 20)
        cnt = 0
        for b in range(per):
            if b % 4 == 3 or b % 5 == 1: continue
            if all(b % p != 0 or b % D[p] == 0 for p in ps): cnt += 1
        f = Fr(1)
        for p in ps:
            if p == 2: f *= Fr(1, 4) + Fr(1, D[2])
            elif p == 5: f *= Fr(3, 5) + Fr(1, D[5])
            else: f *= 1 - Fr(1, p) + Fr(1, D[p])
        if 5 not in ps: f *= Fr(3, 5) + Fr(1, 5)   # K <= 5: 5 is a whole component >= K automatically
        print(f"K={K}: period {per}, count {cnt}, density {Fr(cnt, per)}, formula {f}, equal: {Fr(cnt, per) == f}")
    def fac(x):
        f = {}; p = 2
        while p * p <= x and p < 10 ** 5:
            while x % p == 0: f[p] = f.get(p, 0) + 1; x //= p
            p += 1
        if x > 1: f[x] = f.get(x, 0) + 1
        return f
    from math import factorial
    bad = 0
    for K, N in [(6, 1000), (7, 37), (10, 5)]:
        M = 20 * (N + 1) * factorial(K) ** K
        for t in range(1, 41):
            b = M * t
            fb = {}
            for part in (20, N + 1, t):
                for p, e in fac(part).items(): fb[p] = fb.get(p, 0) + e
            for p, e in fac(factorial(K)).items(): fb[p] = fb.get(p, 0) + e * K
            ok = b >= N and b % 4 != 3 and b % 5 != 1 and all(p ** e >= K for p, e in fb.items())
            if not ok: bad += 1
    print(f"multiples of M=20(N+1)(K!)^K, 3 (K,N) pairs x 40 multiples: failures {bad}")
    # mutant: M = 20(N+1)K! (power K dropped) must fail somewhere
    K, N = 9, 1; M = 20 * (N + 1) * factorial(K)
    f = fac(M)
    print(f"mutant M=20(N+1)K! at K=9: components {f} -> large K: {all(p ** e >= K for p, e in f.items())} (must be False)")

if __name__ == "__main__":
    which = sys.argv[1:] or ["guard", "clear", "sum", "tv", "dens"]
    if "guard" in which: guard_tests()
    if "clear" in which: clearing_small()
    if "sum" in which: summation()
    if "tv" in which: tv_divisor()
    if "dens" in which: density_and_M()
    print("DONE")
