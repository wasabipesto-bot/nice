#!/usr/bin/env python3
"""PR 232, referee B. Adjacent draws rebuilt from the recorded definitions (O §2, §3.4), exact rationals.

Own code. Three constructions of each measure on shared paths, per lower root y:
  RF  refresh form (O §3.4): the two upper words uniform in their classes mod R^l, independent, the
      falling-factorial weight of O §2 applied to the prefix through t pairs (t = l: the full weight).
  KD  killed draw letter by letter (O §3.4 text): bin of the next digit by divisibility, uniform among
      the remaining nonzero letters of that bin, deleted, killed when the bin count is already floor(p/2).
  LN  literal transcription of the Lean definitions paid/draw/charge/odds/mass (words of width m from
      rep at depth r+m with inverse c, shift by b^k R^(m-k) a mod b^m, split r, k).
Modes: ident | table | mutants | loss <p> <R> <j> <n> <a0>.   Python standard library only.
"""
import sys
from fractions import Fraction as Fr

LIMIT = 6_000_000          # largest number of enumerated leaves allowed for one case (checked first)


def inv(a, mod):
    return pow(a % mod, -1, mod) if mod > 1 else 0


def digs(v, b, n):
    out = []
    for _ in range(n):
        out.append(v % b)
        v //= b
    return out


def inter(s, c):
    out = []
    for a, d in zip(s, c):
        out += [a, d]
    return out


def V(p, R, a, e, y, cinv=None):
    """O §2: R^a (R^-a y^e mod p^a); cinv overrides the inverse (mutant)."""
    pa = p ** a
    ci = inv(R ** a, pa) if cinv is None else cinv
    return R ** a * ((ci * pow(y, e, pa)) % pa)


def root_path(p, R, a, y, cinv=None):
    b = p * R
    return inter(digs(V(p, R, a, 2, y, cinv), b, a), digs(V(p, R, a, 3, y, cinv), b, a))


def weight(p, R, path):
    """O §2: zero on a zero letter, a repeat or a bin count above floor(p/2); else prod p^k/(m_c)_k."""
    cap = p // 2
    seen, cnt = set(), {}
    for x in path:
        if x == 0 or x in seen:
            return Fr(0)
        seen.add(x)
        cnt[x % R] = cnt.get(x % R, 0) + 1
    w = Fr(1)
    for c, k in cnt.items():
        if k > cap:
            return Fr(0)
        m = p - (1 if c == 0 else 0)
        for t in range(k):
            w *= Fr(p, m - t)
    return w


def counts(path, R):
    cnt = [0] * R
    for x in path:
        cnt[x % R] += 1
    return cnt


# ---------------------------------------------------------------- RF: refresh form
def class_words(p, R, j, l, Vj):
    """Upper l-digit words w with Vj + b^j w = 0 mod R^(j+l) (O §3.4)."""
    b, Rl = p * R, R ** l
    assert Vj % (R ** j) == 0
    v0 = Vj // R ** j
    C = (-v0 * inv(p ** j, Rl)) % Rl if Rl > 1 else 0
    ws = [C + Rl * t for t in range(p ** l)]
    for w in ws:
        assert w < b ** l and (Vj + b ** j * w) % (R ** (j + l)) == 0
    return ws


def rf_measure(p, R, j, l, y, t, stale_weight=False, lowV=None):
    """Measure on paths of 2(j+t) letters: classes for depth j+l, weight on the 2(j+t)-letter prefix.
    stale_weight=True (mutant M1): weight on all 2(j+l) letters, path truncated to 2(j+t)."""
    b = p * R
    assert p ** (2 * l) <= LIMIT
    V2, V3 = (V(p, R, j, 2, y), V(p, R, j, 3, y)) if lowV is None else lowV
    lower = inter(digs(V2, b, j), digs(V3, b, j))
    D2 = [digs(w, b, l) for w in class_words(p, R, j, l, V2)]
    D3 = [digs(w, b, l) for w in class_words(p, R, j, l, V3)]
    cnt = {}
    for d2 in D2:
        for d3 in D3:
            full = tuple(lower + inter(d2, d3))
            key = full if stale_weight else full[:2 * (j + t)]
            cnt[key] = cnt.get(key, 0) + 1
    meas = {}
    norm = Fr(1, p ** (2 * l))
    for key, c in cnt.items():
        w = weight(p, R, list(key))
        if w:
            k2 = key[:2 * (j + t)]
            meas[k2] = meas.get(k2, 0) + c * norm * w
    return meas


def check_lifts(p, R, j, l, y):
    """Every depth-(j+l) lift of y: lower j digits = V_j, upper word in the class."""
    b, i = p * R, j + l
    for e in (2, 3):
        Vj = V(p, R, j, e, y)
        ws = set(class_words(p, R, j, l, Vj))
        for u in range(p ** l):
            Vi = V(p, R, i, e, y + p ** j * u)
            assert Vi % b ** j == Vj and Vi // b ** j in ws


# ---------------------------------------------------------------- KD: killed draw letter by letter
def bin_letters(p, R, ue, pos):
    b = p * R
    cands = [d for d in range(b) if (ue + b ** pos * d) % R ** (pos + 1) == 0]
    assert len(cands) == p and len({d % R for d in cands}) == 1
    return cands


def kd_measure(p, R, j, y, t, stale_cube=False):
    """Killed, unnormalised draw of t pairs from the depth-j root, times M_j."""
    b, cap = p * R, p // 2
    lower = root_path(p, R, j, y)
    Mj = weight(p, R, lower)
    out = {}
    if Mj == 0:
        return out

    def rec(path, u2, u3, pos, mass, steps):
        if steps == t:
            k = tuple(path)
            out[k] = out.get(k, 0) + mass
            return
        cs = bin_letters(p, R, u2, pos)
        if counts(path, R)[cs[0] % R] >= cap:
            return
        rem = [d for d in cs if d != 0 and d not in path]
        cc = bin_letters(p, R, u3, pos)
        for d in rem:
            hist = path if stale_cube else path + [d]     # mutant: cap test without the new square
            if counts(hist, R)[cc[0] % R] >= cap:
                continue
            rem3 = [e for e in cc if e != 0 and e not in path and e != d]
            for e in rem3:
                rec(path + [d, e], u2 + b ** pos * d, u3 + b ** pos * e, pos + 1,
                    mass * Fr(1, len(rem)) * Fr(1, len(rem3)), steps + 1)

    rec(lower, V(p, R, j, 2, y), V(p, R, j, 3, y), j, Mj, 0)
    return out


def last_pair_rule(p, R, j, path, y, cube_sees_square=True):
    """O §3.4 cap rule for the next pair after `path` (2(j+n) letters): True if it can be accepted."""
    cap, b = p // 2, p * R
    pos = len(path) // 2
    u2 = sum(path[2 * a] * b ** a for a in range(pos))
    u3 = sum(path[2 * a + 1] * b ** a for a in range(pos))
    s = bin_letters(p, R, u2, pos)[0] % R
    t = bin_letters(p, R, u3, pos)[0] % R
    cnt = counts(path, R)
    return cnt[s] < cap and cnt[t] + (1 if (s == t and cube_sees_square) else 0) < cap


# ---------------------------------------------------------------- LN: literal Lean transcription
def ln_paid(p, R, r, m, k, c, y, n, keylen):
    """Lumen.Adjacent.paid p R r m k c y n as a measure on the first keylen path letters."""
    b, i, cap = p * R, r + m, p // 2
    assert p ** (2 * n) <= LIMIT
    rep = [R ** i * ((c * y ** e) % p ** i) for e in (2, 3)]
    x = inter(digs(rep[0] % b ** r, b, r), digs(rep[1] % b ** r, b, r))
    w0 = ((rep[0] // b ** r) % b ** m, (rep[1] // b ** r) % b ** m)

    def path(w):
        return x + inter(digs(w[0], b, m), digs(w[1], b, m))

    def avail(cl):
        return p - 1 if cl == 0 else p

    def used(d, L, cl):
        return sum(1 for a in range(L) if d[a] % R == cl)

    def wC46(mm, q):
        if q > cap:
            return Fr(0)
        out = Fr(1)
        for t in range(q):
            out *= Fr(p, mm - t)
        return out

    def mass(d, L):
        for a in range(L):
            if d[a] == 0 or d[a] in d[:a]:
                return Fr(0)
        out = Fr(1)
        for cl in range(R):
            out *= wC46(avail(cl), used(d, L, cl))
        return out

    def odds(d, L, xl):
        if xl == 0 or xl in d[:L]:
            return Fr(0)
        u = used(d, L, xl % R)
        return Fr(p, avail(xl % R) - u) if u < cap else Fr(0)

    out = {}

    def draw(steps, kk, w, acc):
        if steps == 0:
            key = tuple(path(w)[:keylen])
            out[key] = out.get(key, 0) + acc
            return
        for a in range(p):
            for bb in range(p):
                v = ((w[0] + b ** kk * R ** (m - kk) * a) % b ** m,
                     (w[1] + b ** kk * R ** (m - kk) * bb) % b ** m)
                d = path(v)
                ch = odds(d, 2 * r + 2 * kk, digs(v[0], b, m)[kk]) * \
                    odds(d, 2 * r + 2 * kk + 1, digs(v[1], b, m)[kk])
                if ch:
                    draw(steps - 1, kk + 1, v, acc * ch / (p * p))

    M = mass(path(w0), 2 * r + 2 * k)
    if M:
        draw(n, k, w0, M)
    return out


def same(a, b):
    keys = set(a) | set(b)
    return sum(1 for q in keys if a.get(q, 0) != b.get(q, 0))


def tot(meas):
    return sum(meas.values(), Fr(0))


# ---------------------------------------------------------------- modes
def ident(sel):
    cases = []
    for p, Rs in ((5, (4, 6, 2, 3, 7)), (7, (4, 6, 5, 2))):
        if p != sel:
            continue
        for R in Rs:
            for j in (1, 2):
                for n in (0, 1, 2):
                    if p == 7 and (n == 2 and j == 2):
                        continue
                    cases.append((p, R, j, n))
    if sel == 0:
        cases += [(13, 4, 1, 1), (23, 6, 1, 0), (11, 1, 1, 1), (9, 2, 1, 1), (13, 1, 2, 1)]
    print("case p R j n | roots | RF-long-stop vs RF-short | KD-short vs RF-short | LN splits tested, "
          "LN diffs | Z<0 | Z>Mj | Z!=exit | slack&Z>0 | slack roots with Mj>0 | Z>0 roots | partial")
    grand = [0] * 9
    for (p, R, j, n) in cases:
        from math import gcd
        if gcd(p, R) != 1:
            continue
        q, i = j + n, j + n + 1
        roots = range(p ** j)                      # every lower root, any a0 (including p | y)
        d1 = d2 = d3 = neg = big = ex = sl = slpos = zpos = part = 0
        posr = posp = 0
        lnsplits = 0
        for y in roots:
            if p ** (j + 1) <= 400:
                check_lifts(p, R, j, n + 1, y)
            S = rf_measure(p, R, j, n, y, n)
            Lst = rf_measure(p, R, j, n + 1, y, n)
            Lfull = rf_measure(p, R, j, n + 1, y, n + 1)
            d1 += same(Lst, S)
            posr += tot(S) > 0
            posp += sum(1 for v in S.values() if v > 0)
            d2 += same(kd_measure(p, R, j, y, n), S)
            d2 += same(kd_measure(p, R, j, y, n + 1), Lfull)
            Z = tot(S) - tot(Lfull)
            Mj = weight(p, R, root_path(p, R, j, y))
            exitm = sum((v for pth, v in Lst.items() if not last_pair_rule(p, R, j, list(pth), y)), Fr(0))
            neg += Z < 0
            big += Z > Mj
            ex += Z != exitm
            cnt = counts(root_path(p, R, j, y), R)
            slack = all(cnt[s] + 2 * (n + 1) <= p // 2 for s in range(R))
            sl += slack and Z != 0
            slpos += slack and Mj > 0
            zpos += Z > 0
            part += Z > 0 and tot(Lfull) > 0
        # literal Lean over all splits, on integer roots y in [0, p^(j+1)) (cost-limited)
        ys = range(max(1, min(p ** (j + 1), 60, 400000 // p ** (2 * (n + 1)))))
        cache = {}
        lndiff = 0
        for m in range(n + 1, j + n + 2):          # long width, k = m-n-1 in [0, j]
            for mp in range(n, j + n + 1):         # short width, k' = m'-n in [0, j]
                k, kp = m - n - 1, mp - n
                r, rp = j - k, j - kp
                c, cp = inv(R ** i, p ** i), inv(R ** q, p ** q)
                for y in ys:
                    A = ln_paid(p, R, r, m, k, c, y, n, 2 * q)
                    B = ln_paid(p, R, rp, mp, kp, cp, y, n, 2 * q)
                    lndiff += same(A, B)
                    yy = y % p ** j
                    if yy not in cache:
                        Sy = rf_measure(p, R, j, n, yy, n)
                        cache[yy] = (Sy, tot(Sy) - tot(rf_measure(p, R, j, n + 1, yy, n + 1)))
                    lndiff += same(A, cache[yy][0])      # y >= p^j included: same lower root as y mod p^j
                    # amount difference = Z of my RF construction
                    Afull = ln_paid(p, R, r, m, k, c, y, n + 1, 2 * i)
                    Zl = tot(B) - tot(Afull)
                    lndiff += Zl != cache[yy][1]
                lnsplits += 1
        row = (d1, d2, lnsplits, lndiff, neg, big, ex, sl, slpos, zpos, part)
        print("case", p, R, j, n, "|", len(roots), "|", *row, "| LN roots per split", len(ys),
              "| roots with positive short mass", posr, "positive shared paths", posp, flush=True)
        for a, v in enumerate((d1, d2, lndiff, neg, big, ex, sl)):
            grand[a] += v
    print("TOTAL differences (RF long/short, KD/RF, LN, Z<0, Z>Mj, Z!=exit, slack&Z>0):", grand[:7])


def table():
    rows = [(5, 4, 2, 1, 2, 2), (5, 4, 2, 1, 3, 2), (5, 6, 2, 1, 4, 1), (7, 4, 2, 1, 2, 1),
            (5, 3, 1, 0, 1, 0), (23, 6, 1, 0, 1, 0), (13, 4, 1, 1, 2, 2), (5, 6, 1, 2, 3, 2)]
    a0 = 2
    print("(p,R,j,n,m,m') | roots with loss | partial loss | positive roots with slack | mean loss | "
          "mean loss via Lean-literal splits")
    for (p, R, j, n, m, mp) in rows:
        q, i = j + n, j + n + 1
        hs = range(p ** (j - 1))
        loss = part = slp = 0
        tz, tzl = Fr(0), Fr(0)
        k, kp = m - n - 1, mp - n
        r, rp = j - k, j - kp
        c, cp = inv(R ** i, p ** i), inv(R ** q, p ** q)
        for h in hs:
            y = a0 + p * h
            S = rf_measure(p, R, j, n, y, n)
            Lf = rf_measure(p, R, j, n + 1, y, n + 1)
            Z = tot(S) - tot(Lf)
            Mj = weight(p, R, root_path(p, R, j, y))
            cnt = counts(root_path(p, R, j, y), R)
            loss += Z > 0
            part += Z > 0 and tot(Lf) > 0
            slp += Mj > 0 and all(cnt[s] + 2 * (n + 1) <= p // 2 for s in range(R))
            tz += Z
            tzl += tot(ln_paid(p, R, rp, mp, kp, cp, y, n, 2 * q)) - tot(ln_paid(p, R, r, m, k, c, y, n + 1, 2 * i))
        N = len(hs)
        print((p, R, j, n, m, mp), "|", loss, "|", part, "|", slp, "|", tz / N, "|", tzl / N)


def mutants():
    a0 = 2
    # M1: last pair's survival imposed before comparing (long weighted on all 2i letters, truncated)
    for (p, R, j, n) in ((5, 4, 2, 1), (5, 6, 2, 1), (7, 4, 2, 1), (5, 4, 1, 0)):
        dif, mean = 0, Fr(0)
        for h in range(p ** (j - 1)):
            y = a0 + p * h
            S = rf_measure(p, R, j, n, y, n)
            L1 = rf_measure(p, R, j, n + 1, y, n, stale_weight=True)
            dif += same(S, L1)
            mean += tot(S) - tot(L1)
        print("M1 last-pair survival imposed", (p, R, j, n), "paths differ", dif,
              "mean mass difference", mean / p ** (j - 1))
    # M2: cube tested against the count without the new square, when bins coincide
    for (p, R, j, n) in ((5, 4, 2, 1), (5, 2, 2, 1), (7, 4, 2, 1), (5, 3, 1, 0), (5, 6, 2, 1), (7, 2, 2, 1)):
        bad = 0
        for y in range(p ** j):
            S = rf_measure(p, R, j, n, y, n)
            Lst = rf_measure(p, R, j, n + 1, y, n)
            Lf = rf_measure(p, R, j, n + 1, y, n + 1)
            Z = tot(S) - tot(Lf)
            exm = sum((v for pth, v in Lst.items()
                       if not last_pair_rule(p, R, j, list(pth), y, cube_sees_square=False)), Fr(0))
            bad += exm != Z
        kdst = sum(same(kd_measure(p, R, j, y, n + 1, stale_cube=True), rf_measure(p, R, j, n + 1, y, n + 1))
                   for y in range(p ** j))
        print("M2 cube without new square", (p, R, j, n), "roots where exit(mutant) != Z:", bad,
              "| stale-cube killed draw vs RF, paths differ:", kdst)
    # M3: slack with n in place of n+1
    for (p, R, j, n) in ((11, 1, 1, 1), (13, 1, 2, 1), (7, 2, 1, 0), (13, 2, 2, 1), (9, 1, 1, 0), (5, 4, 1, 0)):
        from math import gcd
        if gcd(p, R) != 1:
            continue
        hits = 0
        for y in range(p ** j):
            cnt = counts(root_path(p, R, j, y), R)
            sl = all(cnt[s] + 2 * n <= p // 2 for s in range(R))
            Z = tot(rf_measure(p, R, j, n, y, n)) - tot(rf_measure(p, R, j, n + 1, y, n + 1))
            hits += sl and Z > 0
        print("M3 slack with n", (p, R, j, n), "roots with mutant slack and Z>0:", hits)
    # M6: short root with the long inverse: depth-q words R^q (c y^e mod p^q), c the inverse of R^i mod p^i
    for (p, R, j, n) in ((5, 4, 2, 1), (5, 6, 1, 1), (7, 4, 1, 1), (5, 2, 2, 0), (5, 3, 1, 1)):
        i, q, b = j + n + 1, j + n, p * R
        c = inv(R ** i, p ** i)
        dif = 0
        for y in range(p ** j):
            S = rf_measure(p, R, j, n, y, n)
            Vm = [R ** q * ((c * pow(y, e, p ** q)) % p ** q) % b ** j for e in (2, 3)]
            Smut = rf_measure(p, R, j, n, y, n, lowV=tuple(Vm))
            dif += same(S, Smut)
        print("M6 short root with long inverse", (p, R, j, n), "paths differ:", dif)


def kd_mass(p, R, j, y, t):
    """Total mass of the killed draw of t pairs (mass only), times M_j."""
    b, cap = p * R, p // 2
    lower = root_path(p, R, j, y)
    Mj = weight(p, R, lower)
    if Mj == 0:
        return Fr(0)

    def rec(path, cnt, u2, u3, pos, steps):
        if steps == t:
            return Fr(1)
        cs = bin_letters(p, R, u2, pos)
        s = cs[0] % R
        if cnt[s] >= cap:
            return Fr(0)
        rem = [d for d in cs if d != 0 and d not in path]
        cc = bin_letters(p, R, u3, pos)
        tb = cc[0] % R
        tot_ = Fr(0)
        for d in rem:
            cnt[s] += 1
            if cnt[tb] < cap:
                rem3 = [e for e in cc if e != 0 and e not in path and e != d]
                sub = Fr(0)
                for e in rem3:
                    cnt[tb] += 1
                    sub += rec(path + [d, e], cnt, u2 + b ** pos * d, u3 + b ** pos * e, pos + 1, steps + 1)
                    cnt[tb] -= 1
                tot_ += sub / len(rem3)
            cnt[s] -= 1
        return tot_ / len(rem)

    return Mj * rec(lower, counts(lower, R), V(p, R, j, 2, y), V(p, R, j, 3, y), j, 0)


def nu(p, R, a, a0):
    """nu_a 1 of O §2: E over y = a0 + p h, h < p^(a-1), of the weight of the 2a-letter path."""
    N = p ** (a - 1)
    assert N <= 8_000_000
    return sum((weight(p, R, root_path(p, R, a, a0 + p * h)) for h in range(N)), Fr(0)) / N


def loss(p, R, j, n, a0):
    q, i, B = j + n, j + n + 1, p * R
    lam = 1 - Fr(2 * j, B)
    lam_mut = 1 - Fr(j, B)
    assert lam >= Fr(3, 4) and 20 * (n + 1) <= p, "hypotheses of loss not met"
    N = p ** (j - 1)
    assert N * p ** (2 * (n + 1)) <= 40 * LIMIT
    E = Emut0 = Emutl = Fr(0)
    ps = pl = Fr(0)
    nbad = zpos = zpos_bad = 0
    lam_only = 0
    for h in range(N):
        y = a0 + p * h
        lower = root_path(p, R, j, y)
        Mj = weight(p, R, lower)
        cnt = counts(lower, R)
        frac = [Fr((p - (1 if s == 0 else 0)) - cnt[s], p) for s in range(R)]      # |S_j ∩ bin_s| / p
        frac_mut = [Fr((p - (1 if s == 0 else 0)) - cnt[s], p - (1 if s == 0 else 0)) for s in range(R)]
        bad = any(lam - f >= Fr(1, 10) for f in frac)
        bad0 = any(lam - f >= Fr(1, 10) for f in frac_mut)
        badl = any(lam_mut - f >= Fr(1, 10) for f in frac)
        if badl and Mj > 0 and all(abs(lam - f) < Fr(1, 10) for f in frac):
            lam_only += 1          # mutant-bad, yet every recorded bin test has |delta| < 1/10
        E += Mj if bad else 0
        Emut0 += Mj if bad0 else 0
        Emutl += Mj if badl else 0
        a = kd_mass(p, R, j, y, n)
        c = kd_mass(p, R, j, y, n + 1)
        ps += a
        pl += c
        nbad += bad and Mj > 0
        zpos += a > c
        zpos_bad += a > c and bad
    E, Emut0, Emutl, ps, pl = E / N, Emut0 / N, Emutl / N, ps / N, pl / N
    nq, ni = nu(p, R, q, a0), nu(p, R, i, a0)
    eq, ei = abs(nq - ps), abs(ni - pl)
    z = ps - pl
    print("loss case p R j n a0 =", p, R, j, n, a0, "| lambda_j =", lam, "| 20(n+1) <= p:", 20 * (n + 1) <= p)
    print("  E_j =", E, "=", float(E), "| bad retained roots", nbad, "of", N)
    print("  projected short =", float(ps), " long =", float(pl), " z =", z, "=", float(z))
    print("  roots with Z>0:", zpos, " of which bad:", zpos_bad)
    print("  loss: 0 <= z:", z >= 0, " z <= E_j:", z <= E)
    print("  nu_q 1 =", float(nq), " nu_(q+1) 1 =", float(ni), " e_q =", float(eq), " e_(q+1) =", float(ei))
    print("  observed_loss: nu_(q+1) >= nu_q - E - (e_q+e_(q+1)):", ni >= nq - E - (eq + ei),
          " slack in it:", float(ni - (nq - E - (eq + ei))))
    print("  mutant H_0 over p-1: E =", float(Emut0), " differs:", Emut0 != E, " loss still holds:", z <= Emut0)
    print("  mutant lambda = 1-j/B: E =", float(Emutl), " differs:", Emutl != E,
          " retained roots mutant-bad with all recorded bin |delta| < 1/10:", lam_only)


if __name__ == "__main__":
    mode = sys.argv[1]
    if mode == "ident":
        ident(int(sys.argv[2]))
    elif mode == "table":
        table()
    elif mode == "mutants":
        mutants()
    elif mode == "loss":
        loss(*map(int, sys.argv[2:7]))
