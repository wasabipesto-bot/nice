"""PR 140 referee B: literal transcription of LowOK / HighOK / lead0 / fracDig (F12S/Defs.lean) in bigints,
used to validate ends.c on small m, and a random-access digit evaluator for large m.
usage: python3 ref.py validate <m> [<m> ...]   (compares with ./ends one m x cap for every 1 <= x < m)
"""
import sys, subprocess

def dig(b, y, i):
    return y // b**i % b

def lowok(b, x, v):
    m = b - 1
    M = b**v
    y = x*x * pow(m*m, -1, M) % M if v > 0 else 0
    z = (-x**3) * pow(m**3, -1, M) % M if v > 0 else 0
    L = [dig(b, y, i) for i in range(v)] + [dig(b, z, i) for i in range(v)]
    return len(set(L)) == len(L)

def lead0(b, p, q):
    if q <= b*p: return 0
    if q <= b*b*p: return 1
    return 2

def fracdig(b, p, q, j):
    return b**j * p // q % b

def highok(b, x, u):
    m = b - 1
    p2, q2, p3, q3 = x*x, m*m, x**3, m**3
    L = [fracdig(b, p2, q2, n) for n in range(lead0(b, p2, q2)+1, u-2)] + \
        [fracdig(b, p3, q3, n) for n in range(lead0(b, p3, q3)+1, u-3)]
    return len(set(L)) == len(L)

def first_fail(ok, cap):
    for v in range(0, cap+2):
        if not ok(v):
            return v
    return cap+2

def validate(m):
    b = m + 1
    cap = m  # beyond any end
    bad = 0
    for x in range(1, m):
        vf = first_fail(lambda v: lowok(b, x, v), cap)
        uf = first_fail(lambda u: highok(b, x, u), cap)
        out = subprocess.run(['./ends', 'one', str(m), str(x), str(cap)], capture_output=True, text=True).stdout
        d = dict(kv.split('=') for kv in out.split())
        if int(d['vf']) != vf or int(d['uf']) != uf:
            bad += 1
            print('MISMATCH', m, x, vf, uf, out.strip())
    print('validated m=%d: %d mismatches over %d digits' % (m, bad, m-1))

# ---- random access (n-th digit without iterating) ----
def hi_sq(m, x, n):   # fracDig n (n >= 1) of x^2/m^2
    b, q = m+1, m*m
    R = x*x * (1 + (n-1)*m) % q          # b^(n-1) = (1+m)^(n-1) mod m^2
    return b*R // q
def hi_cu(m, x, n):   # fracDig n of x^3/m^3
    b, q = m+1, m**3
    k = n-1
    R = x**3 * (1 + k*m + k*(k-1)//2*m*m) % q
    return b*R // q
def lo_y(m, x, i):    # b-adic digit i of x^2/m^2
    b, q = m+1, m*m
    if i < 3:
        M = b**(i+1)
        return x*x*pow(q, -1, M) % M // b**i
    inv = (1 - i*m) % q                   # b^(-i) mod m^2
    p = x*x*inv % q
    p = p - q if p else 0                 # representative in (-q, 0]
    return p % b                          # q = m^2 = 1 mod b
def lo_z(m, x, i):    # b-adic digit i of -x^3/m^3
    b, q = m+1, m**3
    inv = (1 - i*m + i*(i+1)//2*m*m) % q  # b^(-i) mod m^3
    p = (-x**3)*inv % q
    p = p - q if p else 0
    return (-p) % b                       # q = m^3 = -1 mod b

if __name__ == '__main__':
    if sys.argv[1] == 'validate':
        for a in sys.argv[2:]:
            validate(int(a))
    elif sys.argv[1] == 'ra':     # validate random access against literal definitions
        for m in map(int, sys.argv[2:]):
            b = m+1; bad = 0
            for x in range(1, m):
                for n in range(1, 40):
                    if hi_sq(m, x, n) != fracdig(b, x*x, m*m, n): bad += 1
                    if hi_cu(m, x, n) != fracdig(b, x**3, m**3, n): bad += 1
                for i in range(0, 40):
                    M = b**(i+1)
                    if lo_y(m, x, i) != dig(b, x*x*pow(m*m, -1, M) % M, i): bad += 1
                    if lo_z(m, x, i) != dig(b, (-x**3)*pow(m**3, -1, M) % M, i): bad += 1
            print('random access m=%d: %d mismatches' % (m, bad))
