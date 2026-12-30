# Referee A, PR 270: exact enumeration of the starting measure of C4.36 sec. 2, written from the record
# (offset-words NOTES sec. 2 and the recorded Lean definitions rep / rootPath / Law.mass / Average.nu).
# Standard library only. Size limit: at most LIMIT roots per (p, R, depth).
import sys, math
from fractions import Fraction as F
from math import gcd

LIMIT = 30000

def inv(R, p, i):
    return pow(R**i, -1, p**i) if i > 0 else 0

def word(p, R, i, c, y):
    """2i letters: digit j of V_2, digit j of V_3, j = 0..i-1; V_e = R^i (c y^e mod p^i)."""
    b = p*R
    V = [R**i * ((c*pow(y, e)) % p**i) for e in (2, 3)]
    out = []
    for j in range(i):
        out.append(V[0] // b**j % b)
        out.append(V[1] // b**j % b)
    return out

def legal(w):
    return all(x != 0 for x in w) and len(set(w)) == len(w)

def weight(p, R, w, cap=True):
    if not legal(w):
        return F(0)
    k = {}
    for x in w:
        k[x % R] = k.get(x % R, 0) + 1
    num = F(1)
    for cbin, kc in k.items():
        if cap and kc > p//2:
            return F(0)
        m = p - (1 if cbin == 0 else 0)
        ff = 1
        for t in range(kc):
            ff *= (m - t)
        if ff <= 0:
            return F(0)
        num *= F(p**kc, ff)
    return num

def loss(p, i): return F((i-1)*(2*i+3), p)

def depth_d(p):
    d = 1
    while d**5 < p**2:
        d += 1
    return d

def roots(p, i, a0=2):
    return [a0 + p*a for a in range(p**(i-1))]

def main():
    out = []
    P = lambda *s: out.append(" ".join(str(x) for x in s))
    primes = [5, 7, 11, 13, 17, 19, 23, 29]
    # 1. first pair at every prime 5..29 and R = 1..8 coprime, two inverse representatives
    bad1 = 0; n1 = 0
    for p in primes:
        for R in range(1, 9):
            if gcd(p, R) != 1: continue
            for shift in (0, 1, 3):
                c = inv(R, p, 1) + shift*p
                w = word(p, R, 1, c, 2)
                n1 += 1
                if not legal(w) or (w[0] % p, w[1] % p) != (4 % p, 8 % p):
                    bad1 += 1
    P("first pair: cases", n1, "failures", bad1)
    # mutant: root class y = 1 mod p: first letters coincide
    coinc = 0; nm = 0
    for p in primes:
        for R in range(1, 9):
            if gcd(p, R) != 1: continue
            w = word(p, R, 1, inv(R, p, 1), 1); nm += 1
            coinc += (w[0] == w[1])
    P("mutant root class 1: cases", nm, "first two letters equal in", coinc)

    # 2. the contributed rows R = 1, 2, 3 over primes 5..29 through depth d (d^5 >= p^2)
    for R in (1, 2, 3):
        pairs = last = fams = legalpar = attain = killed = diffoff = 0
        maxratio = F(0); viol = 0; diagviol = 0; injviol = 0; prefviol = 0; offconst_viol = 0
        repviol = 0
        for p in primes:
            if gcd(p, R) != 1: continue
            d = depth_d(p)
            for i in range(1, d+1):
                c = inv(R, p, i)
                c2 = c + 2*p**i
                for y in roots(p, i):
                    pairs += 1; last += (i == d)
                    w = word(p, R, i, c, y)
                    if w != word(p, R, i, c2, y): repviol += 1
                    if legal(w) and weight(p, R, w) == 0: killed += 1
                    if i < d:
                        l = i; fams += 1
                        cn = inv(R, p, l+1)
                        kids = [word(p, R, l+1, cn, y + p**l*t) for t in range(p)]
                        if any(k[:2*l] != w for k in kids): prefviol += 1
                        s0 = [k[2*l] for k in kids]; s1 = [k[2*l+1] for k in kids]
                        if len(set(s0)) < p or len(set(s1)) < p: injviol += 1
                        if sum(1 for k in kids if k[2*l] == k[2*l+1]) > 1: diagviol += 1
                        o0 = {x % R for x in s0}; o1 = {x % R for x in s1}
                        if len(o0) > 1 or len(o1) > 1: offconst_viol += 1
                        if o0 != o1: diffoff += 1
                        if legal(w):
                            legalpar += 1
                            nb = sum(1 for k in kids if not legal(k))
                            if nb > 4*l+3: viol += 1
                            if nb == 4*l+3: attain += 1
        P(f"row R={R}: pairs {pairs}, at last depth {last}, families {fams}, legal parents {legalpar}, "
          f"attain 4l+3 {attain}, exceed 4l+3 {viol}, legal paths killed by cap {killed}, "
          f"families with different new offsets {diffoff}, offset not constant in t {offconst_viol}, "
          f"prefix disagreements {prefviol}, non-injective new digit {injviol}, >1 diagonal lift {diagviol}, "
          f"words changed by inverse representative {repviol}")

    # 3. the two named examples
    p, R = 17, 1; l = 2; y = 138
    w = word(p, R, l, inv(R, p, l), y)
    fail = [t for t in range(p) if not legal(word(p, R, l+1, inv(R, p, l+1), y + p**l*t))]
    P("p=17 R=1 l=2 y=138: old digits", w, "y mod p", y % p, "y < p^l", y < p**l, "failing t", fail, "count", len(fail), "4l+3 =", 4*l+3)
    p, R, i, y = 7, 1, 2, 23
    w = word(p, R, i, inv(R, p, i), y)
    P("p=7 R=1 i=2 y=23: digits", w, "legal", legal(w), "weight with cap", weight(p, R, w), "without cap", weight(p, R, w, cap=False))

    # 4. failures and early at small (p, R, i) beyond the contributed depths, two representatives
    P("columns: p R i | illegal fraction | (i-1)(2i+3)/p | nu_i1 | 1-loss<=nu | nu<=exp(8i^2/p) | 4i<=p")
    fail_frac = 0; fail_low_in = 0; fail_up_in = 0
    first_fail = {}
    mut_den = 0; mut_cap = 0; mut_one = 0; mut_42 = 0; cases_in = 0
    for p in (5, 7, 11, 13, 17, 19, 23):
        for R in (1, 2, 3, 4, 6):
            if gcd(p, R) != 1: continue
            for i in range(1, 8):
                if p**(i-1) > LIMIT: break
                c = inv(R, p, i); c2 = c + 5*p**i
                ws = [word(p, R, i, c, y) for y in roots(p, i)]
                assert ws == [word(p, R, i, c2, y) for y in roots(p, i)]
                N = p**(i-1)
                ill = F(sum(1 for w in ws if not legal(w)), N)
                nu = sum((weight(p, R, w) for w in ws), F(0)) / N
                nu_nocap = sum((weight(p, R, w, cap=False) for w in ws), F(0)) / N
                nu_one = sum((F(1) if legal(w) and weight(p, R, w) == 0 else weight(p, R, w) for w in ws), F(0)) / N
                lo = 1 - loss(p, i) <= nu
                up = math.log(nu) <= 8*i*i/p - 1e-12 if nu > 0 else True
                inside = 4*i <= p
                if ill > loss(p, i): fail_frac += 1
                if inside:
                    cases_in += 1
                    if not lo: fail_low_in += 1
                    if not up: fail_up_in += 1
                    if not (1 - loss(p, i) <= nu / p): mut_den += 1
                if nu_nocap != nu: mut_cap += 1
                if nu_one != nu: mut_one += 1
                key = (p, R)
                if not lo and ('low', key) not in first_fail: first_fail[('low', key)] = i
                if not up and ('up', key) not in first_fail: first_fail[('up', key)] = i
                P(p, R, i, "|", f"{float(ill):.5f}", "|", f"{float(loss(p,i)):.5f}", "|", f"{float(nu):.6f}", "|", lo, "|", up, "|", inside)
    P("failures bound violated:", fail_frac)
    P("inside 4i<=p: cases", cases_in, "lower side of early fails", fail_low_in, "upper side fails", fail_up_in)
    P("first depth where a side fails (beyond 4i<=p):", sorted(first_fail.items()))
    P("mutant denominator p^i (nu/p) fails the lower side of early in", mut_den, "of", cases_in, "inside cases")
    P("mutant cap ignored changes nu in", mut_cap, "cases; capped paths at weight one changes nu in", mut_one, "cases")
    print("\n".join(out))

if __name__ == "__main__":
    main()
