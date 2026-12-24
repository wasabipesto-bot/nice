"""Referee's own checks of Proposition G, Lemma Z / Corollary GZ, Lemma R2 of W3/C4-QS.md.
Written from the statements and the pinned definitions (pinned_ref.py, the referee's transcription); no author code.
Usage: python3 gzr.py G BMAX | Z BMAX | R2 BLO BHI PER_BASE
"""
import sys, random, math
from pinned_ref import params, join_window, win, common_top, D


def factor(n):
    f, p = {}, 2
    while p * p <= n:
        while n % p == 0:
            f[p] = f.get(p, 0) + 1
            n //= p
        p += 1
    if n > 1:
        f[n] = f.get(n, 0) + 1
    return f


def vp(n, p):
    k = 0
    while n and n % p == 0:
        n //= p
        k += 1
    return k


def splits(b, pmin=3):
    pp = [p ** a for p, a in factor(b).items()]
    out = []
    for mask in range(1, 2 ** len(pp) - 1):
        P = 1
        for i, q in enumerate(pp):
            if mask >> i & 1:
                P *= q
        if P >= pmin and b // P >= 2:
            out.append((P, b // P))
    return out


def sep(b):
    L, s, B = params(b)
    return L, s, L - 2 * s, B


def cond(b, Mx, My, three):
    L, s, e, B = sep(b)
    for p, a in factor(b).items():
        al, ga = vp(Mx, p), vp(My, p)
        t = 1 if (three and p == 3) else 0
        if not (3 * al >= a * e and 2 * al + ga + t >= a * (s + e) and al + 2 * ga + t >= a * (2 * s + e)):
            return False
    return True


def cnt(M, lo, hi):
    return (hi - 1) // M - (lo - 1) // M


def famG(b, P, Q):
    L, s, e, B = sep(b)
    return P ** (2 * s + e) * Q ** e, Q ** s


def cmd_G(bmax):
    rng = random.Random(7)
    n = bad = pairs = 0
    for b in range(7, bmax + 1):
        L, s, e, B = sep(b)
        U = b ** (s + e)
        for P, Q in splits(b):
            n += 1
            Mx, My = famG(b, P, Q)
            msg = []
            if not cond(b, Mx, My, False) or not cond(b, Mx, My, True):
                msg.append("conditions")
            if cnt(My, 0, B) != P ** s:
                msg.append("Fy")
            fx = cnt(Mx, U // b, U)
            if b * P ** s * (fx + 1) < (b - 1) * Q ** s:     # fx >= (1-1/b)(Q/P)^s - 1
                msg.append(f"Fx {fx}")
            if fx > 0 and b <= 150:
                x0 = -(-(U // b) // Mx)
                for _ in range(20):
                    x = (x0 + rng.randrange(fx)) * Mx
                    y = rng.randrange(P ** s) * My
                    pairs += 1
                    if join_window(b, x, y) != win(b, y):
                        msg.append(f"LemmaS {x} {y}")
            if msg:
                bad += 1
                print("FAIL", b, P, Q, msg)
    print(f"G: {n} splits with P >= 3, 7 <= b <= {bmax}; Lemma S on {pairs} random pairs (b <= 150); failures {bad}")


def icbrt_count(N):
    """number of integers eta >= 0 with eta^3 < N (exact integer bisection)"""
    lo, hi = 0, 1
    while hi ** 3 < N:
        hi *= 2
    # largest t with t^3 < N lies in [lo, hi)
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid ** 3 < N:
            lo = mid
        else:
            hi = mid
    return lo + 1 if N > 0 else 0


def cmd_Z(bmax):
    rng = random.Random(11)
    n = bad = checked = 0
    for b in range(7, bmax + 1):
        L, s, e, B = sep(b)
        U = b ** (s + e)
        for P, Q in splits(b):
            Mx, My = famG(b, P, Q)
            NL = b ** L
            c = icbrt_count(-(-NL // My ** 3))  # eta^3 * My^3 < b^L  <=>  eta^3 < ceil(b^L / My^3)
            # direct count for small cases
            if c <= 3000:
                direct = sum(1 for eta in range(0, 3001) if (eta * My) ** 3 < NL)
                if direct != c:
                    bad += 1
                    print("FAIL count", b, P, Q, c, direct)
            # lower bound of Corollary GZ: count >= P^(2s/3) Q^(-s/3)  <=>  count^3 * Q^s >= P^(2s)
            if c ** 3 * Q ** s < P ** (2 * s):
                bad += 1
                print("FAIL GZ bound", b, P, Q, c)
            n += 1
            fx = cnt(Mx, U // b, U)
            for _ in range(min(c, 30)):
                eta = rng.randrange(c)
                y = eta * My
                checked += 1
                if win(b, y) != [0] * s:
                    bad += 1
                    print("FAIL win", b, P, Q, y)
                if fx > 0:
                    x = (-(-(U // b) // Mx) + rng.randrange(fx)) * Mx
                    if join_window(b, x, y) != [0] * s:
                        bad += 1
                        print("FAIL pair window", b, P, Q, x, y)
            # eta in range distinct mod P^s (claim of section 4)
            if c > P ** s:
                bad += 1
                print("FAIL distinct mod P^s", b, P, Q, c)
    print(f"Z: {n} splits, 7 <= b <= {bmax}; {checked} zero-window suffixes checked (alone and with a random x); failures {bad}")


def R2_x(b, Mx, r1, R, m):
    x0 = math.isqrt(R * b ** m)
    if x0 * x0 < R * b ** m:
        x0 += 1
    g = b - 1
    Mp = Mx * g
    # least x >= x0 with x = 0 mod Mx, x = r1 mod g (CRT, gcd(Mx, g) = 1)
    inv = pow(Mx, -1, g)
    t = (r1 * inv) % g          # x = Mx * j with j = t mod g
    j0 = -(-x0 // Mx)
    j = j0 + ((t - j0) % g)
    x = Mx * j
    assert x >= x0 and x < x0 + Mp and x % g == r1 % g
    return x


def cmd_R2(blo, bhi, per, mutate=False):
    rng = random.Random(13)
    tot = bad = 0
    for b in range(blo, bhi + 1):
        L, s, e, B = sep(b)
        U = b ** (s + e)
        for P, Q in splits(b):
            Mx, My = famG(b, P, Q)
            Mp = Mx * (b - 1)
            m = 0
            while 3 * (Mp + 2) * U > b ** m:
                m += 1
            if mutate:   # break the hypothesis badly: b^m <= M' (the CRT grid is coarser than b^m)
                m = 0
                while b ** (m + 1) <= Mp:
                    m += 1
            r = 2 * (s + e) - m
            if r < 1 or r > s:
                continue
            for k in range(per):
                if k == 0:
                    R = b ** (r - 1)
                elif k == 1:
                    R = b ** r - 1
                else:
                    R = rng.randrange(b ** (r - 1), b ** r)
                r1 = rng.randrange(b - 1)
                x = R2_x(b, Mx, r1, R, m)
                tot += 1
                Rd = []
                t = R
                while t:
                    Rd.append(t % b)
                    t //= b
                Rd.reverse()
                sq = common_top(b, (x * B) ** 2, (x * B + B - 1) ** 2, s)
                ok = (U // b <= x < U) and x % Mx == 0 and sq[:r] == Rd
                if not ok:
                    bad += 1
                    if bad <= 5:
                        print("FAIL" if not mutate else "mutant fails", b, P, Q, "r", r, "R", R, "x", x)
    print(f"R2{' (mutant: b^m <= Mprime)' if mutate else ''}: bases {blo}..{bhi}, all G splits with 1 <= r <= s, "
          f"{tot} strings (incl. smallest and largest R), failures {bad}")


if __name__ == "__main__":
    c = sys.argv[1]
    if c == "G":
        cmd_G(int(sys.argv[2]))
    elif c == "Z":
        cmd_Z(int(sys.argv[2]))
    elif c == "R2":
        cmd_R2(int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]))
        cmd_R2(int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), mutate=True)
