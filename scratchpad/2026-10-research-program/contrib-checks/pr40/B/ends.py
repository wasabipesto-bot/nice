# Referee B, PR 40: exact ends J, K of [C12] (XII-2 §0) in base b = m + 1, own code, integers only.
# High digits by long division; low digits of b-adic A/Q by backward long division (b^{-1} mod Q).
import sys
def high_digits(A, Q, b):
    r = A % Q
    while True:
        r *= b; d, r = divmod(r, Q); yield d
def low_neg(R, Q, b):          # low digits j = 0,1,... of the b-adic number -R/Q, 0 < R < Q, gcd(Q, b) = 1
    binv = pow(b, -1, Q); r = R
    while True:
        r = r * binv % Q; yield b * r // Q
def low_sq(c, m, b):           # low digits of c^2/m^2 = 1 + (-(m^2-c^2)/m^2), 1 <= c <= m-1
    carry = 1
    for d in low_neg(m*m - c*c, m*m, b):
        d += carry
        if d == b: d, carry = 0, 1
        else: carry = 0
        yield d
def J(c, m):
    b = m + 1; L = -(-b // 5); seen = set()
    gs, gc = low_sq(c, m, b), low_neg(c**3, m**3, b)
    for v in range(1, L):
        s, t = next(gs), next(gc)
        if s in seen: return v - 1
        seen.add(s)
        if t in seen: return v - 1
        seen.add(t)
    return L - 1
def K(a, m):
    b = m + 1; L = -(-b // 5)
    sq = high_digits(a*a, m*m, b); cu = high_digits(a**3, m**3, b)
    # digits are 1-indexed after the point; buffer to find leading zeros
    sbuf, cbuf = [], []
    def sdig(i):
        while len(sbuf) < i: sbuf.append(next(sq))
        return sbuf[i-1]
    def cdig(i):
        while len(cbuf) < i: cbuf.append(next(cu))
        return cbuf[i-1]
    z2 = 0
    while sdig(z2 + 1) == 0: z2 += 1
    z3 = 0
    while cdig(z3 + 1) == 0: z3 += 1
    seen = set(); best = None
    for u in range(1, L):
        ok = True
        i = u - 3
        if i >= z2 + 1:
            d = sdig(i)
            if d in seen: ok = False
            else: seen.add(d)
        i = u - 4
        if ok and i >= z3 + 1:
            d = cdig(i)
            if d in seen: ok = False
            else: seen.add(d)
        if not ok: return max(7, u - 1)
        if len(sbuf) > 64: del sbuf[:0]
    return max(7, L - 1)
