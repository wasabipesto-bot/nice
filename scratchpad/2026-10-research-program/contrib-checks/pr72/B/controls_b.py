# Referee B, PR 72: exact controls at real moduli (own code, standard library only).
# 1. Reduced modulus: r(v) = m/gcd(m, Q^2 (l+nR) X) equals Z/gcd(Z, l+nR), Z = m/gcd(m, Q^2 X);
#    Z >= m/(d Q^2), Z | m/d, gcd(R, Z) = 1; axis bounds r((l,0)) >= Z/|l|, r((0,n)) >= Z/|n|.
# 2. Block lemma: in every block of 100 consecutive l (fixed n) at most two l have gcd(Z, l+nR) > 100 Z^(1/3);
#    and for every triple i<j<k, G_i G_j G_k divides Z (j-i)(k-i)(k-j).  Random and adversarial (smooth / CRT) Z.
# 3. Class (4;2;16): constructed digits 2x^3 = 4mA + 16e, A odd; r = denominator of 4(X-4x)/m (the line (1,-1),
#    Q = 2) against R = odd denominator of (y-e)/M (PR 64 section 1.2): R | 8r; and m | 4r(X - 4x).
import random, math, sys
random.seed(20261218)
out = []
def say(*a):
    s = ' '.join(str(x) for x in a); out.append(s); print(s); sys.stdout.flush()

def icbrt(n):
    r = int(round(n ** (1/3)))
    while r**3 > n: r -= 1
    while (r+1)**3 <= n: r += 1
    return r

def inv(a, n):
    return pow(a, -1, n)

# ---- 1. reduced modulus on real digits
fails = 0; cases = 0
shapes = []
for _ in range(400):
    kind = random.choice(['rand', 'smooth', 'GP', 'heavy'])
    if kind == 'rand': m = random.randrange(10**14, 10**18)
    elif kind == 'smooth': m = 2**random.randrange(20, 50) * 3**random.randrange(2, 20)
    elif kind == 'GP': m = random.choice([3, 4, 7, 8, 9, 12, 36]) * random.randrange(10**12, 10**15)
    else: m = 2**random.randrange(30, 45) * 3**random.randrange(0, 12) * random.choice([7, 11, 13, 77, 143, 2177, 10559])
    for _ in range(20):
        # a digit with prescribed small g: x = t * y
        t = random.choice([1, 2, 3, 6, 7, 9, 14, 21])
        x = t * random.randrange(1, m // t)
        if x >= m: continue
        g = math.gcd(x*x, m)
        if g > 10: continue
        X = x**3; d = math.gcd(X, m); Mg = m // g
        s = (x*x) % m
        if Mg == 1: continue
        R = inv((s // g) % Mg, Mg)
        for Q in [1, 2, 3, 7, 8, 60]:
            Z = m // math.gcd(m, Q*Q*X)
            ok = (Z * d * Q * Q >= m) and ((m // d) % Z == 0) and math.gcd(R, Z) == 1
            for _ in range(10):
                l = random.randrange(-10**6, 10**6); n = random.randrange(-10**6, 10**6)
                cases += 1
                r1 = m // math.gcd(m, Q*Q*(l + n*R)*X)
                r2 = Z // math.gcd(Z, l + n*R)
                ax1 = (l == 0) or (m // math.gcd(m, Q*Q*l*X)) * abs(l) >= Z
                ax2 = (n == 0) or (m // math.gcd(m, Q*Q*n*R*X)) * abs(n) >= Z
                if not (ok and r1 == r2 and ax1 and ax2): fails += 1
say(f'REDUCED: {cases} cases, failures {fails}')

# ---- 2. block lemma
def check_blocks(Z, R, n, nblocks, start):
    thr3 = 10**6 * Z      # G > 100 Z^(1/3)  <=>  G^3 > 10^6 Z
    worst = 0; tripfail = 0
    for b in range(nblocks):
        c = start + 100*b
        big = []
        for l in range(c-50, c+50):
            G = math.gcd(Z, l + n*R)
            if G**3 > thr3: big.append((l, G))
        worst = max(worst, len(big))
    return worst

def triple_check(Z, R, n, trials):
    bad = 0
    for _ in range(trials):
        c = random.randrange(-10**9, 10**9)
        i, j, k = sorted(random.sample(range(c-50, c+50), 3))
        Gi, Gj, Gk = (math.gcd(Z, v + n*R) for v in (i, j, k))
        if (Z*(j-i)*(k-i)*(k-j)) % (Gi*Gj*Gk) != 0: bad += 1
    return bad

worst_all = 0; tf = 0; nZ = 0
for trial in range(300):
    kind = trial % 3
    if kind == 0:   # smooth Z
        Z = 2**random.randrange(10, 60) * 3**random.randrange(0, 25) * 5**random.randrange(0, 10) * 7**random.randrange(0, 8)
    elif kind == 1: # many small primes
        Z = 1
        for p in [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43]:
            Z *= p**random.randrange(0, 4)
    else:           # CRT: force three nearby l to have large gcds with pairwise coprime factors
        ps = [random.choice([2, 3, 5, 7, 11, 13])**random.randrange(4, 12) for _ in range(3)]
        Z = ps[0]*ps[1]*ps[2] if len({p % 2 == 0 for p in ps}) else ps[0]
        Z = math.lcm(*ps)
    if Z < 10**6: continue
    R = random.randrange(1, Z)
    while math.gcd(R, Z) != 1: R = random.randrange(1, Z)
    n = random.randrange(1, 1000)
    nZ += 1
    # adversarial start: put a block where l + nR = 0 mod a big divisor
    start = (-n*R) % Z
    w = check_blocks(Z, R, n, 40, start)
    w2 = check_blocks(Z, R, n, 40, random.randrange(-10**9, 10**9))
    worst_all = max(worst_all, w, w2)
    tf += triple_check(Z, R, n, 200)
say(f'BLOCK: {nZ} moduli, 80 blocks each, largest number of l with G>100Z^(1/3) in one block = {worst_all}; triple divisibility failures {tf}')
# a constructed case at the two-exception bound
Z = (2**20) * (3**13)
R = 1; n = 0
for c0 in [0]:
    big = [l for l in range(-50, 50) if (math.gcd(Z, l))**3 > 10**6*Z]
say(f'BLOCK constructed Z=2^20 3^13, n=0: l in centre block with G>100Z^(1/3): {big}')

# ---- 3. class (4;2;16)
cnt = 0; bad = 0; seen = {}
for R in [1, 3, 7, 13, 19, 21, 31, 37]:
    for _ in range(300):
        # y = hP + e with R | y^2 + e y + 1, M = R P, A = (y^3 - e)/M odd, m = 4M
        e = random.choice([1, -1])
        P = random.randrange(10**10, 10**12)
        h = random.randrange(1, 2*R, 2) if R > 1 else 1
        if math.gcd(h, R) != 1: continue
        y = h*P + e
        if (y*y + e*y + 1) % R: continue
        M = R*P
        if (y**3 - e) % M: continue
        A = (y**3 - e)//M
        if A % 2 == 0: continue
        m = 4*M; x = 2*y
        if not (0 < x < m) or math.gcd(x*x, m) != 4: continue
        X = x**3
        assert 2*X == 4*m*A + 16*e
        # R in the inverse notation: R4*(s/4) = 1 mod m/4
        s = (x*x) % m
        Rinv = inv((s//4) % (m//4), m//4)
        assert (Rinv*X - 4*x) % m == 0
        num = 4*(X - Rinv*X)
        r = m // math.gcd(m, num)
        num2 = 4*(X - 4*x)
        r2 = m // math.gcd(m, num2)
        Rodd = M // math.gcd(M, y - e)
        while Rodd % 2 == 0: Rodd //= 2
        cnt += 1
        ok = (r == r2) and ((8*r) % Rodd == 0) and ((4*r*(X-4*x)) % m == 0)
        if not ok: bad += 1
        seen.setdefault(R, set()).add(r)
say(f'CLASS (4;2;16): {cnt} constructed digits, failures {bad}; observed r on the line (1,-1) by R: ' +
    '; '.join(f'R={k}: r in {sorted(v)[:8]}' for k, v in sorted(seen.items())))
open('controls_b.out', 'w').write('\n'.join(out)+'\n')
