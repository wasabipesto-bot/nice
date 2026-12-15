# Referee C: validate endsC lo/hi against direct big-integer expansions at small M.
import sys, subprocess
def frac_digits(num, den, b, n):  # digits 1..n after the point of num/den
    out = []; r = num % den
    for _ in range(n):
        r *= b; out.append(r // den); r %= den
    return out
def badic(num, den, b, n):  # low n digits of b-adic num/den, gcd(den,b)=1
    mod = b**n; v = (num * pow(den, -1, mod)) % mod
    out = []
    for _ in range(n): out.append(v % b); v //= b
    return out
def lowend(c, m, C):
    b = m+1; sq = badic(c*c, m*m, b, C); cu = badic(-c**3, m**3, b, C); seen = set()
    for v in range(1, C+1):
        for d in (sq[v-1], cu[v-1]):
            if d in seen: return v
            seen.add(d)
    return C+1
def highend(a, m, C):
    b = m+1; sq = frac_digits(a*a, m*m, b, C+5); cu = frac_digits(a**3, m**3, b, C+5)
    z2 = 0
    while sq[z2] == 0: z2 += 1
    z3 = 0
    while cu[z3] == 0: z3 += 1
    seen = set()
    for u in range(1, C+1):
        js, jc = u-3, u-4
        if js >= z2+1:
            d = sq[js-1]
            if d in seen: return u
            seen.add(d)
        if jc >= z3+1:
            d = cu[jc-1]
            if d in seen: return u
            seen.add(d)
    return C+1
bad = 0; n = 0
pend = []; items = []
for line in open(sys.argv[1]):
    if line.strip().startswith("x="): pend.append(line)
    if line.startswith("M="):
        mm = 9*int(line.split()[0][2:]); items += [(mm, l) for l in pend]; pend = []
for m, line in items:
    C = -(-177*m // 2000)
    if True:
        p = dict(kv.split("=") for kv in line.split())
        x = int(p["x"]); lo = int(p["lo"]); hi = int(p["hi"])
        L2 = lowend(x, m, C); H2 = highend(x, m, C); n += 1
        if (L2, H2) != (lo, hi): bad += 1; print("MISMATCH", m, x, lo, hi, L2, H2)
print("checked", n, "mismatches", bad)
