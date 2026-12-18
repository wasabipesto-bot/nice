# Referee B, PR 76: adversarial test of the rank lemma (own code, standard library only).
# Part 1: for structured Z (prime powers, primorials, factorials, smooth numbers, CRT-built), and for every
#   offset set 0 = o1 < o2 < o3 < o4 <= Dmax, choose the base a by CRT to MAXIMISE prod gcd(Z, a + o_i)
#   (the maximum factorises over the prime powers of Z), and compare with Z * |Vandermonde| (divisibility)
#   and with Z * D^6 / 27 (the lemma's inequality).  Same for k = 3.
# Part 2: the use in the text: random large Z with a unit R, n in a range, the actual blocks of l
#   (central 1<=|l|<=40, blocks (40+80i, 120+80i] and negatives); rank-3 and rank-4 gcds against the bounds.
import sys, math, random, itertools, time

def factor(n):
    f = {}; p = 2
    while p * p <= n:
        while n % p == 0:
            f[p] = f.get(p, 0) + 1; n //= p
        p += 1 if p == 2 else 2
    if n > 1: f[n] = f.get(n, 0) + 1
    return f

def vp(x, p):
    if x == 0: return 10**9
    x = abs(x); c = 0
    while x % p == 0: x //= p; c += 1
    return c

def best_for_prime(p, e, offs):
    # max over a mod p^e of sum_i min(e, v_p(a + o_i)); a candidate optimum always has a = -o_j mod p^e for some j
    # or a not divisible-making (value from residues); brute force when p^e small, else candidates -o_j.
    pe = p ** e
    best = 0; arg = 0
    cands = [(-o) % pe for o in offs]  # optimal: raising a to -o_j (j of max valuation) never lowers any term
    for a in cands:
        s = sum(min(e, vp(a + o, p)) for o in offs)
        if s > best: best, arg = s, a
    return best, arg

def worst_product(Zf, offs):
    P = 1; residues = []
    for p, e in Zf.items():
        b, a = best_for_prime(p, e, offs)
        P *= p ** b; residues.append((p ** e, a))
    return P, residues

def crt(res):
    x, M = 0, 1
    for m, a in res:
        t = ((a - x) * pow(M, -1, m)) % m
        x += M * t; M *= m
    return x % M

def vand(offs):
    v = 1
    for i in range(len(offs)):
        for j in range(i + 1, len(offs)):
            v *= offs[j] - offs[i]
    return v

def part1(Zs, Dmax, out):
    for name, Z in Zs:
        Zf = factor(Z)
        w4 = 0.0; w3 = 0.0; divfail = 0; arg4 = arg3 = None; n4 = n3 = 0
        for o2 in range(1, Dmax + 1):
            for o3 in range(o2 + 1, Dmax + 1):
                offs = (0, o2, o3)
                P, res = worst_product(Zf, offs); n3 += 1
                if (Z * vand(offs)) % P: divfail += 1
                r = 4 * P / (Z * o3 ** 3)
                if r > w3: w3, arg3 = r, (offs, crt(res))
                for o4 in range(o3 + 1, Dmax + 1):
                    offs4 = (0, o2, o3, o4)
                    P4, res4 = worst_product(Zf, offs4); n4 += 1
                    if (Z * vand(offs4)) % P4: divfail += 1
                    r = 27 * P4 / (Z * o4 ** 6)
                    if r > w4: w4, arg4 = r, (offs4, crt(res4))
        # verify the arg exactly
        (o, a) = arg4; G = [math.gcd(Z, a + x) for x in o]
        print(f"{name}: Z={Z} sets3={n3} sets4={n4} divisibility failures={divfail} "
              f"max 4G1G2G3/(Z D^3)={w3:.6g} at {arg3[0]}; max 27G1..G4/(Z D^6)={w4:.6g} at offsets {o} a={a} G={G}",
              file=out, flush=True)

def blocks():
    B = [[l for l in range(-40, 41) if l != 0]]
    for i in range(0, 6):
        B.append(list(range(41 + 80 * i, 121 + 80 * i)))
        B.append([-l for l in range(41 + 80 * i, 121 + 80 * i)])
    return B

def part2(trials, out, seed=76):
    rnd = random.Random(seed)
    L = 80; worst3 = 0.0; worst4 = 0.0; viol = 0; checked = 0
    smallp = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79]
    for t in range(trials):
        kind = t % 4
        if kind == 0:   # smooth Z ~ 1e12
            Z = 1
            while Z < 10**12: Z *= rnd.choice(smallp[:10])
        elif kind == 1:  # prime power
            p = rnd.choice(smallp[:6]); Z = p ** int(12 / math.log10(p))
        elif kind == 2:  # primorial times stuff
            Z = 2*3*5*7*11*13*17*19*23*29*31*37 * rnd.choice([1, 2, 4, 8, 9, 27])
        else:            # random
            Z = rnd.randrange(10**12, 10**13)
        R = rnd.randrange(1, Z)
        while math.gcd(R, Z) != 1: R = rnd.randrange(1, Z)
        for n in list(range(1, 25)) + [rnd.randrange(25, 10**6) for _ in range(6)]:
            for sgn in (1, -1):
                nn = sgn * n
                for blk in blocks():
                    G = sorted((math.gcd(Z, l + nn * R) for l in blk), reverse=True)
                    checked += 1
                    # rank 3: 4 G3^3 <= Z L^3 ; rank 4: 27 G4^4 <= Z L^6 ; and the products themselves
                    if 4 * G[0] * G[1] * G[2] > Z * L ** 3 or 27 * G[0] * G[1] * G[2] * G[3] > Z * L ** 6: viol += 1
                    worst3 = max(worst3, 4 * G[0] * G[1] * G[2] / (Z * L ** 3))
                    worst4 = max(worst4, 27 * G[0] * G[1] * G[2] * G[3] / (Z * L ** 6))
    print(f"part2: trials={trials} blocks checked={checked} violations={viol} "
          f"max 4G1G2G3/(Z L^3)={worst3:.4g} max 27G1G2G3G4/(Z L^6)={worst4:.4g}", file=out, flush=True)

def part3(out, seed=7676):
    # adversarial in situ: build Z and R so that four letters l + nR in one block share big factors with Z:
    # Z = p1 p2 p3 p4 * S (S smooth), choose R so that l_i + n R = 0 mod p_i * (part of S) for chosen l_i: needs
    # n R = -l_i mod p_i (one congruence per prime: solvable by CRT), then check the bound.
    rnd = random.Random(seed); worst = 0.0; viol = 0; cnt = 0
    def nextprime(x):
        def isp(y):
            if y < 2: return False
            for q in range(2, int(y ** .5) + 1):
                if y % q == 0: return False
            return True
        while not isp(x): x += 1
        return x
    for t in range(300):
        ps = [nextprime(rnd.randrange(500, 3000)) for _ in range(4)]
        if len(set(ps)) < 4: continue
        S = rnd.choice([1, 2**10, 3**6, 2**5 * 3**3, 6**6, 2**20])
        Z = ps[0] * ps[1] * ps[2] * ps[3] * S
        n = rnd.randrange(1, 30)
        ls = sorted(rnd.sample(range(41, 121), 4))
        res = []
        for p, l in zip(ps, ls):
            if n % p == 0: break
            res.append((p, (-l * pow(n, -1, p)) % p))
        else:
            # S part: make R a unit mod S; pick R mod S = 1
            if S > 1: res.append((S, 1))
            R = crt(res)
            if math.gcd(R, Z) != 1: continue
            G = sorted((math.gcd(Z, l + n * R) for l in range(41, 121)), reverse=True)
            cnt += 1
            r4 = 27 * G[0] * G[1] * G[2] * G[3] / (Z * 80 ** 6); r3 = 4 * G[0] * G[1] * G[2] / (Z * 80 ** 3)
            if r4 > 1 or r3 > 1: viol += 1
            worst = max(worst, r4)
    print(f"part3 (CRT-planted four large gcds in one block): cases={cnt} violations={viol} max 27G1..G4/(Z L^6)={worst:.4g}",
          file=out, flush=True)

if __name__ == "__main__":
    out = sys.stdout
    t0 = time.time()
    Zs = [("2^40", 2**40), ("3^25", 3**25), ("7^14", 7**14), ("primorial37", 2*3*5*7*11*13*17*19*23*29*31*37),
          ("40!/lots", math.factorial(16)), ("2^20*3^12", 2**20 * 3**12), ("lcm(1..30)", math.lcm(*range(1, 31))),
          ("smooth 2^8 3^5 5^3 7^2 11 13", 2**8 * 3**5 * 5**3 * 7**2 * 11 * 13)]
    Dmax = int(sys.argv[1]) if len(sys.argv) > 1 else 30
    part1(Zs, Dmax, out)
    part2(int(sys.argv[2]) if len(sys.argv) > 2 else 200, out)
    part3(out)
    print(f"elapsed {time.time() - t0:.1f}s", file=out)
