#!/usr/bin/env python3
# Referee's sampled test of the per-node and per-group statements of W3/P1T-MIDDLE.md at primes q inside the
# range of Theorem 1 (where the full tree cannot be enumerated): random descents in the tree of b = 2q.
# Every digit is computed directly from x^2 mod b^(i+1), x^3 mod b^(i+1) with Python integers.
# At each node of a descent: Lemma 3' (t and t+q give the same digit pair), parities of the new digits,
# Lemma P (a), Claim 1 of Lemma P' (if d >= 2 and d >= 2*depth), Lemma 2 (unit nodes), (1.1);
# at each class-1 node of depth >= 5: Lemma A (same letters for R + u b^i/4; digit pairs (c + A n, c' + 3A^2 n);
# sum of children = 4 #{x: x, psi(x) not in U, psi(x) != x}) and Lemma S (sum_u L >= 8i; >= 8i+4 at a good level;
# <= 16i+8 for d >= 2).
# usage: samp.py Q DESCENTS MAXDEPTH [seed]
import random
import sys


def order(lam, q):
    d, x = 1, lam % q
    while x != 1:
        x = x * lam % q
        d += 1
    return d


def kids(R, i, U, b):
    M = b ** (i + 1)
    B = b ** i
    out = []
    for t in range(b):
        x = R + t * B
        sq = x * x % M
        cu = sq * x % M
        d2, d3 = sq // B, cu // B
        out.append((d2, d3, (d2 not in U) and (d3 not in U) and d2 != d3))
    return out


def main():
    q = int(sys.argv[1])
    nd = int(sys.argv[2])
    maxd = int(sys.argv[3])
    seed = int(sys.argv[4]) if len(sys.argv) > 4 else 20261224
    rng = random.Random(seed)
    b = 2 * q
    st = dict(nodes=0, even=0, unit=0, v3p=0, vpar=0, vPa=0, inrange=0, vcl1=0, exc=0, exceq=0, vunit=0, v11=0,
              groups=0, vlet=0, vdig=0, vform=0, vS=0, good=0, vSb=0, vSc=0, eq8i=0, eq8i_good=0, dead=0)
    for _ in range(nd):
        # depth 1
        while True:
            r0 = rng.randrange(b)
            if r0 % q not in (0, 1):
                break
        R = r0
        U = {r0 * r0 % b, r0 ** 3 % b}
        assert len(U) == 2
        even = r0 % 2 == 0
        d = order(3 * (r0 // 2) % q, q) if even else 0
        want_class1 = rng.random() < 0.7
        for i in range(1, maxd + 1):
            ks = kids(R, i, U, b)
            ch = sum(1 for k in ks if k[2])
            st['nodes'] += 1
            B = b ** i
            if not even:
                st['unit'] += 1
                if b - ch < 2 * i:
                    st['vunit'] += 1
            else:
                st['even'] += 1
                e = sum(1 for x in U if x % 2 == 0)
                o = 2 * i - e
                f0, f1 = q - e, q - o
                P2, P3 = ks[0][0] & 1, ks[0][1] & 1
                if any(ks[t][:2] != ks[t + q][:2] for t in range(q)):
                    st['v3p'] += 1
                if any((k[0] & 1) != P2 or (k[1] & 1) != P3 for k in ks):
                    st['vpar'] += 1
                if ch > 2 * (f1 if P2 else f0) or ch > 2 * (f1 if P3 else f0):
                    st['vPa'] += 1
                if P2 == P3 and d >= 2 and d >= 2 * i:
                    st['inrange'] += 1
                    if P2 == 1 and o == 1:
                        st['exc'] += 1
                        if ch == 2 * f1:
                            st['exceq'] += 1
                        if ch > 2 * f1:
                            st['vcl1'] += 1
                    elif ch > 2 * ((f1 if P2 else f0) - 1):
                        st['vcl1'] += 1
                # (1.1)
                v2 = (R & -R).bit_length() - 1 if R else i
                m = min(v2, i)
                for t in range(b):
                    if ks[t][2]:
                        x = R + t * B
                        mc = min((x & -x).bit_length() - 1, i + 1)
                        if m < i:
                            bad = mc != m
                        else:
                            a = (R >> i) & 1
                            bad = mc != (i + 1 if (t & 1) == a else i)
                        if bad:
                            st['v11'] += 1
                if m == 1 and i >= 5:
                    st['groups'] += 1
                    J = B // 4
                    c, cp = ks[0][0], ks[0][1]
                    A = R // 2
                    tot = 0
                    for u in range(4):
                        Ru = (R + u * J) % B
                        if Ru * Ru % B != R * R % B or Ru ** 3 % B != R ** 3 % B:
                            st['vlet'] += 1
                        # children of the representative R + uJ (not reduced), as in the lemma
                        Rr = R + u * J
                        Mm = b ** (i + 1)
                        for t in range(b):
                            x = Rr + t * B
                            sq = x * x % Mm
                            cu = sq * x % Mm
                            d2, d3 = sq // B, cu // B
                            n = u + 4 * t
                            if d2 != (c + A * n) % b or d3 != (cp + 3 * A * A * n) % b:
                                st['vdig'] += 1
                            if d2 not in U and d3 not in U and d2 != d3:
                                tot += 1
                    cnt = 0
                    for x in range(b):
                        psi = (cp + 3 * A * (x - c)) % b
                        if x not in U and psi not in U and psi != x:
                            cnt += 1
                    if tot != 4 * cnt:
                        st['vform'] += 1
                    L = 4 * b - tot
                    if L < 8 * i:
                        st['vS'] += 1
                    isgood = d >= 2 and (2 * i) % d != 0 and (2 * i - 2) % d != 0
                    if L == 8 * i:
                        st['eq8i'] += 1
                        if isgood:
                            st['eq8i_good'] += 1
                    if isgood:
                        st['good'] += 1
                        if L < 8 * i + 4:
                            st['vSb'] += 1
                    if d >= 2 and L > 16 * i + 8:
                        st['vSc'] += 1
            alive = [t for t in range(b) if ks[t][2]]
            if i == 1 and even and want_class1:
                # children of class 1 at depth 2: t of the parity opposite to a = R/2
                a = (R >> 1) & 1
                alive = [t for t in alive if (t & 1) != a] or alive
            if not alive or i == maxd:
                if not alive:
                    st['dead'] += 1
                break
            t = rng.choice(alive)
            U = U | {ks[t][0], ks[t][1]}
            R = R + t * B
    print('q %d b %d descents %d maxdepth %d seed %d: %s' % (q, b, nd, maxd, seed, ' '.join('%s=%d' % kv for kv in st.items())))
    viol = sum(st[k] for k in ('v3p', 'vpar', 'vPa', 'vcl1', 'vunit', 'v11', 'vlet', 'vdig', 'vform', 'vS', 'vSb', 'vSc', 'eq8i_good'))
    print('   violations in total: %d' % viol)


if __name__ == '__main__':
    main()
