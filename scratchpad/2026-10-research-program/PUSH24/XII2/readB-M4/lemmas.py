# Reader B-M4: exact tests of Lemma F3, G3W(c), and true J/K against the MixGF run bounds.
import sys
from fractions import Fraction as Fr
sys.path.insert(0, "/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII2/readB-M4")
from census import factor, ceil_div, g3_run

def F_digits(m):
    M4 = m // 4
    out = []
    for r in range(1, 2 * M4):
        c = pow(r, 3, 2 * M4)
        for t in (1, -1, 2, -2):
            if c == t % (2 * M4):
                out.append((2 * r, t, (r ** 3 - t) // (2 * M4)))
    return out

def G3_digits(m):
    M3 = m // 3
    out = []
    for r in range(1, M3):
        c = (3 * r ** 3) % M3
        for t in (1, -1):
            if c == t % M3:
                out.append((3 * r, t, (3 * r ** 3 - t) // M3))
    return out

def Dk(x, m, k):
    X = x ** 3
    m3 = m ** 3
    N = X * (k * (k - 1) // 2) * m * m + X * k * m + X
    return ((m + 1) * (N % m3)) // m3

def high_digits(num, den, b, n):
    rem = num % den
    out = []
    for _ in range(n):
        rem *= b
        out.append(rem // den)
        rem %= den
    return out

def low_digits(num, den, b, n):
    # b-adic digits of num/den, gcd(den, b) = 1
    inv = pow(den, -1, b)
    out = []
    R = num
    for _ in range(n):
        d = (R * inv) % b
        out.append(d)
        R = (R - d * den) // b
    return out

def JK(x, m):
    b = m + 1
    L = ceil_div(b, 5)
    sq = low_digits(x * x, m * m, b, L)
    cu = low_digits(-x ** 3, m ** 3, b, L)
    seen = set(); J = 0
    for v in range(1, L):
        if sq[v - 1] in seen: break
        seen.add(sq[v - 1])
        if cu[v - 1] in seen: break
        seen.add(cu[v - 1])
        J = v
    # cube-only low run from the bottom
    seen = set(); Jc = 0
    for v in range(1, L):
        if cu[v - 1] in seen: break
        seen.add(cu[v - 1]); Jc = v
    hs = high_digits(x * x, m * m, b, L + 2)
    hc = high_digits(x ** 3, m ** 3, b, L + 2)
    z2 = next(i for i, d in enumerate(hs) if d)
    z3 = next(i for i, d in enumerate(hc) if d)
    assert z3 <= 2
    K = 7
    for u in range(8, L):
        vals = hs[z2:u - 3] + hc[z3:u - 4]   # digits z2+1..u-3 (1-based) and z3+1..u-4
        if len(set(vals)) == len(vals):
            K = u
        else:
            break
    # check Lemma N(i) on a few positions
    for j in range(1, min(6, L + 1)):
        assert hc[j - 1] == Dk(x, m, j - 1)
        assert cu[j - 1] == Dk(x, m, -j)
    return J, K, Jc

def test_F3_walls(m, x, t, p):
    M4 = m // 4; s3 = M4 // 3
    X = x ** 3; P = 4 * p; tau = 8 * t
    assert X == P * m + tau
    cnt = 0; fails = 0; coll = 0
    for S in range(-3 * s3 - 7, 3 * s3 + 7):
        Y = t * (S - 1) + p
        Xt = tau * (S - 1) + 2 * P
        assert Xt == 8 * Y
        if Y % s3 == 0:
            cnt += 1
            e0 = 3 if S % 2 else 6
            if (e0 * Xt) % (2 * m) or (6 * Xt) % (4 * m):
                fails += 1
            # E' conclusion: collision at e0 or e0+18
            c1 = Dk(x, m, (S + e0) // 2) == Dk(x, m, (S - e0) // 2)
            E = e0 + 18
            c2 = Dk(x, m, (S + E) // 2) == Dk(x, m, (S - E) // 2)
            if not (c1 or c2):
                fails += 1
            coll += 1
    # one class mod s3: count over 6*s3+14 consecutive S
    return cnt, fails

def test_G3c(m, x, t, Pp, d):
    M3 = m // 3; H = M3 // d
    X3 = x ** 3
    assert X3 == 3 * Pp * m + 9 * t
    cls = set(); fails = 0; n = 0
    for S in range(-4 * H - 3, 4 * H + 3):
        X = 3 * t * (S - 1) + 2 * Pp
        Xt = 3 * X
        if S % 2 and X % (2 * H) == 0:
            n += 1
            cls.add(S % (2 * H))
            if (d * Xt) % (2 * m) or (4 * d * Xt) % (4 * m):
                fails += 1
            s = 4 * d; sp = s * ceil_div(16, s); E = d + sp
            if 9 * sp * sp > 4 * M3:
                continue
            c1 = Dk(x, m, (S + d) // 2) == Dk(x, m, (S - d) // 2)
            c2 = Dk(x, m, (S + E) // 2) == Dk(x, m, (S - E) // 2)
            if not (c1 or c2):
                fails += 1
    return n, len(cls), fails

if __name__ == "__main__":
    ms = [int(a) for a in sys.argv[1:]]
    for m in ms:
        assert m % 12 == 0 and m % 9
        b = m + 1; L = ceil_div(b, 5)
        Fd = F_digits(m); Gd = G3_digits(m)
        fbJ = Fr(m // 4, 6) + 24
        worst = Fr(0); wf = 0
        for (x, t, p) in Fd:
            cnt, fl = test_F3_walls(m, x, t, p)
            wf += fl
            J, K, Jc = JK(x, m)
            worst = max(worst, Fr(J) / fbJ, Fr(K) / (fbJ + 6))
            if J > fbJ or K > fbJ + 6:
                print("F BOUND VIOLATED", m, x, J, K, fbJ)
        gb, lem = g3_run(m)
        gworst = Fr(0); gwf = 0
        M3 = m // 3
        for (x, t, Pp) in Gd:
            J, K, Jc = JK(x, m)
            gworst = max(gworst, Fr(J) / gb, Fr(K) / (gb + 6))
            if J > gb or K > gb + 6:
                print("G3 BOUND VIOLATED", m, x, J, K, float(gb), lem)
            for d in factor(M3):
                if d > 3:
                    n, ncls, fl = test_G3c(m, x, t, Pp, d)
                    gwf += fl
                    if ncls != 1:
                        print("G3c class count", m, x, d, ncls)
        print(f"m={m} k={m//12} fac(M3)={factor(M3)} #F={len(Fd)} (t=±2: {sum(abs(t)==2 for _,t,_ in Fd)}) "
              f"F3 wall fails={wf} F worst J,K/bound={float(worst):.3f} | #G3={len(Gd)} G3 lemma={lem} "
              f"bound={float(gb):.1f} worst/bound={float(gworst):.3f} G3c fails={gwf} | L={L}")
