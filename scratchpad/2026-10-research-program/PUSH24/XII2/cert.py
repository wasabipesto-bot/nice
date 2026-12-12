"""CERT (PROOF2 Lemma B, finite part): for every prime P = 1 (mod 3), lo <= P < hi, M = 2P, every slope
V in {w, 2t+(2t-1)w, (2t-1)+2tw : w a primitive cube root of 1 mod P, t = +-1} (lifted to the odd residue mod 2P),
and each box
   H1: z(k) = -k^2+4k-2 mod M, 0.15 < k/M < 0.29, 0.005 < z/M < 0.285
   H2: same z, 0.61 < z/M < 0.90
   L : z(s) = -s^2-4s-2 mod M, 0.15 < s/M < 0.29, 0.715 < z/M < 0.96
the set S = {V^-1 z mod M} has largest cyclic gap <= Nw, where Nw = #{j integer : 0.002 < j/M < 0.29}.
(Then every window of Nw consecutive residues, i.e. every shift of the AP, meets S.)  Points are added in
k order, gap tested at 64, 128, ... points (a subset with small gaps suffices), then on all points if needed.
Exact integers only."""
import sys
lo, hi = int(sys.argv[1]), int(sys.argv[2])
def primes(n):
    s = bytearray([1]) * n; s[0:2] = b'\x00\x00'
    for d in range(2, int(n ** 0.5) + 1):
        if s[d]: s[d * d::d] = bytearray(len(range(d * d, n, d)))
    return [i for i in range(n) if s[i]]
def maxgap(pts, M):
    a = sorted(set(pts))
    g = a[0] + M - a[-1]
    for x, y in zip(a, a[1:]):
        if y - x > g: g = y - x
    return g
BOX = (("H1", 1, 5, 285), ("H2", 1, 610, 900), ("L", -1, 715, 960))
np_ = fails = 0; worst = 0.0; maxpts = 0
for P in primes(hi):
    if P < lo or P % 3 != 1: continue
    np_ += 1; M = 2 * P
    w = next(pow(g, (P - 1) // 3, P) for g in range(2, P) if pow(g, (P - 1) // 3, P) != 1)
    slopes = set()
    for om in (w, w * w % P):
        for t in (1, -1):
            for a0, a1 in ((0, 1), (2 * t, 2 * t - 1), (2 * t - 1, 2 * t)):
                v = (a0 + a1 * om) % P
                slopes.add(v if v % 2 else v + P)
    jlo = (2 * M) // 1000 + 1; jhi = -((-290 * M) // 1000) - 1; Nw = jhi - jlo + 1
    klo = (150 * M) // 1000 + 1; khi = -((-290 * M) // 1000) - 1
    for name, sg, h0, h1 in BOX:
        def zgen(sg=sg, h0=h0, h1=h1):
            for k in range(klo, khi + 1):
                z = (-k * k + sg * 4 * k - 2) % M
                if h0 * M < 1000 * z < h1 * M: yield z
        zs = []; gen = zgen(); exhausted = False
        def extend(n):
            global exhausted
            while len(zs) < n and not exhausted:
                try: zs.append(next(gen))
                except StopIteration: exhausted = True
        for V in slopes:
            iv = pow(V, -1, M); n = 64; ok = False
            while True:
                extend(n)
                g = maxgap([iv * z % M for z in zs[:n]], M)
                if g <= Nw: ok = True; break
                if exhausted and n >= len(zs): break
                n *= 2
            maxpts = max(maxpts, min(n, len(zs)))
            worst = max(worst, g / M)
            if not ok:
                fails += 1; print("FAIL", P, name, V, g, Nw, flush=True)
print("primes P = 1 mod 3 in [%d, %d): %d; (prime, box, slope) failures: %d; worst certified gap/M %.4f (need <= Nw/M ~ 0.288); max points used %d"
      % (lo, hi, np_, fails, worst, maxpts))
sys.exit(1 if fails else 0)
