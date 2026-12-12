"""Independent re-implementation of Lemma B' (PROOF2.md), from the definitions:
- core primes P = 1 mod 3, M = 2P, b = 8P + 1, m = 8P;
- the family digits x = 2r, r^3 = t mod 2M (r found by CRT from cube roots of 1 mod P via sqrt(-3), not by a
  generator), p = (r^3 - t)/(2M); the p-odd digits; check there are exactly 3 incl. m - 2;
- for each R1 pair (m - 2 high with each p-odd partner c; m - 2 low with each partner a), the slopes of the
  three non-resonant square segments from h_e (bot c^2/4, nbot (2ac - c^2)/4, ntop (2ac - a^2)/4 read downwards,
  top a^2/4), mod M;
- the boxes: high (a = m-2): k in (0.15M, 0.29M), z = -k^2 + 4k - 2 mod M in (0.005M, 0.285M) [H1] or
  (0.61M, 0.90M) [H2]; low (c = m-2): s in (0.15M, 0.29M), z = -s^2 - 4s - 2 mod M in (0.715M, 0.96M) [L].
  z is computed as the normal-form index, and on a sample checked against the cube digit itself.
- condition: every shift C meets: some box point has V^-1 (z - C) mod M in I = (0.002M, 0.29M), i.e. the max
  cyclic gap of {V^-1 z mod M} is <= #(I cap Z).  Subsets taken in DECREASING k (the author uses increasing k);
  sizes 48, 96, ..., then all points.
Usage: cert2.py lo hi [fullgap_every]"""
import sys, time
lo, hi = int(sys.argv[1]), int(sys.argv[2])
FULL = int(sys.argv[3]) if len(sys.argv) > 3 else 0
t0 = time.time()


def sieve(n):
    s = bytearray([1]) * n
    s[0] = s[1] = 0
    for d in range(2, int(n ** 0.5) + 1):
        if s[d]:
            s[d * d::d] = bytes(len(range(d * d, n, d)))
    return s


def sqrt_mod(a, p):
    """Tonelli-Shanks."""
    a %= p
    if p % 4 == 3:
        return pow(a, (p + 1) // 4, p)
    q, s = p - 1, 0
    while q % 2 == 0:
        q //= 2; s += 1
    z = 2
    while pow(z, (p - 1) // 2, p) != p - 1:
        z += 1
    mm, c, t, r = s, pow(z, q, p), pow(a, q, p), pow(a, (q + 1) // 2, p)
    while t != 1:
        i, tt = 0, t
        while tt != 1:
            tt = tt * tt % p; i += 1
        bb = pow(c, 1 << (mm - i - 1), p)
        mm, c, t, r = i, bb * bb % p, t * bb * bb % p, r * bb % p
    return r


def maxgap(vals, M):
    a = sorted(set(vals))
    g = a[0] + M - a[-1]
    for x, y in zip(a, a[1:]):
        if y - x > g:
            g = y - x
    return g


def cube_digit(x, b, k):
    m = b - 1; m3 = m ** 3
    return b * (pow(b, k, m3) * x ** 3 % m3) // m3


S = sieve(hi)
nprimes = fails = famfail = digitfail = 0
worst = 0.0; maxused = 0; fullworst = 0.0; nfull = 0
for P in range(max(lo, 3), hi):
    if not S[P] or P % 3 != 1:
        continue
    nprimes += 1
    M = 2 * P; m = 4 * M; b = m + 1; N = 2 * M
    sq = sqrt_mod(-3, P)
    zeta = (-1 + sq) * pow(2, -1, P) % P
    assert zeta != 1 and pow(zeta, 3, P) == 1
    fam = []
    for rp in (1, zeta, zeta * zeta % P):
        for t in (1, -1):
            r_P = (t * rp) % P
            # r = t mod 4 (odd cube = itself mod 4... r^3 = t mod 4 => r = t mod 4)
            r = (r_P + P * ((t - r_P) * pow(P, -1, 4) % 4)) % N
            assert (r ** 3 - t) % N == 0
            p = (r ** 3 - t) // N
            fam.append((2 * r, t, p))
    podd = sorted(x for x, t, p in fam if p % 2 == 1)
    if len(fam) != 6 or len(podd) != 3 or (m - 2) not in podd:
        famfail += 1; print("FAMFAIL", P, fam)
        continue
    partners = [x for x in podd if x != m - 2]
    jlo = (2 * M) // 1000 + 1; jhi = (290 * M - 1) // 1000; Nw = jhi - jlo + 1
    klo = (150 * M) // 1000 + 1; khi = (290 * M - 1) // 1000
    tasks = []  # (box name, sign, zlo, zhi, slopes)
    hs = set(); ls = set()
    for c in partners:            # a = m - 2 high, c low: non-resonant = bot, nbot, ntop
        a = m - 2
        hs.update({(c * c // 4) % M, ((2 * a * c - c * c) // 4) % M, ((2 * a * c - a * a) // 4) % M})
    for a in partners:            # c = m - 2 low: non-resonant = nbot, ntop, top
        c = m - 2
        ls.update({((2 * a * c - c * c) // 4) % M, ((2 * a * c - a * a) // 4) % M, (a * a // 4) % M})
    boxes = [("H1", 1, 5, 285, hs), ("H2", 1, 610, 900, hs), ("L", -1, 715, 960, ls)]
    for name, sg, z0, z1, slopes in boxes:
        pts = []
        for k in range(khi, klo - 1, -1):     # decreasing k
            z = (-k * k + sg * 4 * k - 2) % M
            if z0 * M < 1000 * z < z1 * M:
                pts.append((k, z))
        # sample check of the normal form against the true cube digit (definition), first prime of each 500
        if nprimes % 500 == 1:
            x = m - 2
            for (k, z) in pts[:5]:
                kk = k if sg == 1 else -k
                d = cube_digit(x, b, kk)
                want = 4 * z + (1 if name == "H1" else 2 if name == "H2" else 3)
                if d != want:
                    digitfail += 1; print("DIGIT", P, name, k, z, d, want)
        for V in slopes:
            assert V % 2 == 1 and V % P != 0
            iv = pow(V, -1, M)
            n = 48; ok = False
            while True:
                sub = pts[:n]
                g = maxgap([iv * z % M for _, z in sub], M)
                if g <= Nw:
                    ok = True; break
                if n >= len(pts):
                    break
                n *= 2
            maxused = max(maxused, min(n, len(pts)))
            worst = max(worst, g / M)
            if not ok:
                fails += 1; print("FAIL", P, name, V, g, Nw)
            if FULL and nprimes % FULL == 0:
                gf = maxgap([iv * z % M for _, z in pts], M)
                nfull += 1; fullworst = max(fullworst, gf / M)
print("cert2 [%d,%d): primes %d, family failures %d, digit-formula failures %d, (prime,box,slope) failures %d; "
      "worst certified gap/M %.4f; max points %d; full-set gaps on %d cases, worst %.4f; %.1fs"
      % (lo, hi, nprimes, famfail, digitfail, fails, worst, maxused, nfull, fullworst, time.time() - t0))
