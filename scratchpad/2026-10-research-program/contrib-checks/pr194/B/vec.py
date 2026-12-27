"""Referee B, PR 194: tests of sections 3 to 6 on real floors and on synthetic data satisfying (3) or (7).

Part 1 (real floors): bases b <= BMAX; column sets Y (multiples of b/T, progressions, random); X = every fibre of
size >= 3 of the simultaneous digit vector (all x in [b, b^2)). For each (X, Y): the vectors (j, E_z) of (2) from the
least k per residue; checks (2) exactly (congruence and g|E| < T), zero coordinates t^2 | 3j, the three-row
determinant: T^3 | det and |det| < 6T^3/g (mutants: T^4 | det; |det| < T^3), the class data of (3) (exact
division by d, gcd(a, q) = 1, multiplicity <= g d gcd(6, q)), rank-2 classes: n <= 3 d W for every independent pair
and n L_q <= 48 q; large rank-1 classes: generators on one line, existence of r in (7).
Part 2 (synthetic, the hypotheses of (3) only): for small T, g, q, Z: all vectors (a, U) with 0 < a < gq,
gcd(a, q) = 1, U_z the residue of 3az^2 + 6arTz mod Tq with g|U_z| <= q (some r); every plane spanned by two of them
with all valid vectors in it: n L <= 48 q (mutant 12 q).
Part 3 (synthetic (7) and (9)): T, Q | T, h coprime to Q, r: V_z = centred residue of 3h(z + rT)^2 mod TQ;
l = #nonzero, W = max |V_z|; D chosen as in section 6; check l <= 2 W C(D) (mutant: rho(2) = 2, rho odd = 1).
"""
import itertools
import math
import random
import sys
from fractions import Fraction as Fr

rnd = random.Random(194)
STAT = {}


def bump(k, v=1):
    STAT[k] = STAT.get(k, 0) + v


def digit(x, y, b):
    return ((x * b + y) ** 3 // b ** 3) % b


def det3(r1, r2, r3):
    a, b_, c = r1
    d, e, f = r2
    g, h, i = r3
    return a * (e * i - f * h) - b_ * (d * i - f * g) + c * (d * h - e * g)


def rank(vecs):
    # rank over Q by fraction-free elimination
    M = [list(v) for v in vecs]
    rk = 0
    cols = len(M[0]) if M else 0
    for c in range(cols):
        piv = None
        for i in range(rk, len(M)):
            if M[i][c] != 0:
                piv = i
                break
        if piv is None:
            continue
        M[rk], M[piv] = M[piv], M[rk]
        for i in range(len(M)):
            if i != rk and M[i][c] != 0:
                f1, f2 = M[rk][c], M[i][c]
                M[i] = [f1 * x - f2 * y for x, y in zip(M[i], M[rk])]
        rk += 1
        if rk == len(M):
            break
    return rk


def centred(v, M):
    v %= M
    return v - M if 2 * v > M else v


def class_checks(vecs, T, g, Z, n, tag):
    """vecs: list of (r, j, E tuple). Checks section 3 grouping and sections 4, 5."""
    classes = {}
    for (r, j, E) in vecs:
        d = math.gcd(j, T)
        q = T // d
        if any(e % d for e in E):
            bump('FAIL exact division')
            continue
        a = j // d
        U = tuple(e // d for e in E)
        if math.gcd(a, q) != 1:
            bump('FAIL gcd(a,q)')
        for z, u in zip(Z, U):
            if (u - 3 * a * z * z - 6 * a * r * T * z) % (T * q):
                bump('FAIL (3) congruence')
            if g * abs(u) > q:
                bump('FAIL (3) size')
        classes.setdefault(q, {}).setdefault((a, U), []).append(r)
    large_gens = []
    for q, vs in classes.items():
        d = T // q
        for key, rs in vs.items():
            bump('normalized vectors')
            if len(rs) > g * d * math.gcd(6, q):
                bump('FAIL multiplicity')
            if len(rs) > g * d:
                bump('mutant multiplicity g d violated')
        keys = list(vs)
        L = len(keys)
        rk = rank([(a,) + U for (a, U) in keys])
        if rk == 2:
            bump('rank-2 classes')
            # pairwise n <= 3 d W
            for (k1, k2) in itertools.combinations(keys[:40], 2):
                a1, U1 = k1
                a2, U2 = k2
                w = [(a1 * u2 - a2 * u1) for u1, u2 in zip(U1, U2)]
                if any(x % T for x in w):
                    bump('FAIL w integral')
                    continue
                W = max(abs(x) // T for x in w)
                if W == 0:
                    continue
                bump('rank-2 pairs')
                if n > 3 * d * W:
                    bump('FAIL n<=3dW')
            if n * L > 48 * q:
                bump('FAIL nL<=48q')
            if n * L > 12 * q:
                bump('mutant nL<=12q violated')
            bump('rank-2 max nL/q x1000', 0)
            STAT['rank-2 max nL/q'] = max(STAT.get('rank-2 max nL/q', 0), n * L / q)
        elif rk == 1:
            bump('rank-1 classes')
            if L > 2 * q / math.sqrt(T):
                bump('large rank-1 classes')
                # generator: gcd of first coordinates
                a0, U0 = min(keys)
                h = 0
                for (a, U) in keys:
                    h = math.gcd(h, a)
                V = tuple(u * h // a0 for u in U0)
                if any((u * h) % a0 for u in U0):
                    bump('FAIL generator integral')
                large_gens.append((q, h, V, [vs[k][0] for k in keys][0], keys))
        else:
            bump('rank>=3 classes')
    # single line across large classes
    for (q1, h1, V1, _, _), (q2, h2, V2, _, _) in itertools.combinations(large_gens, 2):
        bump('large pairs')
        if any(h1 * v2 - h2 * v1 for v1, v2 in zip(V1, V2)):
            bump('FAIL single line')
    if large_gens:
        # (7): common generator of the union, Q, existence of r
        allv = [(a,) + U for (_, _, _, _, keys) in large_gens for (a, U) in keys]
        h = 0
        for v in allv:
            h = math.gcd(h, v[0])
        a0 = allv[0][0]
        V = tuple(x * h // a0 for x in allv[0][1:])
        Q = 1
        for (q, _, _, _, _) in large_gens:
            Q = Q * q // math.gcd(Q, q)
        ok = any(all((v - 3 * h * (z + r * T) ** 2) % (T * Q) == 0 for z, v in zip(Z, V)) for r in range(Q))
        bump('(7) instances')
        if not ok:
            bump('FAIL (7)')


def part1(BMAX):
    for b in range(6, BMAX + 1):
        divs = [t for t in range(2, b + 1) if b % t == 0]
        fams = []
        for T in divs:
            fams.append([j * (b // T) for j in range(T)][:12])
        for g0 in (1, 2, 3, 5):
            for a0 in (0, 1):
                fams.append(sorted(set((a0 + g0 * j) % b for j in range(min(b, 8)))))
        for _ in range(4):
            fams.append(sorted(rnd.sample(range(b), min(b, rnd.randrange(2, 6)))))
        digs = {}
        for Y in fams:
            if len(Y) < 2:
                continue
            for y in Y:
                if y not in digs:
                    digs[y] = [digit(x, y, b) for x in range(b, b * b)]
            groups = {}
            for i in range(b * b - b):
                groups.setdefault(tuple(digs[y][i] for y in Y), []).append(b + i)
            T = 1
            for y in Y:
                t = b // math.gcd(b, y)
                T = T * t // math.gcd(T, t)
            g = b // T
            Z = [y // g for y in Y]
            n = len(Y)
            for X in groups.values():
                if len(X) < 3:
                    continue
                bump('rectangles')
                first = {}
                vecs = []
                for x in X:
                    r, k = x % b, x // b
                    if r not in first:
                        first[r] = k
                        continue
                    j = k - first[r]
                    x0 = r + b * first[r]
                    E = []
                    for z, y in zip(Z, Y):
                        # exact increment times T^2: T^2 (P(x) - P(x0)) with P = (x + z/T)^3 / b, reduced to (-1/b, 1/b)
                        num = (x * T + z) ** 3 - (x0 * T + z) ** 3  # = T^3 b (P(x)-P(x0))
                        den = T * b  # increment * T^2 = num / (T b)
                        # increment mod 1 centred: num/(T^3 b) mod 1
                        M = T ** 3 * b
                        c = centred(num, M)
                        if c % (T * b):
                            bump('FAIL integrality of T^2-scaled error')
                        e = c // (T * b)
                        E.append(e)
                        bump('error coordinates')
                        if (e - 3 * j * z * z - 6 * j * r * T * z) % (T * T):
                            bump('FAIL (2) congruence')
                        if not g * abs(e) < T:
                            bump('FAIL (2) size')
                        if e == 0:
                            tt = b // math.gcd(b, y)
                            if (3 * j) % (tt * tt):
                                bump('FAIL zero coordinate t^2|3j')
                    vecs.append((r, j, tuple(E)))
                # determinants
                if len(vecs) >= 3 and n >= 2:
                    for _ in range(30):
                        rows = rnd.sample(vecs, 3)
                        c1, c2 = rnd.sample(range(n), 2)
                        dt = det3(*[(v[1], v[2][c1], v[2][c2]) for v in rows])
                        bump('determinants')
                        if dt:
                            bump('nonzero determinants')
                        if dt % T ** 3:
                            bump('FAIL T^3 | det')
                        if not abs(dt) * g < 6 * T ** 3:
                            bump('FAIL |det| < 6T^3/g')
                        if dt % T ** 4:
                            bump('mutant T^4|det violated')
                        if dt and not abs(dt) < T ** 3:
                            bump('mutant |det|<T^3 violated')
                if vecs:
                    class_checks(vecs, T, g, Z, n, b)


def part2():
    for (T, g) in [(12, 1), (30, 1), (60, 1), (36, 1), (24, 2), (60, 2), (84, 1), (120, 1), (210, 1)]:
        b = g * T
        for d in [x for x in range(1, T + 1) if T % x == 0]:
            q = T // d
            if q < 2:
                continue
            for Zs in range(3):
                if Zs == 0:
                    if T > 60:
                        continue
                    Z = list(range(T))
                elif Zs == 1:
                    Z = sorted(rnd.sample(range(T), min(T, 6)))
                else:
                    Z = [1] + [z for z in range(0, T, max(1, T // 5))]
                    Z = sorted(set(Z))
                if math.gcd(T, math.gcd(*Z) if len(Z) > 1 else Z[0]) != 1:
                    continue
                n = len(Z)
                valid = set()
                for a in range(1, g * q):
                    if math.gcd(a, q) != 1:
                        continue
                    for r in range(q):
                        U = tuple(centred(3 * a * z * z + 6 * a * r * T * z, T * q) for z in Z)
                        if all(g * abs(u) <= q for u in U):
                            valid.add((a,) + U)
                valid = list(valid)
                bump('synthetic valid vectors', len(valid))
                seen = set()
                for v1, v2 in itertools.combinations(valid[:60], 2):
                    if rank([v1, v2]) < 2:
                        continue
                    plane = [v for v in valid[:400] if rank([v1, v2, v]) == 2]
                    key = tuple(sorted(plane))
                    if key in seen:
                        continue
                    seen.add(key)
                    L = len(plane)
                    bump('synthetic planes')
                    if n * L > 48 * q:
                        bump('FAIL synthetic nL<=48q')
                        print('FAIL synthetic', T, g, q, Z, L)
                    if n * L > 12 * q:
                        bump('mutant synthetic nL<=12q violated')
                    STAT['synthetic max nL/q'] = max(STAT.get('synthetic max nL/q', 0), n * L / q)


def C_of(D):
    c = Fr(1)
    x = D
    p = 2
    while x > 1:
        if x % p == 0:
            e = 0
            while x % p == 0:
                x //= p
                e += 1
            rho = 4 if p == 2 else 2
            c *= rho * sum(Fr(1, p ** i) for i in range(e // 2 + 1))
        p += 1
    return c


def C_mut(D):
    c = Fr(1)
    x = D
    p = 2
    while x > 1:
        if x % p == 0:
            e = 0
            while x % p == 0:
                x //= p
                e += 1
            rho = 2 if p == 2 else 1
            c *= rho * sum(Fr(1, p ** i) for i in range(e // 2 + 1))
        p += 1
    return c


def factor(x):
    f = {}
    p = 2
    while x > 1:
        while x % p == 0:
            f[p] = f.get(p, 0) + 1
            x //= p
        p += 1
    return f


def part3():
    Ts = [2 * 3 * 5 * 7, 2 ** 4 * 3 ** 3 * 5, 2 ** 6, 3 ** 5, 5 ** 3, 2 ** 3 * 3 ** 2 * 5 * 7, 2 * 3 * 5 * 7 * 11, 4 * 9 * 25,
          7 ** 3, 2 ** 2 * 3 * 5 * 7 * 11, 360, 720, 1260]
    for T in Ts:
        fT = factor(T)
        divs = [x for x in range(1, T + 1) if T % x == 0]
        for Q in divs:
            for h in [1, 2, 3, 5, 6, 7, 9, 10, 12]:
                if math.gcd(h, Q) != 1:
                    continue
                G = math.gcd(3 * h, T)
                S = T // G
                N = S * Q
                fN = factor(N)
                fQ = factor(Q)
                full = sorted([p for p in fT if fQ.get(p, 0) == fT[p]], key=lambda p: p ** fT[p])
                remove = full[:len(full) // 2]
                Dd = N
                for p in remove:
                    Dd //= p ** fN.get(p, 0)
                if Dd < S:
                    bump('FAIL D>=S')
                for r in range(0, min(Q, 7)):
                    V = [centred(3 * h * (z + r * T) ** 2, T * Q) for z in range(T)]
                    for Zsel in range(2):
                        if Zsel == 0:
                            Z = range(T)
                        else:
                            Z = rnd.sample(range(T), max(2, T // 7))
                        l = sum(1 for z in Z if V[z] != 0)
                        W = max(abs(V[z]) for z in Z)
                        if W == 0:
                            continue
                        bump('(9) instances')
                        if l > 2 * W * C_of(Dd):
                            bump('FAIL (9)')
                            print('FAIL (9)', T, Q, h, r, l, W)
                        if l > 2 * W * C_mut(Dd):
                            bump('mutant (9) rho halved violated')
                        A = 1
                        for p, j in fQ.items():
                            A *= 1 + j * math.gcd(6, p)
                        val = C_of(Dd) * A
                        STAT['max C(D)A(Q)/T^(1/3)'] = max(STAT.get('max C(D)A(Q)/T^(1/3)', 0), float(val) / T ** (1 / 3))


if __name__ == '__main__':
    BMAX = int(sys.argv[1])
    part1(BMAX)
    part2()
    part3()
    for k in sorted(STAT):
        print(k, STAT[k])
