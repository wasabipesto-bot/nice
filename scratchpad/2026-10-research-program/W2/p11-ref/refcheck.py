# Referee check for W2/P11-CEILING.md, Theorem 1. Written from the definitions of
# C6B/PROOF-PART1.md (section 1, Interface, Lemmas 3, 5, 6) and the report's Steps 1-5,
# without reading the report's own scripts. Exact integers throughout.
# usage: python3 refcheck.py k j ell0 aNum aDen cNum cDen   (phases a = floor(aNum*p/aDen) etc.)
import sys, math

def iroot(x, n):
    r = int(round(x ** (1.0 / n))) if x < 2**1000 else 1 << (x.bit_length() // n)
    while r ** n > x: r -= 1
    while (r + 1) ** n <= x: r += 1
    return r

def from_digits(ds, k):
    # sum ds[i] * 2^(k i), digits may exceed 2^k
    def rec(lo, hi):
        if hi - lo <= 64:
            v = 0
            for i in range(hi - 1, lo - 1, -1):
                v = (v << k) + ds[i]
            return v
        mid = (lo + hi) // 2
        return rec(lo, mid) + (rec(mid, hi) << (k * (mid - lo)))
    return rec(0, len(ds))

def to_digits(x, k):
    s = bin(x)[2:]
    pad = (-len(s)) % k
    s = '0' * pad + s
    nd = len(s) // k
    return [int(s[len(s) - (i + 1) * k: len(s) - i * k], 2) for i in range(nd)]

def C2(r): return r * (r - 1) // 2

def main():
    k, j, l0, an, ad, cn, cd = map(int, sys.argv[1:8])
    b = 1 << k; p = b - 1; L = (b + 3) // 5
    assert k % 2 == 1
    m = 5 << j
    assert (p - 6 * (1 << (k - j))) % 5 == 0, "j not in J6(k)"
    F = (p - 6 * (1 << (k - j))) // 5
    s = F // m; E = s * m; V = F - E
    J = 1 if (p - m) % 3 == 0 else 2
    assert (J * p - m) % 3 == 0
    Ds = (J * p - m) // 3
    e0 = s + 3 * V
    while e0 % 3 != 2: e0 += 1
    assert (p + e0) % 3 == 0
    v0 = (p + e0) // 3; v2 = v0 - V; e2 = e0 - 3 * V
    v1c = p - 1 - v0 - v2; w1 = v1c + 1
    inv3 = pow(3, -1, p)
    h = v0 * inv3 % p; z = (-(v2 + m)) * inv3 % p
    k0 = (3 * h - v0) // p; k2 = (v2 + m + 3 * z) // p
    assert (3 * h - v0) % p == 0 and (v2 + m + 3 * z) % p == 0
    beta = C2(m)
    lam = (l0, -2 - 2 * l0, l0 + 2)
    a = an * p // ad; c = cn * p // cd
    d = (V * V * inv3 - 2 * s - 1 - a - c) % p
    T = [0] * (s + 1)
    T[0] = (a - k0 - 3 * h * h) * inv3 % p
    T[s] = (-k2 - m * v2 - beta - c - lam[2] * (s - 1) + 3 * z * z) * inv3 % p
    for i in range(1, s):
        T[i] = (l0 - m * v0 - beta - J - 6 * h * Ds - 3 * (i - 1) * Ds * Ds) * inv3 % p
    H = [Ds] * (s + 1); H[0] = h; H[s] = z
    cst = iroot(b, 5) if k % 4 == 1 else iroot(b * b, 5)
    o = L - 3 - E
    out = []
    pr = lambda *x: out.append(' '.join(str(t) for t in x))
    pr("k j l0 a c", k, j, l0, a, c, " m s E V e0 e2 o", m, s, E, V, e0, e2, o)
    C0 = j >= 3 and s >= 2; C1 = o >= 0; Cc2 = 2 * s + 12 * m + 8 <= p; C3 = 2 * (s + 1 + 2 * cst) < b
    Hs_lhs = 2 * m * m + 8 * m + (2 * abs(l0 + 1) + 1) * s + 3
    Hstar = 5 * Hs_lhs <= p
    pr("C0 C1 C2 C3", C0, C1, Cc2, C3, " H*:", Hs_lhs, "<= p/5 =", p / 5, Hstar)
    # build n
    ds = [0] * (E + 2)
    for i in range(E): ds[i] = 1
    for i in range(s + 1):
        cf = H[i] + p * T[i]; pos = E - i * m
        ds[pos] += cf & p; ds[pos + 1] += cf >> k
    n = from_digits(ds, k) + cst * p * p * (b ** (L - 3))
    n2 = n * n; n3 = n2 * n
    d2 = to_digits(n2, k); d3 = to_digits(n3, k)
    ln = len(to_digits(n, k))
    pr("len n, n2, n3:", ln, len(d2), len(d3), " sum", len(d2) + len(d3), " b", b, " L", L, " in I_b:", len(d2) + len(d3) == b)
    Dn = len(set(d2) | set(d3))
    pr("D(n) =", Dn, " D/b =", round(Dn / b, 5))
    # used positions
    rho = o % m; rho2 = (2 * o) % m
    X2 = set(range(m - 9, m)); X1 = X2 | {(m - 1 - rho - dl) % m for dl in range(9)}
    X0 = X1 | {(m - 1 - rho2 - dl) % m for dl in range(9)}
    Xs = (X0, X1, X2)
    Y1 = set(range(m - 6, m)); Y0 = Y1 | {(m - 1 - rho - dl) % m for dl in range(6)}
    st = (m + 2 * J * p) // 3
    y10 = (2 * z + (s - 1) * st + m - 1) % p
    w0 = (a, d, c)
    def ell(al, r):
        t, rh = divmod(r, 3)
        if al == 0: return a + rh * v0 + t * e0 + C2(r)
        if al == 2: return c + rh * v2 + t * e2 + C2(r)
        return d + rh * w1 - t * (e0 + e2) - 2 * C2(r)
    def phi(al, r):
        if al == 0: return r * v0 + C2(r)
        if al == 2: return r * v2 + C2(r)
        return r * w1 - 2 * C2(r)
    def theta(al, r):
        if al == 0: return p - v0 - r
        if al == 2: return p - v2 - r
        return p - 1 - v1c + 2 * r
    mism = 0; used = 0; lift_mism = 0
    cube_true = {0: [], 1: [], 2: []}   # true digits at used positions
    for al in range(3):
        for i in range(s):
            for r in range(m):
                if r in Xs[al]: continue
                y = 3 * E - (al * s + i) * m - 1 - r
                Y = (w0[al] + phi(al, r) + lam[al] * i) % p
                if Y != (ell(al, r) + lam[al] * i) % p: lift_mism += 1
                f = Y + (1 if Y >= theta(al, r) else 0)
                tdig = d3[y]
                if f != tdig: mism += 1
                cube_true[al].append(tdig); used += 1
    sq_true = []; sq_mism = 0
    for hh in range(2):
        for i in range(s):
            for r in range(m):
                if r in (Y0, Y1)[hh]: continue
                y = 2 * E - (hh * s + i) * m - 1 - r
                if hh == 0:
                    X = ((2 * h + i * st) + r) % p; f = X + (1 if X == p - 1 else 0)
                else:
                    X = ((y10 - i * st) - r) % p
                    if X == 0: continue
                    f = X + 1
                if f != d2[y]: sq_mism += 1
                sq_true.append(d2[y]); used += 1
    pr("formula vs true digits: cube mismatches", mism, " square mismatches", sq_mism, " Lemma6(i) mismatches", lift_mism)
    # Step 1
    U = b - used
    U_bd = 30 * b / m + 5 * m + 73 * s
    pr("Step1: used", used, " 5E-73s", 5 * E - 73 * s, " U", U, " bound 30b/m+5m+73s", round(U_bd, 1), U <= U_bd)
    # Step 2: hull
    Hm = bytearray(p)
    def mark(arr, lo, hi):  # integers lo..hi inclusive, projected
        ln_ = hi - lo + 1
        if ln_ >= p: arr[:] = b'\x01' * p; return p
        l = lo % p; e = l + ln_
        if e <= p: arr[l:e] = b'\x01' * ln_
        else: arr[l:p] = b'\x01' * (p - l); arr[0:e - p] = b'\x01' * (e - p)
        return ln_
    arc_ok = True
    for al in (0, 2):
        for rh in range(3):
            rows = list(range(rh, m, 3)); N = len(rows) - 1
            vals_lo = min(ell(al, r) + min(0, lam[al] * (s - 1)) for r in rows)
            vals_hi = max(ell(al, r) + max(0, lam[al] * (s - 1)) for r in rows)
            rise = ell(al, rows[-1]) - ell(al, rows[0])
            rb = E / 3 + 1.5 * m * m + 3 * m if al == 0 else E / 3 + 0.5 * m * m + 4 * m
            if not (rise <= rb and N <= (m - 1) / 3): arc_ok = False
            if vals_hi - vals_lo != rise + abs(lam[al]) * (s - 1): arc_ok = False
            mark(Hm, vals_lo, vals_hi + 1)
    sqarc_max = 0
    for ll in range(3):
        nl = -(-(s - ll) // 3)
        y0 = 2 * h + ll * st
        mark(Hm, y0, y0 + nl * m - 1)
        y1 = y10 - ll * st
        mark(Hm, y1 + 2 - nl * m, y1 + 1)
        sqarc_max = max(sqarc_max, nl * m)
    Hsize = sum(Hm)
    H_bd = 4 * E + 6 * m * m + 27 * m + 3 * (abs(lam[0]) + abs(lam[2])) * s + 12
    pr("Step2: rise bounds ok", arc_ok, " |H|", Hsize, " bound", H_bd, Hsize <= H_bd,
       " max square arc", sqarc_max, "<= E/3+2m/3", sqarc_max <= E / 3 + 2 * m / 3)
    outside = sum(1 for x in cube_true[0] + cube_true[2] + sq_true if x <= p - 1 and not Hm[x])
    pr("Step2: true digits <= p-1 of thirds 0,2 and square outside H:", outside)
    # components of H^c
    comps = []
    if Hsize < p:
        start = next(x for x in range(p) if Hm[x])
        x = start; cur = None
        for t in range(p):
            y = (start + t) % p
            if not Hm[y]:
                if cur is None: cur = [y, 0]
                cur[1] += 1
            else:
                if cur is not None: comps.append(cur); cur = None
        if cur is not None: comps.append(cur)
    pr("Step2: components of H^c", len(comps), "(<=12)", " p-|H|", p - Hsize)
    # Step 3: middle lanes
    mids = []; s3_ok = True
    drop_bd = 2 * E / 3 + 2 * m * m + 6 * m
    for rh in range(3):
        rows = list(range(rh, m, 3))
        diffs = [ell(1, rows[t]) - ell(1, rows[t + 1]) for t in range(len(rows) - 1)]
        if min(diffs) < 2 * s: s3_ok = False
        lo = min(ell(1, r) + min(0, lam[1] * (s - 1)) for r in rows)
        hi = max(ell(1, r) + max(0, lam[1] * (s - 1)) for r in rows)
        drop = ell(1, rows[0]) - ell(1, rows[-1])
        if drop > drop_bd: s3_ok = False
        cond = (hi - lo) < w1 - 2
        mids.append((lo, hi, cond))
    marks = bytearray(p); overlap = 0
    for lo, hi, _ in mids:
        tmp = bytearray(p); mark(tmp, lo, hi)
        ov = sum(1 for x, y in zip(marks, tmp) if x and y)
        overlap += ov
        for x in range(p):
            if tmp[x]: marks[x] = 1
    pr("Step3: steps>=2s and Drop bound", s3_ok, " alpha+beta < w1-2 per lane", [mm[2] for mm in mids],
       " projected overlaps", overlap, " widths", [mm[1] - mm[0] + 1 for mm in mids], " w1-2", w1 - 2)
    # Step 4
    T1p = {x for x in cube_true[1] if x <= p - 1 and not Hm[x]}
    T1_bd = (p - Hsize) / 2 + 6 + 36 * (abs(lam[1]) + 2) * s
    pr("Step4: |T1'|", len(T1p), " bound (p-|H|)/2+6+36(|l1|+2)s", round(T1_bd, 1), len(T1p) <= T1_bd)
    # Lemma B per lane against A' = H^c u (H^c - 1)
    Ap = bytearray(p)
    for x in range(p):
        if not Hm[x]: Ap[x] = 1; Ap[(x - 1) % p] = 1
    lb_ok = True
    for rh, (lo, hi, _) in enumerate(mids):
        rows = list(range(rh, m, 3))
        cnt = sum(1 for r in rows for i in range(s) if Ap[(ell(1, r) + lam[1] * i) % p])
        tmp = bytearray(p); mark(tmp, lo, hi)
        inter = sum(1 for x in range(p) if tmp[x] and Ap[x])
        bd = inter / 2 + len(comps) * (abs(lam[1]) + 2) * s
        pr("  lane", rh, " pairs in A'", cnt, " bound |A' cap X|/2 + #comp(|l1|+2)s", round(bd, 1), cnt <= bd)
        lb_ok &= cnt <= bd
    # Step 5
    S5 = U + 1 + Hsize + len(T1p)
    mid_bd = (p + Hsize) / 2 + U + 7 + 36 * (abs(lam[1]) + 2) * s
    final = 0.9 * b + 30 * b / m + (145 + 72 * abs(l0 + 1) + 1.5 * abs(l0) + 1.5 * abs(l0 + 2)) * s + 3 * m * m + 18 * m + 13
    final185 = final + 0.5 * m
    pr("Step5: D", Dn, "<= U+1+|H|+|T1'|", S5, Dn <= S5, " <= (p+|H|)/2+U+7+36(..)s", round(mid_bd, 1), S5 <= mid_bd,
       " <= stated final", round(final, 1), mid_bd <= final, " (final/b =", round(final / b, 3), ")")
    print('\n'.join(out))

main()
