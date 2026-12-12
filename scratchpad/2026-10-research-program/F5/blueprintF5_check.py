#!/usr/bin/env python3
"""BLUEPRINT-F5 checks (standard library only).

Run: nice -n 19 timeout 600 python3 -I blueprintF5_check.py > blueprintF5_check_out.txt

Every function mirrors a Lean definition of the scratch package `scratch-f5` (module and name in the comments),
and every check tests a restated lemma, on real integers where the sizes allow.  Tests are not proof steps.
Sections:
  S  site calculus (Sites): count formula with zero sites and inherited signs (F5-D1), digit lemmas, length,
     dominance, count_move (summation by parts, F5-D2), count_move_zero, count_recoef
  A  arithmetic (Arith): Lemma 2.1, perVec_const/zero/scale, lattice decomposition and bound, L0, hh (F5-D7),
     collision (Lemma 2.9) with winVec_int
  K  cosets (Cosets): Kset card/zero/disjoint/mul_b, lift_average, orbit identity, omg sums, uk bounds, symmetry
  D  design (Design): t0 shape, sums separation, Sid sum, Fid(t0), jac_lower, iota bound, IC exact for b >= 4096
     samples, the hand-proof constants of ic_of_large (F5-D4)
  G  strings (Strings): Lemma 4.1 as restated
  H  high part (HighPart): decoding, pattern separation, designed gap, near-code, lower copies, top, with the
     package's own w, G, T (F5-D7)
  E  expansion (Formal/Macro/Expansion): npoly at small b with all q = b offsets: support degrees, integrality,
     site list (S1)-(S4), macroSet below the top, count formula on the site list = V*Fcnt(x/V) + E at several
     chamber points (Lemma 7.2 with the package's Fcnt), cst/Lemma 4.3, upF_sq/upF_cu, sgnTop_sq, upF_lift
  L  lifts and solve (Lifts/Solve): sum_sq_indep, exists_small, liftOf_diff, the constants of solve_round
  M  main (Main): order of choices, class_big replacement of Lemma 8.1 (F5-D8), the K(b) inequality
"""
import sys, random, math, itertools, time
from fractions import Fraction as Fr
from math import comb, gcd

T0 = time.time()
RESULTS = []          # (section, name, passed, failed, note)

def record(sec, name, passed, failed, note=""):
    RESULTS.append((sec, name, passed, failed, note))
    flag = "PASS" if failed == 0 and passed > 0 else ("FAIL" if failed else "EMPTY")
    print(f"[{sec}] {flag:5s} {name}: {passed} ok, {failed} failed {note}", flush=True)

def digits(n, b):
    out = []
    while n > 0:
        n, r = divmod(n, b)
        out.append(r)
    return out

def nlen(n, b):
    return len(digits(n, b))

# ---------------------------------------------------------------- S: site calculus (Conj5/Sites.lean)

def gdig(b, D, f, neg):
    if f == 0:
        return b - 1 if neg else 0
    return b * f // D

def perVec(b, D, P, f, neg):
    v = [0] * b
    for r in range(P):
        v[gdig(b, D, pow(b, r, D) * f % D, neg)] += 1
    return v

def winDig(b, D, w, f, a, neg, i):
    X = b ** w * f + a
    Q = D * b ** i
    return (X // Q - (1 if (neg and X % Q == 0) else 0)) % b

def winVec(b, D, w, f, a, neg):
    v = [0] * b
    for i in range(w):
        v[winDig(b, D, w, f, a, neg, i)] += 1
    return v

class Sites:
    """pos: list of ints, num: list of ints (index k)."""
    def __init__(self, pos, num):
        self.pos, self.num = list(pos), list(num)
        self.n = len(pos)
    def val(self, b):
        return sum(a * b ** e for e, a in zip(self.pos, self.num))
    def negLe(self, b, k):
        return sum(self.num[l] * b ** self.pos[l] for l in range(self.n) if self.pos[l] <= self.pos[k]) < 0
    def negLt(self, b, k):
        return sum(self.num[l] * b ** self.pos[l] for l in range(self.n) if self.pos[l] < self.pos[k]) < 0
    def up(self, D, k):
        return sum(self.num[l] for l in range(self.n) if self.pos[l] > self.pos[k]) % D
    def upGe(self, D, k):
        return sum(self.num[l] for l in range(self.n) if self.pos[l] >= self.pos[k]) % D
    def nextPos(self, k):
        ab = [self.pos[l] for l in range(self.n) if self.pos[l] > self.pos[k]]
        return min(ab) if ab else self.pos[k]
    def gap(self, k):
        return self.nextPos(k) - self.pos[k]
    def top(self):
        return max(range(self.n), key=lambda k: self.pos[k])

def sites_ok(S, b, D, P, w):
    """Sites.Ok + TopOk; returns (ok, top, A)."""
    if b < 2 or D < 1 or gcd(D, b) != 1 or P < 1 or pow(b, P, D) != 1 % D or w % P:
        return (False, None, None)
    if len(set(S.pos)) != S.n or any(e % P for e in S.pos) or 0 not in S.pos:
        return (False, None, None)
    ps = sorted(S.pos)
    if any(ps[i] + w > ps[i + 1] for i in range(len(ps) - 1)):
        return (False, None, None)
    if any(2 * abs(a) >= b ** w for a in S.num):
        return (False, None, None)
    if S.val(b) % D:
        return (False, None, None)
    t = S.top()
    if S.num[t] % D or S.num[t] // D < 1 or S.negLt(b, t):
        return (False, None, None)
    return (True, t, S.num[t] // D)

def count_formula_rhs(S, b, D, P, w, t):
    rhs = [0] * b
    for k in range(S.n):
        if k != t:
            pv = perVec(b, D, P, S.up(D, k), S.negLe(b, k))
            mult = (S.gap(k) - w) // P
            for c in range(b):
                rhs[c] += mult * pv[c]
        wv = winVec(b, D, w, S.up(D, k), S.num[k], S.negLt(b, k))
        for c in range(b):
            rhs[c] += wv[c]
    return rhs

def mult_order(b, D):
    if D == 1:
        return 1
    x, k = b % D, 1
    while x != 1:
        x, k = x * b % D, k + 1
    return k

def random_sites(rng, b, D, P, w, r, zero_frac=0.3, signs="mixed"):
    """a random site list satisfying Ok/TopOk (zero numerators allowed)."""
    for _ in range(200):
        gaps = [w + P * rng.choice([0, 0, 1, 2, 5, 11]) for _ in range(r - 1)]
        pos = [0]
        for g in gaps:
            pos.append(pos[-1] + g)
        lim = (b ** w - 1) // 2
        num = []
        for k in range(r):
            if k < r - 1 and rng.random() < zero_frac:
                num.append(0)
                continue
            mode = rng.random()
            if mode < 0.3:
                a = D * rng.randint(-3, 3)          # integer coefficients (runs)
            elif mode < 0.4:
                a = rng.choice([1, -1, D - 1, -(D - 1)])
            else:
                a = rng.randint(-lim, lim)
            if signs == "pos":
                a = abs(a)
            num.append(a)
        A = rng.randint(1, max(1, min(b ** 3, lim // D)))
        num[-1] = D * A
        # make the highest non-zero below the top positive
        for k in range(r - 2, -1, -1):
            if num[k] != 0:
                num[k] = abs(num[k])
                break
        # divisibility: adjust the lowest site
        corr = (-sum(a * b ** e for e, a in zip(pos, num))) % D
        num[0] += corr
        if 2 * abs(num[0]) >= b ** w:
            num[0] -= D
        S = Sites(pos, num)
        ok, t, A2 = sites_ok(S, b, D, P, w)
        if ok and S.val(b) > 0:
            return S
    return None

def check_sites(rng):
    configs = []
    for b in (2, 3, 5, 6, 7, 8, 10, 12):
        for D in (1, 2, 3, 4, 5, 7, 9, 11, 12, 16, 25, 36, 49):
            if gcd(D, b) != 1:
                continue
            P = mult_order(b, D)
            if P > 60:
                continue
            configs.append((b, D, P))
    ok_cf = bad_cf = ok_len = bad_len = ok_dig = bad_dig = ok_dom = bad_dom = 0
    ok_mv = bad_mv = ok_mz = bad_mz = ok_rc = bad_rc = 0
    zero_sites = 0
    for (b, D, P) in configs:
        # w: a multiple of P with b^w > 2 * (something)
        w = P * max(1, math.ceil(math.log(4 * D + 4, b) / P) + rng.choice([0, 1]))
        for trial in range(6):
            r = rng.randint(2, 7)
            S = random_sites(rng, b, D, P, w, r)
            if S is None:
                continue
            ok, t, A = sites_ok(S, b, D, P, w)
            U = S.val(b) // D
            dg = digits(U, b)
            zero_sites += sum(1 for a in S.num if a == 0)
            cnt = [dg.count(c) for c in range(b)]
            lhs = cnt[:]
            lhs[0] += w - nlen(A, b)
            rhs = count_formula_rhs(S, b, D, P, w, t)
            if lhs == rhs: ok_cf += 1
            else: bad_cf += 1
            if len(dg) == S.pos[t] + nlen(A, b): ok_len += 1
            else: bad_len += 1
            # digit lemmas at every position
            for k in range(S.n):
                for i in range(S.pos[k], S.pos[k] + w):
                    d = (U // b ** i) % b
                    if d == winDig(b, D, w, S.up(D, k), S.num[k], S.negLt(b, k), i - S.pos[k]): ok_dig += 1
                    else: bad_dig += 1
                if k != t:
                    for i in range(S.pos[k] + w, S.nextPos(k)):
                        d = (U // b ** i) % b
                        e = gdig(b, D, pow(b, S.nextPos(k) - 1 - i, D) * S.up(D, k) % D, S.negLe(b, k))
                        if d == e: ok_dig += 1
                        else: bad_dig += 1
            # dominance (negLe_iff)
            for k in range(S.n):
                below = sorted([l for l in range(S.n) if S.pos[l] <= S.pos[k] and S.num[l] != 0],
                               key=lambda l: S.pos[l])
                dom = bool(below) and S.num[below[-1]] < 0
                if dom == S.negLe(b, k): ok_dom += 1
                else: bad_dom += 1
            # count_move: move sites up/down by multiples of P keeping order and separation; top fixed
            order = sorted(range(S.n), key=lambda k: S.pos[k])
            for mv in range(3):
                newpos = S.pos[:]
                # rebuild positions with random slack changes, bottom at 0, top fixed in index
                cur = 0
                for idx, k in enumerate(order):
                    if idx == 0:
                        newpos[k] = 0
                        continue
                    prevk = order[idx - 1]
                    g = S.pos[k] - S.pos[prevk]
                    g2 = max(w, g + P * rng.randint(-2, 3))
                    newpos[k] = newpos[prevk] + g2
                S2 = Sites(newpos, S.num)
                ok2, t2, A2 = sites_ok(S2, b, D, P, w)
                if not ok2 or t2 != t:
                    continue
                U2 = S2.val(b) // D
                dg2 = digits(U2, b)
                for c in range(b):
                    lhs = (dg2.count(c) - dg.count(c)) * P
                    rhs = 0
                    for k in range(S.n):
                        pb = perVec(b, D, P, S.upGe(D, k), S.negLt(b, k))[c]
                        pa = 0 if k == t else perVec(b, D, P, S.up(D, k), S.negLe(b, k))[c]
                        rhs += (S2.pos[k] - S.pos[k]) * (pb - pa)
                    if lhs == rhs: ok_mv += 1
                    else: bad_mv += 1
            # count_move_zero: move only sites satisfying the criterion (and keep order)
            crit = [k for k in range(S.n) if k != t and S.num[k] % D == 0 and S.negLt(b, k) == S.negLe(b, k)
                    and S.pos[k] != 0]
            if crit:
                newpos = S.pos[:]
                for k in crit:
                    lo = max([S.pos[l] for l in range(S.n) if S.pos[l] < S.pos[k]]) + w
                    hi = min([S.pos[l] for l in range(S.n) if S.pos[l] > S.pos[k]]) - w
                    if hi > lo:
                        newpos[k] = lo + P * rng.randint(0, (hi - lo) // P)
                S2 = Sites(newpos, S.num)
                ok2, t2, _ = sites_ok(S2, b, D, P, w)
                if ok2 and all((S.pos[k] < S.pos[l]) == (S2.pos[k] < S2.pos[l]) for k in range(S.n) for l in range(S.n)):
                    dg2 = digits(S2.val(b) // D, b)
                    if all(dg2.count(c) == dg.count(c) for c in range(b)): ok_mz += 1
                    else: bad_mz += 1
            # count_recoef: change a positive numerator by a multiple of D
            cand = [k for k in range(S.n) if k != t and S.num[k] > 0]
            if cand:
                k0 = rng.choice(cand)
                for _ in range(5):
                    new = S.num[k0] + D * rng.randint(-5, 5)
                    if new > 0 and 2 * new < b ** w:
                        num2 = S.num[:]
                        num2[k0] = new
                        S2 = Sites(S.pos, num2)
                        ok2, t2, _ = sites_ok(S2, b, D, P, w)
                        if not ok2:
                            continue
                        dg2 = digits(S2.val(b) // D, b)
                        w1 = winVec(b, D, w, S.up(D, k0), new, S.negLt(b, k0))
                        w0 = winVec(b, D, w, S.up(D, k0), S.num[k0], S.negLt(b, k0))
                        if all(dg2.count(c) - dg.count(c) == w1[c] - w0[c] for c in range(b)): ok_rc += 1
                        else: bad_rc += 1
                        break
    record("S", "count_formula (zero sites, inherited signs)", ok_cf, bad_cf, f"(zero sites used: {zero_sites})")
    record("S", "len_U", ok_len, bad_len)
    record("S", "digit_gap + digit_win (every position)", ok_dig, bad_dig)
    record("S", "negLe_iff (dominance)", ok_dom, bad_dom)
    record("S", "count_move (summation by parts)", ok_mv, bad_mv)
    record("S", "count_move_zero (local criterion)", ok_mz, bad_mz)
    record("S", "count_recoef", ok_rc, bad_rc)

# ---------------------------------------------------------------- A: arithmetic (Conj5/Arith.lean)

def dd(b):
    p = b - 1
    return p if p % 2 == 1 else 2 * p

def PP(b):
    return dd(b) ** 3

def twoP(b):
    return 2 * (b - 1) // dd(b)

def ups(b):
    return b // 2 if (b - 1) % 2 == 1 else 1

def dvec(b, c, x):
    if c + 1 < b:
        return (x == c + 1) - (x == c) - (x == 1) + (x == 0)
    return 2 * (x == 0) - (x == b - 1) - (x == 1) + (x == b - 5) - (x == b - 6)

def L0(b):
    p, d = b - 1, dd(b)
    mod = b * b
    inv = pow(d * d % mod, -1, mod)
    return d * d * (p * p * inv % mod)

def XX(b):
    return L0(b) ** 3

def ilog(b, n):           # Nat.log b n
    k = 0
    while b ** (k + 1) <= n:
        k += 1
    return k

def hh(b):
    return PP(b) * (ilog(b, 6 * XX(b)) + 1)

def aC(b, c):
    X = XX(b)
    return (c * b ** hh(b) + 6 * X - 1) // (6 * X)

def rC(b, c):
    return 6 * XX(b) * aC(b, c) - c * b ** hh(b)

def Kal(b, c):
    return (XX(b) + c) * b ** hh(b) + rC(b, c)

def Ksep(b, c):
    return XX(b) * b ** (hh(b) + 3 * PP(b)) + c * b ** hh(b) + rC(b, c)

_PW = {}
def _pw(b, k):
    if (b, k) not in _PW:
        _PW[(b, k)] = b ** (2 ** k)
    return _PW[(b, k)]

def _digits_pad(x, b, k):
    """exactly 2^k digits of x < b^(2^k)"""
    if k <= 6:
        ds = digits(x, b)
        return ds + [0] * (2 ** k - len(ds))
    hi, lo = divmod(x, _pw(b, k - 1))
    return _digits_pad(lo, b, k - 1) + _digits_pad(hi, b, k - 1)

def fast_digits(n, b):
    if n < b ** 64:
        return digits(n, b)
    k = 6
    while _pw(b, k + 1) <= n:
        k += 1
    hi, lo = divmod(n, _pw(b, k))
    return _digits_pad(lo, b, k) + fast_digits(hi, b)

def fast_digit_counts(n, b):
    ds = fast_digits(n, b)
    return [ds.count(c) for c in range(b)], len(ds)

def lam_decomp(b, v):
    p = b - 1
    S1 = sum(c * v[c] for c in range(b))
    assert S1 % p == 0
    ap = -S1 // p
    vp = [v[c] - ap * dvec(b, p, c) for c in range(b)]
    a = [0] * (p + 1)
    a[p] = ap
    for i in range(1, p):
        a[i] = sum(vp[c] for c in range(i + 1, b))
    return a

def check_arith(rng):
    ok = bad = 0
    for b in range(3, 300):
        if pow(b, PP(b), dd(b) ** 3) == 1 % dd(b) ** 3 and gcd(dd(b), b) == 1 and \
           (twoP(b) * ups(b)) % (b - 1) == 1 % (b - 1):
            ok += 1
        else:
            bad += 1
    record("A", "pow_PP_mod, dd_coprime, twoP_mul_ups (3 <= b < 300)", ok, bad)
    ok = bad = 0
    for b in range(7, 41):
        d, p = dd(b), b - 1
        for a in range(1, p):
            for P in (1, 2, 3, 5, 7):
                v = perVec(b, d * d, P, a * (d * d // p), rng.random() < 0.5)
                if v == [P if c == a else 0 for c in range(b)]: ok += 1
                else: bad += 1
        if b <= 12:
            v = perVec(b, d * d, PP(b), 1 * (d * d // p), False)
            if v == [PP(b) if c == 1 else 0 for c in range(b)]: ok += 1
            else: bad += 1
    record("A", "perVec_const (Lemma 2.2)", ok, bad)
    ok = bad = 0
    for _ in range(400):
        b = rng.randint(2, 16); D = rng.randint(1, 60)
        if gcd(b, D) != 1: continue
        P = rng.randint(1, 12); e = rng.randint(1, 5); f = rng.randrange(D); neg = rng.random() < 0.5
        if perVec(b, e * D, P, e * f, neg) == perVec(b, D, P, f, neg): ok += 1
        else: bad += 1
        z = perVec(b, D, P, 0, neg)
        if z == [P if c == (b - 1 if neg else 0) else 0 for c in range(b)]: ok += 1
        else: bad += 1
    record("A", "perVec_scale, perVec_zero", ok, bad)
    ok = bad = 0
    for b in range(7, 60):
        for c in range(1, b):
            v = [dvec(b, c, x) for x in range(b)]
            if sum(v) == 0 and sum(x * v[x] for x in range(b)) % (b - 1) == 0: ok += 1
            else: bad += 1
        for _ in range(30):
            M = rng.randint(1, 50)
            v = [rng.randint(-M, M) for _ in range(b)]
            s = sum(v); v[0] -= s
            r1 = sum(x * v[x] for x in range(b)) % (b - 1)
            # fix first moment with d_1-free change: add r to coordinate 0 and subtract from coordinate ... keep sum 0
            v[1] -= r1; v[0] += r1
            Mv = max(abs(t) for t in v)
            a = lam_decomp(b, v)
            rec = [sum(a[c] * dvec(b, c, x) for c in range(1, b)) for x in range(b)]
            if rec == v and all(abs(a[c]) <= b * (b + 1) * Mv for c in range(1, b)): ok += 1
            else: bad += 1
    record("A", "dvec_mem, lam_decomp with |a_c| <= b(b+1)max|v| (Lemma 2.7)", ok, bad)
    ok = bad = 0
    for b in range(7, 15):
        p, d = b - 1, dd(b)
        L = L0(b); X = XX(b); h = hh(b)
        c1 = L % (d * d) == 0 and L % (b * b) == (p * p) % (b * b) and 1 <= L <= d * d * b * b
        c2 = h % PP(b) == 0 and h >= 1 and 6 * X < b ** h
        c3 = all(0 <= rC(b, c) < 6 * X and 6 * X * aC(b, c) == c * b ** h + rC(b, c) for c in range(1, b))
        c4 = X % (b * b) == (1 + (b - 6) * b) % (b * b)
        if c1 and c2 and c3 and c4: ok += 1
        else: bad += 1
    record("A", "L0_props, hh_props (F5-D7), rC_lt, X = 1 + (b-6)b mod b^2", ok, bad)
    ok = bad = 0
    for _ in range(300):
        b = rng.randint(2, 12); D = rng.randint(1, 30); w = rng.randint(1, 12); K = rng.randrange(1, b ** w)
        wv = winVec(b, D, w, 0, D * K, False)
        ds = digits(K, b)
        ex = [ds.count(c) + ((w - len(ds)) if c == 0 else 0) for c in range(b)]
        if wv == ex: ok += 1
        else: bad += 1
    record("A", "winVec_int (Remark 1.5)", ok, bad)
    ok = bad = 0
    for b in (7, 8, 9, 10):
        for c in range(1, b):
            ca, la = fast_digit_counts(Kal(b, c), b)
            cs, ls = fast_digit_counts(Ksep(b, c), b)
            # winVec with w > len(Ksep): counts + zeros; difference = d_c
            diff = [(ca[x] + (ls - la if x == 0 else 0)) - cs[x] for x in range(b)]
            if diff == [dvec(b, c, x) for x in range(b)] and Kal(b, c) < Ksep(b, c): ok += 1
            else: bad += 1
    record("A", "collision (Lemma 2.9) on real integers with the package's h, b = 7..10", ok, bad)

# ---------------------------------------------------------------- K: cosets (Conj5/Cosets.lean)

def gg(b, k):
    return gcd(3 * k, dd(b) ** 2 // (b - 1))

def Kset(b, k, delta):
    d2 = dd(b) ** 2
    g = gg(b, k) * (b - 1)
    return [xi for xi in range(d2) if xi % g == (3 * k * delta) % g]

def omg(b, k, delta):
    K = Kset(b, k, delta)
    d2 = dd(b) ** 2
    v = [0] * b
    for xi in K:
        v[b * xi // d2] += 1
    return [Fr(t, len(K)) for t in v]

def uk_direct(b, k):
    p = b - 1
    acc = [Fr(0)] * b
    for delta in range(1, p):
        o = omg(b, k, delta)
        acc = [a + x for a, x in zip(acc, o)]
    return [a / (p - 1) for a in acc]

def uk_law(b, k):
    """Lemma 2.5: law of floor(b R'/U) for R' uniform on [0, U) minus multiples of p (O(b))"""
    p = b - 1
    U = dd(b) ** 2 // gg(b, k)
    tot = U - U // p
    out = []
    for c in range(b):
        lo = -((-c * U) // b)            # ceil(cU/b)
        hi = -((-(c + 1) * U) // b)      # ceil((c+1)U/b): R' in [lo, hi)
        n_all = hi - lo
        n_p = (hi - 1) // p - (lo - 1) // p if hi > 0 else 0
        out.append(Fr(n_all - n_p, tot))
    return out

def uu_law(b):
    u1, u2 = uk_law(b, 1), uk_law(b, 2)
    return [(2 * a + c) / 3 for a, c in zip(u1, u2)]

def check_cosets(rng):
    ok = bad = 0
    for b in range(7, 61):
        p, d = b - 1, dd(b)
        for k in (1, 2):
            g = gg(b, k)
            for delta in range(0, p):
                K = Kset(b, k, delta)
                c1 = len(K) * g * p == d * d
                c2 = (0 in K) == (delta % p == 0)
                c3 = all((b * xi) % (d * d) in set(K) for xi in K[:20])
                if c1 and c2 and c3: ok += 1
                else: bad += 1
            Ks = [set(Kset(b, k, de)) for de in range(1, p)]
            if all(Ks[i].isdisjoint(Ks[j]) for i in range(len(Ks)) for j in range(i + 1, min(len(Ks), i + 4))): ok += 1
            else: bad += 1
    record("K", "Kset_card, zero_mem_Kset, mul_b_mem_Kset, Kset_disjoint (7 <= b < 61)", ok, bad)
    ok = bad = 0
    for b in (7, 9, 10, 11, 13, 15, 16, 17):     # composite p (and two primes)
        p, d = b - 1, dd(b)
        for k in (1, 2):
            for delta in rng.sample(range(1, p), min(3, p - 1)):
                K = Kset(b, k, delta)
                o = omg(b, k, delta)
                for xi in rng.sample(K, min(2, len(K))):
                    acc = [0] * b
                    for D_ in range(4 * p):
                        v = perVec(b, d * d, PP(b), (xi + 3 * k * p * D_) % (d * d), rng.random() < 0.5)
                        acc = [a + x for a, x in zip(acc, v)]
                    if all(Fr(acc[c]) == 4 * p * PP(b) * o[c] for c in range(b)): ok += 1
                    else: bad += 1
    record("K", "lift_average (Lemma 2.4 (e), Delta in [0, 4p))", ok, bad)
    ok = bad = 0
    for b in (8, 12, 14, 18, 20):                  # p = 7, 11, 13, 17, 19 prime
        p, d = b - 1, dd(b)
        for k in (1, 2):
            for delta in range(1, p):
                o = omg(b, k, delta)
                a = (3 * k * delta) % p
                closed = [Fr(1, p) * (1 - (1 if c == p - a else 0)) for c in range(b)]
                K = Kset(b, k, delta)
                xi = rng.choice(K)
                v = perVec(b, d * d, PP(b), xi, False)
                if o == closed and all(Fr(v[c]) == PP(b) * o[c] for c in range(b)): ok += 1
                else: bad += 1
    record("K", "orbit_identity (Lemma 2.4 (f), p prime)", ok, bad)
    ok = bad = 0
    for b in range(7, 61):
        p = b - 1
        for k in (1, 2):
            o_ok = all(sum(omg(b, k, de)) == 1 for de in (1, max(1, p // 2)))
            ud = uk_direct(b, k)
            ul = uk_law(b, k)
            eta = Fr(6, (b - 1) * (b - 2))
            c1 = ud == ul
            c2 = all(abs(ud[c] - Fr(1, b)) <= eta for c in range(b))
            c3 = all(ud[c] == ud[b - 1 - c] for c in range(b))
            if o_ok and c1 and c2 and c3: ok += 1
            else: bad += 1
        u = uu_law(b)
        if sum(u) == 1 and u[0] == u[b - 1] and all(abs(u[c] - Fr(1, b)) <= Fr(6, (b - 1) * (b - 2)) for c in range(b)):
            ok += 1
        else:
            bad += 1
    record("K", "sum_omg, uk = law of Lemma 2.5, uk_close, uk_symm, uu_close/symm/sum (7 <= b < 61)", ok, bad)
    # the law formula at large b (used by the IC checks): bound and symmetry
    ok = bad = 0
    for b in (4096, 4097, 4099, 4100, 5000, 6143, 8192, 10007, 65536):
        u = uu_law(b)
        eta = Fr(6, (b - 1) * (b - 2))
        if sum(u) == 1 and u[0] == u[b - 1] and all(abs(u[c] - Fr(1, b)) <= eta for c in range(b)): ok += 1
        else: bad += 1
    record("K", "uu bound and symmetry at b >= 4096 (law formula)", ok, bad)

# ---------------------------------------------------------------- D: design (Conj5/Design.lean)

class Design:
    def __init__(self, b, u=None):
        self.b = b
        p = b - 1
        self.N1 = 5 * p // 4
        self.sig = Fr(3, 20) / (self.N1 + Fr(1, 4))
        self.eps0 = self.sig / Fr(4) ** (b + 2)
        self.rho = self.eps0 / 12
        self.u = u if u is not None else uu_law(b)
    def t0(self, j):
        return Fr(3, 20) + j * self.sig + self.eps0 * (4 ** j - 1)
    @property
    def z(self):
        return self.t0(self.b - 1)
    def wt(self, l):
        return (self.t0(l) - self.t0(l - 1)) / (self.z - Fr(3, 20))
    def Q(self):
        return Fr(5, self.b) - 3 * self.u[0]
    def Abar(self, c):
        return self.Q() if c == 0 else (Fr(5, self.b) - 3 * self.u[c]) / 2
    def Astar(self, c):
        a0 = self.Q() / (2 * (1 - Fr(3, 20)))
        return a0 if c == 0 else (1 - a0) / (self.b - 2)
    def Aprime(self, c, z=None):
        z = self.z if z is None else z
        return (self.Abar(c) - (1 + Fr(3, 20) - z) * self.Astar(c)) / (z - Fr(3, 20))
    def Al(self, l, c, z=None):
        return self.Aprime(c, z) + Fr(1, 20) * ((1 if c == l - 1 else 0) - self.wt(c + 1))
    def iota(self):
        return (1 + 3 / self.Astar(0)) / Fr(1, 20)
    def Sid(self, t, c):
        b = self.b
        if c == 0:
            return (1 - t[0]) * self.Astar(0)
        if c < b - 1:
            return (1 + t[0] - t[b - 1]) * self.Astar(c) + sum((t[l] - t[l - 1]) * self.Al(l, c) for l in range(1, b))
        return sum((t[l] - t[l - 1]) * self.Al(l, 0) for l in range(1, b)) + (2 * t[0] - t[b - 1]) * self.Astar(0)
    def IC(self):
        """IC(b); min over l of Al(l, c) is attained at l - 1 != c (O(p))"""
        b = self.b
        thr = Fr(1, 2 * (b - 2))
        worst = None
        for c in range(b - 1):
            a = self.Astar(c)
            al = self.Aprime(c) - Fr(1, 20) * self.wt(c + 1)
            m_ = min(a, al)
            worst = m_ if worst is None else min(worst, m_)
            if a < thr or al < thr:
                return False, worst / thr
        return True, worst / thr

def check_design(rng):
    ok = bad = 0
    for b in list(range(20, 64)) + [100, 216, 1000, 4096]:
        D = Design(b, u=[Fr(1, b)] * b)
        c1 = D.t0(b - 1) < 2 * D.t0(0)
        c2 = D.eps0 <= 1 - 3 * D.z
        c3 = all(D.t0(j) < D.t0(j + 1) for j in range(b - 1))
        c4 = all(D.wt(l) <= Fr(67, 64 * (b - 1)) for l in range(1, b))
        if c1 and c2 and c3 and c4: ok += 1
        else: bad += 1
    record("D", "t0_shape (Lemma 5.1 (a), (b) second part)", ok, bad)
    ok = bad = 0
    for b in range(20, 41):
        D = Design(b, u=[Fr(1, b)] * b)
        t = [D.t0(j) for j in range(b)]
        sums = {}
        for r in range(4):
            for S in itertools.combinations_with_replacement(range(b), r):
                sums[S] = sum((t[j] for j in S), Fr(0))
        vals = sorted(sums.values())
        mind = min(vals[i + 1] - vals[i] for i in range(len(vals) - 1))
        if mind >= D.eps0: ok += 1
        else: bad += 1
    record("D", "t0_sums_sep: multisets of <= 3 nominal offsets are eps0 apart (20 <= b <= 40, exhaustive)", ok, bad)
    ok = bad = 0
    for b in (20, 24, 26, 30, 32, 36):
        D = Design(b)
        t0v = [D.t0(j) for j in range(b)]
        F = [D.Sid(t0v, c) for c in range(b)]
        c1 = sum(F) == 1
        c2 = all(2 * F[c] + 3 * D.u[c] == Fr(5, b) for c in range(b))
        icb, _ = D.IC()
        good = c1 and c2
        if icb:
            io = D.iota()
            good = good and io <= 120 * (b - 1)
            for _ in range(15):
                tau = [Fr(rng.randint(-1000, 1000), 10 ** 7) for _ in range(b - 1)] + [Fr(0)]
                tt = [t0v[j] + tau[j] for j in range(b)]
                diff = sum(abs(D.Sid(tt, c) - F[c]) for c in range(b - 1))
                difall = sum(abs(D.Sid(tt, c) - F[c]) for c in range(b))
                good = good and all(abs(tau[j]) <= io * diff for j in range(b - 1))
                good = good and difall <= 3 * sum(abs(x) for x in tau)
        if good: ok += 1
        else: bad += 1
    record("D", "Sid_sum, Fid_t0, jac_lower (random tau, exact), Sid_lip, iota_pos (b with IC)", ok, bad)
    ok = bad = 0
    worst = None
    for b in (4096, 4097, 4098, 4099, 4100, 4111, 4352, 5000, 6144, 8192, 10007):
        D = Design(b)
        icb, ratio = D.IC()
        worst = ratio if worst is None else min(worst, ratio)
        if icb: ok += 1
        else: bad += 1
    record("D", "IC(b) exact at sampled b >= 4096", ok, bad, f"(smallest entry / threshold = {float(worst):.4f})")

def check_ic_hand():
    """the inequality chain of ic_of_large (BLUEPRINT-F5 F5-D4), checked at p = 4095 (worst) and larger p;
    each bound is of the form const - C/p, so p = 4095 is the worst case"""
    ok = bad = 0
    notes = []
    for p in (4095, 4096, 5000, 10 ** 4, 10 ** 6, 10 ** 12):
        b = p + 1
        eta = Fr(6, p * (p - 1))
        N1 = 5 * p // 4
        sig = Fr(3, 20) / (N1 + Fr(1, 4))
        s_lo, s_hi = Fr(12, 100) / (p + Fr(2, 10)), Fr(12, 100) / (p - Fr(4, 10))
        c1 = s_lo <= sig <= s_hi
        zt_lo, zt_hi = p * sig, p * sig + sig / 64          # z - t1
        c2 = Fr(1199, 10000) <= zt_lo and zt_hi <= Fr(1203, 10000)
        c3 = (1 + Fr(3, 256)) / p <= Fr(1012, 1000) / p      # wt bound
        Q_lo, Q_hi = Fr(2, b) - 3 * eta, Fr(2, b) + 3 * eta
        thr = Fr(1, 2 * (p - 1))
        c4 = Q_lo / Fr(17, 10) >= thr                        # (A*)_0
        c5 = (1 - Q_hi / Fr(17, 10)) / (p - 1) >= Fr(99, 100) / (p - 1)   # (A*)_c
        # A'_c >= 1/(p-1) - (2/((p+1)(p-1)) + 3/2 eta)/(z - t1) >= (1 - 93/p)/(p-1)
        Ap = Fr(1, p - 1) - (Fr(2, (p + 1) * (p - 1)) + Fr(3, 2) * eta) / Fr(1199, 10000)
        c6 = Ap >= (1 - Fr(93, p)) / (p - 1)
        c7 = (1 - Fr(93, p)) / (p - 1) - Fr(1, 20) * Fr(1012, 1000) / p >= thr
        kap = (Fr(55, 100) + Fr(27, 100) - Fr(24, 1000) / p) / (Fr(17, 10) * Fr(1203, 10000))
        c8 = kap >= 4 and 4 * Q_lo - Fr(1, 20) * Fr(1012, 1000) / p >= thr
        io = (1 + 3 * Fr(17, 10) / Q_lo) * 20
        c9 = io <= 120 * p
        cs = [c1, c2, c3, c4, c5, c6, c7, c8, c9]
        if all(cs): ok += 1
        else:
            bad += 1
            notes.append((p, cs))
        if p == 4095:
            notes.append(("margin (A_l)_c at p=4095", float(((1 - Fr(93, p)) / (p - 1) - Fr(1, 20) * Fr(1012, 1000) / p) / thr)))
    record("D", "ic_of_large hand chain (sigma, z - t1, wt, Q, (A*)_0, (A*)_c, A'_c, (A_l)_c, (A_l)_0, iota)", ok, bad, str(notes))

# ---------------------------------------------------------------- G: strings (Conj5/Strings.lean)

def strings_lemma41(p, M0, v):
    """the construction of PROOF Lemma 4.1"""
    lam = [(2 * (p - 1) * v[a] - 1) / Fr(p - 2) for a in range(p)]
    base = [math.floor(M0 * l) for l in lam]
    rest = M0 - sum(base)
    order = sorted(range(p), key=lambda a: -(M0 * lam[a] - base[a]))
    n = base[:]
    for a in order[:rest]:
        n[a] += 1
    s = []
    for a in range(p):
        W = []
        for r in range(p):
            if r != a:
                W += [a, r]
        s += W * n[a]
    return s

def check_strings(rng):
    ok = bad = 0
    for _ in range(150):
        p = rng.randint(3, 40)
        M0 = rng.randint(1, 30)
        lo = Fr(1, 2 * (p - 1))
        extra = [Fr(rng.randint(0, 100)) for _ in range(p)]
        tot = sum(extra)
        rem = 1 - p * lo
        v = [lo + (rem * e / tot if tot else rem / p) for e in extra]
        assert sum(v) == 1
        a = strings_lemma41(p, M0, v)
        m = 2 * (p - 1) * M0
        if len(a) != m:
            bad += 1; continue
        c1 = all(abs(Fr(a.count(r)) - m * v[r]) < p - 2 for r in range(p))
        hist = [0] * p
        for i in range(1, m):
            hist[(a[i - 1] + p - a[i]) % p] += 1
        dev = sum(abs(hist[d] - 2 * M0) for d in range(1, p)) + hist[0]
        c2 = dev <= 2 * p - 1
        if c1 and c2: ok += 1
        else: bad += 1
    record("G", "strings_exist (Lemma 4.1 as restated)", ok, bad)

# ---------------------------------------------------------------- H: high part (Conj5/HighPart.lean)

def ilog_fast(b, n):
    """Nat.log b n for huge n"""
    if n < b:
        return 0
    k = max(0, int((n.bit_length() - 1) / math.log2(b)) - 2)
    while b ** (k + 1) <= n:
        k += 1
    while b ** k > n:
        k -= 1
    return k

class HighParams:
    def __init__(self, b, m, Cs, Ds, Hc, jmax, ns):
        P, d, h = PP(b), dd(b), hh(b)
        self.P, self.h = P, h
        A0 = 4 + sum(abs(Cs[i]) + sum(abs(Ds[i][j]) for j in range(b)) for i in range(m)) + Hc
        Amax = b ** jmax + L0(b) * b ** h
        Acal = 8 * (1 + A0) ** 3 * Amax ** 3 * b ** (h + 3 * P)
        self.w = P * (ilog_fast(b, 2 * d ** 3 * Acal) + 1)
        self.Acal = Acal
        self.Z0 = self.w + 2 * h + 3 * P
        self.G = P * ((self.w + 4 * h + 3 * (self.Z0 * 4 ** ns) + 3 * P) // P + 1)
        self.T = self.G * 16 ** (3 * ns + 1)
        self.Theta = 3 * self.T + 2 * self.w
        self.ns = ns
    def Ec(self, nu, i):
        return 16 ** (3 * nu + i)
    def exps(self, eta):
        """label exponents in the order lo, hi, U, V, W per nu, then T"""
        out = []
        for nu in range(self.ns):
            s = self.G * (self.Ec(nu, 1) + self.Ec(nu, 2) + self.Ec(nu, 3))
            out += [s - self.Z0 * 4 ** nu, s + (self.P if eta[nu] else 0),
                    self.G * 3 * self.Ec(nu, 1), self.G * 3 * self.Ec(nu, 2), self.G * 3 * self.Ec(nu, 3) - self.h]
        out.append(self.T)
        return out

def label_patterns(nlab):
    pats = []
    for r in range(4):
        for S in itertools.combinations_with_replacement(range(nlab), r):
            v = [0] * nlab
            for i in S: v[i] += 1
            pats.append(tuple(v))
    return pats

def pat_code(H, L):
    ns = H.ns
    c = 0
    for nu in range(ns):
        lo, hi, U, V, W = L[5 * nu:5 * nu + 5]
        c += (lo + hi) * (H.Ec(nu, 1) + H.Ec(nu, 2) + H.Ec(nu, 3)) + U * 3 * H.Ec(nu, 1) + V * 3 * H.Ec(nu, 2) + W * 3 * H.Ec(nu, 3)
    return c + L[-1] * 16 ** (3 * ns + 1)

def pat_collapse(H, L):
    ns = H.ns
    return tuple([L[5 * nu] + L[5 * nu + 1] for nu in range(ns)]) + tuple(L[5 * nu + i] for nu in range(ns) for i in (2, 3, 4)) + (L[-1],)

def check_high(rng):
    ok = {k: 0 for k in "dec le sep gap near lower top".split()}
    bad = {k: 0 for k in ok}
    for (b, ns) in ((7, 1), (8, 1), (8, 2), (7, 2), (8, 3)):
        m = 8
        Cs = [rng.randint(2 * (b - 1), 3 * (b - 1)) for _ in range(m)]
        Ds = [[-rng.randint(b, 2 * (b - 1)) for _ in range(b)] for _ in range(m)]
        H = HighParams(b, m, Cs, Ds, rng.randint(0, b - 2), 3, ns)
        nlab = 5 * ns + 1
        pats = label_patterns(nlab)
        def triS(nu):
            v = [0] * nlab; v[5 * nu + 1] = 3; return tuple(v)
        def triU(nu):
            v = [0] * nlab; v[5 * nu + 2] = v[5 * nu + 3] = v[5 * nu + 4] = 1; return tuple(v)
        designed = {(triS(nu), triU(nu)) for nu in range(ns)} | {(triU(nu), triS(nu)) for nu in range(ns)}
        codes = {L: pat_code(H, L) for L in pats}
        # decoding
        byc = {}
        for L in pats: byc.setdefault(codes[L], []).append(L)
        for c, Ls in byc.items():
            for L1 in Ls:
                for L2 in Ls:
                    if pat_collapse(H, L1) == pat_collapse(H, L2) or \
                       any({pat_collapse(H, L1), pat_collapse(H, L2)} == {pat_collapse(H, triS(nu)), pat_collapse(H, triU(nu))} for nu in range(ns)):
                        ok["dec"] += 1
                    else:
                        bad["dec"] += 1
        th = 16 ** (3 * ns + 1)
        for L in pats:
            dg = sum(L)
            Tonly = tuple([0] * (nlab - 1) + [dg])
            if codes[L] <= dg * th and (codes[L] != dg * th or L == Tonly): ok["le"] += 1
            else: bad["le"] += 1
        for eta in itertools.product([False, True], repeat=ns):
            ex = H.exps(eta)
            pos = {L: sum(e * x for e, x in zip(L, ex)) for L in pats}
            srt = sorted(pats, key=lambda L: pos[L])
            # separation: compare neighbours in sorted order (sufficient) plus random pairs
            for i in range(len(srt) - 1):
                L1, L2 = srt[i], srt[i + 1]
                if (L1, L2) in designed:
                    continue
                if pos[L1] + H.w + H.h <= pos[L2]: ok["sep"] += 1
                else:
                    # a designed pair may sit between: check the pair is designed
                    bad["sep"] += 1
            for nu in range(ns):
                if pos[triS(nu)] == pos[triU(nu)] + H.h + 3 * (H.P if eta[nu] else 0): ok["gap"] += 1
                else: bad["gap"] += 1
            for L in pats:
                if 2 * pos[L] + H.G >= 2 * H.G * codes[L] and 2 * pos[L] <= 2 * H.G * codes[L] + H.G: ok["near"] += 1
                else: bad["near"] += 1
                dg = sum(L)
                Tonly = tuple([0] * (nlab - 1) + [dg])
                if pos[L] <= dg * H.T and (L == Tonly or pos[L] + H.w <= dg * H.T): ok["top"] += 1
                else: bad["top"] += 1
            # lower copies
            for L in rng.sample(pats, min(200, len(pats))):
                for nu in range(ns):
                    if L[5 * nu + 1] >= 1:
                        L2 = list(L); L2[5 * nu + 1] -= 1; L2[5 * nu] += 1; L2 = tuple(L2)
                        if pos[L2] + H.w + 2 * H.h <= pos[L]: ok["lower"] += 1
                        else: bad["lower"] += 1
    names = {"dec": "code_decode (Lemma 6.2)", "le": "code_le", "sep": "pattern_sep (Lemma 6.3 (a)), package's w, G",
             "gap": "designed_gap", "near": "pattern_near_code (Lemma 6.3 (b), F5-D2 form)",
             "lower": "pattern_lower", "top": "pattern_le_top (Lemma 6.3 (c))"}
    for k in ok:
        record("H", names[k], ok[k], bad[k])

# ---------------------------------------------------------------- E: expansion (Formal/Macro/Expansion/Compare)

def pmul(A, B):
    out = {}
    for ka, va in A.items():
        for kb, vb in B.items():
            k = tuple(x + y for x, y in zip(ka, kb))
            out[k] = out.get(k, 0) + va * vb
    return {k: v for k, v in out.items() if v != 0}

def padd(*Ps):
    out = {}
    for P_ in Ps:
        for k, v in P_.items():
            out[k] = out.get(k, 0) + v
    return {k: v for k, v in out.items() if v != 0}

class Root:
    """the formal root at small b, with q = b offsets, m columns, ns switches (mirrors Formal/Macro/HighPart)"""
    def __init__(self, b, m, a, L, Hc, ns, ctype, Atop, jmax=3):
        self.b, self.m, self.ns = b, m, ns
        p, d = b - 1, dd(b)
        self.p, self.d, self.P = p, d, PP(b)
        self.nv = 1 + b + 5 * ns + 1
        self.a, self.L, self.Hc = a, L, Hc
        # Definition 4.2 (macroOf)
        cres = lambda l, i: ups(b) * a[l][i] % p
        def dres(i, j):
            return sum(cres(j + 1, r) - cres(j, r) for r in range(i + 1)) % p
        dresPrev = lambda i, j: 0 if i == 0 else dres(i - 1, j)
        self.C = [2 * p + (cres(0, i) - sum(dresPrev(i, j) for j in range(b))) % p + p * L[i] for i in range(m)]
        self.D = [[-2 * p + dres(i, j) for j in range(b)] for i in range(m)]
        self.ctype, self.Atop = ctype, Atop
        self.H = HighParams(b, m, self.C, self.D, Hc, jmax, ns)
        z = [0] * self.nv
        def mono(Ya=0, Zj=None, lab=None):
            v = z[:]
            v[0] = Ya
            if Zj is not None: v[1 + Zj] += 1
            if lab is not None: v[1 + b + lab] += 1
            return tuple(v)
        self.mono = mono
        R = {mono(m + 1): Fr(1, d), mono(1): Fr(1, d), mono(m): Fr(-1, d), mono(0): Fr(-1, d)}
        Cp = {}
        for i in range(m):
            Cp = padd(Cp, {mono(i): Fr(self.C[i])})
            for j in range(b):
                Cp = padd(Cp, {mono(i, j): Fr(self.D[i][j])})
        self.n0 = padd(R, Cp, {mono(m + 1): Fr(Hc)})
        Hp = {}
        for nu in range(ns):
            for t in range(4):
                Hp = padd(Hp, {mono(m + 1, None, 5 * nu + t): Fr(L0(b))})
            Hp = padd(Hp, {mono(m + 1, None, 5 * nu + 4): Fr(L0(b) * aC(b, ctype[nu]))})
        Hp = padd(Hp, {mono(m + 1, None, 5 * ns): Fr(Atop)})
        self.n = padd(self.n0, Hp)
        self.n0pow = {0: {mono(0): Fr(1)}, 1: self.n0}
        self.n0pow[2] = pmul(self.n0, self.n0)
        self.n0pow[3] = pmul(self.n0pow[2], self.n0)
        n2 = pmul(self.n, self.n)
        self.npow = {2: n2, 3: pmul(n2, self.n)}
        self.ds = Design(b, u=[Fr(1, b)] * b)
        self.t0 = [self.ds.t0(j) for j in range(b)]
    # helpers
    def zdeg(self, s): return sum(s[1:1 + self.b])
    def ldeg(self, s): return sum(s[1 + self.b:])
    def tsum(self, s, t=None):
        t = self.t0 if t is None else t
        return sum(s[1 + j] * t[j] for j in range(self.b))
    def key(self, s): return (s[0], self.tsum(s))
    def macroSet(self, j):
        b, m = self.b, self.m
        out = set()
        for a_ in range(j * (m + 1)):
            for S in itertools.chain.from_iterable(itertools.combinations_with_replacement(range(b), r) for r in range(j + 1)):
                v = [0] * self.nv; v[0] = a_
                for jj in S: v[1 + jj] += 1
                out.add(tuple(v))
        v = [0] * self.nv; v[0] = j * (m + 1)
        out.add(tuple(v))
        return out
    def topM(self, j):
        v = [0] * self.nv; v[0] = j * (self.m + 1); return tuple(v)
    def mpos(self, s, V, x, ex):
        return s[0] * V + sum(s[1 + j] * x[j] for j in range(self.b)) + sum(s[1 + self.b + i] * ex[i] for i in range(len(ex)))

def build_sites(R, j, eta, V, x):
    """siteSet / siteList of Expansion.lean; returns list of (mono, pos, num)"""
    b, m, ns = R.b, R.m, R.ns
    ex = R.H.exps(eta)
    drop = set()
    lowmem = {}
    if j == 3:
        for nu in range(ns):
            v = list(R.topM(3)); v[1 + b + 5 * nu + 1] = 3; drop.add(tuple(v))
            u = list(R.topM(3)); u[1 + b + 5 * nu + 2] = u[1 + b + 5 * nu + 3] = u[1 + b + 5 * nu + 4] = 1
            lowmem[tuple(u)] = nu
    sset = (set(R.npow[j].keys()) | R.macroSet(j)) - drop
    out = []
    for s in sset:
        c = R.npow[j].get(s, Fr(0)) * R.d ** j
        assert c.denominator == 1, "integrality"
        num = int(c)
        if s in lowmem:
            nu = lowmem[s]
            num += R.d ** 3 * XX(b) * b ** (hh(b) + 3 * (R.P if eta[nu] else 0))
        out.append((s, R.mpos(s, V, x, ex), num))
    out.sort(key=lambda t: t[1])
    return out

def site_profile(sites, D):
    """up, upGe, negLe, negLt by dominance (negLe_iff, checked in section S)"""
    n = len(sites)
    nums = [t[2] for t in sites]
    suf = [0] * (n + 1)
    for k in range(n - 1, -1, -1):
        suf[k] = suf[k + 1] + nums[k]
    up = [suf[k + 1] % D for k in range(n)]
    upGe = [suf[k] % D for k in range(n)]
    negLe, negLt = [], []
    last = 0
    for k in range(n):
        negLt.append(last < 0)
        if nums[k] != 0:
            last = nums[k]
        negLe.append(last < 0)
    return up, upGe, negLe, negLt

def chamber_point(R, rng, scale):
    ds, P, H = R.ds, R.P, R.H
    V0 = max(2 * H.Theta / ds.eps0, 4 * P / ds.rho, 4 * P / ds.rho)
    V = P * (math.ceil(V0 / P) * scale)
    x = []
    for j in range(R.b):
        base = P * round(V * R.t0[j] / P)
        x.append(base + P * rng.randint(-3, 3))
    ok = all(abs(Fr(x[j], V) - R.t0[j]) <= ds.rho for j in range(R.b)) and 2 * H.Theta <= ds.eps0 * V
    return V, x, ok

def Fcnt_parts(R, t, cache):
    """per (j, mu): gapQ(t, mu), piSl(mu) (Macro.lean: upF, sgnTop, succM, gapQ, piSl)"""
    b, m = R.b, R.m
    out = {}
    for j in (2, 3):
        ms = sorted(R.macroSet(j), key=R.key)
        D = R.d ** j
        # upF: suffix sums of floor(d^j coeff n0^j) over the formal order
        nums = [int(R.n0pow[j].get(s, Fr(0)) * D) for s in ms]
        suf = [0] * (len(ms) + 1)
        for k in range(len(ms) - 1, -1, -1):
            suf[k] = suf[k + 1] + nums[k]
        # sgnTop: lexicographic sign over (mu', s), mu' <= mu
        def kappa(s_, mu):
            if s_ * (m + 1) > mu[0]:
                return Fr(0)
            v = list(mu); v[0] -= s_ * (m + 1)
            return comb(j, s_) * R.n0pow[j - s_].get(tuple(v), Fr(0))
        last = Fr(0)
        for k, mu in enumerate(ms):
            for s_ in range(j + 1):
                kv = kappa(s_, mu)
                if kv != 0:
                    last = kv
            if k == len(ms) - 1:
                break
            upF = suf[k + 1] % D
            neg = last < 0
            key = (j, upF, neg)
            if key not in cache:
                cache[key] = perVec(b, D, R.P, upF, neg)
            succ = ms[k + 1]
            gq = (succ[0] - mu[0]) + R.tsum(succ, t) - R.tsum(mu, t)
            out[(j, mu)] = (gq, cache[key], upF, neg)
    return out

def Fcnt(R, t, cache):
    parts = Fcnt_parts(R, t, cache)
    F = [Fr(0)] * R.b
    for (j, mu), (gq, pv, _, _) in parts.items():
        for c in range(R.b):
            F[c] += gq * pv[c] / R.P
    return F

def check_expansion(rng):
    counts = {}
    tq = time.time()
    def rec(name, good):
        a = counts.setdefault(name, [0, 0])
        a[0 if good else 1] += 1
    for (b, ns, composite_lifts) in ((8, 1, False), (7, 1, True), (10, 1, True)):
        m = 8
        p = b - 1
        a = [[rng.randrange(p) for _ in range(m)] for _ in range(b + 1)]
        L = [rng.randrange(4 * p) if composite_lifts else 0 for _ in range(m)]
        Hc = rng.randrange(p)
        ctype = [rng.randint(1, p) for _ in range(ns)]
        d = dd(b)
        Atop = d * d * rng.randint(1, 5)
        R = Root(b, m, a, L, Hc, ns, ctype, Atop)
        print(f"  [E] b={b}: root built, {len(R.npow[3])} monomials in n^3, {time.time() - tq:.0f} s", flush=True)
        # support degrees, integrality, label-free = n0^j
        for j in (2, 3):
            for s, c in R.npow[j].items():
                rec("support_npoly_pow", R.zdeg(s) + R.ldeg(s) <= j and s[0] <= j * (m + 1) and (m + 1) * R.ldeg(s) <= s[0])
                rec("coeff_npoly_pow_int", (c * d ** j).denominator == 1 and (R.ldeg(s) == 0 or c.denominator == 1))
                if R.ldeg(s) == 0:
                    rec("coeff_npoly_pow_macro", c == R.n0pow[j].get(s, Fr(0)))
        # Lemma 4.3 and bounds
        Mcst = lambda i, l: R.C[i] + sum((R.D[i][jj] if jj < l else (0 if i == 0 else R.D[i - 1][jj])) for jj in range(b))
        for i in range(m):
            rec("macroOf_bounds", 2 * p <= R.C[i] < 3 * p + 4 * p * p and all(-2 * p <= R.D[i][jj] <= -p - 1 for jj in range(b)))
            for l in range(b + 1):
                good = (twoP(b) * Mcst(i, l)) % p == a[l][i]
                if i >= 1:
                    good = good and (Mcst(i - 1, l) - Mcst(i, l)) % p == (ups(b) * (a[l][i - 1] - a[l][i])) % p
                rec("cst_macroOf (Lemma 4.3)", good)
        # chamber points and site lists
        cache = {}
        pts = []
        for sc in (1, 2, 3):
            V, x, okc = chamber_point(R, rng, sc)
            rec("chamber point found", okc)
            pts.append((V, x))
        eta = [rng.random() < 0.5 for _ in range(ns)]
        lists = {}
        for (V, x) in pts:
            for j in (2, 3):
                st = build_sites(R, j, eta, V, x)
                lists[(V, j)] = st
                D = d ** j
                pos = [t_[1] for t_ in st]
                nums = [t_[2] for t_ in st]
                rec("siteList_ok (S1) separation >= w", all(pos[i] + R.H.w <= pos[i + 1] for i in range(len(pos) - 1)))
                rec("siteList_ok P | pos, site at 0", all(e % R.P == 0 for e in pos) and pos[0] == 0)
                wl = int(R.H.w * math.log2(b)) - 2
                rec("siteList_ok (S2)", all((2 * abs(v)).bit_length() <= wl for v in nums))
                rec("siteList_ok (S3) D | val", sum(v * pow(b, e, D) for e, v in zip(pos, nums)) % D == 0)
                top = st[-1]
                tv = list(R.topM(j)); tv[-1] = j
                _, _, negLe, negLt = site_profile(st, D)
                rec("siteList_ok (S4) top = Y^{j(m+1)} T^j, num = d^j Atop^j, below +",
                    top[0] == tuple(tv) and top[2] == D * Atop ** j and not negLt[-1])
                # macro monomials of the top column only Y^{j(m+1)}
                rec("macroSet below the top site", all(e <= top[1] for (s, e, v) in st))
                # chamber_order: position order of macro monomials = formal order
                macs = [s for (s, e, v) in st if R.ldeg(s) == 0]
                rec("chamber_order", sorted(macs, key=R.key) == [s for (s, e, v) in st if R.ldeg(s) == 0])
        # Lemma 7.2 with the package's Fcnt: P (N' - N) by count_move on the site lists == P (V'F' - V F)
        (V1, x1), (V2, x2) = pts[0], pts[2]
        t1 = [Fr(x1[jj], V1) for jj in range(b)]
        t2 = [Fr(x2[jj], V2) for jj in range(b)]
        F1, F2 = Fcnt(R, t1, cache), Fcnt(R, t2, cache)
        lhs = [Fr(0)] * b
        for j in (2, 3):
            s1, s2 = lists[(V1, j)], lists[(V2, j)]
            idx2 = {s: (e, v) for (s, e, v) in s2}
            rec("same order at two chamber points", [s for (s, _, _) in s1] == [s for (s, _, _) in s2])
            D = d ** j
            up, upGe, negLe, negLt = site_profile(s1, D)
            for k, (s, e, v) in enumerate(s1):
                dlt = idx2[s][0] - e
                if dlt == 0:
                    continue
                kb = ("pv", D, upGe[k], negLt[k])
                if kb not in cache: cache[kb] = perVec(b, D, R.P, upGe[k], negLt[k])
                pb = cache[kb]
                if k == len(s1) - 1:
                    pa = [0] * b
                else:
                    ka = ("pv", D, up[k], negLe[k])
                    if ka not in cache: cache[ka] = perVec(b, D, R.P, up[k], negLe[k])
                    pa = cache[ka]
                for c in range(b):
                    lhs[c] += dlt * (pb[c] - pa[c])
        rhs = [R.P * (V2 * F2[c] - V1 * F1[c]) for c in range(b)]
        rec("count_affine (Lemma 7.2) with Fcnt/upF/sgnTop/succM", lhs == rhs)
        # negLe_clusterTop / upF at cluster tops
        parts = Fcnt_parts(R, t1, cache)
        for j in (2, 3):
            st = lists[(V1, j)]
            D = d ** j
            up, upGe, negLe, negLt = site_profile(st, D)
            topk = {}
            for k, (s, e, v) in enumerate(st):
                mp = tuple(list(s[:1 + b]) + [0] * (5 * ns + 1))
                topk[mp] = k
            for mu, k in topk.items():
                if (j, mu) in parts:
                    _, _, upF, neg = parts[(j, mu)]
                    rec("negLe_clusterTop (sign and upper fraction at cluster tops)", up[k] == upF and negLe[k] == neg)
        # Fcnt_sum, Fcnt_affine, Gam_prob
        rec("Fcnt_sum = 5(m+1)", sum(F1) == 5 * (m + 1))
        tr = [R.t0[jj] + Fr(rng.randint(-5, 5), 10 ** 9) * R.ds.rho for jj in range(b)]
        F0 = Fcnt(R, [Fr(0)] * b, cache)
        beta = []
        for jj in range(b):
            e_ = [Fr(0)] * b; e_[jj] = Fr(1)
            Fe = Fcnt(R, e_, cache)
            beta.append([Fe[c] - F0[c] for c in range(b)])
        Ft = Fcnt(R, tr, cache)
        rec("Fcnt_affine", all(Ft[c] == F0[c] + sum(tr[jj] * beta[jj][c] for jj in range(b)) for c in range(b)))
        for j in (2, 3):
            for col in range(j * (m + 1)):
                G = [Fr(0)] * b
                for (jj, mu), (gq, pv, _, _) in parts.items():
                    if jj == j and mu[0] == col:
                        for c in range(b):
                            G[c] += gq * pv[c] / R.P
                rec("Gam_prob (columns are probability vectors)", sum(G) == 1 and all(g >= 0 for g in G))
                # column formula (i) in bulk square columns
                if j == 2 and ((2 <= col <= m - 1) or (m + 2 <= col <= 2 * m - 2)):
                    i = col % m
                    def psi(l, r, c):
                        if r != 0: return Fr(1 if c == r else 0)
                        if l == 0: return Fr(1 if c == 0 else 0)
                        if l < b: return Fr(1 if c == b - 1 else 0)
                        return ((2 * t1[0] - t1[b - 1]) * (1 if c == b - 1 else 0) + (1 - 2 * t1[0]) * (1 if c == 0 else 0)) / (1 - t1[b - 1])
                    G2 = [sum(((1 if l == b else t1[l]) - (0 if l == 0 else t1[l - 1])) * psi(l, a[l][i], c) for l in range(b + 1)) for c in range(b)]
                    rec("Gam_sq (column formula (i))", G2 == G)
        # bulk fractions and signs (upF_sq, upF_cu, sgnTop_sq, coeff_sq_sign)
        def stateOf(mu):
            return sum(1 for jj in range(b) if R.t0[jj] <= R.tsum(mu))
        for (j, mu), (gq, pv, upF, neg) in parts.items():
            col = mu[0]
            if j == 2 and ((2 <= col <= m - 1) or (m + 2 <= col <= 2 * m - 2)):
                l = stateOf(mu)
                rec("upF_sq (Lemma 3.5 (a))", upF == (d * d // p) * ((twoP(b) * Mcst(col % m, l)) % p))
                rec("sgnTop_sq (Lemma 3.6)", neg == (R.zdeg(mu) == 1))
                cf = R.n0pow[2].get(mu, Fr(0))
                rec("coeff_sq_sign (Lemma 3.6)", (cf < 0) if R.zdeg(mu) == 1 else (cf > 0))
            if j == 3 and 3 <= col % m <= m - 1 and col // m <= 2:
                l = stateOf(mu)
                dl = (Mcst(col % m - 1, l) - Mcst(col % m, l)) % p
                kp = 2 if col // m == 1 else 1
                rec("upF_cu (Lemma 3.5 (b))", upF % d == 0 and (upF // d) in set(Kset(b, kp, dl)))
        # upF_lift: compare with L = 0
        if composite_lifts:
            R0 = Root(b, m, a, [0] * m, Hc, ns, ctype, Atop)
            p0 = Fcnt_parts(R0, t1, {})
            for (j, mu), (gq, pv, upF, neg) in parts.items():
                col = mu[0]
                if j == 3 and 3 <= col % m <= m - 1 and col // m <= 2:
                    i = col % m
                    kp = 2 if col // m == 1 else 1
                    diff = (L[i - 1] + 4 * p - L[i]) % (4 * p)
                    rec("upF_lift (Lemma 3.8)", (upF // d) % (d * d) == (p0[(j, mu)][2] // d + 3 * kp * p * diff) % (d * d))
        # switches: moved_site_ok and the merged site
        if ns >= 1:
            V, x = pts[0]
            nu0 = 0
            e1 = list(eta); e1[nu0] = True
            e2 = list(eta); e2[nu0] = False
            for j in (2, 3):
                D = d ** j
                sA = build_sites(R, j, e1, V, x)
                sB = build_sites(R, j, e2, V, x)
                pB = {s: e for (s, e, v) in sB}
                up, upGe, negLe, negLt = site_profile(sA, D)
                rec("switch keeps the order", [s for (s, _, _) in sA] == [s for (s, _, _) in sorted(sB, key=lambda t_: t_[1])])
                for k, (s, e, v) in enumerate(sA):
                    if pB[s] != e:
                        rec("moved_site_ok (F5-D2 criterion)", k != len(sA) - 1 and v % D == 0 and negLt[k] == negLe[k])
                if j == 3:
                    for k, (s, e, v) in enumerate(sA):
                        if s[0] == 3 * (m + 1) and s[1 + b + 5 * nu0 + 2] == 1 and s[1 + b + 5 * nu0 + 3] == 1 and s[1 + b + 5 * nu0 + 4] == 1 and R.ldeg(s) == 3:
                            vB = [vv for (ss, ee, vv) in sB if ss == s][0]
                            rec("merged site: K^sep -> K^al, upper fraction 0, sign +",
                                v == D * Ksep(b, ctype[nu0]) and vB == D * Kal(b, ctype[nu0]) and up[k] == 0 and not negLt[k])
    for name, (o, f) in counts.items():
        record("E", name, o, f)

# ---------------------------------------------------------------- L: lifts and solve (Lifts/Solve)

def check_lifts_solve(rng):
    ok = bad = 0
    for _ in range(40):
        N = rng.randint(1, 4); m = rng.randint(0, 4)
        f = []
        for i in range(m):
            v = [Fr(rng.randint(-9, 9)) for _ in range(N)]
            mean = sum(v) / N
            f.append([x - mean for x in v])
        lhs = sum(sum(f[i][D_[i]] for i in range(m)) ** 2 for D_ in itertools.product(range(N), repeat=m))
        rhs = Fr(N) ** max(m - 1, 0) * sum(x * x for i in range(m) for x in f[i])
        if m == 0: rhs = Fr(0)
        if lhs == rhs: ok += 1
        else: bad += 1
    record("L", "sum_sq_indep (exact second moment)", ok, bad)
    ok = bad = 0
    for b in (7, 9, 10, 26):
        p = b - 1
        for _ in range(20):
            Dl = [rng.randrange(10 ** 6) for _ in range(30)]
            L = [0]
            for i in range(1, 30):
                L.append((L[-1] + 4 * p - Dl[i] % (4 * p)) % (4 * p))
            if all(0 <= x < 4 * p for x in L) and all((L[i - 1] + 4 * p - L[i]) % (4 * p) == Dl[i] % (4 * p) for i in range(1, 30)):
                ok += 1
            else:
                bad += 1
    record("L", "liftOf_lt, liftOf_diff", ok, bad)
    # constants of solve_round / Lemma 7.5 with the design's eta and m (symbolic in m, checked exactly)
    ok = bad = 0
    for b in (20, 24, 26, 4096):
        Dn = Design(b) if b < 100 else Design(b, u=uu_law(b))
        io, rho = Dn.iota(), Dn.rho
        eta = rho / (24 * b * io)
        p = b - 1
        m = 24 * io * p * p / rho          # the smallest m allowed by Lemma 7.5
        c2 = 3 * p * p + 3 * b * eta * m
        c_a = 4 * io * c2 <= m * rho
        c_b = 40 * io <= m * rho
        tau = Fr(2) * io / (3 * m) * (5 + c2)
        c_c = tau <= rho / 4
        c_d = rho / 4 + rho / 12 + rho / 8 + 0 < rho       # rounding budget of solve_round
        c_e = not (8 * io * (c2 + 5) <= m * rho)              # the first (wrong) hypothesis is indeed not implied
        if all([c_a, c_b, c_c, c_d, c_e]): ok += 1
        else: bad += 1
    record("L", "solve_round constants: 4*iota*c2 <= m*rho, 40*iota <= m*rho, |tau'| <= rho/4, budget < rho", ok, bad)

# ---------------------------------------------------------------- M: main (order of choices)

def check_main(rng):
    ok = bad = 0
    # F5-D8: class_big gives an interval of length M with b^w2 <= b^2 M^2 and w <= 3 w2; w >= 30 => M >= d^2
    for b in (4096, 4097, 5000, 10 ** 5):
        d = dd(b)
        w = 30
        w2 = -(-w // 3)
        # M^2 >= b^(w2 - 2)  =>  M >= b^((w2-2)/2) = b^4 >= d^2
        if b ** (w2 - 2) >= (d * d) ** 2: ok += 1
        else: bad += 1
    record("M", "class_big interval holds a multiple of d^2 for w >= 30 (F5-D8)", ok, bad)
    # length bookkeeping of theoremC with mock sizes
    ok = bad = 0
    for _ in range(2000):
        m = rng.randint(8, 40); P = rng.choice([343, 1728, 729]); T = rng.randint(10 ** 6, 10 ** 9)
        V0 = rng.randint(1, 10 ** 7); jmax = 30 + 5 * (m + 1) * P
        b = rng.randint(4096, 9000)
        K = 5 * (m + 1) * (V0 + P) + 5 * T + 5 * jmax + 5
        k = K + rng.randint(0, 10 ** 6)
        if (k * b) % 5 == 1:
            continue
        mod = 5 * (m + 1) * P
        w = 30 + ((k * b - 5 * T - 30) % mod)
        V = (k * b - 5 * T - w) // (5 * (m + 1))
        good = w % 5 != 1 and 30 <= w < jmax and (k * b - 5 * T - w) % (5 * (m + 1)) == 0 and V % P == 0 and V >= V0 \
            and 5 * (m + 1) * V + 5 * T + w == k * b
        if good: ok += 1
        else: bad += 1
    record("M", "theoremC length bookkeeping (w, V from k)", ok, bad)
    # sizes at b = 4096 (log10), for the record
    b = 4096
    Dn = Design(b, u=uu_law(b))
    io, rho = Dn.iota(), Dn.rho
    eta = rho / (24 * b * io)
    p = b - 1
    t1 = 24 * io * p * p / rho
    t2 = 3 * b * comb(b + 3, 3) / eta ** 2
    lg = lambda x: math.log10(x.numerator) - math.log10(x.denominator)
    record("M", "sizes at b = 4096 (not used by any step)", 1, 0,
           f"(log10 iota = {lg(io):.2f}, log10 1/rho = {lg(1/rho):.1f}, log10 m-threshold 7.5 = {lg(t1):.1f}, 7.4 = {lg(t2):.1f})")

def main():
    seed = 20261212
    rng = random.Random(seed)
    check_sites(rng)
    check_arith(rng)
    check_cosets(rng)
    check_design(rng)
    check_ic_hand()
    check_strings(rng)
    check_high(rng)
    check_expansion(rng)
    check_lifts_solve(rng)
    check_main(rng)
    tot_ok = sum(r[2] for r in RESULTS)
    tot_bad = sum(r[3] for r in RESULTS)
    nfail = sum(1 for r in RESULTS if r[3] or not r[2])
    print(f"\nTOTAL: {len(RESULTS)} checks, {tot_ok} instances ok, {tot_bad} failed; {nfail} checks not passing; "
          f"{time.time() - T0:.0f} s")
    sys.exit(1 if nfail else 0)

if __name__ == "__main__":
    main()
