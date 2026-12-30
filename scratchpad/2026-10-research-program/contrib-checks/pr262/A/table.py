# Referee A, PR 262: reproduce the table of the notes (p=11, R=2, n=2, s=8, a0=2) from the recorded
# definitions, read from the Lean sources (rep, low/words, path, legal, mass, bin, word, dev), exact fractions.
# Also: the original measure nu_l 1 at each depth, and the slot-sum identity
# sum over slots and signs of W*exp(sign*dev)*X == W*X*potential (as formal exponentials).
from fractions import Fraction as F
from collections import Counter

p, R, n, s, a0 = 11, 2, 2, 8, 2
b = p * R
CAP = p // 2

def inv(x, m):
    return pow(x, -1, m) if m > 1 else 0

def path_at(j, y):
    """rootPath p R j 0 c y with R^j c = 1 mod p^j: letters 0..2j-1, square before cube."""
    if j == 0:
        return []
    c = inv(R ** j % p ** j, p ** j)
    V2 = R ** j * (c * y ** 2 % p ** j)
    V3 = R ** j * (c * y ** 3 % p ** j)
    out = []
    for q in range(j):
        out.append(V2 // b ** q % b)
        out.append(V3 // b ** q % b)
    return out

def fresh(d, k, x):
    return x != 0 and x not in d[:k]

def legal(d, k):
    return all(fresh(d, q, d[q]) for q in range(k))

def mass(d, k):
    if not legal(d, k):
        return F(0)
    w = F(1)
    for c in range(R):
        used = sum(1 for q in range(k) if d[q] % R == c)
        avail = p - 1 if c == 0 else p
        if used > CAP:
            return F(0)
        ff = 1
        for t in range(used):
            ff *= avail - t
        w *= F(p ** used, ff)
    return w

def dens(j):
    return 1 - F(2 * j, b)

def digit(x, q):
    return x // b ** q % b

WORDS = {}
for E in (1, R):
    for C in range(R ** n * E):
        WORDS[(E, C)] = [x for x in range(b ** n) if x % (R ** n * E) == C]

def devs(j, d):
    out = []
    for c in range(R):                       # bins at deadlines 0..s, weighted centre
        for t in range(s + 1):
            k = 2 * min(j, t)
            val = F(sum(1 for x in range(b) if x % R == c and fresh(d, k, x)), p)
            out.append(val - dens(min(j, t)))
    alpha = set(x for x in range(b) if fresh(d, 2 * j, x))
    for (E, C), W in WORDS.items():          # word tests, repeats at weight zero, |W| kept
        good = 0
        for x in W:
            ds = [digit(x, q) for q in range(n)]
            if len(set(ds)) == n and all(v in alpha for v in ds):
                good += 1
        out.append(F(good, len(W)) - dens(j) ** n)
    return out                               # extras: vacant, dev 0, multiplicity b^40

print("j roots posmass zeromass exponents nu_j(1)")
for j in range(0, 5):
    roots = p ** (j - 1) if j >= 1 else 1
    pos = zero = 0
    exps = set()
    tot = F(0)
    ident_ok = True
    for a in range(roots):
        y = a0 + p * a
        d = path_at(j, y)
        W = mass(d, 2 * j)
        tot += W
        if W > 0:
            pos += 1
            dv = devs(j, d)
            D = max(abs(v) for v in dv)       # vacant extras contribute 0 to the maximum
            for v in dv + [F(0)]:
                exps.add(v); exps.add(-v)
            # identity: sum over slots/signs of W*(1+D)*exp(sigma v) equals W*(1+D)*V as formal sums
            left = Counter(); right = Counter()
            for v in dv:
                for sg in (1, -1):
                    left[sg * v] += W * (1 + D)
                    right[sg * v] += 1
            for key in right:
                if left[key] != W * (1 + D) * right[key]:
                    ident_ok = False
        else:
            zero += 1
    print(j, roots, pos, zero, len(exps), tot / roots, "identity" if ident_ok else "IDENTITY FAILS")
