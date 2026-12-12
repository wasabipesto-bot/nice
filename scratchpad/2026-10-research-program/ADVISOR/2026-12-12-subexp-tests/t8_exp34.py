"""Advisor turn-2 experiments 3 and 4 at b = 40, s = t = 4.
E3: sampled two-end join survivors; test A = digit 7 of n^2 and n^3 (top of the affine zones), test B = digit 4 of
n^2 and n^3 (one more low level); each must be distinct from each other and from all certified digits.
E4: cube digit at position 3s-1 = 11 for unit y; exact constant-block runs over progressions mod D; Lemma 6 says
H/J < 3.23 for every D.  usage: python3 -I t8_exp34.py e3 SAMPLES | e4"""
import sys, os, random, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import rng, ndig, digits
random.seed(11)
b = 40; s = t = 4; M = b ** s
lo, hi = rng(b); L = ndig(hi, b)


def lead_cert(a, z, e):
    A, Z = a ** e, z ** e
    if ndig(A, b) != ndig(Z, b): return []
    da, dz = digits(A, b)[::-1], digits(Z, b)[::-1]
    out = []
    for p, q in zip(da, dz):
        if p != q: break
        out.append(p)
    return out


def dig(z, j): return (z // b ** j) % b


if sys.argv[1] == "e3":
    S = int(sys.argv[2]); W = b ** (L - t)
    stats = {}
    for _ in range(S):
        n = random.randint(lo, hi)
        n2, n3 = n * n, n ** 3
        low = [dig(n2, j) for j in range(s)] + [dig(n3, j) for j in range(s)]
        if len(set(low)) != 8: continue
        P = n // W; plo, phi = max(lo, P * W), min(hi, P * W + W - 1)
        hc = lead_cert(plo, phi, 2) + lead_cert(plo, phi, 3)
        cert = low + hc
        if len(set(cert)) != len(cert): continue
        a = len(hc); cs = set(cert)
        A = [dig(n2, 2 * s - 1), dig(n3, 2 * s - 1)]
        B = [dig(n2, s), dig(n3, s)]
        pa = A[0] != A[1] and not (set(A) & cs)
        pb = B[0] != B[1] and not (set(B) & cs)
        st = stats.setdefault(a, [0, 0, 0, 0, 0])
        st[0] += 1; st[1] += pa; st[2] += pb; st[3] += pa and not pb; st[4] += pb and not pa
    tot = [0] * 5
    for a in sorted(stats):
        n0, pa, pb, ab, ba = stats[a]
        for i in range(5): tot[i] += stats[a][i]
        pred = (40 - 8 - a) * (39 - 8 - a) / 1600
        print(f"a={a}: survivors {n0}, P(A) {pa/n0:.4f}, P(B) {pb/n0:.4f}, model {pred:.4f}")
    n0, pa, pb, ab, ba = tot
    d = (ab - ba) / n0; se = math.sqrt(ab + ba) / n0
    print(f"all: survivors {n0}, P(A) {pa/n0:.4f}, P(B) {pb/n0:.4f}, Delta = {d:+.4f} +- {se:.4f}")

if sys.argv[1] == "e4":
    M3 = M ** 3; sh = b ** (3 * s - 1)
    ys = [y for y in random.sample(range(M), 400) if math.gcd(y, b) == 1][:2]
    for y in ys:
        x0 = -(-(lo - y) // M); x1 = (hi - y) // M; H = x1 - x0 + 1
        v = [((M * x + y) ** 3 % M3) // sh for x in range(x0, x1 + 1)]
        Ds = list(range(1, 9)) + random.sample(range(9, 200000), 6)
        # also the q <= 2000 minimising ||3y q^2 / M|| (Heilbronn-type choice)
        q = min(range(1, 2001), key=lambda q: min(3 * y * q * q % M, M - 3 * y * q * q % M)); Ds.append(q)
        out = []
        for D in Ds:
            J = 0
            for r in range(D):
                prev = None
                for i in range(r, H, D):
                    if v[i] != prev: J += 1; prev = v[i]
            out.append((D, round(H / J, 3)))
        print(f"y={y} H={H} bound H/J<3.23: (D, H/J) = {out}")
