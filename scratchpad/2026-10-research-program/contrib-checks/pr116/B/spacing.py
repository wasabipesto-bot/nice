# PR 116 referee B: exact test of `spacing` (C10.3 (2)).
# beta = P/R exactly (integers).  For each H and each distinct tolerance eps = k-th smallest ||i beta||
# (the tightest eps for its count; also eps = 0), with eta = count/H (the tightest eta):
# hypotheses count >= 16 (H >= 16/eta), 32*H*eps <= count (eps <= eta/32), eta <= 1;
# claim: some 1 <= q <= 8H/count has ||q beta|| <= 16 eps / count.
# Reports the maximum of  min_{q <= 8H/count} ||q beta|| * count / (16 eps)  (0/0 := 0) and any failure.
import random, sys
from fractions import Fraction as F

def dist(n, R):  # ||n/R|| * R, as integer
    r = n % R
    return min(r, R - r)

def test(P, R, H, worst, stats):
    d = [dist(i * P, R) for i in range(1, H + 1)]  # d[i-1] = R*||i beta||
    pm = []  # prefix minima over q = 1..H
    m = None
    for x in d:
        m = x if m is None or x < m else m
        pm.append(m)
    sd = sorted(d)
    # distinct thresholds
    k = 0
    while k < H:
        e = sd[k]
        j = k
        while j + 1 < H and sd[j + 1] == e:
            j += 1
        count = j + 1
        k = j + 1
        if count < 16:
            continue
        if 32 * H * e > count * R:  # eps > eta/32: hypothesis fails at this threshold
            continue
        qmax = (8 * H) // count  # q <= 8/eta = 8H/count
        best = pm[qmax - 1]
        stats['cases'] += 1
        if e == 0:
            stats['zero'] += 1
            if best != 0:
                print('FAIL zero tolerance', P, R, H, count, flush=True)
                stats['fail'] += 1
            continue
        ratio = F(best * count, 16 * e)
        if ratio > 1:
            print('FAIL', P, R, H, count, e, best, flush=True)
            stats['fail'] += 1
        if ratio > worst[0]:
            worst[0] = ratio
            worst[1] = (P, R, H, count, e, best, qmax)
        # edge statistics
        if count == 16:
            stats['count16'] += 1
        if 32 * H * e == count * R:
            stats['eps_edge'] += 1

def main():
    seed, trials, Hmax = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
    rng = random.Random(seed)
    worst = [F(-1), None]
    stats = dict(cases=0, zero=0, fail=0, count16=0, eps_edge=0)
    for t in range(trials):
        H = rng.randint(16, Hmax)
        fam = rng.randrange(6)
        r = rng.randint(1, max(1, H // 16))
        p = rng.randrange(r)
        if fam == 0:   # exact rational p/r: zero tolerance cases
            P, R = p, r
        elif fam == 1:  # p/r + delta, delta ~ eps scale, large exact denominator
            R = r * (1 << 40)
            delta = rng.randint(-(1 << 40) // (32 * H), (1 << 40) // (32 * H))
            P = p * (1 << 40) + delta
        elif fam == 2:  # tuned to put the eps-edge exactly: delta*r*H = eps = count/(32H) region
            R = r * 32 * H * H * 64
            delta = rng.randint(-64 * 2, 64 * 2)
            P = p * 32 * H * H * 64 + delta
        elif fam == 3:  # random real-ish beta
            R = 1 << 50
            P = rng.randrange(R)
        elif fam == 5:  # edge family: beta = p/r + s/(32 H r): eps = eta/32 and H = 16/eta attained exactly
            R = 32 * H * r
            P = p * 32 * H + rng.choice([1, -1, 2, -2, 3])
        else:          # p/r with r up to H (no structure guaranteed), small perturbation
            r = rng.randint(1, H)
            p = rng.randrange(r)
            R = r * (1 << 30)
            P = p * (1 << 30) + rng.randint(-(1 << 30) // (8 * H), (1 << 30) // (8 * H))
        test(P, R, H, worst, stats)
    print('stats', stats)
    print('worst ratio', float(worst[0]), worst[0], 'at (P,R,H,count,eps*R,best*R,qmax) =', worst[1])

main()
