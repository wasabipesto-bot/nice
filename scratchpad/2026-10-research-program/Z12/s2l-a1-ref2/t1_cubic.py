# t1_cubic.py -- second referee of S2L-A1: Lemma 9 (complete cubic sums), Lemma 10(a), Lemma 10(b).
# Own program, pure Python, exact integer phases reduced mod M before the float exponential.
# Usage: python3 -I t1_cubic.py [part]   part in {norm, i, ii, iii, 10a, 10b, all}
import cmath, math, sys
from math import gcd

TAU = 2 * math.pi

def e(num, den):
    return cmath.exp(1j * TAU * ((num % den) / den))

def dft_all_E(seq, M):
    """S(E) = (1/M) sum_m seq[m] e(E m / M) for all E, by a mixed-radix recursive FFT."""
    def fft(a):
        n = len(a)
        if n == 1:
            return a[:]
        # smallest prime factor
        p = next(d for d in range(2, n + 1) if n % d == 0)
        subs = [fft(a[r::p]) for r in range(p)]
        m = n // p
        out = [0j] * n
        for E in range(n):
            s = 0j
            for r in range(p):
                s += subs[r][E % m] * cmath.exp(1j * TAU * r * E / n)
            out[E] = s
        return out
    return [x / M for x in fft(seq)]

def sums_for(A, C, M):
    seq = [e(A * m ** 3 + C * m * m, M) for m in range(M)]
    return dft_all_E(seq, M)

def vp(x, p, cap):
    if x % (p ** cap) == 0:
        return cap
    v = 0
    while x % p == 0:
        x //= p; v += 1
    return v

def omega(n):
    c, d = 0, 2
    while d * d <= n:
        if n % d == 0:
            c += 1
            while n % d == 0:
                n //= d
        d += 1
    return c + (1 if n > 1 else 0)

def reps(M, p):
    """(A, C) representatives for case (i): C modulo the translation subgroup gcd(3A, M)Z/M."""
    for A in range(M):
        for C in range(gcd(3 * A, M)):
            if A % p == 0 and C % p == 0:
                continue
            yield A, C

def part_norm(out):
    # m -> m + h maps (A, C, E) to (A, C + 3Ah, E'), so the max over E depends on C mod gcd(3A, M) only.
    # (Multiplying the phase by a unit v is NOT used: a Galois conjugate need not have the same modulus.)
    for p, K in ((2, 5), (3, 3), (5, 2)):
        for k in range(1, K + 1):
            M = p ** k
            full = 0.0
            for A in range(M):
                for C in range(M):
                    if A % p == 0 and C % p == 0:
                        continue
                    full = max(full, max(abs(s) for s in sums_for(A, C, M)))
            red = max(max(abs(s) for s in sums_for(A, C, M)) for A, C in reps(M, p))
            out.append(f"norm p={p} k={k}: max over all (A,C) in case (i) = {full:.12f}; over translation reps = {red:.12f}; equal={abs(full-red)<1e-9}")

def part_i(out, plist):
    for p, K in plist:
        worst = {}
        for k in range(1, K + 1):
            M = p ** k
            m14 = m13 = m12 = 0.0
            arg = None
            for A, C in reps(M, p):
                    S = sums_for(A, C, M)
                    mx = max(abs(s) for s in S)
                    if mx * p ** (k / 4) > m14:
                        m14 = mx * p ** (k / 4); arg = (vp(A, p, k), vp(C, p, k))
                    m13 = max(m13, mx * p ** (k / 3))
                    m12 = max(m12, mx * p ** (k / 2))
            out.append(f"(i) p={p} k={k}: max|S|p^(k/4)={m14:.4f} at (vA,vC)={arg}  [mutants: max|S|p^(k/3)={m13:.4f}, max|S|p^(k/2)={m12:.4f}]")
        # the sub-case p=2, v(A)=1, C odd, separately
        if p == 2:
            for k in range(1, K + 1):
                M = 2 ** k
                S = sums_for(2 % M, 1, M)
                mx = max(abs(s) for s in S)
                out.append(f"(i) p=2 vA=1 C odd k={k}: max|S|2^(k/4)={mx*2**(k/4):.4f}  printed route (1+3.414)^(1/2)={math.sqrt(4.414):.4f}; |S|^2 2^(k/2)={mx*mx*2**(k/2):.4f}")

def part_ii(out):
    bad = 0; tot = 0
    for p, K in ((2, 6), (3, 4), (5, 3), (7, 2)):
        for k in range(1, K + 1):
            M = p ** k
            for A in range(0, M, p):
                for C in range(0, M, p):
                    S = sums_for(A, C, M)
                    for E in range(M):
                        if E % p:
                            tot += 1
                            if abs(S[E]) > 1e-9:
                                bad += 1
    out.append(f"(ii) p|A, p|C, p∤E: {tot} sums checked, {bad} nonzero")

def part_iii(out, Mmax):
    worst = 0.0; warg = None; cnt = 0
    for M in range(1, Mmax + 1):
        w = omega(M)
        for A in range(M):
            for C in range(M):
                S = sums_for(A, C, M)
                g = gcd(gcd(M, A), C)
                bound = 2.2 ** w * (M / g) ** (-0.25)
                mx = max(abs(s) for s in S)
                cnt += M
                r = mx / bound
                if r > worst:
                    worst = r; warg = (M, A, C)
    out.append(f"(iii) all M<= {Mmax}, all A, C, E mod M ({cnt} sums): max |sum| / (2.2^w(M) (M/gcd(M,A,C))^(-1/4)) = {worst:.4f} at (M,A,C)={warg}")

def part_10a(out):
    for b in (14, 22, 34):
        for w in (1, 2):
            if b ** w > 2000:
                continue
            bw = b ** w
            for d in range(0, 10 if w == 1 else 8):
                D = 2 ** d
                worst = 0.0
                pairs = [(a2, a3) for a2 in range(D) for a3 in range(D) if d == 0 or (a2 % 2 or a3 % 2)]
                if len(pairs) > 64:
                    # all a3 odd with a2 in a few classes, and all a3 even with a2 odd: a deterministic subset
                    pairs = [(a2, a3) for (a2, a3) in pairs if a2 < 8 and a3 < 8]
                for a2, a3 in pairs:
                    tot = 0.0
                    for t in range(bw):
                        s = 0j
                        for m in range(D):
                            n = t + bw * m
                            s += e(a2 * (n * n // bw) + a3 * (n ** 3 // bw), D)
                        tot += abs(s) / D
                    worst = max(worst, tot / bw)
                bound = 2.2 * 2 ** (-max(d - 2 * w, 0) / 4)
                out.append(f"10(a) b={b} w={w} d={d}: max_a E_t|E_m| = {worst:.4f}  bound 2.2*2^(-(d-2w)+/4) = {bound:.4f}  ratio {worst/bound:.3f}")

def part_10b(out):
    for b in (14, 22, 34, 38):
        worst = 0.0; warg = None
        qs = [q for q in range(1, 70) if gcd(q, b) == 1]
        for q in qs:
            w = omega(q)
            bound = 2.2 ** w * (b - 1) ** 0.75 * q ** (-0.25)
            Us = [(U2, U3) for U2 in range(q) for U3 in range(q) if gcd(gcd(U2, U3), q) == 1]
            if len(Us) > 200:
                Us = [u for u in Us if u[0] < 3 or u[1] < 3]
            for (U2, U3) in Us:
                for c in range(b - 1):
                    s = 0j
                    for m in range(q):
                        n = c + (b - 1) * m
                        s += e(U2 * n * n + U3 * n ** 3, q)
                    r = abs(s) / q / bound
                    if r > worst:
                        worst = r; warg = (q, U2, U3, c)
        out.append(f"10(b) b={b}: q<70 coprime to b: max |E_m| / (2.2^w(q)(b-1)^(3/4)q^(-1/4)) = {worst:.4f} at (q,U2,U3,c)={warg}")
        # the (b-1)^3 loss: q = (b-1)^3's odd divisors
        q = (b - 1) ** 2
        s = max(abs(sum(e(1 * (c + (b - 1) * m) ** 3, q) for m in range(q))) / q for c in range(b - 1))
        out.append(f"10(b) b={b} q=(b-1)^2={q}, theta=(0,1/q): max_c |E_m| = {s:.4f} vs q^(-1/4) = {q**-0.25:.4f} (the loss (b-1)^(3/4) is used)")

if __name__ == "__main__":
    part = sys.argv[1] if len(sys.argv) > 1 else "all"
    out = []
    if part in ("norm", "all"): part_norm(out)
    if part in ("i", "all"): part_i(out, ((2, 10), (3, 6), (5, 4), (7, 3), (11, 2)))
    if part in ("ii", "all"): part_ii(out)
    if part in ("iii", "all"): part_iii(out, 40)
    if part in ("10a", "all"): part_10a(out)
    if part in ("10b", "all"): part_10b(out)
    print("\n".join(out))
