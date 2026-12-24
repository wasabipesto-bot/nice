#!/usr/bin/env python3
"""Round 9, leg L6 (builder K): the 354 phase cases of `c12_62` (two-lifts §3).

Our generator. It re-implements layer I's kernel checker `check62` (`F12S/sketch/layerI/C62Check.lean`, with
`LayerSin.sinU` and `Base`'s helpers) in exact integer arithmetic, line by line, and:
  * computes the shared constants uN, D1N, KN, sL, sU, CN (the factored literals of `R9F_C62`);
  * lists the cases (L, N, r, u0): every direction of TL's final round with its cap
    ((1, N): 24, 16, 12, 8, 6, 4, 3, 2, 1 for N = 1..9; (2, 1): 1), every 1 <= r <= cap, every u0 < r coprime to r;
  * checks every case in Python (the Lean checker's exact inequality) and prints its ratio in millionths;
  * with --write DIR, writes the Lean chunk files R9F_Case_<k>.lean and the list file R9F_CaseList.lean.
Usage: python3 -I gen62.py [--write DIR] [--chunk N]
"""
import sys, math

LN = 314159265358979323846
HN = 314159265358979323847
PD = 100000000000000000000
F17 = 355687428096000
CF = [355687428096000, 59281238016000, 2964061900800, 70572902400, 980179200, 8910720, 57120, 272, 1]
M = 1000000000
S = 1000000000000
S4 = S * S * S * S


def nsub(a, b):
    return a - b if a >= b else 0


def tm(X, Q, i):
    return (X ** (2 * i + 1)) * (Q ** (16 - 2 * i)) * CF[i]


def sinU(n, q):
    rho = n % q
    s = min(rho, q - rho)
    Q = PD * q
    pos = tm(HN * s, Q, 0) + tm(HN * s, Q, 2) + tm(HN * s, Q, 4) + tm(HN * s, Q, 6) + tm(HN * s, Q, 8)
    neg = tm(LN * s, Q, 1) + tm(LN * s, Q, 3) + tm(LN * s, Q, 5) + tm(LN * s, Q, 7)
    return (nsub(pos, neg), Q ** 17 * F17)


def cdiv(a, b):
    return (a + b - 1) // b


def log2(n):
    return n.bit_length() - 1 if n > 0 else 0


def nsqrt(n):
    x = 2 ** (log2(n) // 2 + 1)
    for _ in range(64):
        y = (x + n // x) // 2
        if y < x:
            x = y
        else:
            break
    return x


def sqrtLo(n):
    s = nsqrt(n)
    return max(1, s) if s * s <= n else 1


def sqrtUp(n):
    s = nsqrt(n)
    if n <= s * s:
        return s
    if n <= (s + 1) * (s + 1):
        return s + 1
    return n


def hatQ(p, d):
    if p == 0:
        return (1, 2)
    a = sinU(p, 2 * d)
    return (2 * a[0] * a[0] * d * d * PD * PD, a[1] * a[1] * LN * LN * p * p)


def Rr(L):
    return max(64, 32 * L + 32)


def xQ(n):
    a = sinU(8499 * n, 100000)
    b = sinU(15009 * n, 1000000)
    return (a[0] * b[0] * PD * PD * 1000000, a[1] * b[1] * LN * LN * 15009 * n * n)


def wQ(k, N):
    if k == 0:
        return (8499, 100000)
    x = xQ(k * N)
    return (2 * x[0], x[1])


def excB(L, N, H):
    return (L == 1 and N == 1 and 24 < H) or (L == 1 and N == 4 and 8 < H) or (L == 1 and N == 9)


def lcm(a, b):
    return 0 if a == 0 or b == 0 else a * b // math.gcd(a, b)


def qQ(L, N, r, p, d):
    e = 2 - d % 2
    if p == 0 or excB(L, N, lcm(r, e * p)) or not (r * (e * p) * (e * p) * N ** 3 < M):
        return (1, 1)
    den = (M - 60) * (M - 60) * nsub(M, r * (e * p) * (e * p) * N ** 3)
    num = 100 * M * M * e * e * d * d * r * L ** 3
    if den <= num:
        return (1, 1)
    return (num, den)


def absP(i, R, d, v):
    if R <= i:
        return (i - R) * d + v
    if v <= (R - i) * d:
        return (R - i) * d - v
    return v - (R - i) * d


def absQ(c, i, d, v):
    if i <= c:
        return (c - i) * d - v if v <= (c - i) * d else v - (c - i) * d
    return (i - c) * d + v


def termN(L, N, r, u, k, i, cache):
    R = Rr(L)
    if k == 0 and i == R:
        return 0
    g = math.gcd(k, r)
    d = r // g
    v = (k * u % r) // g
    p1 = absP(i, R, d, v)
    p2 = absQ(k * L + R, i, d, v)
    h1 = cache.setdefault(('h', p1, d), None) or cache.__setitem__(('h', p1, d), hatQ(p1, d)) or cache[('h', p1, d)]
    h2 = cache.setdefault(('h', p2, d), None) or cache.__setitem__(('h', p2, d), hatQ(p2, d)) or cache[('h', p2, d)]
    q = qQ(L, N, r, p1, d)
    s = cache.setdefault(('s', d), None) or cache.__setitem__(('s', d), sqrtLo(d * S * S)) or cache[('s', d)]
    w = cache.setdefault(('w', k, N), None) or cache.__setitem__(('w', k, N), wQ(k, N)) or cache[('w', k, N)]
    return cdiv(w[0] * (h1[0] * h2[0] * (100 * M) + (100 + 53 * k * L) * h1[1] * h2[1]) * q[0] * S * S4,
                w[1] * h1[1] * h2[1] * (100 * M) * q[1] * s)


def sumN(L, N, r, u, cache):
    tot = 0
    for k in range(33):
        for i in range(2 * Rr(L) + 1):
            tot += termN(L, N, r, u, k, i, cache)
    return tot


def shared():
    uN = sum(cdiv(2 * xQ(n + 1)[0] * S4, xQ(n + 1)[1]) for n in range(4096)) \
        + cdiv(2 * PD * PD * 1000000 * S4, LN * LN * 15009 * 4096)
    D1N = sum(cdiv(2 * xQ(n + 1)[0] * sqrtUp((n + 1) * S * S) * S4, xQ(n + 1)[1] * S) for n in range(4096)) \
        + cdiv(4 * PD * PD * 1000000 * S4, LN * LN * 15009 * 64)
    KsN = sum(cdiv(S4 * S, (j + 1) * sqrtLo((j + 1) * S * S)) for j in range(64))
    KN = cdiv(2 * (2 * PD * PD * M * M) * (4 * KsN + S4), 4 * (LN * LN * (M - 2) * (M - 2)))
    sL = sqrtLo(M * S * S)
    sU = sqrtUp(M * S * S)
    CN = cdiv((KN * 8499 * 3 * M + (M - 2) * 100000 * D1N) * S, 3 * 100000 * M * sL) \
        + cdiv(sU * (8499 * S4 + 100000 * uN) * 20, S * 100000 * (M - 60))
    return dict(uN=uN, D1N=D1N, KN=KN, sL=sL, sU=sU, CN=CN)


def DN(L, N, r, c):
    return cdiv((3 * M * c['KN'] * c['uN'] + (2 * M + 2) * c['D1N'] * S4) * sqrtUp(r * max(L, N) * S * S),
                3 * M * S4 * c['sL'])


def TN(L, N, c):
    return cdiv(2 * PD ** 3 * M * M * S4, LN ** 3 * (M - 2) * (M - 2) * N * L * L * 1024) \
        + cdiv((8499 * S4 + 100000 * c['uN']) * 8 * M * M * PD ** 4,
               100000 * 3 * LN ** 4 * (M - 2) * (M - 2) * (Rr(L) - 32 * L - 1) ** 3)


CAPS = [((1, N), c) for N, c in zip(range(1, 10), [24, 16, 12, 8, 6, 4, 3, 2, 1])] + [((2, 1), 1)]


def cases():
    out = []
    for (L, N), cap in CAPS:
        for r in range(1, cap + 1):
            for u in range(r):
                if math.gcd(u, r) == 1:
                    out.append((L, N, r, u))
    return out


def main():
    write = None
    chunk = 1
    a = sys.argv[1:]
    while a:
        if a[0] == '--write':
            write = a[1]; a = a[2:]
        elif a[0] == '--chunk':
            chunk = int(a[1]); a = a[2:]
        else:
            raise SystemExit('bad arg ' + a[0])
    c = shared()
    # layer I's literals (sketch/layerI/Speed.lean, KCommon.lean), as a cross-check of this port
    assert c['uN'] == 1609142712705709862091058282212280819174837978828
    assert c['D1N'] == 5902544224984048657841109027944451336693257850169
    assert c['KN'] == 1059150093914274960315879277582728362917444411595
    for kk in ('uN', 'D1N', 'KN', 'sL', 'sU', 'CN'):
        print(kk, c[kk])
    cs = cases()
    print('cases', len(cs))
    # layer I's probe value (Speed.lean): sumN 1 1 1 0 and sumN 2 1 1 0
    cache = {}
    assert sumN(1, 1, 1, 0, cache) == 19529437422202830950362121495128855571381844312
    assert sumN(2, 1, 1, 0, cache) == 29703497438053219194916000792047414365129
    rhs = 8499 * (M - 2) * (M - 2) * S4
    worst = 0
    bad = []
    for (L, N, r, u) in cs:
        tot = c['CN'] + DN(L, N, r, c) + TN(L, N, c) + sumN(L, N, r, u, cache)
        lhs = tot * (100000 * 4 * M * M)
        ppm = lhs * 1000000 // rhs
        worst = max(worst, ppm)
        ok = lhs < rhs
        if not ok:
            bad.append((L, N, r, u))
        print('case', L, N, r, u, 'ppm', ppm, 'OK' if ok else 'FAIL', flush=True)
    print('worst_ppm', worst, 'failures', len(bad), bad)
    if write is not None and not bad:
        write_lean(write, c, cs, chunk)


def write_lean(d, c, cs, chunk):
    import os
    chunks = [cs[i:i + chunk] for i in range(0, len(cs), chunk)]
    lst = lambda xs: '[' + ', '.join('(%d, %d, %d, %d)' % t for t in xs) + ']'
    for k, ch in enumerate(chunks):
        with open(os.path.join(d, 'R9F_Case_%03d.lean' % k), 'w') as f:
            f.write('import R9F_C62\n')
            f.write('/-! Generated by `gen/gen62.py` (round 9, leg L6): chunk %d of the phase cases of `c12_62`, '
                    'checked by the kernel (Mathlib-free). -/\n' % k)
            f.write('namespace F12S.R9\n\n')
            f.write('def l6_chunk_%03d : List (Nat × Nat × Nat × Nat) :=\n  %s\n\n' % (k, lst(ch)))
            f.write('theorem l6_chunk_%03d_ok : l6_allF l6_chunk_%03d = true := by decide +kernel\n\n' % (k, k))
            f.write('end F12S.R9\n')
    with open(os.path.join(d, 'R9F_CaseList.lean'), 'w') as f:
        f.write(''.join('import R9F_Case_%03d\n' % k for k in range(len(chunks))))
        f.write('/-! Generated by `gen/gen62.py` (round 9, leg L6): the %d phase cases of `c12_62` and their '
                'kernel checks, collected (no kernel evaluation here). -/\n' % len(cs))
        f.write('namespace F12S.R9\n\n')
        f.write('set_option maxRecDepth 100000 in\n/-- the phase cases (L, N, r, u₀) of TL §3, in generator order -/\n')
        f.write('def l6_cases : List (Nat × Nat × Nat × Nat) :=\n  ' +
                ' ++\n  '.join('l6_chunk_%03d' % k for k in range(len(chunks))) + '\n\n')
        f.write('set_option maxRecDepth 100000 in\ntheorem l6_cases_allF : l6_allF l6_cases = true := by\n  simp only [l6_cases, l6_allF_append, ' +
                ', '.join('l6_chunk_%03d_ok' % k for k in range(len(chunks))) + ', Bool.and_self]\n\n')
        f.write('end F12S.R9\n')
    print('wrote', len(chunks), 'chunks')


if __name__ == '__main__':
    main()
