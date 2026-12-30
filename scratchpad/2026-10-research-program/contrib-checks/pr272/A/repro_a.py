# Referee A, pull request 272: the contributed control totals recomputed from the definitions
# (letter/good/classes of UnitResidues, rep of line-energy, mass of PathMass with Bins.weight). Own code.
from fractions import Fraction as F
from math import gcd

MAXN = 100000  # size limit: no case with p^s above this is run

def digits2s(b, z, s):
    sq, cu = z*z, z*z*z
    return [(sq if j % 2 == 0 else cu) // b**(j//2) % b for j in range(2*s)]

def legal(L):
    return all(x != 0 and x not in L[:j] for j, x in enumerate(L))

def desc(m, k):
    r = 1
    for j in range(k): r *= m - j
    return r

T = dict(cases=0, y0depth=0, units=0, good=0, restricted=0, legal_images=0, zero=0, cross=0,
         last=0, capkill=0, mass58=0, ineq_fail=0, image_mismatch=0, word_mismatch=0)
for p in (5, 7, 11, 13, 17):
    for R in (1, 2, 3, 4):
        for s in range(1, 5):
            N = p**s
            assert N <= MAXN
            b = p*R; Rs = R**s
            T["cases"] += 1
            if s == ((b+3)//5)//2: T["y0depth"] += 1
            good = set()
            for e in range(N):
                if gcd(e, p) != 1: continue
                T["units"] += 1
                if legal(digits2s(b, Rs*e, s)): good.add(e)
            T["good"] += len(good)
            c = pow(Rs, -1, N)
            img = set(); M = F(0); nleg = 0
            for a in range(p**(s-1)):
                y = 2 + p*a
                eta = c*y % N
                img.add(eta)
                rep = {k: Rs*((c + 3*N)*y**k % N) for k in (2, 3)}   # another inverse representative
                L = [rep[2 if j % 2 == 0 else 3] // b**(j//2) % b for j in range(2*s)]
                if L != digits2s(b, Rs*eta, s): T["word_mismatch"] += 1
                T["restricted"] += 1
                if 0 in L: T["zero"] += 1
                if any(L[i] == L[j] for i in range(0, 2*s, 2) for j in range(1, 2*s, 2)): T["cross"] += 1
                if legal(L[:-1]) and not legal(L): T["last"] += 1
                if not legal(L): continue
                nleg += 1
                if eta not in good: T["image_mismatch"] += 1
                cnt = {}
                for x in L: cnt[x % R] = cnt.get(x % R, 0) + 1
                if max(cnt.values()) > p//2:
                    T["capkill"] += 1; continue
                w = F(1)
                for cc, k in cnt.items():
                    w *= F(p**k, desc(p-1 if cc == 0 else p, k))
                M += w
            if img != {e for e in range(N) if gcd(e, p) == 1 and Rs*e % p == 2}: T["image_mismatch"] += 1
            T["legal_images"] += nleg
            if M / p**(s-1) >= F(5, 8):
                T["mass58"] += 1
                if not (5*p**(s-1) <= 8*4**s*nleg <= 8*4**s*len(good) and F(p**(s-1), 2*9**s) <= len(good)):
                    T["ineq_fail"] += 1
print(T)
