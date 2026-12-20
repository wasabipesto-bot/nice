# Referee B, PR 134: own exact check of the eight label rows and the twelve witnesses.
# Labels from the definitions: Lumen.Wall.digit (cube) and Dyadic.sq (square), and, independently,
# from the concrete F12S digit definitions (fracDig for the high end; b-adic digits for the low end).
import sys

def sq(m, x, s, a):           # ((m+1)*(x^2*(s+m*a)) / m^2) % (m+1), floor division (Lean Int ediv)
    return ((m + 1) * (x * x * (s + m * a)) // (m * m)) % (m + 1)

def cu(m, x, k):              # Lumen.Wall.digit m (x^3) k
    X = x ** 3
    return ((m + 1) * (X * (m * m * k * (k - 1) + 2 * m * k + 2)) // (2 * m ** 3)) % (m + 1)

def fracdig(b, p, q, j):      # F12S.fracDig, j >= 1
    return (pow(b, j, q * b) * p % (q * b)) // q

def badic(b, num, den, i):    # digit i of the b-adic integer num/den (den unit mod b), via
    # den^{-1} mod b^{i+1}: only for small i
    M = b ** (i + 1)
    return (num * pow(den, -1, M) % M) // b ** i

def rows(t):
    m = 8192 * t
    return m, [
        # digit, end, form, (a or p), (k or q), claimed label
        (2, 'high', 'sq', 2, 2, 8),
        (2, 'low', 'sq', 6, -2, 24),
        (m - 2, 'high', 'cc', 256 * t - 2, 256 * t + 6, m - 54),
        (m - 2, 'low', 'cc', -256 * t - 2, -256 * t + 6, m - 53),
        (m // 2 + 2, 'high', 'sq', 128 * t, 768 * t, 2560 * t + 2),
        (m // 2 + 2, 'low', 'sq', 512 * t + 1, -512 * t, 1),
        (m // 2 - 2, 'high', 'sq', 384 * t, 256 * t, 3584 * t - 2),
        (m // 2 - 2, 'low', 'sq', 384 * t - 4, -768 * t - 1, 7680 * t - 14),
    ]

def window_ok(m, end, form, a, k):
    # windows as in Lumen.Dyadic.Both / Blocked (second form)
    if form == 'sq' and end == 'high':
        return 1 <= a and 10 * (a + 4) <= m and 2 <= k and 10 * (k + 5) <= m
    if form == 'sq' and end == 'low':
        return 3 <= a and 10 * (a + 2) <= m and -m <= 10 * k and k <= -1
    if form == 'cc' and end == 'high':
        return 2 <= a < k and 10 * (k + 5) <= m
    if form == 'cc' and end == 'low':
        return -m <= 10 * a and a < k <= -1

def check_rows(e):
    t = 2 ** (e - 13)
    m, rr = rows(t)
    out = []
    for (x, end, form, a, k, lab) in rr:
        if form == 'sq':
            l1 = sq(m, x, 1 if end == 'high' else -1, a)
        else:
            l1 = cu(m, x, a)
        l2 = cu(m, x, k)
        out.append((x, end, form, a, k, lab, l1, l2, l1 == lab and l2 == lab, window_ok(m, end, form, a, k)))
    return m, out

def concrete(e):
    # small-index tie to the F12S definitions: sq(1,a) = fracDig(x^2, m^2, a+1); cu(k) = fracDig(x^3, m^3, k+1)
    # for k >= 0; for the low end, compare sq(-1,a), cu(k<0) with b-adic digits at small indices.
    m = 2 ** e; b = m + 1
    bad = 0
    for x in (2, 6, 10, m // 2 + 2, m - 2, 12345 * 2 + 0, 7, 99991):
        for j in range(1, 6):
            if sq(m, x, 1, j - 1) != fracdig(b, x * x, m * m, j): bad += 1
            if cu(m, x, j - 1) != fracdig(b, x ** 3, m ** 3, j): bad += 1
        for i in range(0, 4):
            ys = badic(b, x * x, m * m, i)
            zs = badic(b, -x ** 3, m ** 3, i)
            # find which (a) / (k) index reproduces these
            if sq(m, x, -1, i + 1) != ys: bad += 1
            if cu(m, x, -(i + 1)) != zs: bad += 1
    return bad

def witnesses():
    W = [(23, 1, 2224507, 270890, 71, 1640983, -30), (23, -1, 6164101, 129195, 3, 116696, -5),
         (24, 1, 2224507, 1080771, 2, 2555967, -1966099), (24, -1, 14552709, 1918432, 2, 2788478, -524344),
         (25, 1, 19001723, 1261025, 13, 5394758, -3145787), (25, -1, 14552709, 2421103, 4194308, 862914, -4456469),
         (26, 1, 52556155, 5757647, 6291461, 1081640, -3145731), (26, -1, 14552709, 2767062, 2, 9352552, -3),
         (27, 1, 119665019, 8976422, 3, 4028630, -7), (27, -1, 14552709, 22329889, 11534386, 24081888, -15728647),
         (28, 1, 253882747, 42491011, 9, 32963124, -12), (28, -1, 14552709, 41358071, 5, 25891699, -4)]
    res = []
    for (n, s, w, a, k, c, j) in W:
        m = 2 * 2 ** n; x = 2 * w
        # own root: the unique odd w0 in (0, 2^n) with w0^3 = 3s mod 2^n, by Hensel-style lifting bit by bit
        w0 = 1
        for bit in range(1, n):
            if (w0 ** 3 - 3 * s) % (2 ** (bit + 1)) != 0:
                w0 += 2 ** bit
        assert (w0 ** 3 - 3 * s) % 2 ** n == 0
        cond = (w % 2 == 1 and 0 < w and 2 * w < m and (w ** 3 - 3 * s) % 2 ** n == 0)
        hi = (1 <= a and 10 * (a + 4) <= m and 2 <= k and 10 * (k + 5) <= m and cu(m, x, k) == sq(m, x, 1, a))
        lo = (3 <= c and 10 * (c + 2) <= m and -m <= 10 * j and j <= -1 and cu(m, x, j) == sq(m, x, -1, c))
        res.append((n + 1, s, w, w0, w == w0, cond, hi, lo, cu(m, x, k), sq(m, x, 1, a), cu(m, x, j), sq(m, x, -1, c)))
    return res

if __name__ == '__main__':
    print('concrete-definition tie, mismatches per e:', {e: concrete(e) for e in (24, 25, 29, 40)})
    allok = True
    for e in list(range(24, 30)) + [30, 31, 32, 40, 50, 64, 75, 76, 100, 128, 200]:
        m, out = check_rows(e)
        for r in out:
            ok = r[8] and r[9]
            allok &= ok
            if e <= 29 or not ok:
                print(e, r)
    print('all eight rows ok for listed e:', allok)
    for t in range(1, 2001):   # arbitrary t >= 1, not only powers of two
        m, out = rows(t)
        m, out2 = None, None
    bad_t = []
    for t in range(1, 2001):
        m, rr = rows(t)
        for (x, end, form, a, k, lab) in rr:
            l1 = sq(m, x, 1 if end == 'high' else -1, a) if form == 'sq' else cu(m, x, a)
            if not (l1 == lab and cu(m, x, k) == lab and window_ok(m, end, form, a, k)):
                bad_t.append((t, x, end))
    print('rows at every t in 1..2000 (m = 8192 t): failures', len(bad_t), bad_t[:10])
    for r in witnesses():
        print('witness', r)
