# Referee B: Lemma 5.4 (ii) sums  S = sum_{a'V^2 - aU^2 = 1} e((alpha U + beta V + gamma a U^2)/p)  against 4 sqrt p,
# for the four types (a, a') in {1/2, -1}^2, random frequencies plus the degenerate ones (gamma = 0, alpha = +-beta rho;
# alpha = beta = 0). usage: python3 conic.py p nrandom seed
import sys, math, random


def run(p, nrand, seed):
    rnd = random.Random(seed)
    ez = [complex(math.cos(2 * math.pi * t / p), math.sin(2 * math.pi * t / p)) for t in range(p)]
    i2 = pow(2, -1, p)
    sp = math.sqrt(p)
    worst_all = 0
    for a in (i2, p - 1):
        for ap in (i2, p - 1):
            ainv = pow(ap, -1, p)
            pts = []
            for U in range(p):
                w = (1 + a * U * U) * ainv % p
                if w == 0:
                    pts.append((U, 0)); continue
                v = pow(w, (p + 1) // 4, p)
                if v * v % p == w:
                    pts.append((U, v)); pts.append((U, p - v))
            leg = 1 if pow(a * ap % p, (p - 1) // 2, p) == 1 else -1
            assert len(pts) == p - leg, (len(pts), p - leg)
            # rho^2 = a / a'
            rr = a * ainv % p; rho = pow(rr, (p + 1) // 4, p)
            rho = rho if rho * rho % p == rr else None
            freqs = [(rnd.randrange(p), rnd.randrange(p), rnd.randrange(p)) for _ in range(nrand)]
            freqs += [(rnd.randrange(p), rnd.randrange(p), 0) for _ in range(nrand // 4)]
            freqs += [(0, 0, rnd.randrange(1, p)) for _ in range(5)]
            if rho is not None:
                for _ in range(10):
                    bt = rnd.randrange(1, p)
                    freqs += [((-bt * rho) % p, bt, 0), ((bt * rho) % p, bt, 0)]
            worst = 0; worst_f = None; deg = []
            for (al, bt, ga) in freqs:
                if al == bt == ga == 0:
                    continue
                s = 0j
                for U, V in pts:
                    s += ez[(al * U + bt * V + ga * a * U * U) % p]
                r = abs(s) / sp
                if ga == 0 and rho is not None and (al == (-bt * rho) % p or al == (bt * rho) % p):
                    deg.append(abs(s))
                if r > worst:
                    worst, worst_f = r, (al, bt, ga)
            worst_all = max(worst_all, worst)
            print(f'p={p} a={"1/2" if a == i2 else "-1"} a\'={"1/2" if ap == i2 else "-1"} #Q={len(pts)} (p-leg={p - leg}) '
                  f'freqs={len(freqs)} max|S|/sqrt p={worst:.3f} at {worst_f}; rho in F_p: {rho is not None}; '
                  f'degenerate one-pole sums |S| max={max(deg) if deg else None}')
    print(f'p={p}: overall max |S|/sqrt p = {worst_all:.3f} (claimed bound 4)')


if __name__ == '__main__':
    run(int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]))
