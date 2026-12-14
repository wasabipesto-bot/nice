"""Referee A (PR4): blocks of a real two-run word (section 2 of PROOF.md) and the finite-form
checks of sections 3-4 on them.
  python3 -I fourier.py make b a c u v NAME     -> NAME.json, NAME.in (input of dft.c)
  python3 -I fourier.py analyze NAME [J] [TOP]  -> report on stdout (needs NAME.dft)"""
import sys, json, cmath, math
from math import gcd, log2, sqrt
from fractions import Fraction
sys.path.insert(0, '.')
from lib import word_value, digits, coeffs, junctions, moments

TAU = 2 * math.pi


def e(x):
    return cmath.exp(1j * TAU * x)


def best_relation(X, m, Qmax=5000):
    best = None
    for q in range(1, Qmax + 1):
        t = (q * X) % m
        if t > m // 2:
            t -= m
        if t == 0:
            break  # m | qX: only relations with nonzero tau count (PROOF.md (3))
        K = max(q, abs(t))
        if best is None or K < best[2]:
            best = (q, t, K)
    return best if best else (0, 0, m)


def make(b, a, c, u, v, name):
    m = b - 1
    M = m**3
    n = word_value(a, c, u, v, b)
    blocks = []
    removed = 0
    seen = {}
    for p in (2, 3):
        Z = coeffs(a, c, u, v, p)
        dg = digits(n**p, b)
        J = junctions(u, v, p)
        for lo, hi in zip(J, J[1:]):
            run = []
            def flush():
                if run:
                    blocks.append(dict(p=p, lo=lo, ks=[r[0] for r in run], labels=[r[1] for r in run],
                                       xs=[r[2] for r in run], X=moments(Z, run[0][0])[0]))
                run.clear()
            for k in range(lo, min(hi, len(dg))):
                if k < lo + p + 1:
                    removed += 1
                    flush()
                    continue
                X, U, P = moments(Z, k)
                x = (X + m * (U - (k + 1) * X) + (m * m * P if p == 3 else 0)) % (m**p)
                if x == 0:
                    removed += 1
                    flush()
                    continue
                lab = x * b // m**p
                assert lab == dg[k]
                run.append((k, lab, (x if p == 3 else x * m) % M))
            flush()
    out = []
    for B in blocks:
        X = B['X']
        if B['p'] == 2:
            B['kind'] = 0
            out.append(B)
            continue
        q = m // gcd(X, m)
        if q <= 64:
            for r0 in range(q):
                idx = [i for i, k in enumerate(B['ks']) if k % q == r0]
                if idx:
                    out.append(dict(p=3, lo=B['lo'], X=X, kind=0, split=q, ks=[B['ks'][i] for i in idx],
                                    labels=[B['labels'][i] for i in idx], xs=[B['xs'][i] for i in idx]))
        else:
            B['kind'] = 1
            out.append(B)
    allab = [l for B in out for l in B['labels']]
    meta = dict(b=b, a=a, c=c, u=u, v=v, removed=removed, distinct=len(set(allab)), total=len(allab))
    json.dump(dict(meta=meta, blocks=out), open(name + '.json', 'w'))
    with open(name + '.in', 'w') as f:
        f.write(f"{b} {len(out)} 0.002\n")
        for B in out:
            f.write(f"{B['kind']} {len(B['labels'])}\n" + ' '.join(map(str, B['labels'])) + '\n')
    print(meta, 'blocks', len(out), 'quadratic', sum(B['kind'] for B in out))


def read_dft(name):
    res = {'blocks': [], 'f': None}
    cur = None
    for line in open(name + '.dft'):
        t = line.split()
        if t[0] == 'B':
            cur = dict(kind=int(t[2]), N=int(t[3]), W=float(t[4]), coef={})
            res['blocks'].append(cur)
        elif t[0] == 'F':
            cur = dict(W=float(t[1]), coef={})
            res['f'] = cur
        elif t[0] == 'Q':
            cur = dict(W=float(t[1]), coef={})
            res['q'] = cur
        elif t[0] == 'END':
            break
        else:
            cur['coef'][int(t[0])] = complex(float(t[1]), float(t[2]))
    return res


def rep(h, b):
    h %= b
    return h - b if 2 * h > b else h


def c_coef(H, j, b, M):
    th = j + H / b
    num = 1 - e(-th)
    x = th / M
    den = M * complex(2 * math.sin(math.pi * x)**2, math.sin(TAU * x))
    return num / den


def analyze(name, J=12, TOP=4):
    D = json.load(open(name + '.json'))
    meta, blocks = D['meta'], D['blocks']
    b = meta['b']; m = b - 1; M = m**3
    L0 = 10 + log2(b)
    R = read_dft(name)
    print('word', meta, 'L0', round(L0, 2), '100 L0^2', round(100 * L0 * L0))
    linW = [R['blocks'][i]['W'] for i, B in enumerate(blocks) if B['kind'] == 0]
    print('linear blocks', len(linW), 'max W', round(max(linW), 3) if linW else None,
          'max W/(ln b)^2', round(max(linW) / math.log(b)**2, 3) if linW else None)
    print('W(f)', round(R['f']['W'], 3))
    stats = dict(modes=0, dom_ok=0, drift_viol=0, drift_tests=0, vdc_viol=0, vdc_tests=0, align=0, align_fail=0)
    zf = {}
    worst3 = []
    for i, B in enumerate(blocks):
        if B['kind'] != 1:
            continue
        X = B['X']; N = len(B['ks'])
        q0, t0, K = best_relation(X, m)
        g = gcd(X, m)
        coef = R['blocks'][i]['coef']
        modes = sorted((h for h in coef if h % b), key=lambda h: -abs(coef[h]))[:TOP]
        print(f"Q block p3 lo={B['lo']} N={N} X%m={X % m} gcd={g} rel q={q0} tau={t0} K={K} W={R['blocks'][i]['W']:.3f} "
              f"max|C|={abs(coef[modes[0]]) if modes else 0:.4f}")
        for h in modes:
            H = rep(-h, b)
            G = sum(e(H * d / b) for d in B['labels']) / b
            terms = []
            for j in range(-J, J + 1):
                nu = H + j * b
                cj = c_coef(H, j, b, M)
                S = sum(e(((nu * x) % M) / M) for x in B['xs']) / b
                z = Fraction(nu, m)
                p, r = z.numerator, z.denominator
                e0 = (2 * p * X) % m
                if e0 > m // 2:
                    e0 -= m
                dj = m // gcd(nu * X, m)
                if e0 != 0:
                    stats['drift_tests'] += 1
                    if abs(S) > r * m / (b * abs(e0)) * (1 + 1e-9):
                        stats['drift_viol'] += 1
                if dj > 1:
                    Hs = min(dj, N)
                    stats['vdc_tests'] += 1
                    if abs(S) > (sqrt(N * m / Hs) + 2 * Hs) / b * (1 + 1e-9):
                        stats['vdc_viol'] += 1
                terms.append((abs(cj * S), j, cj, S, z, e0, dj))
            tot = sum(t[2] * t[3] for t in terms)
            terms.sort(key=lambda t: -t[0])
            top = terms[0]
            stats['modes'] += 1
            dom = top[0] >= abs(G) / 2
            stats['dom_ok'] += dom
            z, e0 = top[4], top[5]
            p, r = z.numerator, z.denominator
            assert (r * H + p) % b == 0
            al = None
            if e0 != 0 and t0 != 0:
                al = (q0 * e0 == 2 * p * t0)
                stats['align'] += 1
                stats['align_fail'] += (not al)
            ratio = float(z)**2 * abs(G) / (4 * K)
            worst3.append((ratio, h, str(z), K))
            print(f"   h={h:7d} |C|={abs(G):.5f} trunc_resid={abs(G - tot):.2e} dom j={top[1]} |cS|={top[0]:.5f} "
                  f"second={terms[1][0]:.5f} z={z} r={r} d_j={top[6]} e0={e0} r/|e0|={r / abs(e0) if e0 else 'inf'} "
                  f"align={al} |z|^2|C|/(4K)={ratio:.4f}")
            if dom:
                prev = zf.get(h)
                if prev is None or prev[0] < abs(G):
                    zf[h] = (abs(G), z)
    print('stats', stats)
    worst3.sort(reverse=True)
    print('largest |z|^2|C|/(4K):', worst3[:5])
    for lab, key in (('f', 'f'), ('Q=sum of quadratic blocks', 'q')):
        modes_report(lab, R[key], zf, b)


def modes_report(lab, Rk, zf, b):
    print(lab, 'W', round(Rk['W'], 3))
    fco = Rk['coef']
    S = sorted((h for h in fco if h % b), key=lambda h: -abs(fco[h]))
    print('f: modes >= 0.002:', len(S), 'with z from a dominant block term:', sum(1 for h in S if h in zf))
    for h in S[:12]:
        z = zf.get(h, (None, None))[1]
        print(f"   f h={h} |f^|={abs(fco[h]):.5f} z={z} |z|^2|f^|={(float(z)**2 * abs(fco[h])) if z is not None else None}")
    # exact additivity on modes having z (alphabet frequency H=-h carries z)
    hz = {rep(-h, b): zf[h][1] for h in S if h in zf}
    hz[0] = Fraction(0)
    keys = list(hz)
    rel = bad = 0
    for x in keys:
        for y in keys:
            t = (x + y) % b
            t = rep(t, b)
            if t in hz:
                rel += 1
                if hz[x] + hz[y] != hz[t]:
                    bad += 1
    print('pair relations among f-modes with z:', rel, 'non-additive:', bad)


if __name__ == '__main__':
    if sys.argv[1] == 'make':
        make(*map(int, sys.argv[2:7]), sys.argv[7])
    else:
        analyze(sys.argv[2], *(int(x) for x in sys.argv[3:5]))
