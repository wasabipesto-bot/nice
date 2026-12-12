"""KT3 (round-3 kill test): exact enumeration from the definitions, bases lo..hi (b mod 5 != 1).
Families: G3 (3 || m, x = 3r, 0 < r < m/3, 3r^3 = +-1 mod m/3), G4' (4 | m, x even, gcd(x^2, m) = 4,
x^3 = tau mod m, tau in {+-8, +-16, +-24, +-32}, x not in F(m)), F(m) (as in PROOF.md).  Brute force families.
J, K from xlib (b-adic inverse / long division).  For every ordered pair a != c of digits in G3 u G4' u F, with at
least one digit in G3 or G4': end-passing iff K(a) + J(c) >= L; words u in [max(1, L - J(c)), min(K(a), L - 1)];
digit-sum congruence n^2(n+1) = m(m+1)/2 (mod m) with n = a u + c v (mod m); survivors get a full niceness check.
Prints every end-passing pair and a summary by pair type.  --fam g3|g4 restricts which family is enumerated."""
import sys, os, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from xlib import J, K_fast, digits, factor
from collections import Counter
lo, hi = int(sys.argv[1]), int(sys.argv[2]); which = sys.argv[3] if len(sys.argv) > 3 else 'both'
def v(n, p):
    e = 0
    while n % p == 0: n //= p; e += 1
    return e
def fams(b):
    m = b - 1; out = {}
    if which in ('both', 'g3') and m % 3 == 0 and m % 9:
        M = m // 3
        for r in range(1, M):
            y = 3 * pow(r, 3, M) % M
            if y == 1 % M or y == M - 1: out[3 * r] = 'G3'
    if which in ('both', 'g4') and m % 4 == 0:
        M = m // 4
        for r in range(1, 2 * M):
            x = 2 * r
            y = pow(x, 3, m); yc = y if y <= m // 2 else y - m
            if yc in (8, -8, 16, -16, 24, -24, 32, -32) and math.gcd(x * x, m) == 4:
                P = (x ** 3 - yc) // m
                inF = yc in (8, -8, 16, -16) and P % 4 == 0
                if inF:
                    if which == 'both' or x not in out: out.setdefault(x, 'F')
                else: out[x] = 'G4p'
    # F digits are needed for mixed pairs only when another family is present
    return out
stats = Counter(); words = Counter(); dsok = Counter(); nice = []; shapes = Counter()
for b in range(lo, hi + 1):
    m = b - 1
    if b % 5 == 1: continue
    fam = fams(b)
    if not any(v_ in ('G3', 'G4p') for v_ in fam.values()): continue
    L = -(-b // 5)
    Jd = {x: J(b, x, L) for x in fam}; Kd = {x: K_fast(b, x, L) for x in fam}
    for a, ta in fam.items():
        for c, tc in fam.items():
            if a == c or (ta == 'F' and tc == 'F'): continue
            if Kd[a] + Jd[c] < L: continue
            ty = ta + '-' + tc; stats[ty] += 1
            M = m // (3 if 'G3' in (ta, tc) and ta != 'F' and tc != 'F' else 4) if True else None
            us = range(max(1, L - Jd[c]), min(Kd[a], L - 1) + 1)
            nds = 0
            for u in us:
                vv = L - u; nm = (a * u + c * vv) % m
                words[ty] += 1
                if (nm * nm * (nm + 1) - m * (m + 1) // 2) % m == 0:
                    nds += 1; dsok[ty] += 1
                    n = a * ((b ** u - 1) // m) * b ** vv + c * ((b ** vv - 1) // m)
                    d = digits(n * n, b) + digits(n ** 3, b)
                    if len(d) == b and len(set(d)) == b: nice.append((b, a, c, u, vv)); print("NICE", b, a, c, u, vv, flush=True)
            f = factor(m)
            print("PAIR", b, ty, a, c, "K(a)=%d J(c)=%d L=%d" % (Kd[a], Jd[c], L), "words %d digitsum-ok %d" % (len(us), nds),
                  "m=" + "*".join("%d^%d" % (p, k) if k > 1 else str(p) for p, k in sorted(f.items())), flush=True)
print("SUMMARY range %d..%d fam=%s end-passing pairs by type %s; words %s; digit-sum survivors %s; nice %s" % (lo, hi, which, dict(stats), dict(words), dict(dsok), nice))
