# Referee C, PR 48: end lengths of every digit at m = 3^e by direct long division (no formulas from the proof),
# and the section-4 residue claim on real long-end digits. Standard library only.
import sys
from math import gcd

S = {1, 2, 4, 5, 35, 49, 61, 73, 91, 97, 98, 104, 119, 121}
S = S | {243 - s for s in S}

def J_low(c, m, L):
    b = m + 1
    N2, Q2, N3, Q3 = c * c, m * m, -c**3, m**3
    i2, i3 = pow(Q2, -1, b), pow(Q3, -1, b)
    seen = set(); v = 0
    while v < L - 1:
        d2 = (N2 * i2) % b; N2 = (N2 - d2 * Q2) // b
        d3 = (N3 * i3) % b; N3 = (N3 - d3 * Q3) // b
        if d2 in seen or d3 in seen or d2 == d3: break
        seen.add(d2); seen.add(d3); v += 1
    return v

def K_high(a, m, L):
    """largest u <= L-1 with the forced digits z2+1..u-3 of (a/m)^2 and z3+1..u-4 of (a/m)^3 distinct (K >= 7 conv.)."""
    b = m + 1
    def digit_list(N, Q):
        r = N; j = 0
        while True:
            r *= b; d, r = divmod(r, Q); j += 1
            yield j, d
    def first_nonzero(gen):
        for j, d in gen:
            if d: return j - 1, d, gen   # z = j-1 leading zeros
    z2, d2, g2 = first_nonzero(digit_list(a * a, m * m))
    z3, d3, g3 = first_nonzero(digit_list(a**3, m**3))
    pend2 = {z2 + 1: d2}; pend3 = {z3 + 1: d3}
    def get(pend, gen, idx):
        while idx not in pend:
            j, d = next(gen); pend[j] = d
        return pend[idx]
    seen = set(); K = 0
    for u in range(1, L):
        new = []
        if u - 3 >= z2 + 1: new.append(get(pend2, g2, u - 3))
        if u - 4 >= z3 + 1: new.append(get(pend3, g3, u - 4))
        if len(set(new)) != len(new) or any(x in seen for x in new): break
        seen.update(new); K = u
    return max(K, 7)

def run(e):
    m = 3**e; b = m + 1; L = -(-b // 5)
    E = -(-888 * m // 10000)
    maxunit = (0, None); nonunit_long = []; maxg9 = [0, 0]
    for x in range(1, m):
        J = J_low(x, m, L); K = K_high(x, m, L)
        if x % 3:
            if max(J, K) > maxunit[0]: maxunit = (max(J, K), x, J, K)
        else:
            g = gcd(x * x, m)
            if g == 9:
                maxg9[0] = max(maxg9[0], J); maxg9[1] = max(maxg9[1], K)
            if max(J, K) >= E:
                Z = (x // 3)**3
                nonunit_long.append((x, g, J, K, Z % 243 in S))
    print(f"e={e} m={m} E={E} m/9+4={m//9+4} max unit end={maxunit} (/m={maxunit[0]/m:.4f})"
          f" max g=9 (J,K)={maxg9} non-unit digits with an end >= E: {len(nonunit_long)},"
          f" all with (x/3)^3 mod 243 in S: {all(t[4] for t in nonunit_long)}", flush=True)
    print("   sample:", nonunit_long[:8], flush=True)

if __name__ == "__main__":
    for e in range(int(sys.argv[1]), int(sys.argv[2]) + 1):
        run(e)
