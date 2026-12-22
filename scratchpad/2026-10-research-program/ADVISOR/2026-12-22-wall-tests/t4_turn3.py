"""Tests F and G of the advisor's turn-3 answer (cross-lane intersection law). Usage: python3 -I t4_turn3.py F|G K
Powers are built from sparse numerators by shifts and exact division by small integers (no big multiplications)."""
import sys
from math import isqrt

def digits_pow2(z, K):
    mask = (1 << K) - 1
    raw = z.to_bytes((z.bit_length() + 7) // 8, 'little')
    acc = bits = 0
    out = []
    for x in raw:
        acc |= x << bits
        bits += 8
        while bits >= K:
            out.append(acc & mask)
            acc >>= K
            bits -= K
    if acc:
        out.append(acc)
    return out

def poly_mul(A, B):
    C = {}
    for e1, c1 in A.items():
        for e2, c2 in B.items():
            C[e1 + e2] = C.get(e1 + e2, 0) + c1 * c2
    return {e: c for e, c in C.items() if c}

def poly_val(A, K):
    tot = 0
    for e, c in A.items():
        tot += (c << (K * e)) if c > 0 else -((-c) << (K * e))
    return tot

def test_F(K):
    b = 1 << K; P = b - 1; L = (b + 3) // 5; c = (L + 1) // 2
    a = c * P - 1  # n = (B + a)/P
    N = {L: 1, 0: a}
    sq_num = poly_val(poly_mul(N, N), K); cu_num = poly_val(poly_mul(poly_mul(N, N), N), K)
    assert sq_num % (P * P) == 0 and cu_num % (P ** 3) == 0
    sq = sq_num // (P * P); cu = cu_num // P ** 3
    ds, dc = digits_pow2(sq, K), digits_pow2(cu, K)
    print(f"K={K} b={b} L={L}: root? {len(ds) + len(dc) == b} (square {len(ds)}, cube {len(dc)} digits)")
    S2 = set(ds)
    Sstar = set(range(1, L)) | set(range(L + 4, 2 * L + 2))
    extra = S2 - Sstar
    d0 = (c + 1) ** 2 % b; d1 = L + 3 + (c + 1) ** 2 // b
    print(f"  F1: distinct square labels {len(S2)}; S* subset of square labels: {Sstar <= S2}; extra labels {sorted(extra)}"
          f" (predicted among {{{d0}, {d1}}})")
    C = sum(1 for d in dc if d in Sstar)
    centre = (3 * L - 2) * (2 * L - 3) / b
    D = len(S2 | set(dc))
    print(f"  F2: C* = {C}, centre {centre:.2f}, (C* - centre)/sqrt(b) = {(C - centre) / b ** 0.5:.3f};"
          f" distinct cube labels {len(set(dc))}; D = {D} = {D / b:.4f} b")

def test_G(K):
    b = 1 << K; P = b - 1; L = (b + 3) // 5; s = L - 1; d = (2 * s) // 5
    ch = 1 if K % 4 == 1 else -(-(1 << K) // 1)  # placeholder, replaced below
    if K % 4 == 3:
        ch = 1
        while ch ** 3 < b:
            ch += 1  # ceil(b^(1/3))
    N = {s: 1, d: -2, 0: 1}
    N[L - 1] = N.get(L - 1, 0) + P * ch
    N = {e: c for e, c in N.items() if c}
    N2 = poly_mul(N, N); N3 = poly_mul(N2, N)
    sq_num, cu_num = poly_val(N2, K), poly_val(N3, K)
    assert sq_num % (P * P) == 0 and cu_num % (P ** 3) == 0
    ds, dc = digits_pow2(sq_num // (P * P), K), digits_pow2(cu_num // P ** 3, K)
    root = len(ds) + len(dc) == b
    # skeleton partial sums (u = 1 - 2X^d + X^s), mod P as signed small integers
    u = {0: 1, d: -2, s: 1}
    def psums(U):
        out, t = [], 0
        for e in sorted(U)[:-1]:
            t += U[e]
            out.append(t)
        return out
    S = set(ds)
    dens = len(S) / b
    ex = sorted(N3)
    rows = []
    for e0, e1 in zip(ex, ex[1:]):
        lo, hi = e0 + 10, min(e1 - 10, len(dc))
        if hi - lo < 100:
            continue
        seg = dc[lo:hi]
        frac = sum(1 for x in seg if x in S) / len(seg)
        rows.append((e0, e1, len(seg), frac, frac - dens))
    D = len(S | set(dc))
    print(f"K={K}: root? {root} (sq {len(ds)}, cube {len(dc)}); u^2 partial sums {psums(poly_mul(u, u))};"
          f" u^3 partial sums {psums(poly_mul(poly_mul(u, u), u))}; |S|/b = {dens:.4f}; D/b = {D / b:.4f}")
    for r in rows:
        print(f"   stretch [{r[0]}, {r[1]}): {r[2]} digits, share in S {r[3]:.4f}, minus |S|/b {r[4]:+.4f}")
    print(f"   max |discrepancy| {max(abs(r[4]) for r in rows):.4f}")

if __name__ == '__main__':
    {'F': test_F, 'G': test_G}[sys.argv[1]](int(sys.argv[2]))
