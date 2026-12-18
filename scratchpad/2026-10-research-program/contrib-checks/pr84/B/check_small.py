# PR 84 referee B: independent pure-Python check of arcs_b's J, K and first window collision for small m.
# Reads the output of `arcs_b small MMAX` (lines "h=.. m=.. x=.. eps=.. end=.. k=.. rho=..") from a file.
# Everything from the definitions of [C12]: plain long division (high) and plain b-adic division (low).
import sys, re

def high_digits(p, q, b, n):  # digits 1..n after the point of p/q, 0 <= p < q
    out, r = [], p
    for _ in range(n):
        r *= b; out.append(r // q); r %= q
    return out

def low_digits(p, q, b, n):  # b-adic digits 0..n-1 of p/q, gcd(q, b) = 1 (p any integer)
    qi = pow(q, -1, b); out = []
    for _ in range(n):
        d = (p * qi) % b; out.append(d); p = (p - d * q) // b
    return out

def ends(m, x):
    b = m + 1; L = -(-b // 5); E = -(-m // 10)
    n = L + 5
    hs = high_digits(x * x, m * m, b, n); hc = high_digits(x ** 3, m ** 3, b, n)
    ls = low_digits(x * x, m * m, b, n); lc = low_digits(-x ** 3, m ** 3, b, n)
    z2 = 0
    while hs[z2] == 0: z2 += 1
    z3 = 0
    while hc[z3] == 0: z3 += 1
    K = 7
    for u in range(1, L):  # largest u <= L-1 with forced digits distinct
        vals = [hs[j - 1] for j in range(z2 + 1, u - 2)] + [hc[j - 1] for j in range(z3 + 1, u - 3)]
        if len(set(vals)) == len(vals): K = max(K, u)
        else: break
    J = 0
    for v in range(1, L):
        vals = ls[:v] + lc[:v]
        if len(set(vals)) == len(vals): J = v
        else: break
    # first window collisions
    sqh = {}
    for j in range(2, E - 2):  # j in [2, E-3]
        sqh.setdefault(hs[j - 1], j - 1)
    kh = 0
    for k in range(2, E - 4):  # k in [2, E-5], cube position k+1
        if hc[k] in sqh: kh = k; break
    sql = set(ls[kap] for kap in range(2, E - 2))  # kappa in [2, E-3]
    kl = 0
    for kk in range(1, E + 1):  # cube low position kk-1
        if lc[kk - 1] in sql: kl = kk; break
    return J, K, kh, kl

def main():
    pat = re.compile(r"h=(\d+) m=(\d+) x=(\d+) eps=(-?\d+) end=(-?\d+) k=(\d+) rho=(\d+)")
    n = bad = 0; seen = {}
    for line in open(sys.argv[1]):
        mt = pat.match(line)
        if not mt: continue
        h, m, x, eps, end, k, rho = map(int, mt.groups())
        key = (m, x)
        if key not in seen: seen[key] = ends(m, x)
        J, K, kh, kl = seen[key]
        want_end = K if eps == 1 else J
        want_k = kh if eps == 1 else kl
        lim = 4 * int((2 * m) ** 0.5 + 3 * h * h + 1) + 100
        if want_k > lim: want_k = 0
        n += 1
        if want_end != end or want_k != k:
            bad += 1
            if bad <= 20: print("MISMATCH", line.strip(), "python:", J, K, kh, kl)
    print(f"checked {n} ends on {len(seen)} digits; mismatches {bad}")

main()
