# C6M check2: small-prime tests of Lemma 5.4 (conic sums) and Lemma 7.3 (l1 bound of a piece), exact arithmetic
# in floating complex (errors ~1e-12). usage: python3 smallp.py conic p [p ...] | python3 smallp.py piece p ntrials
import sys, cmath, math, random


def ev(p):
    return [cmath.exp(2j * math.pi * t / p) for t in range(p)]


def conic(p):
    e = ev(p); i2 = pow(2, -1, p)
    sq = {}
    for x in range(p):
        sq.setdefault(x * x % p, []).append(x)
    worst = {}
    for (an, a), (apn, ap) in [((n1, v1), (n2, v2)) for (n1, v1) in (('1/2', i2), ('-1', p - 1)) for (n2, v2) in (('1/2', i2), ('-1', p - 1))]:
        pts = []
        iap = pow(ap, -1, p)
        for U in range(p):
            rhs = (1 + a * U * U) * iap % p      # a' V^2 - a U^2 = 1
            for V in sq.get(rhs, []):
                pts.append((U, V))
        leg = pow(a * ap % p, (p - 1) // 2, p); leg = -1 if leg == p - 1 else 1
        assert len(pts) == p - leg, (len(pts), p, leg)
        mx = 0; mx0 = 0
        for al in range(p):
            for be in range(p):
                for ga in range(p):
                    if al == be == ga == 0:
                        continue
                    s = sum(e[(al * U + be * V + ga * a * U * U) % p] for U, V in pts)
                    r = abs(s) / math.sqrt(p)
                    mx = max(mx, r)
                    if ga == 0:
                        mx0 = max(mx0, r)
        worst[(an, apn)] = (round(mx, 4), round(mx0, 4))
    print(f'p = {p} (p mod 8 = {p % 8}): max |sum|/sqrt p over all (alpha,beta,gamma) != 0, (all, gamma=0) per (a, a\'): {worst}')


def lam(p):
    return sum(1 / math.sin(math.pi * a / p) for a in range(1, p)) / p


def piece(p, ntrials, seed=1):
    random.seed(seed)
    e = ev(p); R = p // 5; L = lam(p)
    worst = 0; done = 0; kinds = {}
    while done < ntrials:
        # y-set: interval [y0, y0+len-1] or one parity class of it
        ln = random.randint(2, p // 3)
        y0 = random.randrange(0, p - ln)
        parity = random.random() < 0.5
        ys = list(range(y0, y0 + ln))
        if parity:
            ys = [y for y in ys if y % 2 == ys[0] % 2]
        # each of r and s: full, or (lower moving, upper fixed), or (lower fixed, upper moving); slope +-1 or +-1/2
        def mk():
            t = random.choice(['full', 'lo', 'hi'])
            sl = random.choice([1, -1, 'h', '-h']) if parity else random.choice([1, -1])
            c = random.randint(-2 * p, 2 * p)
            def f(y):
                if sl == 1: return c + y
                if sl == -1: return c - y
                if sl == 'h': return (c + y) // 2 if (c + y) % 2 == 0 else None
                return (c - y) // 2 if (c - y) % 2 == 0 else None
            def rng(y):
                if t == 'full':
                    return (0, R - 1)
                v = f(y)
                if v is None: return None
                return (v, R - 1) if t == 'lo' else (0, v)
            return t, sl, rng
        tr, slr, rr = mk(); ts, sls, rs = mk()
        ok = True; rows = []
        for y in ys:
            a = rr(y); c = rs(y)
            if a is None or c is None:
                ok = False; break
            if not (a[1] >= a[0] - 1 and 0 <= a[0] <= R and -1 <= a[1] <= R - 1): ok = False; break
            if not (c[1] >= c[0] - 1 and 0 <= c[0] <= R and -1 <= c[1] <= R - 1): ok = False; break
            rows.append((y, a, c))
        if not ok or (tr == 'full' and ts == 'full' and random.random() < 0.8):
            continue
        # g_alpha(y), h_beta(y) for all alpha
        G = {y: [sum(e[(-al * r) % p] for r in range(a[0], a[1] + 1)) for al in range(p)] for y, a, c in rows}
        Hh = {y: [sum(e[(-be * s) % p] for s in range(c[0], c[1] + 1)) for be in range(p)] for y, a, c in rows}
        tot = 0.0
        for al in range(p):
            for be in range(p):
                vals = [(y, G[y][al] * Hh[y][be]) for y, a, c in rows]
                for ga in range(p):
                    if al == be == ga == 0:
                        continue
                    s = sum(v * e[(-ga * y) % p] for y, v in vals)
                    tot += abs(s)
        tot /= p ** 3
        iota = len(ys) / p
        Tb = L * L * (L + iota) + 0.4 * L * (L + iota) + (L + iota) ** 2 / 25
        worst = max(worst, tot / Tb); done += 1
        kinds[(tr, str(slr), ts, str(sls), parity)] = max(kinds.get((tr, str(slr), ts, str(sls), parity), 0), round(tot / Tb, 3))
    print(f'p = {p}, |R| = {R}, lambda_p = {L:.4f}: {ntrials} random pieces, max (sum_xi!=0 |G^|) / T(iota) = {worst:.4f}')
    for kk, v in sorted(kinds.items(), key=lambda t: -t[1])[:8]:
        print('   ', kk, v)


if __name__ == '__main__':
    if sys.argv[1] == 'conic':
        for p in map(int, sys.argv[2:]):
            conic(p)
    else:
        piece(int(sys.argv[2]), int(sys.argv[3]))
