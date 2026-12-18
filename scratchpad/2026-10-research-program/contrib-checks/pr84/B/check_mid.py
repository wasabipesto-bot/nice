# PR 84 referee B: pure-Python streaming check of arcs_b "one" outputs at large m (exercises the base-m arithmetic).
# Ends J, K from the definitions (stop at the first repeat), plain long division / plain b-adic division.
import sys, re

def hi(p, q, b):
    r = p
    while True:
        r *= b; d, r = divmod(r, q); yield d

def lo(p, q, b):
    qi = pow(q, -1, b)
    while True:
        d = (p * qi) % b; yield d; p = (p - d * q) // b

def endK(m, x):
    b = m + 1; L = -(-b // 5)
    hs, hc = hi(x * x, m * m, b), hi(x ** 3, m ** 3, b)
    s = [next(hs) for _ in range(3)]; c = [next(hc) for _ in range(3)]
    z2 = next(i for i in range(3) if s[i]); z3 = next(i for i in range(3) if c[i])
    seen = set(); sp = cp = 0
    def sd(p):
        return s[p - 1] if p <= 3 else next(hs)
    def cd(p):
        return c[p - 1] if p <= 3 else next(hc)
    u = 0
    while True:
        u += 1
        if u - 1 >= L - 1: return L - 1
        if u >= 4 and u - 3 >= z2 + 1:
            d = sd(u - 3)
            if d in seen: return max(u - 1, 7)
            seen.add(d)
        if u >= 5 and u - 4 >= z3 + 1:
            d = cd(u - 4)
            if d in seen: return max(u - 1, 7)
            seen.add(d)

def endJ(m, x):
    b = m + 1; ls, lc = lo(x * x, m * m, b), lo(-x ** 3, m ** 3, b)
    seen = set(); v = 0
    while True:
        v += 1
        a, c = next(ls), next(lc)
        if a in seen: return v - 1
        seen.add(a)
        if c in seen: return v - 1
        seen.add(c)

pat = re.compile(r"h=(\d+) m=(\d+) x=(\d+) eps=(-?\d+) end=(-?\d+)")
n = bad = 0
for line in open(sys.argv[1]):
    mt = pat.match(line)
    if not mt: continue
    h, m, x, eps, end = map(int, mt.groups())
    want = endK(m, x) if eps == 1 else endJ(m, x)
    n += 1
    if want != end: bad += 1; print("MISMATCH", line.strip(), want)
print(f"checked {n} ends; mismatches {bad}")
