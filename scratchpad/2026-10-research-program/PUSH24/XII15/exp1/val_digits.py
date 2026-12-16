"""Validation of c12pairs against exact Python big integers.
(1) the four digit streams (high square/cube of (x/m)^2, (x/m)^3; low b-adic digits of x^2/m^2, -x^3/m^3);
(2) all digits of n^2, n^3 for real two-run words n = [a]^u [c]^v (the 'word' mode);
(3) the forced digits: low v digits of n^2, n^3 equal the low streams of c; n^2 digit at position 2L-i equals high
    square digit i of a for z2+1 <= i <= u-3, n^3 digit at 3L-i equals high cube digit i for z3+1 <= i <= u-4.
(4) J and K by definition (big integers) vs the 'ends' mode.
usage: python3 -I val_digits.py ./c12pairs NCASES SEED"""
import sys, random, subprocess
exe, ncase, seed = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
rnd = random.Random(seed)
def run(*a): return subprocess.run([exe] + [str(x) for x in a], capture_output=True, text=True, check=True).stdout
def streams(b, x, N):
    m = b - 1
    hs = [(x * x * b ** j // (m * m)) % b for j in range(1, N + 1)]
    hc = [(x ** 3 * b ** j // m ** 3) % b for j in range(1, N + 1)]
    BN = b ** N
    ls_ = x * x * pow(m * m, -1, BN) % BN
    lc_ = (-x ** 3) * pow(m ** 3, -1, BN) % BN
    return hs, hc, [(ls_ // b ** k) % b for k in range(N)], [(lc_ // b ** k) % b for k in range(N)]
def digs(n, b):
    out = []
    while n: n, r = divmod(n, b); out.append(r)
    return out
bad = 0; nst = nw = nf = ne = 0
for it in range(ncase):
    b = rnd.choice([rnd.randint(4, 60), rnd.randint(61, 3000), rnd.randint(3001, 200000), rnd.randint(200001, 16000000)])
    m = b - 1; L = (b + 4) // 5
    x = rnd.randint(1, m - 1)
    N = 30
    got = run('digits', b, x, N).split('\n')
    mine = [list(map(int, ln.split()[1:])) for ln in got[:4]]
    ref = streams(b, x, N)
    nst += 1
    if mine != [r for r in ref]:
        bad += 1; print('STREAM MISMATCH', b, x)
    if b <= 3000 and L >= 2:
        a = rnd.randint(1, m - 1); c = rnd.randint(1, m - 1)
        if a == c: continue
        u = rnd.randint(1, L - 1); v = L - u
        n = a * (b ** u - 1) // m * b ** v + c * (b ** v - 1) // m
        d2, d3 = digs(n * n, b), digs(n ** 3, b)
        w = run('word', b, a, c, u).split('\n')
        w2 = list(map(int, w[0].split()[1:])); w3 = list(map(int, w[1].split()[1:]))
        nw += 1
        if w2 != d2 or w3 != d3: bad += 1; print('WORD MISMATCH', b, a, c, u)
        # forced digits
        Nn = max(u, v) + 2
        hs, hc, _, _ = streams(b, a, Nn); _, _, lsq, lcu = streams(b, c, Nn)
        z2 = next(i for i, t in enumerate(hs) if t != 0); z3 = next(i for i, t in enumerate(hc) if t != 0)
        D2 = d2 + [0] * (2 * L + 2); D3 = d3 + [0] * (3 * L + 2)
        ok = all(D2[k] == lsq[k] and D3[k] == lcu[k] for k in range(v))
        ok &= all(D2[2 * L - i] == hs[i - 1] for i in range(z2 + 1, u - 2))
        ok &= all(D3[3 * L - i] == hc[i - 1] for i in range(z3 + 1, u - 3))
        nf += 1
        if not ok: bad += 1; print('FORCED MISMATCH', b, a, c, u)
    if b <= 3000:
        # J, K by definition
        NN = L + 2
        hs, hc, lsq, lcu = streams(b, x, NN)
        J = 0
        for vv in range(1, L):
            vals = lsq[:vv] + lcu[:vv]
            if len(set(vals)) == 2 * vv: J = vv
            else: break
        z2 = next(i for i, t in enumerate(hs) if t != 0); z3 = next(i for i, t in enumerate(hc) if t != 0)
        if L - 1 < 8: K = L - 1
        else:
            K = 7
            for uu in range(8, L):
                vals = hs[z2:uu - 3] + hc[z3:uu - 4]
                if len(set(vals)) == len(vals): K = uu
                else: break
        jk = list(map(int, run('ends', b, x).split()))
        ne += 1
        if jk != [J, K]: bad += 1; print('ENDS MISMATCH', b, x, jk, [J, K])
print('streams %d words %d forced %d ends %d mismatches %d' % (nst, nw, nf, ne, bad))
