# PR 166 referee B, test T1: the selector of section 1, from the definition.
# For column sets Y at bases b, block s: G = gcd(bB, 3(y - y0)), q = bB/G, M = G/gcd(3,G);
# for p | q pick y_p with p not dividing u_{y_p}/G, weights c_p = b/p^{v_p(b)};
# claim: gcd(bB, sum c_p u_{y_p}) == G exactly, sum c_p <= b^2, Y in one class mod M, 1 <= M < B.
# Mutants: (m1) all weights 1; (m2) weights b/p; (m3) G computed from y - y0 without the factor 3.
import itertools, math, random, sys

def primes_of(b):
    ps, n, p = [], b, 2
    while p * p <= n:
        if n % p == 0:
            ps.append(p)
            while n % p == 0:
                n //= p
        p += 1
    if n > 1:
        ps.append(n)
    return ps

def vp(n, p):
    v = 0
    while n % p == 0:
        n //= p; v += 1
    return v

def check(b, B, Y, ps, stats):
    bB = b * B
    y0 = min(Y)
    us = [3 * (y - y0) for y in Y]
    G = bB
    for u in us:
        G = math.gcd(G, u)
    q = bB // G
    M = G // math.gcd(3, G)
    qp = [p for p in ps if q % p == 0]
    sel = {}
    for p in qp:
        cands = [u for u in us if (u // G) % p != 0]
        assert cands, "no selector column"
        sel[p] = cands[0]
    def comb(wfun, selmap):
        return sum(wfun(p) * selmap[p] for p in selmap)
    a = comb(lambda p: b // p ** vp(b, p), sel)
    ok = math.gcd(bB, a) == G and sum(b // p ** vp(b, p) for p in qp) <= b * b
    ok = ok and all((y - y0) % M == 0 for y in Y) and 1 <= M < B
    stats['n'] += 1
    if not ok:
        stats['fail'] += 1
        if stats['fail'] <= 5:
            print('FAIL', b, B, Y, G, a)
    # mutants
    if math.gcd(bB, comb(lambda p: 1, sel)) != G:
        stats['m1'] += 1
    if math.gcd(bB, comb(lambda p: b // p, sel)) != G:
        stats['m2'] += 1
    G3 = bB
    for y in Y:
        G3 = math.gcd(G3, y - y0)
    q3 = bB // G3
    sel3 = {}
    for p in [p for p in ps if q3 % p == 0]:
        c = [y - y0 for y in Y if ((y - y0) // G3) % p != 0]
        sel3[p] = 3 * c[0]
    if math.gcd(bB, comb(lambda p: b // p ** vp(b, p), sel3)) != G3:
        stats['m3'] += 1

def structured(b, B, ps, rng, k):
    # columns y0 + multiples of high prime-power valuations, near the caps
    y0 = rng.randrange(B)
    out = [y0]
    for _ in range(k - 1):
        p = rng.choice(ps)
        e = rng.randrange(0, vp(B, p) + 2)
        step = p ** e * rng.choice([1, 2, 3, 4, 5, 7, 9])
        y = (y0 + step * rng.randrange(1, 4)) % B
        out.append(y)
    return sorted(set(out))

def main():
    rng = random.Random(166)
    cases = [(2, 1), (2, 3), (3, 2), (4, 2), (6, 2), (6, 3), (10, 2), (12, 2), (12, 3), (18, 2), (30, 1), (30, 2),
             (36, 2), (210, 1), (210, 2), (2310, 1), (2 * 3 * 5 * 7 * 11 * 13, 1)]
    for b, s in cases:
        B = b ** s
        ps = primes_of(b)
        st = dict(n=0, fail=0, m1=0, m2=0, m3=0)
        if B <= 160:
            for k in (2, 3):
                for Y in itertools.combinations(range(B), k):
                    check(b, B, Y, ps, st)
            mode = 'exhaustive pairs+triples'
        else:
            for _ in range(20000):
                k = rng.randrange(2, 7)
                Y = sorted(set(rng.randrange(B) for _ in range(k)))
                if len(Y) >= 2:
                    check(b, B, Y, ps, st)
            mode = 'random'
        for _ in range(20000):
            Y = structured(b, B, ps, rng, rng.randrange(2, 7))
            if len(Y) >= 2:
                check(b, B, Y, ps, st)
        print(f'b={b} s={s} B={B} {mode}+structured: sets={st["n"]} fail={st["fail"]} '
              f'mutant(w=1) fails={st["m1"]} mutant(w=b/p) fails={st["m2"]} mutant(no 3 in G) fails={st["m3"]}')
        sys.stdout.flush()

main()
