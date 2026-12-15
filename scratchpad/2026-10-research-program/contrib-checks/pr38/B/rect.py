# Referee B, PR 38: end-to-end exact check of the construction of PROOF.md sections 2-3 on real class digits.
# For each class digit, end (low/high) and bound (fixed / sublinear): build k0, C0, arc, z0, p0 as the proof says,
# compute the exact weight W, the main term, M0 - |M1| (vs the proof's lower bound), and verify that every
# counted pair (k, p) is a true collision D(k) = y_p with k in the cube range and p in the square range.
import sys, math
sys.path.insert(0, sys.argv[1])
from fractions import Fraction as Fr
from ends24 import class24_digits


def cdist(z, N):
    z %= N
    return min(z, N - z)


def Dk(x, m, k):
    # D(k) = floor(b {F(k)/m}), F(k) = X k(k-1)/2 + X k/m + X/m^2, exact
    X = x ** 3
    num = X * (k * (k - 1) // 2) * m * m + X * k * m + X  # F * m^2
    den = m ** 3  # F/m = num/den
    r = num % den
    return ((m + 1) * r) // den


def run(P, x, end, which):
    m = 8 * P; N = 2 * P; b = m + 1
    y = x // 2; Y = y ** 3
    eps = 1 if (Y - 3) % (4 * P) == 0 else -1
    assert (Y - 3 * eps) % (4 * P) == 0
    a = (Y - 3 * eps) // (4 * P)
    s = (x * x) % m; B2 = (x * x) // m; sp = y * y
    if end == "low":
        v = s - B2 - 1; sigma = s // 4
    else:
        v = B2 - s; sigma = N - s // 4
    c, rho = divmod(v, 4)
    t = P ** 0.25
    if which == "fixed":
        E = -(-104 * P // 100)
        Hr = Fr(4665, 100000) * P; S = (5199 * P) // 10000; R = (2798 * P) // 10000; J = V = 33
    else:
        U = P / t  # t^3
        E = math.ceil(2 * P / 3 + 12 * U)
        Hr = Fr(1.5 * U); S = P // 3; R = math.floor(8.995 * U); J = V = math.floor(t)
    H = int(Hr)
    if H % 2:
        H -= 1
    # cube interval
    lo, hi = (-E, -1) if end == "low" else (2, E - 5)
    kmin, kmax = lo + H - 1, hi - H + 1
    const = Fr(Y, 8 * P * P) - rho - 1 + Fr(sigma, N)
    best = None
    for k0 in range(kmin, kmax + 1):
        d0 = Fr(3 * eps * k0, P) + const
        C0 = round(d0 / 4)
        dd = d0 - 4 * C0
        if best is None or abs(dd) < abs(best[0]):
            best = (dd, k0, C0)
        if abs(dd) <= Fr(3, P):
            break
    dk0, k0, C0 = best
    if which == "fixed":
        claim = max(Fr(0), 2 - Fr(3 * (E - 7 - 2 * H), 2 * P)) + Fr(3, P)
    else:
        claim = max(Fr(0), 2 - Fr(3 * (E - 7 - 2 * H), 2 * P)) + Fr(3, P)
    Dd = Fr(3 * H, P)
    dm = min(Fr(0), dk0 - Dd); dp = max(Fr(0), dk0 + Dd)
    span = dp - dm
    arc_lo = sigma - N * dm + 4; arc_hi = sigma + N - N * dp - 4  # lifted coordinates
    arc_lo_i = math.ceil(arc_lo); arc_hi_i = math.floor(arc_hi)
    arclen = arc_hi_i - arc_lo_i + 1
    z0l = (arc_lo_i + arc_hi_i) // 2
    assert z0l - R + 1 >= arc_lo_i and z0l + R - 1 <= arc_hi_i, (arclen, R)
    z0 = z0l % N
    p0 = 2 + S - 1 + 1  # support [p0-S+1, p0+S-1] = [3, 2S+1]
    assert p0 - S + 1 >= 2 and p0 + S - 1 <= E - 3
    # k side
    alpha = {}
    for k in range(k0 - H + 1, k0 + H):
        q = (Y * k * (k - 1) + a * k + C0) % N
        alpha.setdefault(q, []).append(k)
    W = 0; S0 = 0; S1 = 0; pairs = 0; bad = 0
    for p in range(p0 - S + 1, p0 + S):
        wb = S - abs(p - p0)
        u = (c + p * sp) % N
        wc = max(0, R - cdist(u - z0, N))
        if wc == 0:
            continue
        S0 += wb * wc; S1 += wb * wc * (1 if u % 2 == 0 else -1)
        ks = alpha.get(u)
        if not ks:
            continue
        yp = 4 * u + rho + (1 if u >= sigma else 0)
        for k in ks:
            W += wb * wc * (H - abs(k - k0))
            pairs += 1
            if Dk(x, m, k) != yp:
                bad += 1
    sgn = 1 if C0 % 2 == 0 else -1
    main = Fr(H * H, N) * (S0 + (sgn * S1 if a % 2 == 0 else 0))
    lemma_ok = (W - main) ** 2 <= P * (H * S * R) ** 2
    M0 = Fr(S0, S * S * R); M1 = Fr(S1, S * S * R)
    gap = M0 - abs(M1)
    lhs1 = float(Fr(H, P) * Fr(S, P) * gap) * math.sqrt(P) / 2
    print(P, x, "eps", eps, "a%2", a % 2, end, which, "E", E, "H S R", H, S, R, "k0", k0, "|d(k0)|<=claim",
          abs(dk0) <= claim, "span %.4f" % float(span), "arc", arclen, ">2R", arclen > 2 * R,
          "M0-|M1| %.5f" % float(gap), ("t*gap %.4f" % (float(gap) * t)) if which != "fixed" else "",
          "lhs(1) %.4f" % lhs1, "W", W, "W>0", W > 0, "lemma", lemma_ok, "pairs", pairs, "badpairs", bad,
          flush=True)


for P in map(int, sys.argv[2:]):
    for x, tau in class24_digits(P):
        for end in ("low", "high"):
            for which in ("fixed", "sub"):
                run(P, x, end, which)
