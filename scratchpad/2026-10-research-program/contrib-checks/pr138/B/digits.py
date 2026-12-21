"""Referee B, PR 138: exact digits from the F12S definitions (own code).
High digit p >= 1 of P/Q (P < Q):  floor(b^p P / Q) mod b = floor(b*(b^(p-1) P mod Q)/Q).
Low b-adic digit j >= 0 of -P/Q (0 < P < Q, gcd(Q,b)=1): floor(b * s_{j+1} / Q), s_t = P*b^(-t) mod Q.
Both are 'lab(e)' = floor(b*(P*b^e mod Q)/Q) at e = p-1 (high) and e = -(j+1) (low)."""
import sys

def lab(b, P, Q, e):
    return b * (P * pow(b, e, Q) % Q) // Q

def lead0(b, p, q):
    if q <= b * p: return 0
    if q <= b * b * p: return 1
    return 2

def selftest():
    import random
    random.seed(1)
    for m in (216, 432, 648, 1296, 2**5*3**4, 2**3*3**6):
        b = m + 1
        for _ in range(40):
            x = random.randrange(1, m)
            # high digits of x^3/m^3 and x^2/m^2 against the definition fracDig
            for (P, Q) in ((x**3, m**3), (x**2, m**2)):
                for p in range(1, 25):
                    assert (b**p * P // Q) % b == lab(b, P, Q, p - 1)
            # low digits of z = -x^3/m^3 (b-adic) against z mod b^V directly (LowOK: b^v | z m^3 + x^3)
            V = 25
            z = (-x**3 * pow(m**3, -1, b**V)) % b**V
            assert (z * m**3 + x**3) % b**V == 0
            for j in range(V):
                assert (z // b**j) % b == lab(b, x**3, m**3, -(j + 1)), (m, x, j)
    print("selftest ok")

if __name__ == "__main__":
    selftest()
