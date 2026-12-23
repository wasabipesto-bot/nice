"""Referee check of Lemma TOP (W2/P4-SINGLE-LABELS.md 4.5), written independently.
(1) exact integer counts on I_b for moderate b (Python big integers, integer roots);
(2) the closed form (measure of u = n/P in [alpha, beta)) for b up to 1e8, whose error against the exact count is
    at most 2/#I_b (two endpoint roundings), #I_b >= b^(L-1) with L ~ b/5: negligible."""
import math, sys

def iroot(x, e):            # floor(x^(1/e)) for big ints
    if e == 2: return math.isqrt(x)
    if x < 2: return x
    r = 1 << ((x.bit_length() + 2) // 3)
    while True:
        y = (2 * r + x // (r * r)) // 3
        if y >= r: break
        r = y
    while r ** 3 > x: r -= 1
    while (r + 1) ** 3 <= x: r += 1
    return r

def croot(x, e):            # ceil(x^(1/e))
    r = iroot(x, e); return r if r ** e == x else r + 1

def ndig(x, b):
    k = 0
    # number of base-b digits via bit length estimate then fix
    k = max(1, int(x.bit_length() / math.log2(b)) - 2)
    while b ** k <= x: k += 1
    return k

def interval(b):
    L = (b + 3) // 5; tau = (b + 3) % 5; P = b ** (L - 1)
    # boundaries: n^3 >= b P^3 <=> n >= croot(b^(3L-2),3); n^2 >= b P^2 <=> n >= croot(b^(2L-1),2); n^3 >= b^2 P^3
    c1 = croot(b ** (3 * L - 2), 3); c2 = croot(b ** (2 * L - 1), 2); c3 = croot(b ** (3 * L - 1), 3)
    pts = [P, c1, c2, c3, b ** L]
    return pts[tau], pts[tau + 1], L, tau

def exact_lead(b, ws):
    A, B, L, tau = interval(b); N = B - A
    out = {}
    for e in (2, 3):
        l = ndig(A ** e, b); assert ndig((B - 1) ** e, b) == l
        for w in ws:
            lo = max(A, croot(w * b ** (l - 1), e)); hi = min(B, croot((w + 1) * b ** (l - 1), e))
            out[(e, w)] = max(0, hi - lo) / N
    return out, N, tau

def exact_second(b, ws):
    """Pr(digit at level l-2 of n^e = w) exactly, for the listed w (sum over the leading-digit blocks)."""
    A, B, L, tau = interval(b); N = B - A; out = {}
    for e in (2, 3):
        l = ndig(A ** e, b); s = l - 2
        for w in ws:
            cnt = 0
            k0 = (A ** e) // b ** (s + 1); k1 = ((B - 1) ** e) // b ** (s + 1)
            for k in range(k0, k1 + 1):
                y = k * b ** (s + 1) + w * b ** s
                lo = max(A, croot(y, e)); hi = min(B, croot(y + b ** s, e))
                cnt += max(0, hi - lo)
            out[(e, w)] = cnt / N
    return out

def closed_lead(b, ws):
    tau = (b + 3) % 5
    al, be = [(1, b ** (1/3)), (b ** (1/3), b ** 0.5), (b ** 0.5, b ** (2/3)), (b ** (2/3), b)][tau]
    out = {}
    for e in (2, 3):
        k = math.floor(math.log(al ** e, b) + 1e-12)
        for w in ws:
            lo = max(al, (w * b ** k) ** (1 / e)); hi = min(be, ((w + 1) * b ** k) ** (1 / e))
            out[(e, w)] = max(0.0, hi - lo) / (be - al)
    return out, tau

def bound_i(b, e, w):
    return 1.01 / (e * w ** (1 - 1 / e) * (b ** (1 / 6) - 1))

if __name__ == '__main__':
    ws = [1, 2, 3, 5, 10]
    print("== exact integer counts vs closed form (moderate b) ==")
    for b in [1002, 1003, 1004, 1005, 2003, 2004]:
        ex, N, tau = exact_lead(b, ws); cf, _ = closed_lead(b, ws)
        md = max(abs(ex[k] - cf[k]) for k in ex)
        print(f"b={b} (b mod 5={b%5}, tau={tau}) #I_b~2^{N.bit_length()}  max|exact-closed|={md:.2e}")
        for e in (2, 3):
            print("   e=%d " % e + " ".join(f"w={w}: P={ex[(e,w)]:.5f} bnd={bound_i(b,e,w):.5f} P*b^(1/6)*w^(1-1/e)={ex[(e,w)]*b**(1/6)*w**(1-1/e):.3f}" for w in ws[:3]))
        sec = exact_second(b, [0, 1, 2, b - 1])
        print("   second digit b*P (w=0,1,2,b-1): " + "; ".join(f"e={e}: " + ",".join(f"{sec[(e,w)]*b:.4f}" for w in [0,1,2,b-1]) for e in (2,3))
              + f"   bound b*(1+2b^(-1/6)) = {1+2*b**(-1/6):.4f}")
    print("== closed form, large b ==")
    for base in [10 ** 6, 10 ** 7, 10 ** 8]:
        for r in (0, 2, 3, 4):
            b = base + ((r - base) % 5)
            cf, tau = closed_lead(b, ws)
            row = []
            for e in (2, 3):
                for w in (1, 2, 5):
                    P = cf[(e, w)]; row.append(f"e{e}w{w}: P={P:.3e} P/bnd={P/bound_i(b,e,w):.3f} P*b^(1/6)*sqrt(w)={P*b**(1/6)*w**0.5:.3f}")
            print(f"b={b} (mod 5 = {b%5})  " + " | ".join(row))
