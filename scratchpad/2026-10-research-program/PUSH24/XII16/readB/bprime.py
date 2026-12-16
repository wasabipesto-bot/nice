"""Reading B: my own implementation of Theorem B' (all four cases), Lemma 8 (brute force) and the
class of a digit; and the test of B' against exact longest injective windows of Z.
usage: python3 bprime.py lemma8 | bases FILE OUT
"""
import sys, subprocess, random
from fractions import Fraction as Fr
from math import gcd
sys.path.insert(0, '.')
from rbz import divisors, factor, is_prime

CLASSES = {(2, 1, 8), (2, 4, 4), (3, 1, 9), (4, 1, 8), (4, 1, 16), (4, 2, 16), (5, 1, 25), (6, 1, 36), (7, 1, 49),
           (8, 1, 64), (9, 1, 27), (9, 1, 54), (9, 2, 27), (9, 2, 54), (9, 3, 27)}


def centred(v, N):
    v %= N
    if v > N // 2:
        v -= N
    return v


def classes_of(m, x):
    g = gcd(x * x, m)
    X = x ** 3
    out = []
    for Q in (1, 2, 3, 4):
        t = centred(Q * X, g * m)
        if t == 0 or (g, Q, abs(t)) not in CLASSES:
            continue
        A = (Q * X - t) // (g * m)
        if gcd(Q, A) != 1:
            continue
        out.append((g, Q, t, A))
    return out


def r_I(m, tau, qD, N):
    b = m + 1
    w = centred(4 * tau * qD, N)
    a = Fr(4 * abs(tau) * b, m)
    if w == 0 or abs(w) >= a:
        return 1
    return int(a / abs(w)) + 1


def r_H(m, tau, qD, N):
    b = m + 1
    w = centred(tau * qD, N)
    a = Fr(2 * abs(tau) * b, m)
    if w == 0 or abs(w) >= a:
        return 1
    f = int(a / abs(w))
    return f + 1 if (f + 1) % 2 else f + 2


def bprime_bounds(m, g, Q, tau, A):
    """all (B, D, case) of Theorem B' for this class digit"""
    u = abs(tau) // g
    out = []
    Nmin = 2 * (4 * abs(tau) + 2) ** 2
    for D in divisors(m):
        N = m // D
        if N < Nmin:
            continue
        N0 = N // gcd(N, g)
        qD = Q * D
        lI = 6 * r_I(m, tau, qD, N) * qD
        lH = 3 * r_H(m, tau, qD, N) * qD if qD % 2 else None
        if gcd(N0, 2 * u) == 1:
            out.append((Fr(N0) + lI, D, 'i'))
            if qD % 2:
                out.append((Fr(N0, 2) + max(lI, lH), D, 'ii'))
        if gcd(N0, u) == 1 and qD % 2:
            out.append((Fr(N0) + lH, D, 'iii'))
        if u % 4 == 2 and N0 % 4 == 0 and gcd(N0, u) == 2:
            if A % 2 == 1:
                out.append((Fr(N0, 4) + lI, D, 'iv-I'))
            elif qD % 2:
                out.append((Fr(N0, 2) + lH, D, 'iv-H'))
    return out


def lemma8():
    """brute-force wall sets against Lemma 8's claims; returns failures"""
    random.seed(8)
    fails = 0
    n = 0
    for _ in range(4000):
        g = random.choice([2, 3, 4, 5, 6, 7, 8, 9])
        u = random.choice([1, 2, 3, 4, 6, 8, 2 * random.randint(1, 9) + 1, 4 * random.randint(1, 5) + 2])
        eps = random.choice([1, -1])
        Q = random.randint(1, 4)
        A = random.randint(-50, 50)
        m = g * random.randint(1, 60) * random.choice([1, 2, 4, 8, 3, 9, 5])
        D = random.choice(divisors(m))
        N = m // D
        tau = eps * g * u
        zeta = g * A
        N0 = N // gcd(N, g)
        per = 4 * N
        wI = [s for s in range(0, per) if s % 2 == 0 and (tau * (s - 1) + 2 * zeta) % N == 0]
        wH = [s for s in range(0, per) if (Q * D) % 2 == 1 and s % 2 == 1 and (tau * (s - 1) + 2 * zeta) % (2 * N) == 0]
        n += 1
        # (I): c = s/2 classes mod N0/gcd(2u,N0), exist iff gcd(2u,N0) | 2A - eps u
        g1 = gcd(2 * u, N0)
        ex = (2 * A - eps * u) % g1 == 0
        cs = sorted(set(s // 2 for s in wI))
        if ex != bool(cs):
            fails += 1
        if cs:
            mod = N0 // g1
            if any((c - cs[0]) % mod for c in cs) or len(cs) != (2 * N) // mod:
                fails += 1
        if (Q * D) % 2 == 1:
            g2 = gcd(u, N0)
            ex2 = A % g2 == 0
            es = sorted(set((s - 1) // 2 for s in wH))
            if ex2 != bool(es):
                fails += 1
            if es:
                mod = N0 // g2
                if any((e - es[0]) % mod for e in es) or len(es) != (2 * N) // mod:
                    fails += 1
        # (a) both types = {s : N0 | Y(s)} when gcd(N0,2u)=1 and QD odd
        if gcd(N0, 2 * u) == 1 and (Q * D) % 2 == 1:
            Ys = [s for s in range(per) if (eps * u * (s - 1) + 2 * A) % N0 == 0]
            if sorted(wI + wH) != Ys:
                fails += 1
        # (c)
        if u % 4 == 2:
            nn = 0
            N1 = N0
            while N1 % 2 == 0:
                N1 //= 2
                nn += 1
            if nn >= 2 and gcd(N1, u) == 1:
                if A % 2 == 1:
                    if not cs or any((c - cs[0]) % (N0 // 4) for c in cs):
                        fails += 1
                elif (Q * D) % 2 == 1:
                    if not wH or any((s - wH[0]) % N0 for s in wH):
                        fails += 1
    return n, fails


def run_bases(fname, outname):
    out = open(outname, 'w')
    tot = viol = 0
    for line in open(fname):
        p = line.split()
        if not p or p[0].startswith('#'):
            continue
        m = int(p[0])
        tag = p[1] if len(p) > 1 else ''
        recs = []
        for x in range(1, m):
            if gcd(x * x, m) < 2:
                continue
            for (g, Q, t, A) in classes_of(m, x):
                recs.append((x, g, Q, t, A))
        if not recs:
            out.write(f'{m} {tag} none\n')
            continue
        if len(recs) > 40:
            random.seed(m)
            recs = random.sample(recs, 40)
        xs = sorted(set(r[0] for r in recs))
        W = m  # window [-m, m]
        res = subprocess.run(['./zwin', str(m), str(-W), str(W)], input='\n'.join(map(str, xs)),
                             capture_output=True, text=True).stdout.split('\n')
        win = {}
        for l in res:
            if l.strip():
                a = list(map(int, l.split()))
                win[a[0]] = a[1:]
        for (x, g, Q, t, A) in recs:
            mw, st, rl, rh = win[x]
            bs = bprime_bounds(m, g, Q, t, A)
            Bmin = min(bs)[0] if bs else None
            tot += 1
            bad = Bmin is not None and mw > Bmin
            viol += bad
            long_ = max(rl, rh) >= -(-m // 10)
            out.write(f'{m} {tag} x={x} cls=({g};{Q};{abs(t)}) A%2={A % 2} maxwin={mw} runlow={rl} runhigh={rh} '
                      f'Bmin={float(Bmin) if Bmin is not None else None} '
                      f'{"VIOL" if bad else ""} {"LONGRUN" if long_ else ""} '
                      f'ratio={float(mw / Bmin) if Bmin else -1:.4f}\n')
        out.flush()
    out.write(f'TOTAL {tot} VIOL {viol}\n')
    out.close()
    print('TOTAL', tot, 'VIOL', viol)


if __name__ == '__main__':
    if sys.argv[1] == 'lemma8':
        print('lemma8 cases, failures:', lemma8())
    else:
        run_bases(sys.argv[2], sys.argv[3])
