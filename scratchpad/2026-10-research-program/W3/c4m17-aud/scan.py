# scan.py -- auditor's scan of the conditions of Theorem M'' (W3/C4-M17.md §5), in logarithms, K = 1000.
# For each b: the proved condition (B >= 36.95^14 b^(19/3), b >= 4) and the exact conditions with the per-b constants
# (C''_b, gamma*_b, theta_b, c''_b) as printed in M17 §1, §3, §5 and M15 §3-§4 (printed entries; unrounded notes imply them).
import math, sys
K = 1000.0
LK = math.log(K)

def primes(b):
    ps, t, p = [], b, 2
    while p * p <= t:
        if t % p == 0:
            ps.append(p)
            while t % p == 0: t //= p
        p += 1
    if t > 1: ps.append(t)
    return ps

def consts(b):
    ps = primes(b)
    g = 1.0
    for p in ps: g *= 1 + p ** -0.5
    if 2 in ps: g *= math.sqrt(2)
    gb = 2 if b % 2 == 0 else 1
    C = 24.36 * math.sqrt(gb) * b / (b - 1)
    th = 3 if b % 3 == 0 else 1
    c = th * (6.17 * g * (b - 1) / b) ** 2
    return ps, g, C, th, c

def lse(*ls):  # log of sum of exps
    m = max(ls); return m + math.log(sum(math.exp(l - m) for l in ls))

def exact(b, s):
    """Return list of failed conditions (empty = Theorem M'' proof goes through at (b, s) with per-b constants)."""
    ps, g, C, th, c = consts(b)
    lb = math.log(b); lB = s * lb
    fails = []
    if lB < math.log(171 * b): fails.append('B>=171b')
    if K ** 3 < 10376 * c: fails.append('K3')
    lm0 = math.log(2) + lse(math.log(C) + 0.5 * (lb + lB), math.log(6.169 * b))
    caps = [1.5 * LK + 0.5 * (lb + lB) - math.log(36), LK + lb / 3 + 0.6 * lB - math.log(52.55),
            LK + lb / 3 + lB - math.log(369), LK + 2 * lB / 3 - math.log(214.7),
            LK + lb / 21 + 4 * lB / 7 - math.log(354.6), LK + lb / 3 + lB - math.log(4 * (8 * b / 3 + 2)),
            LK + lB - lb / 6 - math.log(1111.6)]
    lMSX = min(caps)
    lo = [lm0, math.log(12), math.log(3.205e9) + 3 * math.log(c) + 4 * lb / 3 - 5 * LK,
          math.log(9.885e6) + 2 * math.log(c) + 2 * lb - 3 * LK,
          (math.log(7.074e17) + 6 * math.log(c) + 17 * lb / 3 + 2 * lB - 7 * LK) / 5,
          math.log(1111.6) + math.log(c) + 7 * lb / 6 - LK]
    llo = max(lo)
    lT0 = max(lm0, (math.log(4 * c * c / 3) + 3 * lb + 3 * lB) / 4)
    hi2 = [LK + lb / 3 + lB - math.log(393), LK + lb / 3 + lB - math.log(4 * (8 * b / 3 + 2))]
    if llo > lMSX: fails.append('lo>MSX(cap%d)' % (1 + caps.index(lMSX)))
    if min(hi2) < lT0: fails.append('hi<T0')
    # last range: 2*mmax + (12(b-1)c)^(1/3) B <= K b^(1/3) B, mmax from S2'' with q > b/3
    lmmax = lse(math.log(3.085 * g * (b - 1)) + lB - 0.5 * math.log(b / 3.0), math.log(C) + 0.5 * (lb + lB), math.log(6.169 * b))
    lhs = lse(math.log(2) + lmmax, math.log(12 * (b - 1) * c) / 3 + lB)
    if lhs > LK + lb / 3 + lB: fails.append('top')
    return fails

def proved(b, s):
    return b >= 4 and b <= 1e8 and s * math.log(b) >= 14 * math.log(36.95) + (19 / 3) * math.log(b)

if __name__ == '__main__':
    mode = sys.argv[1]
    if mode == 'pinned':
        rows = []
        for b in range(2, 3001):
            L = (b + 3) // 5; s = L // 2; e = L - 2 * s
            if e != 1 or s < 2: continue
            ps = primes(b)
            rows.append((b, s, len(ps), ps == [b], proved(b, s), exact(b, s)))
        comp = [r for r in rows if not r[3]]
        c2 = [r for r in comp if r[2] <= 2]
        print('composite pinned e=1 s>=2:', len(comp), ' omega<=2:', len(c2), ' omega>=3:', len(comp) - len(c2))
        pc = [r[0] for r in c2 if r[4]]
        print('proved condition holds:', len(pc), ' min', min(pc), ' all b>=min?', all(r[4] for r in c2 if r[0] >= min(pc)))
        ex = [r[0] for r in c2 if not r[5]]
        print('exact per-b conditions hold:', len(ex), ' those below', min(pc), ':', [b for b in ex if b < min(pc)])
        print('exact fails among proved:', [r[0] for r in c2 if r[4] and r[5]])
        print('not covered by exact (omega<=2):', [(r[0], r[1], r[5]) for r in c2 if r[5]])
        print('first omega>=3:', [r[0] for r in comp if r[2] >= 3][:12])
        print('pinned primes e=1 s>=2 with exact ok:', len([r for r in rows if r[3] and not r[5]]), ' of', len([r for r in rows if r[3]]))
    elif mode == 'small':
        for b in [2, 3, 4, 6, 8, 9, 10, 12, 15, 21, 25, 36, 49, 100, 121]:
            sp = math.ceil(19 / 3 + 14 * math.log(36.95) / math.log(b))
            ex = next(s for s in range(2, 400) if not exact(b, s) and all(not exact(b, t) for t in range(s, s + 200)))
            print(b, 'proved s0', sp, ' exact s0', ex, ' fails at proved s0:', exact(b, sp))
        print('b=2 s=78..90:', [(s, exact(2, s)) for s in range(78, 91)])
        print('b=3 s=50..58:', [(s, exact(3, s)) for s in range(50, 59)])
        f = lambda b: 40.72 * b ** (1 / 6) + 104.4 * b ** (-1 / 3) + 27.1
        print('K_b at 1e8:', f(1e8))
        lo, hi = 1e8, 1e10
        for _ in range(200):
            mid = math.sqrt(lo * hi)
            if f(mid) > 1000: hi = mid
            else: lo = mid
        print('K_b = 1000 at b =', lo)
        print('ln 36.95^14 =', 14 * math.log(36.95), ' b=168 margin', 16.2 - 19 / 3 - 14 * math.log(36.95) / math.log(168))
        for b in [4, 6, 9, 10, 12, 2, 3]:
            ps, g, C, th, c = consts(b); print('b', b, 'gamma*', g, 'C', C, 'c', c)
        print('sup c (6|b):', 3 * (6.17 * math.sqrt(2) * (1 + 2 ** -0.5) * (1 + 3 ** -0.5)) ** 2)
