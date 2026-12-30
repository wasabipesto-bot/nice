#!/usr/bin/env python3
# Referee B, pull request 270: exact enumeration of the measure of C4.36 section 2, written from the recorded text.
# Integers and Fractions only. Size limit: MAXNODES roots per (p, R, depth range, inverse choice).
import sys
from fractions import Fraction as F

MAXNODES = 3_000_000


def inv_rep(p, R, i, kind):
    """A natural v with R^i v = 1 mod p^i; kind 0 canonical, kind 1 canonical + 5 p^i (another representative)."""
    m = p ** i
    v = pow(R ** i, -1, m) if m > 1 else 0
    return v + (5 * m if kind == 1 else 0)


def words(p, R, i, v, y):
    m = p ** i
    V2 = R ** i * ((v * y * y) % m)
    V3 = R ** i * ((v * y ** 3) % m)
    return V2, V3


def crt_word(p, R, i, y, e):
    """Independent: the unique V in [0, b^i) with V = 0 mod R^i and V = y^e mod p^i, by search over multiples of p^i."""
    m = p ** i
    r = pow(y, e, m)
    Ri = R ** i
    # V = r + m*k, need Ri | V, 0 <= k < Ri
    for k in range(Ri):
        if (r + m * k) % Ri == 0:
            return r + m * k
    raise RuntimeError


def letters_of(p, R, i, V2, V3):
    b = p * R
    out = []
    for j in range(i):
        out.append((V2 // b ** j) % b)  # square first
        out.append((V3 // b ** j) % b)  # then cube, units first
    return out


def legal(L):
    return 0 not in L and len(set(L)) == len(L)


def bin_counts(L, R):
    c = {}
    for x in L:
        c[x % R] = c.get(x % R, 0) + 1
    return c


def falling(m, k):
    r = 1
    for j in range(k):
        r *= (m - j)
    return r


def weight(p, R, L, cap=True):
    """Weight prod_c F_c(k_c) on legal prefixes (0 elsewhere); cap=False ignores the cap (mutant)."""
    if not legal(L):
        return F(0)
    w = F(1)
    for c, k in bin_counts(L, R).items():
        if cap and k > p // 2:
            return F(0)
        mc = p - 1 if c == 0 else p
        w *= F(p ** k, falling(mc, k))
    return w


def capped(p, R, L):
    return legal(L) and any(k > p // 2 for k in bin_counts(L, R).values())


def exp_bounds(x, N=40):
    """Rigorous rational lo <= exp(x) <= hi for 0 <= x < N+2 (Taylor with geometric tail)."""
    s = F(0)
    term = F(1)
    for n in range(N + 1):
        s += term
        term = term * x / (n + 1)
    lo = s
    hi = s + term / (1 - x / (N + 2))
    return lo, hi


def loss(p, i):
    return F((i - 1) * (2 * i + 3), p)


def first_depth(p):
    d = 1
    while d ** 5 < p ** 2:
        d += 1
    return d


def run_tree(p, R, kind, imax, stats_l=True):
    """DFS over the roots y = 2 mod p, depths 1..imax. Returns per-depth and per-parent statistics."""
    total = sum(p ** (i - 1) for i in range(1, imax + 1))
    assert total <= MAXNODES, (p, R, imax, total)
    V = {i: inv_rep(p, R, i, kind) for i in range(1, imax + 2)}
    dep = {i: dict(nodes=0, illegal=0, nu=F(0), nu_nocap=F(0), capped=0) for i in range(1, imax + 1)}
    par = dict(families=0, legal_par=0, diffoff_all=0, diffoff_legal=0, overlap=0,
               prefix_bad=0, offset_moves=0, slope_bad=0, inj_bad=0, diag_bad=0,
               maxexcess=None, attain=0, over4l2=0, attain_eg=None, crt_bad=0, consist_bad=0)
    per_l = {}
    stack = [(1, 2)]
    while stack:
        l, y = stack.pop()
        V2, V3 = words(p, R, l, V[l], y)
        L = letters_of(p, R, l, V2, V3)
        # independent characterisation of the words (CRT property)
        for Vk, e in ((V2, 2), (V3, 3)):
            if not (0 <= Vk < (p * R) ** l and Vk % R ** l == 0 and (Vk - pow(y, e, p ** l)) % p ** l == 0):
                par['crt_bad'] += 1
        D = dep[l]
        D['nodes'] += 1
        lg = legal(L)
        if not lg:
            D['illegal'] += 1
        D['nu'] += weight(p, R, L)
        D['nu_nocap'] += weight(p, R, L, cap=False)
        if capped(p, R, L):
            D['capped'] += 1
        if l >= imax:
            continue
        # the p lifts
        par['families'] += 1
        r = pow(R, -(l + 1), p)
        kids = []
        for t in range(p):
            yt = y + p ** l * t
            W2, W3 = words(p, R, l + 1, V[l + 1], yt)
            K = letters_of(p, R, l + 1, W2, W3)
            kids.append((t, yt, K))
            stack.append((l + 1, yt))
            if K[:2 * l] != L:
                par['prefix_bad'] += 1
        new2 = [K[2 * l] for _, _, K in kids]
        new3 = [K[2 * l + 1] for _, _, K in kids]
        off2 = {x % R for x in new2}
        off3 = {x % R for x in new3}
        if len(off2) != 1 or len(off3) != 1:
            par['offset_moves'] += 1
        diffoff = off2 != off3
        par['diffoff_all'] += diffoff
        # slopes of the quotients: q(t) - q(0) = r*k*y^(k-1)*t = (4r t, 12 r t) mod p
        for t in range(p):
            q2 = (new2[t] - new2[t] % R) // R - (new2[0] - new2[0] % R) // R
            q3 = (new3[t] - new3[t] % R) // R - (new3[0] - new3[0] % R) // R
            if (q2 - 4 * r * t) % p or (q3 - 12 * r * t) % p:
                par['slope_bad'] += 1
        if len(set(new2)) != p or len(set(new3)) != p:
            par['inj_bad'] += 1
        diag = [t for t in range(p) if new2[t] == new3[t]]
        if len(diag) > 1:
            par['diag_bad'] += 1
        if not lg:
            continue
        par['legal_par'] += 1
        par['diffoff_legal'] += diffoff
        forb = set(L) | {0}
        tests = 0
        bad = set()
        for t in range(p):
            n_fail = (new2[t] in forb) + (new3[t] in forb)
            n_fail += (new2[t] == new3[t])
            tests += n_fail
            K = kids[t][2]
            if not legal(K):
                bad.add(t)
            # consistency: illegal child <=> some test fails (parent legal)
            if (not legal(K)) != (n_fail > 0):
                par['consist_bad'] += 1
        if tests > len(bad):
            par['overlap'] += 1
        nb = len(bad)
        pl = per_l.setdefault(l, dict(parents=0, maxbad=0, attain=0, hist={}))
        pl['parents'] += 1
        pl['maxbad'] = max(pl['maxbad'], nb)
        pl['hist'][nb] = pl['hist'].get(nb, 0) + 1
        if nb > 4 * l + 2:
            par['over4l2'] += 1
        if nb == 4 * l + 3:
            par['attain'] += 1
            if par['attain_eg'] is None:
                par['attain_eg'] = (l, y, sorted(bad))
        ex = nb - (4 * l + 3)
        par['maxexcess'] = ex if par['maxexcess'] is None else max(par['maxexcess'], ex)
    return dep, par, per_l


def direct(p, R, kind, i):
    """Direct enumeration over a < p^(i-1), y = 2 + p a (no tree): illegal count and nu."""
    v = inv_rep(p, R, i, kind)
    ill = 0
    nu = F(0)
    for a in range(p ** (i - 1)):
        L = letters_of(p, R, i, *words(p, R, i, v, 2 + p * a))
        ill += not legal(L)
        nu += weight(p, R, L)
    return ill, nu


PRIMES = [5, 7, 11, 13, 17, 19, 23, 29]


def report_run(p, R, kind, imax, out, do_direct=True):
    dep, par, per_l = run_tree(p, R, kind, imax)
    first_low_fail = first_up_fail = None
    for i in range(1, imax + 1):
        D = dep[i]
        n = D['nodes']
        assert n == p ** (i - 1)
        frac = F(D['illegal'], n)
        lo_b = 1 - loss(p, i)
        nu = D['nu'] / n
        nu_nc = D['nu_nocap'] / n
        nu_w1 = nu + F(D['capped'], n)
        x = F(8 * i * i, p)
        elo, ehi = exp_bounds(x) if x < 30 else (None, None)
        up = ('ok' if (elo is not None and nu <= elo) else ('FAIL' if (ehi is not None and nu > ehi) else '?'))
        low = 'ok' if lo_b <= nu else 'FAIL'
        inr = 4 * i <= p
        if low == 'FAIL' and first_low_fail is None:
            first_low_fail = i
        if up == 'FAIL' and first_up_fail is None:
            first_up_fail = i
        # mutants
        m_den = 'fails' if (lo_b > nu / p) else 'holds'
        m_nocap = 'differs' if nu_nc != nu else 'same'
        m_w1 = 'differs' if nu_w1 != nu else 'same'
        m_w1_up = ''
        if elo is not None and nu_w1 > ehi:
            m_w1_up = ' w1>exp'
        line = (f"p={p} R={R} v{kind} i={i} roots={n} illegal={D['illegal']} frac={float(frac):.5f} "
                f"loss={float(loss(p, i)):.5f} failures:{'ok' if frac <= loss(p, i) else 'FAIL'} "
                f"nu={float(nu):.6f} low:{low} up:{up} 4i<=p:{inr} cappedlegal={D['capped']} "
                f"| mut_den_p^i:{m_den} mut_capignored:{m_nocap} mut_w1capped:{m_w1}{m_w1_up}")
        if do_direct and kind == 0 and n <= 30000:
            ill, nud = direct(p, R, kind, i)
            line += f" direct:{'same' if (ill == D['illegal'] and nud / n == nu) else 'DIFF'}"
        out.append(line)
    pl = ' '.join(f"l={l}:par={v['parents']},max={v['maxbad']}/{4*l+3}" for l, v in sorted(per_l.items()))
    out.append(f"  parents p={p} R={R} v{kind} imax={imax}: families={par['families']} legal={par['legal_par']} "
               f"diffoff_all={par['diffoff_all']} diffoff_legal={par['diffoff_legal']} overlap={par['overlap']} "
               f"attain4l+3={par['attain']} over4l+2(mutant fails if >0)={par['over4l2']} maxexcess={par['maxexcess']} "
               f"prefix_bad={par['prefix_bad']} offset_moves={par['offset_moves']} slope_bad={par['slope_bad']} "
               f"inj_bad={par['inj_bad']} diag_bad={par['diag_bad']} crt_bad={par['crt_bad']} "
               f"consist_bad={par['consist_bad']} eg={par['attain_eg']}")
    out.append(f"  per-l {pl}; first lower fail i={first_low_fail}, first upper fail i={first_up_fail}")
    return dep, par


def main(which):
    out = []
    if which == 'table':
        for R in (1, 2, 3):
            for kind in (0, 1):
                tot = dict(families=0, legal_par=0, diffoff_all=0, diffoff_legal=0, overlap=0, attain=0, capped=0,
                           pairs=0, last=0, capped4=0)
                for p in PRIMES:
                    d = first_depth(p)
                    dep, par = report_run(p, R, kind, d, out)
                    for k in ('families', 'legal_par', 'diffoff_all', 'diffoff_legal', 'overlap', 'attain'):
                        tot[k] += par[k]
                    tot['capped'] += sum(dep[i]['capped'] for i in dep)
                    tot['capped4'] += sum(dep[i]['capped'] for i in dep if 4 * i <= p)
                    tot['pairs'] += sum(dep[i]['nodes'] for i in dep)
                    tot['last'] += dep[d]['nodes']
                out.append(f"TABLE R={R} v{kind}: {tot}")
    elif which == 'deep':
        cases = [(5, R, 8) for R in (1, 2, 3, 4, 6, 7, 12)] + [(7, R, 7) for R in (1, 2, 3, 4, 5, 10)] + \
                [(11, R, 5) for R in (1, 2, 3, 12)] + [(13, R, 5) for R in (1, 2, 3, 4)] + \
                [(17, R, 5) for R in (1, 2)] + [(19, 1, 5), (23, 1, 4), (29, 1, 4)]
        for p, R, imax in cases:
            report_run(p, R, 0, imax, out, do_direct=True)
        for p, R, imax in [(5, 1, 7), (5, 2, 7), (7, 1, 6), (7, 3, 6), (11, 2, 5)]:
            report_run(p, R, 1, imax, out, do_direct=False)
    elif which == 'first':
        for p in [q for q in range(5, 200) if all(q % k for k in range(2, q))]:
            bad = 0
            m1 = 0
            nR = 0
            for R in range(1, 41):
                if R % p == 0:
                    continue
                for kind in (0, 1):
                    nR += 1
                    v = inv_rep(p, R, 1, kind)
                    L = letters_of(p, R, 1, *words(p, R, 1, v, 2))
                    ok = legal(L) and L[0] % p == 4 % p and L[1] % p == 8 % p and L[0] % R == 0 and L[1] % R == 0
                    bad += not ok
                    L1 = letters_of(p, R, 1, *words(p, R, 1, v, 1))
                    m1 += not legal(L1)
            out.append(f"first pair p={p}: cases={nR} not(legal, =4,8 mod p, bin 0)={bad}; root 1 mutant illegal in {m1}/{nR}")
        for p in (2, 3):
            out.append(f"p={p} (outside p>3): slopes 4,12,8 mod p = {4 % p},{12 % p},{8 % p}")
    elif which == 'spot':
        for (p, R, i, y) in [(17, 1, 2, 138), (7, 1, 2, 23)]:
            v = inv_rep(p, R, i, 0)
            L = letters_of(p, R, i, *words(p, R, i, v, y))
            out.append(f"spot p={p} R={R} i={i} y={y}: letters={L} legal={legal(L)} capped={capped(p, R, L)} weight={weight(p, R, L)}")
            vk = inv_rep(p, R, i + 1, 0)
            fails = [t for t in range(p) if not legal(letters_of(p, R, i + 1, *words(p, R, i + 1, vk, y + p ** i * t)))]
            out.append(f"   failing lifts t: {fails} (count {len(fails)}, 4l+3={4 * i + 3})")
    elif which == 'outside':
        # the end statements' conclusion at reachable sizes (hypotheses NOT met: log p tiny); information only
        for p, R, smax in [(5, 8, 5), (7, 8, 7), (5, 16, 7), (11, 8, 5), (13, 8, 5)]:
            dep, par, _ = run_tree(p, R, 0, smax)
            row = []
            for s in range(1, smax + 1):
                if 8 * s > p * R:
                    break
                nu = dep[s]['nu'] / dep[s]['nodes']
                row.append(f"s={s}:{float(nu):.4f}{'' if nu >= F(5, 8) else '<5/8'}")
            out.append(f"outside p={p} R={R}: " + ' '.join(row))
    print('\n'.join(out))


if __name__ == '__main__':
    main(sys.argv[1])
