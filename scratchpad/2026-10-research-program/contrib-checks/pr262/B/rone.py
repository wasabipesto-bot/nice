#!/usr/bin/env python3
"""Referee B, pull request 262: bound_T evaluated at points that satisfy EVERY hypothesis of
`Conditions` (R = 1, n = 1 or 2, small p), with the actual family (bins at deadlines 0..s, the
two word ranges, extras that are `Ready` with M = 4, b^40 slots in all, the rest vacant).

At R = 1 the bin and word values depend only on |S|, so the continued draw is enumerated exactly
with the letters that no extra uses lumped together ('other'). Exact Fractions for all
coefficients; the exponentials are evaluated in floating point only for the final ratio, whose
room is at least three orders of magnitude.

Usage: rone.py p n s jmax t1,t2,...
"""
import sys, math
from fractions import Fraction as F

CAP_STATES = 10**6  # size limit on draw states per root


def coeff(n, M):
    cost = n*n + 5*n*n + (2*n + 1)
    avoid = (8*(F(3, 2)**(2*(n+1)) - 1)*(2*(n+1)) + (4 + cost))*F(4, 3)**(2*n+1)
    rateK = 3*n*(avoid + 1) + 4*n*n*(3**(2*(n+1)) + (n+1))
    coarse = (2 + 4*3**(2*(n+1)))*n
    return max(rateK, 10*coarse) + (4*n+1)*(2*n*(M+1))*coarse


def digits_of(N, b, L):
    return [(N // b**q) % b for q in range(L)]


def main():
    p, n, s, jmax = map(int, sys.argv[1:5])
    ts = [F(x) for x in sys.argv[5].split(',')]
    R, b, M = 1, p, 4
    P = 2*n*(M+1)
    # Conditions, field by field
    assert 1 <= n and 20*(2*(n+1)) <= 3*p and M >= 4
    for t in ts:
        assert (n+1)*abs(t)*P <= p and abs(t) + t*t <= p, "Small fails"
    w4 = F(M, p)
    # extras: (atoms [(weight, tuple)], weighted, deadlines)
    extras = [([(w4, (1,)), (w4, (2,)), (w4, (3,))], True, (s,)),
              ([(w4, (4,)), (w4, (5,))], False, (s,)),
              ([(w4, (2,)), (w4, (6,))], True, (1,))]
    if len(sys.argv) > 6 and sys.argv[6] == 'fine':
        del extras[1]  # drop the ordinary-centred extra so that D < 1/10 can occur
    if n >= 2:
        extras.append(([(w4, (1, 4)), (w4, (2, 5)), (w4, (6, 3))], True, (2, s)))
    special = sorted({x for ats, _, _ in extras for _, tup in ats for x in tup})
    # Ready: charge per coordinate and letter <= M/p, arity <= n, distinct, aligned (checked per i below)
    for ats, wtd, dl in extras:
        assert len(dl) <= n and sum(w for w, _ in ats) <= 1
        for q in range(len(dl)):
            for y in range(b):
                assert sum(w for w, tup in ats if tup[q] == y) <= w4
        for w, tup in ats:
            assert len(set(tup)) == len(tup)
    nslots = R*(s+1) + R**n + R**(n+1) + b**40
    vacant = b**40 - len(extras)
    K = coeff(n, M)
    lam = lambda l: 1 - F(2*l, b)
    print(f"# rone p={p} n={n} s={s} slots={nslots} extras={len(extras)} coeff(n,4)={float(K):.6g} t={','.join(map(str, ts))}")

    def ff(x, k):
        out = 1
        for q in range(k):
            out *= (x - q)
        return out

    def devs(l, nfresh_at, used_special_at):
        """All non-vacant deviations at depth l. nfresh_at(l') = |S_l'|; used_special_at(l') = set."""
        out = []
        for t in range(s+1):  # one bin (R = 1)
            u = min(l, t)
            out.append(F(nfresh_at(u), p) - lam(u))
        for _ in range(R**n + R**(n+1)):  # the word classes coincide at R = 1
            out.append(F(ff(nfresh_at(l), n), p**n) - lam(l)**n)
        for ats, wtd, dl in extras:
            val = F(0)
            for w, tup in ats:
                if all(x not in used_special_at(min(l, dl[q])) for q, x in enumerate(tup)):
                    val += w
            if wtd:
                cen = sum(w for w, _ in ats)
                for q in range(len(dl)):
                    cen *= lam(min(l, dl[q]))
            else:
                cen = lam(l)**len(dl)
            out.append(val - cen)
        return out

    for j in range(jmax + 1):
        i = j + n
        if not (8*j <= p and i < s):
            print(f"j={j}: outside Conditions (8j<=b, i<s), skipped")
            continue
        for ats, wtd, dl in extras:
            assert wtd or all(i < d for d in dl)  # aligned at i
        cnt = p**(j-1) if j >= 1 else 1
        T = {}
        rhs = {}
        rhs_nopad = {}
        worst = {t: 0.0 for t in ts}
        nroots = npos = nfine = 0
        for a in range(cnt):
            y = 2 + p*a
            nroots += 1
            sq = digits_of((y**2) % p**j, b, j) if j else []
            cu = digits_of((y**3) % p**j, b, j) if j else []
            d = [z for pr in zip(sq, cu) for z in pr]
            if 0 in d or len(set(d)) < len(d) or len(d) > p // 2:
                continue  # mass zero (one bin at R = 1: cap floor(p/2) on the count)
            npos += 1
            Mw = F(1)
            for q in range(len(d)):
                Mw *= F(p, p - 1 - q)
            prefix_sp = [set(x for x in d[:2*l] if x in special) for l in range(j+1)]
            F0 = p - 1 - 2*j
            dj = devs(j, lambda l: p - 1 - 2*l, lambda l: prefix_sp[min(l, j)])
            D = max([abs(x) for x in dj] + [F(0)])
            nfine += (D < F(1, 10))
            for x in dj:
                for sg in (1, -1):
                    key = sg*x
                    a0, a1 = rhs.get(key, (0, 0)); rhs[key] = (a0 + Mw/cnt, a1 + Mw*D/cnt)
                    a0, a1 = rhs_nopad.get(key, (0, 0)); rhs_nopad[key] = (a0 + Mw/cnt, a1 + Mw*D/cnt)
            a0_, a1_ = rhs.get(F(0), (0, 0)); rhs[F(0)] = (a0_ + 2*vacant*Mw/cnt, a1_ + 2*vacant*Mw*D/cnt)
            # lumped draw of 2(n+1) letters; state: sequence of special letters or None (other)
            fresh_sp = [x for x in special if x not in d]
            states = [((), F(1))]
            for step in range(2*(n+1)):
                new = []
                for seq, pr in states:
                    usedsp = [x for x in seq if x is not None]
                    nf = F0 - len(seq)
                    if nf <= 0:
                        continue  # no fresh letter: mass lost
                    for x in fresh_sp:
                        if x not in usedsp:
                            new.append((seq + (x,), pr / nf))
                    others = nf - (len(fresh_sp) - len(usedsp))
                    if others > 0:
                        new.append((seq + (None,), pr * others / nf))
                states = new
                assert len(states) <= CAP_STATES
            per = [dict() for _ in range(2*len(dj))]
            for seq, pr in states:
                if 2*i > p // 2:
                    continue  # J = 0 (cap of the single bin after the first n pairs)
                full_sp = list(d) + list(seq)
                def used_sp(l):
                    return set(x for x in full_sp[:2*l] if x is not None and x in special)
                nf = lambda l: p - 1 - 2*l
                di = devs(i, nf, used_sp)
                di1 = devs(i+1, nf, used_sp)
                for z in range(len(dj)):
                    for k, sg in enumerate((1, -1)):
                        dd = per[2*z + k]
                        dd[sg*di1[z]] = dd.get(sg*di1[z], 0) + Mw*pr
                        dd[sg*di[z]] = dd.get(sg*di[z], 0) - Mw*pr
            for z in range(len(dj)):
                for k, sg in enumerate((1, -1)):
                    for v, c in per[2*z + k].items():
                        T[v] = T.get(v, 0) + c/cnt
                    for t in ts:
                        val = sum(float(c)*math.exp(float(v)*float(t)) for v, c in per[2*z + k].items())
                        den = float(Mw)*math.exp(sg*float(dj[z])*float(t))*(1 + abs(float(t))*float(D))/b
                        if val > 0:
                            worst[t] = max(worst[t], val/den)
        for t in ts:
            tf = float(t)
            Tv = sum(float(c)*math.exp(float(v)*tf) for v, c in T.items())
            Rv = sum((float(c0) + float(c1)*abs(tf))*math.exp(float(v)*tf) for v, (c0, c1) in rhs.items())
            Rn = sum((float(c0) + float(c1)*abs(tf))*math.exp(float(v)*tf) for v, (c0, c1) in rhs_nopad.items())
            ok = Tv <= float(K)/b*Rv
            print(f"j={j} i={i} roots={nroots} positive={npos} t={t}: T={Tv:.6e} (C/b)nu[(1+|t|D)V]={float(K)/b*Rv:.6e} "
                  f"holds={ok} D<1/10 at {nfine} positive roots  K'=T*b/nu={Tv*b/Rv:.3e}  K' without padding={Tv*b/Rn:.3e}  per-slot K' max={worst[t]:.3e}  coeff={float(K):.3e}")
        sys.stdout.flush()


main()
