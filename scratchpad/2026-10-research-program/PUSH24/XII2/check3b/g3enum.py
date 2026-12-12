"""G3-G3 end-passing pairs from the definitions and membership of M in E3 (my implementation of Theorem M3's items).
G3(m): 3 || m, M = m/3, x = 3r, 0<r<M, 3r^3 = +-1 mod M.  Cross-check: = {x : gcd(x^2,m)=3, x^3 = +-9 mod m}.
J, K from check2/lib2.py (b-adic / long division); digit-sum congruence; full niceness test of survivors.
Usage: g3enum.py lo hi   |  g3enum.py census Mlo Mhi"""
import sys, math, time
sys.path.insert(0, '/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII2/check2')
sys.path.insert(0, '/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII2/check2b')
from lib2 import J_of, K_of, factor
from dc import to_digits
t0 = time.time()


def closed(M):
    """Which of Theorem M3's items 1-3 applies (None if M in E3, threshold ignored)."""
    Lm = (3 * M + 1) / 5
    f = (M & -M).bit_length() - 1; Mp = M >> f
    fM = factor(M) if M > 1 else {}
    ds = [d for d in fM if d % 2 == 1] + ([1] if f >= 2 else [])
    for d in ds:
        s = 2 ** (f + 2) * d; sp = s * (-(-16 // s))
        if 9 * sp * sp <= 4 * M:
            R = M / (2 * d) + 2 * d + sp if f == 0 else M / (2 ** f * d) + 2 ** (f + 1) * d + sp
            if 2 * R + 6 < Lm:
                return "W3"
    for D, k in fM.items():
        if D % 2 == 1 and k == 1:
            H = M // D; m = 3 * M
            w = 18 * D * (m + 1) / m ** 2
            N = (math.ceil(0.29 * M) - 1 - 2 * D) // H
            n = (N - 1) // 2
            if 4 * w < 1 and n >= 1 and n * n / D >= 2 * w and 0.58 * M + 6 < Lm:
                return "T3"
    for D, k in fM.items():
        if D >= 37 and k >= 2 and 2 * (8 * M / D + 1) + 6 < Lm:
            return "Q3"
    return None


if sys.argv[1] == "census":
    Mlo, Mhi = int(sys.argv[2]), int(sys.argv[3])
    cnt = {}; other = []
    for M in range(Mlo, Mhi):
        if M % 3 == 0: continue
        c = closed(M)
        if c is None:
            f = factor(M)
            if (len(f) == 1 and f.get(M) == 1) or (M % 2 == 0 and len(factor(M // 2)) == 1 and M // 2 > 2 and factor(M // 2).get(M // 2) == 1):
                c = "E3: P or 2P"
            else:
                c = "E3: other"; other.append(M)
        cnt[c] = cnt.get(c, 0) + 1
    print("census M in [%d,%d), 3 not | M: %s" % (Mlo, Mhi, cnt))
    print("E3 other:", other)
    sys.exit()

lo, hi = int(sys.argv[1]), int(sys.argv[2])
nb = npair = nin = nout = nw = nsurv = nnice = mism = 0
shapes = {}
for b in range(lo, hi):
    m = b - 1
    if m % 3 or m % 9 == 0 or b % 5 == 1 or b < 11: continue
    M = m // 3; L = -(-b // 5)
    G = sorted(3 * r for r in range(1, M) if (3 * r ** 3 - 1) % M == 0 or (3 * r ** 3 + 1) % M == 0)
    if not G: continue
    if b <= 4000:
        alt = sorted(x for x in range(1, m) if math.gcd(x * x, m) == 3 and (x ** 3 - 9) % m in (0, (-18) % m))
        if alt != G: mism += 1; print("DEF-MISMATCH", b, G, alt)
    nb += 1
    JK = {x: (J_of(x, b, L), K_of(x, b, L)[0]) for x in G}
    for a in G:
        for c in G:
            if a == c: continue
            ulo = max(1, L - JK[c][0]); uhi = min(JK[a][1], L - 1)
            if ulo > uhi: continue
            npair += 1
            cl = closed(M)
            if cl is None: nin += 1
            else: nout += 1; print("END-PASSING BUT CLOSED BY", cl, b, M, a, c)
            fM = factor(M); key = "P" if len(fM) == 1 and fM.get(M) == 1 else ("2P" if M % 2 == 0 and len(factor(M // 2)) == 1 and factor(M // 2).get(M // 2) == 1 else "other:%d" % M)
            shapes[key] = shapes.get(key, 0) + 1
            for u in range(ulo, uhi + 1):
                v = L - u; nw += 1
                nm = (a * u + c * v) % m
                if (nm * nm + nm ** 3) % m == m // 2:
                    nsurv += 1
                    n = a * (b ** u - 1) // m * b ** v + c * (b ** v - 1) // m
                    d2 = to_digits(n * n, b); d3 = to_digits(n ** 3, b)
                    if len(d2) + len(d3) == b and len(set(d2) | set(d3)) == b:
                        nnice += 1; print("NICE", b, a, c, u)
print("G3 [%d,%d): bases %d, def mismatches %d, end-passing pairs %d (in E3 %d, closed %d), shapes %s, words %d, "
      "digit-sum survivors %d, nice %d; %.1fs" % (lo, hi, nb, mism, npair, nin, nout, shapes, nw, nsurv, nnice, time.time() - t0))
