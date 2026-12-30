# Referee B, pull request 266: exact enumeration from the recorded definitions (C4.36 s2, C4.49, C4.63).
# Standard library only; exact integers and fractions. Written from the record, not from the contributed check.py.
import sys
from fractions import Fraction as F
from math import gcd, lcm

ROOT_CAP = 200000      # size limit: roots per case
WORD_CAP = 300000      # size limit: b^n per case

def desc(m, k):
    r = 1
    for l in range(k):
        r *= (m - l)
    return r

def rep(p, R, j, c, e, y):
    return R**j * ((c * y**e) % p**j)

def digits_of(x, b, cnt):
    return [(x // b**k) % b for k in range(cnt)]

def interleave(u, v, cnt, b):
    du, dv = digits_of(u, b, cnt), digits_of(v, b, cnt)
    out = []
    for k in range(cnt):
        out += [du[k], dv[k]]
    return out

def path(p, R, j, c, y):
    b = p * R
    return interleave(rep(p, R, j, c, 2, y), rep(p, R, j, c, 3, y), j, b)

def split_path(p, R, j, m, c, y):
    # r = j - m low pairs from rep mod b^r, then m high pairs from rep // b^r (C4.49 low/words)
    b = p * R; r = j - m
    u, v = rep(p, R, j, c, 2, y), rep(p, R, j, c, 3, y)
    return interleave(u % b**r, v % b**r, r, b) + interleave(u // b**r, v // b**r, m, b)

def legal(L):
    return all(x != 0 for x in L) and len(set(L)) == len(L)

def mass(p, R, L):
    if not legal(L):
        return F(0)
    w = F(1)
    for c in range(R):
        k = sum(1 for x in L if x % R == c)
        if k > p // 2:
            return F(0)
        m = p - 1 if c == 0 else p
        w *= F(p**k, desc(m, k))
    return w

def mass_seq(p, R, L):
    # sequential odds: each letter fresh and its bin count before it < floor(p/2): factor p/(m-k)
    w = F(1); seen = set(); cnt = [0] * R
    for x in L:
        if x == 0 or x in seen:
            return F(0)
        c = x % R; k = cnt[c]
        if not (k < p // 2):
            return F(0)
        m = p - 1 if c == 0 else p
        w *= F(p, m - k)
        seen.add(x); cnt[c] += 1
    return w

def spare(p, R, L, letters_used, c):
    used = set(L[:letters_used])
    return sum(1 for a in range(p) for x in [c + R * a] if x != 0 and x not in used)

def lam(p, R, j):
    return 1 - F(2 * j, p * R)

def bin_devs(p, R, L, j, s, centre_mut=False):
    # deviation of bin c at deadline t: spare(min(j,t))/p - lambda_min(j,t)
    out = {}
    for c in range(R):
        for t in range(s + 1):
            u = min(j, t)
            cen = lam(p, R, t) if centre_mut else lam(p, R, u)
            out[(c, t)] = F(spare(p, R, L, 2 * u, c), p) - cen
    return out

def word_devs(p, R, L, j, n):
    b = p * R
    if b**n > WORD_CAP:
        return None
    S = set(x for x in range(1, b) if x not in set(L[:2 * j]))
    good = []
    for x in range(b**n):
        d = digits_of(x, b, n)
        good.append(len(set(d)) == n and all(z in S for z in d))
    cen = lam(p, R, j)**n
    out = {}
    for E in (1, R):
        mod = R**n * E
        for a in range(mod):
            W = range(a, b**n, mod)
            if len(W) == 0:
                out[(E, a)] = F(0) - cen   # empty class: value read as 0 (atoms none)
                continue
            out[(E, a)] = F(sum(1 for x in W if good[x]), len(W)) - cen
    return out

def bad_bins(p, R, L, j):
    lj = lam(p, R, j)
    return [c for c in range(R) if lj - F(spare(p, R, L, 2 * j, c), p) >= F(1, 10)]

def pow2(e):
    # e integer: exact 2^e as Fraction
    return F(2**e) if e >= 0 else F(1, 2**(-e))

def case(p, R, j, s, n, a0, out, tscale=(1, 3)):
    b = p * R
    assert gcd(p, R) == 1 and j >= 1 and j <= s
    nroots = p**(j - 1)
    assert nroots <= ROOT_CAP
    c = pow(R**j, -1, p**j)
    nslots_pad = b**40
    roots = []
    for k in range(nroots):
        y = a0 + p * k
        L = path(p, R, j, c, y)
        W = mass(p, R, L)
        assert W == mass_seq(p, R, L)
        bd = bin_devs(p, R, L, j, s)
        wd = word_devs(p, R, L, j, n)
        devs = list(bd.values()) + (list(wd.values()) if wd is not None else [])
        D = max(abs(x) for x in devs + [F(0)])
        bb = bad_bins(p, R, L, j)
        roots.append(dict(y=y, L=L, W=W, bd=bd, wd=wd, D=D, bb=bb, devs=devs))
    st = dict(p=p, R=R, j=j, s=s, n=n, a0=a0, roots=nroots)
    # C1 detect
    st['killed'] = sum(1 for r in roots if r['W'] == 0)
    st['bad_all'] = sum(1 for r in roots if r['bb'])
    st['bad_pos'] = sum(1 for r in roots if r['bb'] and r['W'] > 0)
    st['detect_fail'] = sum(1 for r in roots if r['bb'] and r['D'] < F(1, 10))
    st['bin_s_fail'] = sum(1 for r in roots for c0 in r['bb'] if not (r['bd'][(c0, s)] <= -F(1, 10)))
    st['equality'] = sum(1 for r in roots for c0 in r['bb'] if lam(p, R, j) - F(spare(p, R, r['L'], 2 * j, c0), p) == F(1, 10))
    st['two_bad'] = sum(1 for r in roots if len(r['bb']) >= 2)
    st['two_bad_pos'] = sum(1 for r in roots if len(r['bb']) >= 2 and r['W'] > 0)
    st['D_ge_not_bad'] = sum(1 for r in roots if not r['bb'] and r['D'] >= F(1, 10))
    st['upper_only'] = sum(1 for r in roots if not r['bb'] and any(x >= F(1, 10) for x in r['devs']))
    st['upper_only_pos'] = sum(1 for r in roots if not r['bb'] and r['W'] > 0 and any(x >= F(1, 10) for x in r['devs']))
    st['words'] = roots[0]['wd'] is not None
    # masses
    E = sum((r['W'] for r in roots if r['bb']), F(0)) / nroots
    Eper = sum((r['W'] * len(r['bb']) for r in roots), F(0)) / nroots
    tot = sum((r['W'] for r in roots), F(0)) / nroots
    st['E'] = E; st['total'] = tot; st['Eper'] = Eper
    # C4 total_eq: every width m <= j, three inverse representatives
    te = 0
    for k in range(nroots):
        y = a0 + p * k
        for cc in (c, c + p**j, c + 5 * p**j):
            for m in range(j + 1):
                Ls = split_path(p, R, j, m, cc, y)
                te += 1
                if Ls != roots[k]['L'] or mass(p, R, Ls) != roots[k]['W']:
                    st.setdefault('total_eq_fail', 0)
                    st['total_eq_fail'] = st.get('total_eq_fail', 0) + 1
    st['total_eq_checks'] = te
    st.setdefault('total_eq_fail', 0)
    # C3 exceptional mass against nu_j V_j at t = T ln 2, T making every exponent an integer
    den = 10
    for r in roots:
        for x in r['devs']:
            den = lcm(den, x.denominator)
    nwords = (R**n + R**(n + 1)) if roots[0]['wd'] is not None else 0
    res = []
    for sc in tscale:
        T = den * sc
        # V restricted to bins (+ words when computed) + padding b^40 vacant slots (dev 0), both signs
        nuV = F(0); nuVbins = F(0)
        for r in roots:
            if r['W'] == 0:
                continue
            vb = sum((pow2(T * x) + pow2(-T * x) for x in r['bd'].values()), F(0))
            vw = sum((pow2(T * x) + pow2(-T * x) for x in (r['wd'].values() if r['wd'] is not None else [])), F(0))
            nuVbins += r['W'] * vb
            nuV += r['W'] * (vb + vw + 2 * nslots_pad)
        nuV /= nroots; nuVbins /= nroots
        e10 = pow2(T // 10)
        lhs = E * e10
        ok_full = lhs <= nuV
        ok_bins = lhs <= nuVbins            # stronger: V with the bins only
        m_per = Eper * e10 <= nuVbins        # mutant: once per bad bin (against bins only)
        m_div = (E / tot * e10 <= nuVbins) if tot > 0 else True   # mutant: normalised by total mass
        res.append((T, ok_full, ok_bins, m_per, m_div, (nuVbins / lhs) if lhs > 0 else None))
    st['temp'] = res
    # mutants on detect
    st['M_deadline0'] = sum(1 for r in roots if r['bb'] and not any(abs(r['bd'][(c0, 0)]) >= F(1, 10) for c0 in r['bb']))
    if s > j:
        bdm = None
        cnt = 0
        for r in roots:
            if r['bb']:
                bm = bin_devs(p, R, r['L'], j, s, centre_mut=True)
                if not any(abs(bm[(c0, s)]) >= F(1, 10) for c0 in r['bb']):
                    cnt += 1
        st['M_centre_lambda_t'] = cnt
    else:
        st['M_centre_lambda_t'] = 'n/a (s = j)'
    st['M_strict'] = sum(1 for r in roots if r['bb'] and not (r['D'] > F(1, 10)))
    # zero bin over p-1: bad' with fraction spare/(p-1) for bin 0
    out.append(st)
    return roots

def fmt(st):
    keys = ['p', 'R', 'j', 's', 'n', 'a0', 'roots', 'killed', 'bad_all', 'bad_pos', 'detect_fail', 'bin_s_fail',
            'equality', 'two_bad', 'two_bad_pos', 'D_ge_not_bad', 'upper_only', 'upper_only_pos', 'words', 'E', 'total', 'Eper',
            'total_eq_checks', 'total_eq_fail', 'M_deadline0', 'M_centre_lambda_t', 'M_strict']
    s = ' '.join('%s=%s' % (k, st[k]) for k in keys)
    for (T, a, b_, mp, md, ratio) in st['temp']:
        s += '\n    T=%d full_ok=%s bins_ok=%s mutant_perbin_ok=%s mutant_divtotal_ok=%s ratio_bins/lhs=%s' % (
            T, a, b_, mp, md, ('~1e%d' % int(0.30103*(ratio.numerator.bit_length()-ratio.denominator.bit_length()))) if ratio is not None else '-')
    return s

if __name__ == '__main__':
    which = sys.argv[1] if len(sys.argv) > 1 else 'cases'
    out = []
    if which == 'why':
        from collections import Counter
        for (p, R) in [(11, 3), (13, 4), (17, 4), (23, 3)]:
            j = 3; c = pow(R**j, -1, p**j); cnt = Counter(); first = Counter()
            for k in range(p**(j-1)):
                L = path(p, R, j, c, 2 + p*k)
                first[(L[0] % R, L[1] % R)] += 1
                if mass(p, R, L) > 0:
                    cnt[tuple(sum(1 for x in L if x % R == cc) for cc in range(R))] += 1
            print('p=%d R=%d first-pair offsets %s; bin-count vectors of surviving roots %s; lambda_3-1/10=%s' % (
                p, R, dict(first), dict(cnt), lam(p, R, 3) - F(1, 10)))
        sys.exit(0)
    if which == 'search':
        # bad positive-mass roots whose full D (bins at every deadline + words) equals 1/10 exactly, prime p
        for p in [3, 5, 7, 11, 13, 17, 19]:
            for R in range(1, 9):
                if gcd(p, R) != 1: continue
                for j in (1, 2, 3):
                    if p**(j-1) > 3000: continue
                    for a0 in range(1, p):
                        o = []
                        rr = case(p, R, j, j, 1, a0, o, tscale=())
                        hit = sum(1 for r in rr if r['bb'] and r['W'] > 0 and r['D'] == F(1, 10))
                        up = o[0]['upper_only_pos']
                        if hit or up:
                            print('p=%d R=%d j=%d a0=%d tight_bad_pos=%d upper_only_pos=%d total=%s E=%s' % (p, R, j, a0, hit, up, o[0]['total'], o[0]['E']))
                            sys.stdout.flush()
        for a0 in (1, 3, 7, 9):
            for j in (1, 2):
                o = []
                case(10, 1, j, j, 1, a0, o, tscale=(1, 5, 40))
                print('composite ' + fmt(o[0]))
        sys.exit(0)
    if which == 'table':
        for (p, R) in [(11, 3), (13, 4), (17, 4), (23, 3)]:
            case(p, R, 3, 3, 1, 2, out, tscale=(1,))
    else:
        CASES = [
            (5, 4, 1, 2, 1, 2), (5, 4, 1, 1, 1, 3), (5, 4, 2, 3, 1, 1), (5, 4, 3, 4, 1, 2),
            (10, 1, 1, 2, 1, 3), (10, 1, 2, 3, 1, 3), (10, 1, 3, 3, 1, 7),
            (7, 1, 2, 3, 1, 2), (11, 1, 2, 3, 1, 2), (3, 1, 3, 4, 1, 2),
            (5, 2, 1, 2, 1, 2), (5, 2, 2, 3, 1, 3), (7, 2, 2, 3, 2, 2), (7, 3, 2, 3, 1, 1),
            (5, 3, 3, 4, 2, 2), (11, 3, 3, 4, 1, 2), (13, 4, 3, 5, 1, 2), (17, 4, 3, 3, 1, 2),
            (23, 3, 3, 4, 1, 2), (3, 2, 2, 3, 2, 1), (3, 4, 2, 2, 1, 2), (7, 4, 2, 3, 1, 3),
            (11, 2, 2, 3, 2, 2), (13, 2, 3, 4, 1, 5),
        ]
        for cs in CASES:
            case(*cs, out)
    for st in out:
        print(fmt(st))
        sys.stdout.flush()
