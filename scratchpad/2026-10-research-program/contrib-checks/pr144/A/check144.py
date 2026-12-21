"""PR 144 referee A: own checks, written from the mathematics (stdlib only).

Modes:
  ident  N     exact identities on N random rows (any m), increments, (7), cell, t, error bounds
  enum         key enumeration and accounting (rows, skipped, classes, bits)
  cover  K S   my covering test (greedy as described, pair-segment, full-segment) on K sampled keys (seed S)
  rows   K S R real rows: for K sampled greedy-accepted keys, R rows each, both ends; exact test of (1)
"""
import sys, random
from fractions import Fraction as Fr
from math import gcd, floor

M = 16_000_000


def frac(q):
    return q - floor(q)


# ---------------------------------------------------------------- rows
def row(Z, a, N, h):
    D = Z * Z
    x = Z + a * N
    m = h * N
    X = x ** 3
    c, r1 = divmod(x * x - D, N)
    e, r2 = divmod(X - Z ** 3, N)
    psi, r3 = divmod(e - 3 * D * a, N)
    assert r1 == r2 == r3 == 0
    assert c == a * (x + Z) and psi == a * a * (x + 2 * Z) and e == a * (x * x + Z * x + Z * Z)
    R = pow(x * x, -1, m)
    u, r4 = divmod(D * R - 1, N)
    assert r4 == 0
    L, r5 = divmod(c + u * x * x, D * h)
    assert r5 == 0
    # the three identities of "Two slopes"
    assert e + u * X == D * (a + h * L * x)
    assert psi + u * e == D * (R * psi + 3 * u * a)
    assert (psi + u * e) * x * x == D * (-a * a * (2 * x + Z) + h * L * e)
    return dict(Z=Z, a=a, N=N, h=h, D=D, x=x, m=m, X=X, c=c, e=e, psi=psi, R=R, u=u, L=L)


def at(rw, eps, k, i):
    Z, a, h, D, X, c, e, psi, u = (rw[s] for s in "Z a h D X c e psi u".split())
    C = k * (k - 1) // 2
    P = h * e * k + psi - eps * c * h
    V = h * h * e * C + h * psi * k + a ** 3 + eps * c * h * h
    j = X * C + P // (h * h) + i
    Y = V - eps * (c * h * h + a * a * h) + u * j * h * h
    return C, P, V, j, Y


def key_AB(z, a, t, h):
    """key from the residues only (my formulas: A = psi + G e, B = -a^2(2x+z) x^-2 + G a, mod h)"""
    x = (z + a * t) % h
    G = h * (h - 1) // 2
    e = a * (x * x + z * x + z * z) % h
    psi = a * a * (x + 2 * z) % h
    A = (psi + G * e) % h
    B = (-a * a * (2 * x + z) * pow(x * x % h, -1, h) + G * a) % h if h > 1 else 0
    return A, B, gcd(e, h)


def mode_ident(cnt):
    rng = random.Random(144)
    done = 0
    worst_d = worst_s = Fr(0)
    while done < cnt:
        Z = rng.choice([1, -1, 2, -2])
        h = rng.randint(2, 100 if abs(Z) == 1 else 64)
        a = rng.randrange(1, h)
        N = rng.randrange(max(3, M // h), 10 ** 9 // h) if rng.random() < .5 else rng.randrange(5, 5000)
        if gcd(a, h) != 1 or gcd(Z + a * N, h * N) != 1:
            continue
        rw = row(Z, a, N, h)
        D, x, m, X, R, u = (rw[s] for s in "D x m X R u".split())
        assert gcd(u, h) == gcd(x + Z, h)
        eps = rng.choice([1, -1])
        k = eps * rng.randint(2, 16001)
        i = rng.choice([0, 1])
        C, P, V, j, Y = at(rw, eps, k, i)
        lam = Fr(1, m)
        F = X * (C + Fr(k, m) + Fr(1, m * m))
        Aq = F - Fr(eps * x * x, m)
        t = Aq - j
        delta = (Z ** 3 * C + Fr(3 * D * a * k, h) + Fr(3 * Z * a * a, h * h) + eps * D) * lam \
            + (Z ** 3 * k + Fr(3 * D * a, h)) * lam ** 2 + Z ** 3 * lam ** 3
        sigma = (Z ** 3 * k + Fr(3 * D * a, h) - eps * D) * lam + Z ** 3 * lam ** 2
        tau = Fr(P % (h * h), h * h)
        assert F / m + Fr(eps * x * x, m) == Fr(V, h ** 3) + delta
        assert t == tau - i + sigma
        assert Fr(R * j, m) == (Fr(Y, h ** 3) + delta - eps * D * lam - eps * (Fr(2 * Z * a, h) + D * lam) * lam - t * lam) / D
        if m >= M:
            z = abs(Z)
            E = 3 * D * abs(k) + 3 * z + D + 1
            Fb = z ** 3 * abs(k) + 4 * D + 1
            rd = abs(delta - Z ** 3 * C * lam) / Fr(E, M)
            rs = abs(sigma) / Fr(Fb, M)
            assert rd <= 1 and rs <= 1
            worst_d, worst_s = max(worst_d, rd), max(worst_s, rs)
        # one step k -> k + eps*h (n -> n+1): phases move by eps*A/h, eps*B/h exactly mod 1
        C2, P2, V2, j2, Y2 = at(rw, eps, k + eps * h, i)
        # compute key directly from this signed row
        G = h * (h - 1) // 2
        Ad = (rw['psi'] + G * rw['e']) % h
        Bd = (-a * a * (2 * x + Z) * pow(x * x % h, -1, h) + G * a) % h
        assert (P2 - P) % (h * h) == 0
        assert (V2 - V - eps * h * h * Ad) % h ** 3 == 0
        assert (Y2 - Y - eps * D * h * h * Bd) % (D * h ** 3) == 0
        # key from residues: positive Z directly, negative Z by the map a -> h - a with key negated
        if Z > 0:
            assert (Ad, Bd, gcd(rw['e'], h)) == key_AB(Z, a, N % h, h)
        else:
            Ap, Bp, gp = key_AB(-Z, h - a, N % h, h)
            assert (Ad, Bd, gcd(rw['e'], h)) == ((-Ap) % h, (-Bp) % h, gp)
        done += 1
    print(f"ident: {done} rows OK; max |delta-Z^3 C lam|/(E/M) = {float(worst_d):.4f}, max |sigma|/(F/M) = {float(worst_s):.4f}")


# ---------------------------------------------------------------- enumeration
def enumerate_keys():
    rows = {}
    total = skip = 0
    h1 = 0
    for z in (1, 2):
        for h in range(1 if z == 2 else 10, (100 if z == 1 else 64) + 1):
            if h == 1:
                # x = 2 + a N with a = 0 (Z = 2) or 1 (Z = -2): N odd mod 4 (2 residues), 2 signs, 2 ends
                h1 += 8
                continue
            D = z * z
            for a in range(1, h):
                if gcd(a, h) != 1:
                    continue
                for t in range(h):
                    x = (z + a * t) % h
                    if gcd(x, h) != 1:
                        continue
                    if z == 1:
                        lifts = h
                    else:
                        # lifts N0 mod 4h^2 of t mod h with N0 odd
                        if h % 2 == 0:
                            lifts = 4 * h if t % 2 == 1 else 0
                        else:
                            lifts = 2 * h
                        if h <= 6:  # brute-force check of the lift count
                            assert lifts == sum(1 for n0 in range(t, 4 * h * h, h) if n0 % 2 == 1)
                    if lifts == 0:
                        continue
                    mult = 4 * lifts  # sign of Z, two ends
                    total += mult
                    step = gcd(x + z, h)
                    if step == h:
                        skip += mult
                        continue
                    key = (h, z) + key_AB(z, a, t, h)
                    r = rows.setdefault(key, [0, 0])
                    r[0] += mult
                    r[1] += mult * (h // step)
    return rows, total, skip, h1


def mode_enum():
    rows, total, skip, h1 = enumerate_keys()
    bits = sum(v[1] for v in rows.values())
    print(f"enum: rows {total} (+{h1} at h=1) = {total + h1}; skipped {skip}; classes {len(rows)}; "
          f"rows in classes {sum(v[0] for v in rows.values())}; bits {bits} (+8 at h=1 = {bits + 8})")
    gfull = sum(1 for k in rows if k[4] == k[0])
    print(f"enum: classes with g = h: {gfull}")
    return rows


# ---------------------------------------------------------------- covering
def arcs(key, d, lo, T, s0, s1, nterms=160):
    """terms as (good_start, good_len, bad_start, bad_width) on a circle scaled by Q (all integers)."""
    h, z, A, B, g = key
    D = z * z
    raw = []
    for n in range(nterms):
        an, bn = n * h + s0, n * h + s1
        dlo = Fr(z ** 3 * an * (an - 1) * lo, 2 * T * M)        # z^3 C / m at its smallest
        dhi = Fr(z ** 3 * bn * (bn + 1) * (lo + 1), 2 * T * M)   # z^3 C / m at its largest
        E = 3 * D * bn + 3 * z + D + 1
        F = z ** 3 * bn + 4 * D + 1
        H = Fr(E + 50, D * M)
        K = Fr(E + F + 2, M)
        gs = H - dlo / D - Fr(d * n * B, h)
        ge = Fr(1, 10) - H - dhi / D - Fr(d * n * B, h)
        bs = -Fr(d * n * A, h) - dhi - K
        be = -Fr(d * n * A, h) - dlo + K + Fr(g, 2 * h)
        if ge > gs and be - bs < 1:
            raw.append((gs, ge - gs, bs, be - bs))
    den = 1
    for t in raw:
        for q in t:
            den = den * q.denominator // gcd(den, q.denominator)
    out = []
    for gs, gl, bs, bw in raw:
        out.append(((gs * den).numerator % den, (gl * den).numerator, (bs * den).numerator % den, (bw * den).numerator))
    return den, out


def in_closed(p, b, w, Q):
    return (p - b) % Q <= w


def disjoint(t1, t2, Q):
    return not in_closed(t2[2], t1[2], t1[3], Q) and not in_closed(t1[2], t2[2], t2[3], Q)


def leaf_greedy(Q, v):
    if len(v) < 2:
        return False
    pos = 0
    while pos < Q:
        best, reach = None, 0
        for t in v:
            span = t[1] - (pos - t[0]) % Q
            if span > reach:
                best, reach = t, span
        if best is None:
            return False
        snd = 0
        for t in v:
            span = t[1] - (pos - t[0]) % Q
            if span > snd and disjoint(best, t, Q):
                snd = span
        if snd == 0:
            return False
        pos += snd
    return True


def leaf_segments(Q, v, full):
    """exact: for every elementary q-segment, the closed bad arcs of the terms whose good arc contains it
    have empty intersection (full) or contain a disjoint pair (pair)."""
    if not v:
        return False
    pts = {0}
    for t in v:
        pts.add(t[0] % Q)
        pts.add((t[0] + t[1]) % Q)
    pts = sorted(pts)
    for s in pts:  # segment [s, next) ; membership constant on it
        S = [t for t in v if (s - t[0]) % Q < t[1]]
        if len(S) < (1 if full else 2):
            return False
        if full:
            # intersection of closed arcs is nonempty iff it contains a start point of one of them
            if any(all(in_closed(b[2], t[2], t[3], Q) for t in S) for b in S):
                return False
        else:
            if not any(disjoint(S[i], S[j], Q) for i in range(len(S)) for j in range(i + 1, len(S))):
                return False
    return True


def leaf(key, d, lo, T, s0, s1, kind, stats):
    stats['attempts'] += 1
    Q, v = arcs(key, d, lo, T, s0, s1)
    if kind == 'greedy':
        return leaf_greedy(Q, v)
    return leaf_segments(Q, v, kind == 'full')


def cover(key, d, lo, T, s0, s1, dep, kind, stats):
    # band lo/T <= M/m <= (lo+1)/T; vacuous if (lo+1)/T <= 2/125 since m < 10^9
    if (lo + 1) * 125 <= 2 * T:
        return True
    if leaf(key, d, lo, T, s0, s1, kind, stats):
        stats['leaves'] += 1
        return True
    if T < 128:
        return cover(key, d, 2 * lo, 2 * T, s0, s1, dep, kind, stats) and cover(key, d, 2 * lo + 1, 2 * T, s0, s1, dep, kind, stats)
    if dep and s0 < s1:
        c = (s0 + s1) // 2
        return cover(key, d, lo, T, s0, c, dep - 1, kind, stats) and cover(key, d, lo, T, c + 1, s1, dep - 1, kind, stats)
    return False


def accepted(key, kind, stats):
    h, g = key[0], key[4]
    return all(cover(key, d, 0, 1, 2, h // g + 1, 3, kind, stats) for d in (1, -1))


def sample_keys(rows, K, seed):
    keys = sorted(rows)
    rng = random.Random(seed)
    return rng.sample(keys, K)


def mode_cover(K, seed):
    rows, *_ = enumerate_keys()
    res = {'greedy': 0, 'pair': 0, 'full': 0}
    for key in sample_keys(rows, K, seed):
        line = []
        for kind in ('greedy', 'pair', 'full'):
            st = {'attempts': 0, 'leaves': 0}
            ok = accepted(key, kind, st)
            res[kind] += ok
            line.append(f"{kind}={int(ok)}({st['attempts']})")
        print("key", key, " ".join(line), flush=True)
    print(f"cover: sample {K} keys (seed {seed}): accepted greedy {res['greedy']}, pair {res['pair']}, full {res['full']}")


def mode_rows(K, seed, R):
    rows, *_ = enumerate_keys()
    # residues (z, a, t) per key
    members = {}
    for z in (1, 2):
        for h in range(10 if z == 1 else 2, (100 if z == 1 else 64) + 1):
            for a in range(1, h):
                if gcd(a, h) != 1:
                    continue
                for t in range(h):
                    x = (z + a * t) % h
                    if gcd(x, h) != 1 or (z == 2 and h % 2 == 0 and t % 2 == 0) or gcd(x + z, h) == h:
                        continue
                    members.setdefault((h, z) + key_AB(z, a, t, h), []).append((a, t))
    rng = random.Random(seed)
    keys = sorted(rows)
    tested = rows_ok = safe_terms = safe_fail = 0
    holds_any = 0
    nk = 0
    while nk < K:
        key = rng.choice(keys)
        st = {'attempts': 0, 'leaves': 0}
        if not accepted(key, 'greedy', st):
            continue
        nk += 1
        h, z, A, B, g = key
        D = z * z
        for _ in range(R):
            a, t = rng.choice(members[key])
            Zs = rng.choice([1, -1])
            Z = z * Zs
            aa = a if Zs == 1 else h - a
            while True:
                N = rng.randrange((M + h - 1) // h, (10 ** 9 - 1) // h + 1)
                N += (t - N) % h
                if h * N >= 10 ** 9:
                    continue
                if z == 2 and N % 2 == 0:
                    continue
                if gcd(Z + aa * N, h * N) == 1:
                    break
            rw = row(Z, aa, N, h)
            m, x, X, R_, e = rw['m'], rw['x'], rw['X'], rw['R'], rw['e']
            assert gcd(rw['u'], h) != h
            Gk = (h, z) + key_AB(z, a, t, h)
            assert Gk == key
            for eps in (1, -1):
                tested += 1
                # start r and carry i
                r0 = None
                for r in range(2, h // g + 2):
                    _, P, *_ = at(rw, eps, eps * r, 0)
                    tau = Fr(P % (h * h), h * h)
                    i = 1 if tau > Fr(1, 2) else 0
                    if abs(tau - i) <= Fr(g, 2 * h):
                        r0 = r
                        break
                assert r0 is not None
                lam = Fr(1, m)
                E10 = -(-m // 10)
                anysafe = False
                for n in range(160):
                    k = eps * (r0 + n * h)
                    C, P, V, j, Y = at(rw, eps, k, i)
                    tau = Fr(P % (h * h), h * h)
                    E = 3 * D * abs(k) + 3 * z + D + 1
                    Fb = z ** 3 * abs(k) + 4 * D + 1
                    K_ = Fr(E + Fb + 2, M)
                    H = Fr(E + 50, D * M)
                    cell = Fr(V, h ** 3) + Z ** 3 * C * lam
                    w0 = tau - i
                    lo_, hi_ = min(cell, cell + w0) - K_, max(cell, cell + w0) + K_
                    cell_ok = floor(lo_) == floor(hi_) and lo_ != floor(lo_)
                    est = frac(Fr(Y, D * h ** 3) + Z * C * lam)   # Z^3 C lam / D = Z C lam
                    addr_ok = H <= est <= Fr(1, 10) - H
                    # condition (1) exactly
                    F = X * (C + Fr(k, m) + Fr(1, m * m))
                    zc = frac(F / m + Fr(eps * x * x, m))
                    tt = F - Fr(eps * x * x, m) - j
                    ad = Fr(R_ * j % m, m)
                    inwin = (2 <= k <= E10 - 5) if eps == 1 else (-E10 <= k <= -1)
                    one = inwin and Fr(1, m + 1) < zc < 1 - Fr(1, m + 1) and 0 < zc + tt < 1 \
                        and Fr(7, m) <= ad <= Fr(1, 10) - Fr(7, m)
                    holds_any += one
                    if cell_ok and addr_ok:
                        anysafe = True
                        safe_terms += 1
                        if not one:
                            safe_fail += 1
                            print("FAIL (1) at safe term", Z, aa, N, h, eps, n, flush=True)
                rows_ok += anysafe
                if not anysafe:
                    print("NO SAFE TERM", Z, aa, N, h, eps, key, flush=True)
    print(f"rows: {nk} accepted keys, {tested} (row, end) pairs; with a safe term {rows_ok}; safe terms {safe_terms}, "
          f"of which (1) fails {safe_fail}; terms satisfying (1) in all {holds_any}")


if __name__ == "__main__":
    md = sys.argv[1]
    if md == 'ident':
        mode_ident(int(sys.argv[2]))
    elif md == 'enum':
        mode_enum()
    elif md == 'cover':
        mode_cover(int(sys.argv[2]), int(sys.argv[3]))
    elif md == 'rows':
        mode_rows(int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]))
