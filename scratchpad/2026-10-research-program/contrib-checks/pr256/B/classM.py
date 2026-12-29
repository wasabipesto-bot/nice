"""Referee B, pull request 256: the mass constant M of the record's word tests.

For the uniform word in an ordinary class (mod R^n) or a narrow class (mod R^(n+1)) of words w < b^n, the atom
weights are 1/#W; M = p * max over position q and letter y of #{w in W : digit q of w = y} / #W.
Also whether Windows(p, R, n, l, t) holds for some l, t (C4.50's hypothesis for the bound M <= 4).
"""
from fractions import Fraction
WORD_LIMIT = 2_000_000


def windows(p, R, n):
    b = p * R
    A = R**(n + 1)
    return any(2 * A <= b**n and A * p**(n - l) <= b**n and A <= b**max(n - t, 0) and
               A * p**max(n - t, 0) <= b**max(n - l, 0) for l in range(n + 1) for t in range(n + 1))


for (p, R, n) in [(5, 2, 2), (5, 2, 3), (7, 2, 3), (3, 2, 4), (5, 3, 2), (7, 3, 3), (11, 2, 3), (9, 2, 4), (4, 3, 3)]:
    b = p * R
    assert b**n <= WORD_LIMIT
    out = []
    for kind, mod in (("ordinary", R**n), ("narrow", R**(n + 1))):
        worst = 0
        empty = 0
        for C in range(mod):
            W = range(C, b**n, mod)
            if len(W) == 0:
                empty += 1
                continue
            for q in range(n):
                cnt = {}
                for w in W:
                    d = w // b**q % b
                    cnt[d] = cnt.get(d, 0) + 1
                m = max(cnt.values())
                worst = max(worst, Fraction(p * m, len(W)))
        out.append("%s M = %s = %.4f (empty classes %d)" % (kind, worst, float(worst), empty))
    print("p R n", (p, R, n), "Windows", windows(p, R, n), "|", "; ".join(out))

# Smallest p (up to 400, coprime to R) for which Windows(p, R, n, l, t) holds for some l, t: where the small
# branch of `four` can be reached at all.
for R in (2, 3, 4):
    row = []
    for n in range(1, 7):
        ps = [p for p in range(2, 401) if __import__("math").gcd(p, R) == 1 and windows(p, R, n)]
        row.append("n=%d: %s" % (n, ps[0] if ps else "none <= 400"))
    print("R", R, "smallest p with Windows:", "; ".join(row))
