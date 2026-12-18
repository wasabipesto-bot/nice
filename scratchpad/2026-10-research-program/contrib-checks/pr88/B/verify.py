"""Referee B, PR 88: brute-force J, K from the definitions (long division for the high digits, b-adic inversion
for the low digits), to compare with ends.c.  Usage: python3 verify.py MMAX NRAND  -> writes pairs to stdin of
ends.c and compares (run as: python3 verify.py gen ... > in; ./ends < in > out; python3 verify.py cmp in out)."""
import sys, random, math

def high_digits(num, den, b, n):
    r = num % den; out = []
    for _ in range(n):
        r *= b; out.append(r // den); r %= den
    return out

def low_digits(num, den, b, n):
    B = b ** n
    v = num * pow(den, -1, B) % B
    out = []
    for _ in range(n):
        out.append(v % b); v //= b
    return out

def JK(m, x):
    b = m + 1; L = -(-b // 5); Lm1 = L - 1
    n = Lm1 + 2
    hs = high_digits(x * x, m * m, b, n)          # hs[i] = digit position i+1
    hc = high_digits(x ** 3, m ** 3, b, n)
    z2 = 0
    while hs[z2] == 0: z2 += 1
    z3 = 0
    while hc[z3] == 0: z3 += 1
    K = 0
    for u in range(0, Lm1 + 1):
        sq = [hs[p - 1] for p in range(z2 + 1, u - 3 + 1)]
        cu = [hc[p - 1] for p in range(z3 + 1, u - 4 + 1)]
        allv = sq + cu
        if len(set(allv)) == len(allv): K = u
        else: break
    K = max(K, 7)
    ls = low_digits(x * x, m * m, b, n)
    lc = low_digits(-x ** 3, m ** 3, b, n)
    J = 0
    for v in range(0, Lm1 + 1):
        allv = ls[:v] + lc[:v]
        if len(set(allv)) == len(allv): J = v
        else: break
    return J, K

if __name__ == "__main__":
    if sys.argv[1] == "gen":
        mmax, nrand, seed = int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
        rnd = random.Random(seed)
        for m in range(8, mmax + 1):
            for x in range(1, m):
                print(m, x)
        for _ in range(nrand):
            m = rnd.randrange(mmax, 3000)
            print(m, rnd.randrange(1, m))
    elif sys.argv[1] == "cmp":
        bad = 0; n = 0; mx = 0
        for line in open(sys.argv[2]):
            m, x, J, K = map(int, line.split())
            J2, K2 = JK(m, x); n += 1
            if (J, K) != (J2, K2):
                bad += 1
                if bad < 20: print("MISMATCH", m, x, (J, K), (J2, K2))
        print("compared", n, "mismatches", bad)
