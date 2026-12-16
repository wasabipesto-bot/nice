"""Reading B: Corollary 5 (a)-(e) and Proposition 6 on exact cube digits.
For each modulus m and relation (x, q, tau) [q*X = m*zeta + tau], each D | m, every wall s whose
positions lie in the window, check the statement's conclusion whenever its hypothesis holds.
usage: python3 walls.py MODE args   (MODE small lo hi | list file)
"""
import sys, subprocess, random
from fractions import Fraction as Fr
from math import gcd
sys.path.insert(0, '.')
from rbz import divisors, factor

stats = {}
fails = []


def bump(k, v=1):
    stats[k] = stats.get(k, 0) + v


def zarr(m, xs, K):
    import array
    out = subprocess.run(['./zwin', str(m), str(-K), str(K), 'b'], input='\n'.join(map(str, xs)).encode(),
                         capture_output=True).stdout
    A = array.array('I'); A.frombytes(out)
    n = 2 * K + 1
    assert len(A) == n * len(xs)
    return {x: A[i * n:(i + 1) * n] for i, x in enumerate(xs)}


def sols(tau, rhs, mod):
    """all s mod `mod` with tau*s = rhs (mod mod): returns (s0, step) or None"""
    g = gcd(tau, mod)
    if rhs % g:
        return None
    md = mod // g
    s0 = (rhs // g) * pow((tau // g) % md, -1, md) % md if md > 1 else 0
    return s0, md


def centred(v, N):
    v %= N
    if v > N // 2:
        v -= N
    return v


def check_rel(m, x, q, tau, Zl, K):
    b = m + 1
    X = x ** 3
    assert (q * X - tau) % m == 0
    zeta = (q * X - tau) // m
    at = abs(tau)

    def Z(k):
        return Zl[k + K]
    for D in divisors(m):
        N = m // D
        qD = q * D
        eta = Fr(D * at, m)
        # ---- type I walls: s = 2c, N | tau(2c-1)+2zeta  <=> tau*s = tau - 2 zeta (mod N), s even
        sI = sols(tau, tau - 2 * zeta, N)
        hypsI = []
        if qD >= 3 and 3 * D * at * (qD + 2 + Fr(2, m)) <= m:
            hypsI.append(('5a', [(1, 2)]))  # pairs c-+qD, c-+2qD  (multiples of qD in c-units)
        if qD >= 2 and D * at * (4 * qD + 4 + Fr(4, m)) <= m:
            hypsI.append(('5b', [(1, 3)]))
        if D * at * (12 * qD + 6 + Fr(6, m)) <= m:
            hypsI.append(('5c', [(1, 5)]))
        NminOK = N >= 2 * (4 * at + 2) ** 2
        if NminOK:
            w = centred(4 * tau * qD, N)
            a = Fr(4 * at * b, m)
            if abs(w) >= a or w == 0:
                r = 1
            else:
                r = int(a / abs(w)) + 1
            assert r <= 4 * at + 1
            hypsI.append(('6I', r, w))
        if sI and hypsI:
            s0, st = sI
            span = 6 * qD * max([4 * at + 1] + [5])
            # step s through the class, keeping only even s
            lo = -2 * K + 2 * span + 2
            hi = 2 * K - 2 * span - 2
            s = lo + ((s0 - lo) % st)
            while s <= hi:
                if s % 2 == 0:
                    c = s // 2
                    for h in hypsI:
                        if h[0] == '6I':
                            r, w = h[1], h[2]
                            if w != 0:
                                ok = Z(c - r * qD) == Z(c + r * qD) or Z(c - 3 * r * qD) == Z(c + 3 * r * qD)
                            else:
                                v = [Z(c - qD), Z(c + qD), Z(c + 3 * qD)]
                                ok = v[0] == v[1] or v[1] == v[2]
                            key = '6I' + ('r>1' if r > 1 else ('tr' if w == 0 else 'r1'))
                        else:
                            j1, j2 = h[1][0]
                            ok = Z(c - j1 * qD) == Z(c + j1 * qD) or Z(c - j2 * qD) == Z(c + j2 * qD)
                            key = h[0]
                        bump(key)
                        if not ok:
                            bump('FAIL_' + key)
                            if len(fails) < 50:
                                fails.append((key, m, x, q, tau, D, s))
                s += st
        # ---- type H walls: qD odd, s odd, 2N | E(s) <=> tau*s = tau - 2 zeta (mod 2N)
        if qD % 2 == 1:
            sH = sols(tau, tau - 2 * zeta, 2 * N)
            hypsH = []
            if qD >= 3 and D * at * (qD + 2 + Fr(2, m)) <= m:
                hypsH.append(('5d', (1, 3)))
            if D * at * (6 * qD + 4 + Fr(4, m)) <= m:
                hypsH.append(('5e', (1, 7)))
            if NminOK:
                w2 = centred(tau * qD, N)
                a2 = Fr(2 * at * b, m)
                if abs(w2) >= a2 or w2 == 0:
                    r2 = 1
                else:
                    f = int(a2 / abs(w2))
                    r2 = f + 1 if (f + 1) % 2 == 1 else f + 2
                assert r2 <= 2 * at + 1 and r2 % 2 == 1
                hypsH.append(('6H', r2, w2))
            if sH and hypsH:
                s0, st = sH
                span = 3 * qD * (2 * at + 1) + 8 * qD
                lo = -2 * K + span + 2
                hi = 2 * K - span - 2
                s = lo + ((s0 - lo) % st)
                while s <= hi:
                    if s % 2 == 1:
                        for h in hypsH:
                            if h[0] == '6H':
                                r2, w2 = h[1], h[2]
                                if w2 != 0:
                                    ok = (Z((s - r2 * qD) // 2) == Z((s + r2 * qD) // 2) or
                                          Z((s - 3 * r2 * qD) // 2) == Z((s + 3 * r2 * qD) // 2))
                                else:
                                    v = [Z((s - qD) // 2), Z((s + qD) // 2), Z((s + 3 * qD) // 2)]
                                    ok = v[0] == v[1] or v[1] == v[2]
                                key = '6H' + ('r>1' if r2 > 1 else ('tr' if w2 == 0 else 'r1'))
                            else:
                                j1, j2 = h[1]
                                ok = (Z((s - j1 * qD) // 2) == Z((s + j1 * qD) // 2) or
                                      Z((s - j2 * qD) // 2) == Z((s + j2 * qD) // 2))
                                key = h[0]
                            bump(key)
                            if not ok:
                                bump('FAIL_' + key)
                                if len(fails) < 50:
                                    fails.append((key, m, x, q, tau, D, s))
                    s += st


def run_modulus(m, rels, K):
    xs = sorted(set(r[0] for r in rels))
    Zs = zarr(m, xs, K)
    for (x, q, tau) in rels:
        check_rel(m, x, q, tau, Zs[x], K)


def small(lo, hi):
    for m in range(lo, hi + 1):
        rels = []
        for x in range(1, m):
            X = x ** 3
            for q in (1, 2, 3, 4):
                t0 = centred(q * X, m)
                for tau in (t0, t0 - m if t0 > 0 else t0 + m):
                    if tau != 0:
                        rels.append((x, q, tau))
        run_modulus(m, rels, 2 * m + 60)


def constructed(spec_file):
    """lines: m q tau1 tau2 ... ; finds every x with q x^3 = tau (mod m) for the listed tau, in [1,m)"""
    for line in open(spec_file):
        p = line.split()
        if not p or p[0].startswith('#'):
            continue
        m, q = int(p[0]), int(p[1])
        taus = [int(t) for t in p[2:]]
        want = {t % m: t for t in taus}
        rels = []
        for x in range(1, m):
            v = q * pow(x, 3, m) % m
            if v in want:
                rels.append((x, q, want[v]))
        if len(rels) > 8:
            random.seed(m)
            rels = random.sample(rels, 8)
        K = min(2 * m, 70000)
        run_modulus(m, rels, K)
        bump('moduli')


if __name__ == '__main__':
    if sys.argv[1] == 'small':
        small(int(sys.argv[2]), int(sys.argv[3]))
    else:
        constructed(sys.argv[2])
    print(sorted(stats.items()))
    for f in fails:
        print('FAIL', f)
