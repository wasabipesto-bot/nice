# Test of Theorem R (local rectangles) of C4-QT.md on the local profile graphs of rect.py (built from Theorem C,
# itself checked by check_class.py). For p, a, s, e and a cofactor m (b = p^a m, gcd(m, p) = 1), every local
# MAXIMAL rectangle (A, S) (closure computed by brute force) is checked to be of one of the two kinds:
#  (R-S): no x-profile of A carries a class; with alpha = min v over A, gamma = min v over S (inf if S = {0}):
#         A = all x-profiles with v >= alpha, S = all y-profiles with v >= gamma, and the three family
#         inequalities hold at (alpha, gamma) (hence alpha + gamma >= a(s + 2e/3) - 2t/3);
#  (R-L): e = 1, p = 1 mod 3; xi0 = min v over A has 3 xi0 < a; every y-profile of S has v = a s + xi0 and a
#         class; the class-free part of A is exactly {v >= a - 2 xi0}; with W = classes of A at v = xi0,
#         V = classes of S: |V| <= 2, |W| <= 2, (|W| + 1)|V| <= 4, and W x V is a maximal rectangle of the
#         class graph Q(w, v) = 0 mod p^(a - 3 xi0).
# Mutants: 'V1' claims |V| <= 1; 'shift' claims the class-free part is {v >= a - 2 xi0 + 1}.
import sys
import rect

def check(p, a, s, e, m, mut):
    b = p ** a * m
    BIG = p ** (a * (3 * s + e) + 4)
    XP, YP, bic = rect.local(b, p, a, s, e, BIG, BIG)
    t = 1 if p == 3 else 0
    nS = nL = bad = 0
    first = None
    for A, S in bic:
        if not A:
            continue
        vxs = [XP[i][0] for i in A]
        clsA = [i for i in A if XP[i][1] is not None]
        if not clsA:
            alpha = min(vxs)
            vys = [YP[j][0] for j in S if YP[j][0] is not None]
            gamma = min(vys) if vys else None
            okA = set(A) == {i for i, px in enumerate(XP) if px[0] >= alpha}
            okS = set(S) == {j for j, py in enumerate(YP) if py[0] is None or (gamma is not None and py[0] >= gamma)}
            if gamma is None:
                fam = 3 * alpha >= a * e
            else:
                fam = (3 * alpha >= a * e and 2 * alpha + gamma + t >= a * (s + e) and alpha + 2 * gamma + t >= a * (2 * s + e))
            ok = okA and okS and fam
            nS += 1
        else:
            xi0 = min(vxs)
            k = a - 3 * xi0
            ok = (e == 1 and p % 3 == 1 and 3 * xi0 < a)
            ok = ok and all(YP[j][0] == a * s + xi0 and YP[j][1] is not None for j in S)
            free = {i for i in A if XP[i][1] is None}
            shift = 1 if mut == 'shift' else 0
            ok = ok and free == {i for i, px in enumerate(XP) if px[1] is None and px[0] >= a - 2 * xi0 + shift}
            W = {XP[i][1] for i in clsA}
            V = {YP[j][1] for j in S}
            ok = ok and all(XP[i][0] == xi0 for i in clsA)
            vb = 1 if mut == 'V1' else 2
            ok = ok and len(V) <= vb and len(W) <= 2 and (len(W) + 1) * len(V) <= 4
            q = p ** k
            G = lambda w, v: (w * w + 3 * w * v + 3 * v * v) % q == 0
            allW = {px[1] for px in XP if px[0] == xi0 and px[1] is not None}
            allV = {py[1] for py in YP if py[0] == a * s + xi0 and py[1] is not None}
            ok = ok and all(G(w, v) for w in W for v in V)
            ok = ok and all(not all(G(w, v) for v in V) for w in allW - W) and all(not all(G(w, v) for w in W) for v in allV - V)
            nL += 1
        if not ok:
            bad += 1
            if first is None:
                first = (A, S)
    return nS, nL, bad, first

if __name__ == '__main__':
    mut = sys.argv[1] if len(sys.argv) > 1 else None
    tot = [0, 0, 0]
    firstbad = None
    for p in [2, 3, 5, 7, 11, 13, 19, 31, 37]:
        for a in range(1, 6 if p <= 13 else 4):
            if p ** a > 2500:
                continue
            for s in range(1, 5):
                for e in (0, 1):
                    for m in (2, 3, 5, 6, 10):
                        if m % p == 0:
                            continue
                        nS, nL, bad, first = check(p, a, s, e, m, mut)
                        tot[0] += nS; tot[1] += nL; tot[2] += bad
                        if bad and firstbad is None:
                            firstbad = (p, a, s, e, m, first)
    print('mutant=%s: local maximal rectangles of kind (R-S) %d, of kind (R-L) %d, failures %d, first %s'
          % (mut, tot[0], tot[1], tot[2], firstbad), flush=True)
