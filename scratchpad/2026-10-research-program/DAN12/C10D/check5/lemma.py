"""Brute force of Lemma 6.3^b at composite bases (independent referee check).
For every reduced r = u/q in [0,1), q <= b^K, every J in 0..b-2:
 (a) den(y) | q(b-1);  (b) if y b-smooth: den(y) | q and exact stabilisation index <= ceil(lambda_b K),
 also compare with the exact predicted worst index max_p ceil(floor(K log_p b)/v_p(b));
 (c) if not smooth: ||b^i y|| >= 1/den(y) for i <= 3K+11, and longest run with ||b^i y|| < 1/(b+1) <= K+1;
 (d) at most one smooth J, exists iff (b-1)r smooth.
Exact integer arithmetic throughout."""
import sys, math
from math import gcd

def factor(n):
    f = {}
    p = 2
    while p * p <= n:
        while n % p == 0:
            f[p] = f.get(p, 0) + 1
            n //= p
        p += 1
    if n > 1:
        f[n] = f.get(n, 0) + 1
    return f

def smooth(d, primes):
    for p in primes:
        while d % p == 0:
            d //= p
    return d == 1

def ilog_floor(x, p):  # largest v with p^v <= x
    v = 0
    t = 1
    while t * p <= x:
        t *= p
        v += 1
    return v

def run(b, K, stride=1):
    fb = factor(b)
    primes = list(fb)
    lam = max(math.log(b) / (fb[p] * math.log(p)) for p in primes)
    ceil_lamK = math.ceil(lam * K - 1e-12)
    pred = max(-(-ilog_floor(b ** K, p) // fb[p]) for p in primes)
    maxidx = 0
    maxrun = 0
    npairs = 0
    viol = []
    imax = 3 * K + 11
    Q = b ** K
    for q in range(1, Q + 1, stride):
        for u in range(q):
            if gcd(u, q) != 1:
                continue
            smoothJ = []
            for J in range(b - 1):
                npairs += 1
                num = u * (b - 1) - J * q
                den = q * (b - 1)
                g = gcd(num, den)
                n, d = num // g, den // g
                if (q * (b - 1)) % d:
                    viol.append(('a', b, K, u, q, J))
                if smooth(d, primes):
                    smoothJ.append(J)
                    if q % d:
                        viol.append(('b-div', b, K, u, q, J))
                    # exact least i with d | b^i, and check b^i r - x_J integer from there on
                    i = 0
                    while (b ** i) % d:
                        i += 1
                    if i > maxidx:
                        maxidx = i
                    if i > ceil_lamK or i > pred:
                        viol.append(('b-idx', b, K, u, q, J, i))
                    # direct check: b^i u/q - J/(b-1) integer for i in [ceil(lamK), ceil(lamK)+3]
                    for ii in range(ceil_lamK, ceil_lamK + 4):
                        if ((b ** ii) * u * (b - 1) - J * q) % (q * (b - 1)):
                            viol.append(('b-direct', b, K, u, q, J, ii))
                else:
                    run_ = 0
                    best = 0
                    m = n % d
                    for i in range(imax + 1):
                        dist = min(m, d - m)  # ||b^i y|| = dist/d
                        if dist < 1:
                            viol.append(('c-int', b, K, u, q, J, i))
                        # also compare with direct b^i r - x_J
                        if i <= 4:
                            nn = ((b ** i) * u * (b - 1) - J * q) % (q * (b - 1))
                            dd = q * (b - 1)
                            if min(nn, dd - nn) * d != dist * dd:
                                viol.append(('a-direct', b, K, u, q, J, i))
                        if dist * (b + 1) < d:
                            run_ += 1
                            best = max(best, run_)
                        else:
                            run_ = 0
                        m = (m * b) % d
                    maxrun = max(maxrun, best)
                    if best > K + 1:
                        viol.append(('c-run', b, K, u, q, J, best))
            if len(smoothJ) > 1:
                viol.append(('d-uniq', b, K, u, q, smoothJ))
            # (b-1) r smooth?
            num = u * (b - 1)
            g = gcd(num, q)
            if smooth(q // g, primes) != (len(smoothJ) == 1):
                viol.append(('d-iff', b, K, u, q))
    print(f"b={b:4d} K={K} stride={stride} lambda={lam:.5f} ceil(lamK)={ceil_lamK} predicted_exact={pred} "
          f"observed_max_idx={maxidx} max_run_below_tau={maxrun} pairs={npairs} violations={len(viol)}", flush=True)
    for v in viol[:5]:
        print("   ", v)

if __name__ == '__main__':
    cases = sys.argv[1]
    for c in cases.split(';'):
        parts = [int(x) for x in c.split(',')]
        run(*parts)
