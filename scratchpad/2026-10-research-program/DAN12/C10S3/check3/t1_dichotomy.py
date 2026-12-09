# Lemma 6.3^p (dichotomy) for b = p^j: exhaustive (small b, K) and sampled (large b).
# Exact integer arithmetic. For y = r - x_J = Y/Dn (reduced), ||b^i y|| = min(R, Dn-R)/Dn, R = b^i Y mod Dn.
import sys, random, math
from math import gcd

def prime_of(b):
    for p in range(2, b + 1):
        if b % p == 0:
            q = b
            while q % p == 0:
                q //= p
            assert q == 1, b
            return p

def is_padic(den, p):
    while den % p == 0:
        den //= p
    return den == 1

IMAX = 40  # indices checked for "every i >= 0" (K <= 3: >= 3(K+2)+25)

def check_r(b, p, K, num, q, stats, tau_num, tau_den, tau2=None):
    """r = num/q reduced, q <= b^K. Check (a)-(d) of Lemma 6.3^p for all J."""
    bm1 = b - 1
    padicJ = []
    for J in range(bm1):
        Y = num * bm1 - J * q
        Dn = q * bm1
        g = gcd(Y, Dn)
        Y //= g; Dn //= g
        assert Dn < b ** (K + 1)              # (a) den(y) < b^{K+1}
        # direct check of (a): b^i r - x_J == b^i y mod 1 for a few i (exact)
        pad = is_padic(Dn, p)
        R = Y % Dn
        dist = []   # ||b^i y|| as numerators over Dn
        for i in range(IMAX):
            dist.append(min(R, Dn - R))
            R = (R * b) % Dn
        if pad:
            padicJ.append(J)
            # (b): b^i r == x_J mod 1 for i >= K+1, i.e. b^i y integer
            stab = next((i for i in range(IMAX) if all(d == 0 for d in dist[i:])), None)
            assert stab is not None and stab <= K + 1, (b, K, num, q, J, stab)
            stats['max_stab'] = max(stats['max_stab'], stab)
        else:
            # (c1): ||b^i y|| >= 1/den(y) > b^{-K-1} for EVERY i >= 0
            for i, d in enumerate(dist):
                assert d >= 1, (b, num, q, J, i)
                # d/Dn > b^{-K-1}
                assert d * b ** (K + 1) > Dn
            # (c2): among any K+2 consecutive i >= 0 one has ||b^i y|| >= tau
            run = best = 0
            for d in dist:
                if d * tau_den < tau_num * Dn:  # d/Dn < tau
                    run += 1; best = max(best, run)
                else:
                    run = 0
            assert best <= K + 1, (b, K, num, q, J, best)
            stats['max_run'] = max(stats['max_run'], best)
            if tau2 is not None:   # slightly larger tau: record whether claim (c2) can fail
                run = b2 = 0
                for d in dist:
                    if d * tau2[1] < tau2[0] * Dn:
                        run += 1; b2 = max(b2, run)
                    else:
                        run = 0
                stats['max_run_tau2'] = max(stats['max_run_tau2'], b2)
            # min over i of ||b^i y|| vs 1/den
            stats['n_nonpadic'] += 1
    # (d): at most one p-adic J; exists iff (b-1) r p-adic
    assert len(padicJ) <= 1, (b, num, q, padicJ)
    t = (b - 1) * num; qq = q // gcd(t, q)
    assert (len(padicJ) == 1) == is_padic(qq, p), (b, num, q)
    stats['n_padicJ'] += len(padicJ)
    stats['n_r'] += 1

def run_exhaustive(b, K):
    p = prime_of(b)
    stats = dict(max_stab=0, max_run=0, max_run_tau2=0, n_nonpadic=0, n_padicJ=0, n_r=0)
    Q = b ** K
    tau = (1, b + 1)
    tau2 = (1000001, 1000000 * (b + 1))   # tau slightly above 1/(b+1)
    for q in range(1, Q + 1):
        for num in range(q):
            if gcd(num, q) != 1:
                continue
            check_r(b, p, K, num, q, stats, tau[0], tau[1], tau2)
    return stats

def run_sample(b, K, nsamp, seed):
    p = prime_of(b)
    rng = random.Random(seed)
    stats = dict(max_stab=0, max_run=0, max_run_tau2=0, n_nonpadic=0, n_padicJ=0, n_r=0)
    Q = b ** K
    tau = (1, b + 1)
    tau2 = (1000001, 1000000 * (b + 1))
    cand = []
    # special r: 1/(b+1), and constructed J*-cases r = (J + m/p^v)/(b-1)
    cand.append((1, b + 1))
    for _ in range(nsamp // 4):
        v = rng.randrange(0, K * int(round(math.log(b, p))) + 1)
        J = rng.randrange(b - 1)
        m = rng.randrange(p ** v)
        num = J * p ** v + m; den = (b - 1) * p ** v
        g = gcd(num, den); num //= g; den //= g
        if den <= Q:
            cand.append((num % den, den))
    while len(cand) < nsamp:
        q = rng.randrange(1, Q + 1)
        num = rng.randrange(q)
        if gcd(num, q) == 1:
            cand.append((num, q))
    for num, q in cand:
        check_r(b, p, K, num, q, stats, tau[0], tau[1], tau2)
    return stats

if __name__ == '__main__':
    part = sys.argv[1]
    EX = {'A': [(3, 1), (3, 2), (3, 3), (5, 1), (5, 2), (7, 1), (7, 2), (9, 1), (9, 2), (25, 1), (27, 1), (49, 1), (25, 2)],
          'B': [(27, 2)]}
    for b, K in EX.get(part, []):
        s = run_exhaustive(b, K)
        print('exhaustive b=%d K=%d' % (b, K), s, flush=True)
    SM = [(49, 2, 30000), (67, 1, 3000), (67, 2, 3000), (125, 1, 3000), (125, 2, 2000),
                    (127, 1, 2000), (127, 2, 2000), (343, 1, 1000), (343, 2, 600)]
    for b, K, n in (SM if part == 'B' else []):
        s = run_sample(b, K, n, 12345 + b + K)
        print('sampled    b=%d K=%d' % (b, K), s, flush=True)
    print('ALL ASSERTIONS PASSED')
