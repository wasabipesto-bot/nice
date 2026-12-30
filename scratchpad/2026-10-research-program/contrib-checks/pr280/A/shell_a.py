# Referee A, pull request 280: own exact checks of the resonant-vertex count (standard library only).
# Set: K <= max(|u|,|v|) < 2K, v != 0, 1/4 <= -u/(3v) <= 1, some integer z with |beta u^2/(3v) - z| <= 2 min(beta, K^(-1/3)).
# beta = p/q rational; K^(-1/3) handled by cubing nonnegative quantities.
import sys
from fractions import Fraction as Q

OPS = [0]
LIMIT = 400_000_000          # size limit on elementary steps


def tick(n=1):
    OPS[0] += n
    if OPS[0] > LIMIT:
        raise SystemExit("size limit reached")


PI2_LO = Q(98696, 10000)       # pi^2 > 9.8696
C_PER = 105 * PI2_LO           # 105 pi^2 > C_PER
C_TOT = 525 * PI2_LO


def icbrt_floor(n):
    lo, hi = 0, 1
    while hi ** 3 <= n:
        hi *= 2
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid ** 3 <= n:
            lo = mid
        else:
            hi = mid
    return lo


def hit(K, p, q, u, v):
    """(in set given shell+vertex, e, D) for X = p u^2/(3 q v)."""
    num = p * u * u
    den = 3 * q * v
    D = abs(den)
    n = num if den > 0 else -num
    r = n % D
    e = min(r, D - r)
    ok = (e * q <= 2 * p * D) and (e ** 3 * K <= 8 * D ** 3)
    return ok, e, D


def in_shell_vertex_def(K, u, v):
    # straight from the definition, exact
    if v == 0:
        return False
    if not (K <= max(abs(u), abs(v)) < 2 * K):
        return False
    t = Q(-u, 3 * v)
    return Q(1, 4) <= t <= 1


def rows(K):
    """derived enumeration: for each v, the u with shell and vertex."""
    out = {}
    for b in range(1, 2 * K):
        lo = max(-(-3 * b // 4), 1)
        hi = min(3 * b, 2 * K - 1)
        a_list = [a for a in range(lo, hi + 1) if max(a, b) >= K]
        out[b] = a_list
        out[-b] = a_list
    return out


def shell(K, p, q, stats=None):
    beta = Q(p, q)
    per = {}
    total = 0
    for v, a_list in rows(K).items():
        c = 0
        for a in a_list:
            tick()
            u = -a if v > 0 else a
            ok, e, D = hit(K, p, q, u, v)
            if ok:
                c += 1
                if stats is not None:
                    stats["ties"] += (2 * e == D)
                    stats["radius equality"] += (e * q == 2 * p * D) or (e ** 3 * K == 8 * D ** 3)
                    stats["left vertex"] += (4 * a == 3 * abs(v))
                    stats["right vertex"] += (a == 3 * abs(v))
                    stats["lower edge"] += (max(a, abs(v)) == K)
                    # witness range: every integer within 2*beta has |z| <= floor(4 beta K)
                    X = Q(p * u * u, 3 * q * v)
                    m = (4 * p * K) // q
                    z0 = X.numerator // X.denominator
                    for z in range(z0 - 3, z0 + 4):
                        if abs(X - z) <= 2 * beta:
                            assert abs(z) <= m, ("witness", K, p, q, u, v, z)
        if c:
            per[v] = c
        total += c
    return total, per


def brute(K, p, q):
    s = set()
    for u in range(-2 * K, 2 * K + 1):
        for v in range(-2 * K, 2 * K + 1):
            tick()
            if in_shell_vertex_def(K, u, v) and hit(K, p, q, u, v)[0]:
                s.add((u, v))
    return s


def betas_for(K):
    base = [(1, 200), (1, 9), (1, 6), (1, 4), (1, 3), (1, 2), (3, 4), (1, 1)]
    c = icbrt_floor(K)
    extra = []
    if c ** 3 == K:
        extra += [(1, c), (999, 1000 * c), (1001, 1000 * c)]
    qq = 10 ** 6
    # largest P with (P/qq)^3 K <= 1, and the next: on both sides of K^(-1/3)
    lo, hi = 0, qq
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid ** 3 * K <= qq ** 3:
            lo = mid
        else:
            hi = mid
    extra += [(lo, qq), (lo + 1, qq)]
    out = []
    for (p, q) in base + extra:
        if 0 < p <= q and (p, q) not in out:
            out.append((p, q))
    return out


def check_bounds(K, p, q, total, per, worst):
    beta = Q(p, q)
    small = beta ** 3 * K <= 1
    mx = max(per.values()) if per else 0
    nine = 9 * (8 * beta * K + 1)
    eight = 8 * (8 * beta * K + 1)
    assert mx <= nine, ("nine", K, p, q, mx)
    if mx > eight:
        worst["eight fails"].append((K, p, q, mx))
    assert Q(mx) ** 3 <= C_PER ** 3 * K * K, ("per", K, p, q)
    assert Q(total) ** 3 <= C_TOT ** 3 * K ** 5, ("total", K, p, q)
    if small:
        assert Q(mx) ** 3 <= 81 ** 3 * K * K, ("81R2", K, p, q)
    assert len(per) <= 5 * K
    r1 = total / K ** (5 / 3)
    r2 = mx / K ** (2 / 3)
    r3 = float(Q(mx) / nine)
    for key, val in (("total/K^(5/3)", r1), ("per-v/K^(2/3)", r2), ("per-v/9(8bK+1)", r3)):
        if val > worst[key][0]:
            worst[key] = (val, K, p, q)


def part_a(out):
    worst = {"total/K^(5/3)": (0,), "per-v/K^(2/3)": (0,), "per-v/9(8bK+1)": (0,), "eight fails": []}
    # 1. brute force against the derived enumeration
    nb = 0
    for K in range(1, 21):
        for (p, q) in betas_for(K):
            A = brute(K, p, q)
            B = set()
            for v, a_list in rows(K).items():
                for a in a_list:
                    u = -a if v > 0 else a
                    if hit(K, p, q, u, v)[0]:
                        B.add((u, v))
            assert A == B, ("brute", K, p, q)
            assert all((-u, -v) in A for (u, v) in A)
            nb += 1
    out.append(f"A1 brute force = derived enumeration on {nb} (K, beta) cases, K = 1..20")
    # 2. the contributor's 104 shells, own code
    import collections
    st = collections.Counter()
    npairs = 0
    for K in [1, 2, 3, 4, 5, 7, 8, 12, 16, 27, 32, 64, 65]:
        for s in ("1/200", "1/9", "1/6", "1/4", "1/3", "1/2", "3/4", "1"):
            b = Q(s)
            t, per = shell(K, b.numerator, b.denominator, st)
            npairs += t
            st["shells"] += 1
    out.append("A2 contributor's 104 shells recomputed: pairs %d, %s" % (npairs, dict(st)))
    # 3. wide grid with both sides of K^(-1/3)
    Ks = list(range(1, 65)) + [65, 81, 100, 125, 127, 128, 200, 216, 256, 300, 343]
    ncase = 0
    trans = 0
    for K in Ks:
        for (p, q) in betas_for(K):
            t, per = shell(K, p, q)
            check_bounds(K, p, q, t, per, worst)
            ncase += 1
            trans += (Q(p, q) ** 3 * K == 1)
    out.append(f"A3 {ncase} (K, beta) cases on K in 1..64 and 11 larger K up to 343, {trans} exactly at beta = K^(-1/3): all bounds hold")
    for k, v in worst.items():
        if k == "eight fails":
            out.append(f"   'eight per witness' bound 8(8bK+1) exceeded in {len(v)} cases: {v[:5]}")
        else:
            out.append(f"   largest {k}: {v}")


def fejer_cost(K, H, L):
    import math
    n = 4 * K + 1
    M = 4 * K
    s = math.sqrt(H * L)
    return math.pi ** 2 / 4 * (n / H + 8 * M * s + 36 / s)


def part_b(out):
    import math
    for K in (7999, 8000, 8001, 9261):
        c = icbrt_floor(K)
        H = icbrt_floor(K // 1000) if K >= 1000 else 0
        while 1000 * (H + 1) ** 3 <= K:
            H += 1
        while 1000 * H ** 3 > K:
            H -= 1
        qq = 10 ** 6
        lo, hi = 0, qq
        while hi - lo > 1:
            mid = (lo + hi) // 2
            if mid ** 3 * K <= qq ** 3:
                lo = mid
            else:
                hi = mid
        bl = [(lo, qq), (lo + 1, qq), (1, 10), (1, 1)]
        if c ** 3 == K:
            bl.append((1, c))
        b_abs = 2 * K - 1
        vs = sorted(set([-(-K // 3), K, 2 * K - 1] + list(range(-(-K // 3), 2 * K, max(1, (2 * K - K // 3) // 25)))))
        R = K ** (1 / 3)
        for (p, q) in bl:
            beta = Q(p, q)
            mx = 0
            worst_ratio = 0.0
            for vb in vs:
                for v in (vb, -vb):
                    a_lo = max(-(-3 * vb // 4), 1)
                    a_hi = min(3 * vb, 2 * K - 1)
                    c_v = 0
                    for a in range(a_lo, a_hi + 1):
                        if max(a, vb) < K:
                            continue
                        tick()
                        u = -a if v > 0 else a
                        if hit(K, p, q, u, v)[0]:
                            c_v += 1
                    mx = max(mx, c_v)
                    if K >= 8000 and beta ** 3 * K >= 1:
                        Lf = 2 * p / q / (3 * vb)
                        fc = fejer_cost(K, H, Lf)
                        worst_ratio = max(worst_ratio, c_v / fc)
                        assert c_v <= fc
            regime = "small" if beta ** 3 * K <= 1 else "Fourier"
            out.append(f"B K={K} H={H} beta={p}/{q} ({regime}): max over {2*len(vs)} v of count per v = {mx}; "
                       f"105pi^2R^2 = {105*math.pi**2*R*R:.1f}; 9(8bK+1) = {float(9*(8*beta*K+1)):.1f}; "
                       f"max count/Fejer cost = {worst_ratio:.4f}")


def part_c(out):
    n = 0
    worst = 0.0
    import math
    for m in (1, 2, 3, 4, 5, 10, 37, 100, 1000, 100000):
        for s in (-1, 0, 1):
            K = (10 * m) ** 3 + s
            H = 0
            while 1000 * (H + 1) ** 3 <= K:
                H += 1   # H = floor(K^(1/3)/10)
                if H > 10 ** 6:
                    raise SystemExit("H too large")
            if K < 8000:
                assert (5 * K) ** 3 <= 100 ** 3 * K * K   # 5K <= 100 R^2 on the bounded shells
                continue
            assert H >= 2
            assert K <= (20 * H) ** 3 and (4 * H) ** 3 <= K   # R <= 20H, radius 2/R <= 1/(2H)
            assert (4 * K + 1) ** 3 <= (100 * H) ** 3 * K * K  # (4K+1)/H <= 100 R^2
            qq = 10 ** 9
            lo, hi = 0, qq
            while hi - lo > 1:
                mid = (lo + hi) // 2
                if mid ** 3 * K <= qq ** 3:
                    lo = mid
                else:
                    hi = mid
            for beta in (Q(lo + 1, qq), Q(1)):
                for vb in (-(-K // 3), K, 2 * K - 1):
                    L = 2 * beta / (3 * vb)
                    HL = H * L
                    assert L * K <= 2 and (3 * L * K) ** 3 * K >= 1
                    assert HL ** 3 * K * K <= 1          # 32K sqrt(HL) <= 32 R^2
                    assert (64 * HL) ** 3 * K ** 4 >= 1  # 36/sqrt(HL) <= 288 R^2
                    R = K ** (1 / 3)
                    c = (4 * K + 1) / H + 32 * K * math.sqrt(HL) + 36 / math.sqrt(HL)
                    worst = max(worst, c / (420 * R * R))
                    n += 1
    out.append(f"C {n} exact Fourier-scale checks at K = (10m)^3 + s, s in -1,0,1, m up to 100000: all hold; "
               f"largest (sum of three terms)/(420 R^2) = {worst:.4f}")


if __name__ == "__main__":
    out = []
    part_a(out)
    print("\n".join(out), flush=True)
    out2 = []
    part_c(out2)
    print("\n".join(out2), flush=True)
    out3 = []
    part_b(out3)
    print("\n".join(out3), flush=True)
    print("elementary steps", OPS[0])
    print("DONE")
