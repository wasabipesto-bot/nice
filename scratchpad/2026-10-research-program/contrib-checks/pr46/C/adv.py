# Referee C, PR 46: exact J(x), K(x) for chosen digits at large e, incremental (stop at first repeat).
# Digits by plain b-adic division / long division of the rationals (no closed forms). Cap on digits.
import sys

def gen_low(a, q, b):
    inv = pow(q, -1, b)
    while True:
        d = (a * inv) % b
        yield d
        a = (a - d * q) // b

def gen_frac(a, q, b):
    r = a % q
    while True:
        r *= b; yield r // q; r %= q

def J(x, m, cap):
    b = m + 1; s = gen_low(x * x, m * m, b); c = gen_low(-x ** 3, m ** 3, b); seen = set()
    for v in range(1, cap):
        p, k = next(s), next(c)
        if p in seen or k in seen or p == k: return v - 1
        seen.add(p); seen.add(k)
    return None

def K(x, m, cap):
    b = m + 1; s = gen_frac(x * x, m * m, b); c = gen_frac(x ** 3, m ** 3, b)
    sd = next(s)
    while sd == 0: sd = next(s)
    cd = next(c)
    while cd == 0: cd = next(c)
    seen = set()
    # forced digits for u: squares z2+1..u-3 (u-3-z2 of them), cubes z3+1..u-4; grow u from 8
    # we just need the first repeat in the interleaved order: add squares and cubes one by one
    ns = nc = 0; u = 7
    while u < cap:
        u += 1
        # need squares up to count u-3-z2 and cubes up to u-4-z3; z2<=1, z3<=2 and counts are exact below
        while ns < u - 3 - z2[0]:
            if sd in seen: return u - 1
            seen.add(sd); ns += 1; sd = next(s)
        while nc < u - 4 - z3[0]:
            if cd in seen: return u - 1
            seen.add(cd); nc += 1; cd = next(c)
    return None

def zeros(a, q, b):
    r = a % q; z = 0
    while True:
        r *= b
        if r // q: return z
        z += 1; r %= q

def cbrt_mod(t, e):
    # unique odd cube root of odd t modulo 2^e
    m = 1 << e; y = 1
    for k in range(1, e + 1):
        mk = 1 << k
        if (y ** 3 - t) % mk: y += 1 << (k - 1)
    assert (y ** 3 - t) % m == 0
    return y % m

if __name__ == '__main__':
    cap = int(sys.argv[2]) if len(sys.argv) > 2 else 300000
    for e in [int(t) for t in sys.argv[1].split(',')]:
        m = 1 << e; E = -(-m // 10); P = m // 8; xs = {}
        xs['1'] = 1; xs['m-1'] = m - 1; xs['2'] = 2; xs['m/2-2'] = m // 2 - 2; xs['m/2+2'] = m // 2 + 2
        xs['3'] = 3; xs['m-2'] = m - 2; xs['m/2'] = m // 2; xs['m/2-1'] = m // 2 - 1; xs['m/2+1'] = m // 2 + 1
        for t in (1, 3, 5, 7, 9, 11, 25, 27):
            for sg in (1, -1):
                xs['odd X=%d' % (sg * t)] = cbrt_mod(sg * t % m, e)
        for u in (1, 3, 27, 4199):
            for sg in (1, -1):
                xs['odd X=m/2%+d' % (sg * u)] = cbrt_mod((m // 2 + sg * u) % m, e)
        for q in (1, 3, 5, 7, 9, 11):
            for t in (1, 3, 5, 7, 9, 11, 13):
                for sg in (1, -1):
                    y = cbrt_mod(sg * t * pow(q, -1, m) % m, e)
                    if y < m // 2: xs['2y,qY=%d,t=%+d' % (q, sg * t)] = 2 * y
                    y2 = cbrt_mod((m // 2 + sg * t) * pow(q, -1, m) % m, e)   # first-pass shape qY = mA/2 + t
                    if y2 < m // 2: xs['2y,qY=m/2%+d,q=%d' % (sg * t, q)] = 2 * y2
        worst = 0
        for name, x in sorted(xs.items(), key=lambda kv: kv[1]):
            b = m + 1
            z2 = [zeros(x * x, m * m, b)]; z3 = [zeros(x ** 3, m ** 3, b)]
            globals()['z2'] = z2; globals()['z3'] = z3
            j = J(x, m, cap); k = K(x, m, cap)
            worst = max(worst, j if j is not None else 10 ** 18, k if k is not None else 10 ** 18)
            print('e=%d %-22s x=%d J=%s K=%s' % (e, name, x, j, k), flush=True)
        print('e=%d E=%d digits=%d worst=%d  worst/E=%.2e' % (e, E, len(xs), worst, worst / E), flush=True)
