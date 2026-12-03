# chi(theta) vs chi_mod(theta) and P(S=b/2) vs P(S_mod=b/2) at small b by uniform sampling of A_b.
# I_b is found by bisection on n -> len(n^2)+len(n^3) (independent of Lemma 1.1); A_b = {n in I_b : (b-1) | n^2+n^3}.
# Falsifier (for the model, not the asymptotic theorem, which says nothing at these b): |chi - chi_mod| or
# |P(S=b/2) - P(S_mod=b/2)| many standard errors from 0 *and growing with b*; also Lemma 1.1's w2,w3 / interval endpoints
# disagreeing with the bisection.
import random, sys, cmath, math
from math import comb

def ln(x, b):
    c = 0
    while x:
        x //= b; c += 1
    return c

def tot(n, b):
    return ln(n * n, b) + ln(n ** 3, b)

def first_ge(b, target, lo, hi):
    while lo < hi:
        mid = (lo + hi) // 2
        if tot(mid, b) >= target:
            hi = mid
        else:
            lo = mid + 1
    return lo

def setup(k):
    b = 2 ** k
    L = (b + 3) // 5
    lo = first_ge(b, b, 1, b ** (L + 1))
    hi = first_ge(b, b + 1, 1, b ** (L + 1))
    # check Lemma 1.1 statements: endpoints are ceil of beta_t, beta_{t+1}
    t = b - (5 * L - 3)
    exps = [(L - 1, 1), (3 * L - 2, 3), (2 * L - 1, 2), (3 * L - 1, 3), (L, 1)]  # beta_i = b^(num/den)
    def ceil_root(num, den):  # smallest n with n^den >= b^num
        T = b ** num; lo_, hi_ = 1, 1 << (k * num // den + 2)
        while lo_ < hi_:
            mid = (lo_ + hi_) // 2
            if mid ** den >= T: hi_ = mid
            else: lo_ = mid + 1
        return lo_
    assert lo == ceil_root(*exps[t]) and hi == ceil_root(*exps[t + 1]), (k, lo, hi)
    w2 = ln(lo * lo, b); w3 = ln(lo ** 3, b)
    assert ln((hi - 1) ** 2, b) == w2 and ln((hi - 1) ** 3, b) == w3 and w2 + w3 == b
    R = [r for r in range(b - 1) if (r * r * (r + 1)) % (b - 1) == 0]
    return b, lo, hi, w2, w3, R

def sample(b, lo, hi, R, N, rng):
    Rs = set(R)
    out = []
    while len(out) < N:
        n = rng.randrange(lo, hi)
        if (n * n + n ** 3) % (b - 1) == 0:
            out.append(n)
    return out

def S_and_edge(n, b, k, w2, w3, D):
    S = 0; Se = 0
    for x, w in ((n * n, w2), (n ** 3, w3)):
        for i in range(w):
            d = (x >> (k * i)) & (b - 1)
            low = d < b // 2
            S += low
            if i < D or i >= w - D:
                Se += low
    return S, Se

if __name__ == '__main__':
    rng = random.Random(11)
    for k, N, D in [(5, 400000, 2), (6, 200000, 2), (6, 200000, 4), (7, 100000, 3), (9, 30000, 4)][int(sys.argv[1]) if len(sys.argv) > 1 else 0:]:
        b, lo, hi, w2, w3, R = setup(k)
        ns = sample(b, lo, hi, R, N, rng)
        Mp = b - 4 * D
        data = [S_and_edge(n, b, k, w2, w3, D) for n in ns]
        print('b=%d k=%d I_b=[%d,%d) w2=%d w3=%d |R|=%d D=%d N=%d' % (b, k, lo, hi, w2, w3, len(R), D, N))
        maxz = 0; rows = []
        for th in [0.5, 0.25, 0.1, 0.05, 1 / 3, 0.02, 0.01, 0.005, 0.45, 0.49]:
            mu = (1 + cmath.exp(2j * math.pi * th)) / 2
            chi = sum(cmath.exp(2j * math.pi * th * S) for S, _ in data) / N
            chim = mu ** Mp * sum(cmath.exp(2j * math.pi * th * Se) for _, Se in data) / N
            # standard error of the difference: per-sample variable X - mu^M' Y
            dif = [cmath.exp(2j * math.pi * th * S) - mu ** Mp * cmath.exp(2j * math.pi * th * Se) for S, Se in data]
            m = sum(dif) / N
            var = sum(abs(z - m) ** 2 for z in dif) / (N - 1)
            se = math.sqrt(var / N)
            z = abs(chi - chim) / se if se > 0 else float('inf')
            maxz = max(maxz, z)
            rows.append('  theta=%.4f |chi|=%.5f |chi_mod|=%.5f |chi-chi_mod|=%.5f se=%.5f z=%.2f' % (th, abs(chi), abs(chim), abs(chi - chim), se, z))
        print('\n'.join(rows))
        half = b // 2
        pS = sum(1 for S, _ in data if S == half) / N
        from collections import Counter
        ce = Counter(Se for _, Se in data)
        pmod = sum(c / N * comb(Mp, half - j) / 2 ** Mp for j, c in ce.items() if 0 <= half - j <= Mp)
        se = math.sqrt(pS * (1 - pS) / N)
        print('  P(S=b/2)=%.5f  P(S_mod=b/2)=%.5f  diff/se=%.2f  P(S=b/2)*sqrt(pi b/2)=%.4f  max z over theta=%.2f'
              % (pS, pmod, (pS - pmod) / se, pS * math.sqrt(math.pi * b / 2), maxz))
        sys.stdout.flush()
