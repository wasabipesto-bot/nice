# Referee A, PR 246: exact check written from the Lean definitions (Law, Continue, Fine, Completions, Narrow, Avoid).
# Standard library only. Exact fractions. Usage: python3 own.py CASEFILE  (or no argument: built-in small cases)
import sys
from fractions import Fraction as Fr
from itertools import product

def setup(p, R, r, k, n, m, x, w0, w1):
    b = p * R
    return dict(p=p, R=R, b=b, r=r, k=k, n=n, m=m, x=list(x), w=(w0 % b**m, w1 % b**m))

def digit(b, v, i):
    return v // b**i % b

def path_letters(c, v, upto):
    # Law.path: lower letters, then square/cube digits of the two words alternately
    b, r = c['b'], c['r']
    out = []
    for j in range(upto):
        if j < 2 * r:
            out.append(c['x'][j])
        else:
            q = j - 2 * r
            out.append(digit(b, v[q % 2], q // 2))
    return out

def available(c, cl):
    return c['p'] - 1 if cl == 0 else c['p']

def fresh(d, n, z):
    return z != 0 and all(d[j] != z for j in range(n))

def legal(d, n):
    return all(fresh(d, j, d[j]) for j in range(n))

def used(c, d, n, cl):
    return sum(1 for j in range(n) if d[j] % c['R'] == cl)

def rate(c, d, n, z):
    cl = z % c['R']
    if not fresh(d, n, z):
        return Fr(0)
    den = available(c, cl) - used(c, d, n, cl)
    if den <= 0:      # natural subtraction, then p / 0 = 0 in Lean's reals
        return Fr(0)
    return Fr(c['p'], den)

def turn(c, v, k, a, bb):
    b, R, m = c['b'], c['R'], c['m']
    step = b**k * R**(m - k)
    return ((v[0] + step * a) % b**m, (v[1] + step * bb) % b**m)

def density(c, v, k):
    j = 2 * c['r'] + 2 * k
    d = path_letters(c, v, j + 2)
    return rate(c, d, j, d[j]) * rate(c, d, j + 1, d[j + 1])

def run(c, f, l, k, v):
    if l == 0:
        return f(v)
    p = c['p']
    tot = Fr(0)
    for a in range(p):
        for bb in range(p):
            v2 = turn(c, v, k, a, bb)
            den = density(c, v2, k)
            if den:
                tot += den * run(c, f, l - 1, k + 1, v2)
    return tot / (p * p)

def roll(c, f, l, k, v):
    if l == 0:
        return f(v)
    p = c['p']
    tot = Fr(0)
    for a in range(p):
        for bb in range(p):
            tot += roll(c, f, l - 1, k + 1, turn(c, v, k, a, bb))
    return tot / (p * p)

def pick(c, second, k, n, z, F, v):
    b = c['b']
    sel = v[1] if second else v[0]
    if digit(b, sel, k + n) != z:
        return False
    return all(digit(b, v[0], k + i) not in F and digit(b, v[1], k + i) not in F for i in range(n))

def alphabet(c, d, j):
    return {z for z in range(c['b']) if fresh(d, j, z)}

# ---- Completions / Narrow, on plain integers
def good(b, n, S, x):
    ds = [digit(b, x, i) for i in range(n)]
    return all(t in S for t in ds) and len(set(ds)) == n

def meets(b, n, x, y):
    return bool({digit(b, x, i) for i in range(n)} & {digit(b, y, i) for i in range(n)})

def hits(b, n, F, x):
    return any(digit(b, x, i) in F for i in range(n))

def event(b, n, z, S, F, x, y):
    return (digit(b, x, n) == z and good(b, n + 1, S, x) and good(b, n + 1, S, y)
            and not meets(b, n + 1, x, y) and not hits(b, n, F, x) and not hits(b, n, F, y))

def words(p, R, n, E, C):
    b = p * R; M = R**n * E
    return [x for x in range(b**n) if (x - C) % M == 0]

def pairs_count(p, R, n, A, B, z, S, F):
    b = p * R
    X = words(p, R, n + 1, 1, A); Y = words(p, R, n + 1, 1, B)
    return sum(1 for xx in X for yy in Y if event(b, n, z, S, F, xx, yy))

def residue(p, R, n, C, s):
    M = R**(n + 1); t = (p * R)**n * s
    return C + (M - t % M)

def windows(p, R, n, l, t):
    b = p * R; J = R**(n + 1)
    sub = lambda a, c: max(a - c, 0)
    return (2 * J <= b**n and J * p**sub(n, l) <= b**n and J <= b**sub(n, t)
            and J * p**sub(n, t) <= b**sub(n, l))

def cost(n, f):
    return n * n + 5 * n * f + 2 * n + 1

def analyse(c, second, z, F, u=None, label=''):
    p, R, b, r, k, n, m = (c[s] for s in ('p', 'R', 'b', 'r', 'k', 'n', 'm'))
    v = c['w']; j0 = 2 * r + 2 * k
    d0 = path_letters(c, v, j0)
    assert legal(d0, j0), 'start not legal'
    S = alphabet(c, d0, j0)
    T = 2 * (n + 1); N = T - 1
    out = {'label': label, 'second': second, 'z': z, 'F': sorted(F)}
    # P under the continued draw, and normalisation
    P = run(c, lambda vv: Fr(1) if pick(c, second, k, n, z, F, vv) else Fr(0), n + 1, k, v)
    one = run(c, lambda vv: Fr(1), n + 1, k, v)
    # proposal average restricted to legal endpoints
    def restricted(vv):
        dd = path_letters(c, vv, j0 + T)
        return Fr(1) if (legal(dd, j0 + T) and pick(c, second, k, n, z, F, vv)) else Fr(0)
    Mroll = roll(c, restricted, n + 1, k, v)
    A = v[0] // b**k; B = v[1] // b**k
    AB = (B, A) if second else (A, B)
    H = pairs_count(p, R, n, AB[0], AB[1], z, S, F)
    Hwrong = pairs_count(p, R, n, A, B, z, S, F)   # mutant: classes not exchanged
    M = Fr(H, p**(2 * (n + 1)))
    out.update(P=P, one=one, Mroll=Mroll, H=H, M=M, identity=(Mroll == M),
               mutant_noswap_identity=(Mroll == Fr(Hwrong, p**(2 * (n + 1)))) if second else None)
    # pathwise identify over the whole proposal tree
    bad = 0; offs_eq = set()
    for aa in product(range(p**(n + 1)), repeat=2):
        vv = (v[0] + b**k * R**(m - k) * aa[0]) % b**m, (v[1] + b**k * R**(m - k) * aa[1]) % b**m
        dd = path_letters(c, vv, j0 + T)
        lhs = legal(dd, j0 + T) and pick(c, second, k, n, z, F, vv)
        blk = (vv[0] // b**k % b**(n + 1), vv[1] // b**k % b**(n + 1))
        o = (blk[1], blk[0]) if second else blk
        rhs = event(b, n, z, S, F, o[0], o[1])
        bad += (lhs != rhs)
        offs_eq.add(digit(b, vv[0], k + n) % R == digit(b, vv[1], k + n) % R)
    out.update(identify_failures=bad, last_offsets_equal_seen=sorted(offs_eq))
    # hypotheses
    lam = 1 - Fr(2 * (r + k), b)
    if u is None:
        u = lam
    spare = [sum(1 for z2 in S if z2 % R == cl) for cl in range(R)]
    Dbin = max(abs(Fr(s, p) - u) for s in spare)
    Dw = Fr(0)
    for E in (1, R):
        for C in range(R**n * E):
            W = words(p, R, n, E, C)
            if not W:
                continue
            g = sum(1 for xx in W if good(b, n, S, xx))
            Dw = max(Dw, abs(Fr(g, len(W)) - u**n))
    D = max(Dbin, Dw)
    win = [(l, t) for l in range(n + 3) for t in range(n + 3) if windows(p, R, n, l, t)]
    hyp = dict(u=u, u_is_lambda=(u == lam), D=D, Dbin=Dbin, Dw=Dw, u_ok=(Fr(3, 4) <= u <= 1), D_ok=(D <= Fr(1, 10)),
               budget_ok=(20 * T <= 3 * p), windows=win[:3], z_in_S=(z in S), z_in_F=(z in F), F_le_n=(len(F) <= n),
               coprime=(gcd(p, R) == 1))
    out['hyp'] = hyp
    # bounds (pure functions of the hypotheses' quantities)
    lhs = abs(b * u * P - 1)
    E = 4 * (Fr(3, 2)**T - 1) * (D + Fr(T, p))
    cc = cost(n, len(F))
    delta = Fr(R, p**n) + 3 * D + Fr(cc, p)
    wr = (2 * E + delta) / u**N
    pr = E + (1 + E) * delta / u**N
    Kn = (8 * (Fr(3, 2)**T - 1) * T + 4 + cost(n, n)) * Fr(4, 3)**N
    out.update(lhs=lhs, with_rounding=wr, precise=pr, five=Kn * (D + Fr(1, p)))
    # components
    transfer_lhs = abs(u**T * P - M); transfer_rhs = E * M
    bM = b * M
    out.update(transfer_ok=(transfer_lhs <= transfer_rhs), bM=bM, ref_dev=abs(bM - u**N), delta=delta, E=E)
    # q and prefix_bound, with mutants
    X = words(p, R, n, R, residue(p, R, n, AB[0], z)); Y = words(p, R, n, 1, AB[1])
    q = Fr(H, p * len(X) * len(Y)) if X else None
    if q is not None:
        out.update(q=q, q_dev=abs(q - u**N), prefix_rhs=3 * D + Fr(cc, p),
                   mut_2D=2 * D + Fr(cc, p), mut_c_no_last=3 * D + Fr(cc - (2 * n + 1), p),
                   V=Fr(R * len(X), p**n))
    # mutants of the final bounds
    out.update(mut_b_not_bu=abs(b * P - 1), mut_uT_ref=abs(bM - u**T),
               mut_delta_noR=(2 * E + 3 * D + Fr(cc, p)) / u**N,
               mut_E_T2=4 * (Fr(3, 2)**(T - 2) - 1) * (D + Fr(T - 2, p)),
               mut_K_no43=(8 * (Fr(3, 2)**T - 1) * T + 4 + cost(n, n)) * (D + Fr(1, p)))
    return out

from math import gcd

def fmt(v):
    if isinstance(v, Fr):
        return '%s (~%.6g)' % (v if v.denominator < 10**12 else '…', float(v))
    return repr(v)

def show(o):
    print('----', o['label'], 'second=%s z=%s F=%s' % (o['second'], o['z'], o['F']))
    for key in ('P', 'one', 'H', 'M', 'Mroll', 'identity', 'mutant_noswap_identity', 'identify_failures',
                'last_offsets_equal_seen', 'lhs', 'with_rounding', 'precise', 'five', 'transfer_ok', 'bM',
                'ref_dev', 'delta', 'E', 'q', 'q_dev', 'prefix_rhs', 'mut_2D', 'mut_c_no_last', 'V',
                'mut_b_not_bu', 'mut_uT_ref', 'mut_delta_noR', 'mut_E_T2', 'mut_K_no43'):
        if key in o:
            print('  %-24s %s' % (key, fmt(o[key])))
    print('  hyp', {kk: (fmt(vv) if isinstance(vv, Fr) else vv) for kk, vv in o['hyp'].items()})

if __name__ == '__main__':
    import ast
    cases = eval(open(sys.argv[1]).read(), {'__builtins__': {}})
    for cs in cases:
        c = setup(*cs['setup'])
        for second in (False, True):
            o = analyse(c, second, cs['z'], set(cs['F']), label=cs['label'])
            show(o)
        sys.stdout.flush()
