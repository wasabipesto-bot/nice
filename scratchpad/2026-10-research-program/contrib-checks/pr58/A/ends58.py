"""Referee A, PR 58: exact (windowed) end lengths by long division / b-adic division, no formula from the proof.
low end bound: least l at which the b-adic digits 0..l-1 of x^2/m^2 and -x^3/m^3 (all forced) contain a repeat
               -> the low end is at most l-1.
high end bound: digits of x^2/m^2 and x^3/m^3 by long division; windows squares p in [2,l-3], cubes k=j-1 in [2,l-5];
               least l with a repeat inside the windows -> the high end is at most l-1.
usage: python3 ends58.py digit i x side [limit]     (one end of one digit)
       python3 ends58.py small i                     (every digit of base 3*2^i+1: list the ends >= E)"""
import sys
from math import gcd


def low_end(m, x, limit):
    b = m + 1
    A, Q = x * x, m * m
    Bc, Q3 = -x ** 3, m ** 3
    iq, iq3 = pow(Q, -1, b), pow(Q3, -1, b)
    seen = bytearray(b + 1)
    for j in range(limit):
        dg = A * iq % b; A = (A - dg * Q) // b
        dc = Bc * iq3 % b; Bc = (Bc - dc * Q3) // b
        for v in (dg, dc):
            if seen[v]:
                return j + 1      # repeat among digits 0..j  -> end <= j
            seen[v] = 1
    return None


def high_end(m, x, limit):
    b = m + 1
    r2, r3 = x * x, x ** 3
    M2, M3 = m * m, m ** 3
    seen = set()
    sq, cu = [], []
    # label at window index: square p = j (digit j), cube k = j-1 (digit j)
    for j in range(1, limit + 1):
        r2 *= b; d2, r2 = divmod(r2, M2)
        r3 *= b; d3, r3 = divmod(r3, M3)
        # square p=j enters the window when l-3 >= j (l = j+3); cube k=j-1 enters when l-5 >= j-1 (l = j+4)
        sq.append(d2); cu.append(d3)
    # find least l with repeat: events ordered by the l at which each label enters
    events = []
    for j, v in enumerate(sq, start=1):
        if j >= 2:
            events.append((j + 3, v))
    for j, v in enumerate(cu, start=1):
        k = j - 1
        if k >= 2:
            events.append((k + 5, v))
    events.sort()
    seen = bytearray(b + 1)
    for l, v in events:
        if seen[v]:
            return l
        seen[v] = 1
    return None


if __name__ == '__main__':
    if sys.argv[1] == 'digit':
        i, x, side = int(sys.argv[2]), int(sys.argv[3]), sys.argv[4]
        m = 3 << i
        E = -(-84 * m // 1000); E2 = -(-116 * m // 1000)
        lim = int(sys.argv[5]) if len(sys.argv) > 5 else E2 + 10
        l = low_end(m, x, lim) if side == 'low' else high_end(m, x, lim)
        print(f"i={i} x={x} {side}: first repeat at length {l} -> end <= {None if l is None else l - 1}; E={E} E'={E2}",
              flush=True)
    else:
        i = int(sys.argv[2])
        m = 3 << i
        E = -(-84 * m // 1000)
        E2 = -(-116 * m // 1000)
        long_ = []
        for x in range(1, m):
            for side in ('low', 'high'):
                l = low_end(m, x, E + 2) if side == 'low' else high_end(m, x, E + 6)
                if l is None or l - 1 >= E:
                    full = low_end(m, x, m) if side == 'low' else high_end(m, x, m // 2)
                    y = x // 3 if x % 3 == 0 else None
                    t = None
                    if x % 6 == 3:
                        Z = 9 * y ** 3 % m
                        t = min(Z, m - Z) * (1 if Z <= m // 2 else -1)
                    long_.append((x, side, None if full is None else full - 1, 'centred 9y^3 mod m' if t else '', t))
        print(f"i={i} m={m} E={E} E'={E2}: ends >= E: {long_}", flush=True)
