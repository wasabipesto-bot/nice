# Q9 checks: complete cubic sums to prime powers, unit sums, Theorems B and C.
import cmath, math, random
TAU = 2 * math.pi
def ex(x):
    return cmath.exp(1j * TAU * x)

def complete(p, s, a=1, units=False):
    q = p ** s
    tot = 0
    for x in range(q):
        if units and x % p == 0:
            continue
        tot += ex((a * pow(x, 3, q)) / q)
    return tot

print("(a) complete sums |S(p^s)| vs p^(2k) at s=3k, and recursion S(s)=p^2 S(s-3)")
for p, smax in ((5, 8), (7, 7), (11, 5), (13, 5)):
    S = {}
    for s in range(0, smax + 1):
        S[s] = complete(p, s, a=2) if s > 0 else 1
    worst = 0
    for s in range(3, smax + 1):
        worst = max(worst, abs(S[s] - p * p * S[s - 3]))
    print(p, [round(abs(S[s]), 6) for s in range(smax + 1)], "max|S(s)-p^2S(s-3)| =", "%.2e" % worst)

print("(b) unit-restricted complete sums, s >= 2 (expect 0 for p != 3)")
for p, smax in ((5, 7), (7, 6), (11, 5), (2, 16), (3, 11)):
    print(p, ["%.1e" % abs(complete(p, s, a=1, units=True)) for s in range(2, smax + 1)])

def prog_sum(p, s, a, U, Y, r0, q0):
    q = p ** s
    k = -(-s // 3)
    tot = 0
    N = 0
    cnt = 0
    n0 = U + ((r0 - U) % q0)
    for n in range(n0, U + Y, q0):
        tot += ex((a * pow(n, 3, q)) / q)
        cnt += 1
        if n % p ** k == 0:
            N += 1
    return tot, N, cnt

print("(c) Theorems B and C on random progressions (q > Y: incomplete)")
random.seed(9)
worstB = 0.0
worstC = 0.0
rows = 0
for p in (2, 3, 5, 7, 11, 13):
    for trial in range(40):
        s = random.randint(3, 40)
        q = p ** s
        if q > 10 ** 13:
            continue
        q0 = random.choice([1, 4, 6, 12, 10, 22, 26, 30])
        if q0 % p == 0:
            q0 = 1
        Y = random.randint(1000, 60000)
        U = random.randint(0, 10 ** 9)
        a = random.randrange(1, q)
        while a % p == 0:
            a = random.randrange(1, q)
        r0 = random.randrange(q0)
        tot, N, cnt = prog_sum(p, s, a, U, Y, r0, q0)
        lq = 1 + math.log(q)
        B = 3 * p * Y / (q0 * q ** (1 / 3)) + 2 + 6.2 * math.sqrt(p * q) * lq
        worstB = max(worstB, abs(tot) / B)
        if p >= 5 and s % 3 == 0:
            C = 2.2 * math.sqrt(p * q) * lq
            worstC = max(worstC, abs(tot - N) / C)
        rows += 1
print("cases", rows, "max |Sum|/B-bound = %.3f" % worstB, " max |Sum-N|/C-bound (p>=5, 3|s) = %.3f" % worstC)

print("(c') Theorem C main term visible: p=5,7, 3|s, q^(5/6) << Y")
for p, s, Y in ((5, 6, 200000), (7, 6, 300000), (5, 9, 400000), (11, 3, 50000)):
    q = p ** s
    tot, N, cnt = prog_sum(p, s, 1, 123457, Y, 1, 1)
    print(p, s, "q=%d Y=%d" % (q, Y), "E=%.5f%+.5fi" % (tot.real / cnt, tot.imag / cnt), "q^(-1/3)=%.5f" % (q ** (-1 / 3)),
          "N/cnt=%.5f" % (N / cnt), "|Sum-N|=%.1f" % abs(tot - N), "sqrt(pq)log q=%.1f" % (math.sqrt(p * q) * (1 + math.log(q))))
