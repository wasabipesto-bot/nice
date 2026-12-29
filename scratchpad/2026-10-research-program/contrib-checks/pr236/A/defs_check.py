"""Referee A, PR 236: exact evaluation of the Lean definitions (rate, odds, mass, under, run, draw, mask)
written from the Lean sources, on small parameters; tests cut_at, drop_last, weighted, old_value, increment,
normalized/retained and mutants. Standard library only; sizes bounded inside the script."""
import random, sys
from fractions import Fraction as Q

MAX_LEAVES = 7000  # bound on p^(2*steps) per evaluation


def make(p, R, r, m):
    B = p * R
    half = p // 2

    def avail(c):
        return p - 1 if c == 0 else p

    def digit(w, k):
        return w // B**k % B

    def path(x, w):
        d = list(x)
        for k in range(m):
            d.append(digit(w[0], k)); d.append(digit(w[1], k))
        return d

    def fresh(d, n, z):
        return z != 0 and z not in d[:n]

    def used(d, n, c):
        return sum(1 for j in range(n) if d[j] % R == c)

    def nsub(a, b):
        return a - b if a > b else 0

    def div(a, b):
        return Q(0) if b == 0 else Q(a, b)

    def rate(d, n, z, cube_whole_bin=False):
        if not fresh(d, n, z):
            return Q(0)
        c = z % R
        return div(p, nsub(avail(c), used(d, n, c)))

    def factor(mm, k, strict=False):
        ok = (k < half - 1) if strict else (k < half)
        return div(p, nsub(mm, k)) if ok else Q(0)

    def odds(d, n, z, strict=False):
        if not fresh(d, n, z):
            return Q(0)
        c = z % R
        return factor(avail(c), used(d, n, c), strict)

    def descf(mm, k):
        out = 1
        for i in range(k):
            out *= (mm - i)
        return out

    def weight(mm, k):
        return div(p**k, descf(mm, k)) if k <= half else Q(0)

    def legal(d, n):
        return all(fresh(d, j, d[j]) for j in range(n))

    def mass(d, n):
        if not legal(d, n):
            return Q(0)
        out = Q(1)
        for c in range(R):
            out *= weight(avail(c), used(d, n, c))
        return out

    def under(d, n, strict=False):
        return all((used(d, n, c) < half) if strict else (used(d, n, c) <= half) for c in range(R))

    def shift(w, k, a):
        return (w + B**k * R**(m - k) * a) % B**m

    def turn(w, k, a, b):
        return (shift(w[0], k, a), shift(w[1], k, b))

    def charge(x, v, k, strict=False):
        d = path(x, v); n = 2 * r + 2 * k
        return odds(d, n, d[n], strict) * odds(d, n + 1, d[n + 1], strict)

    def density(x, v, k, mutant_cube=False):
        d = path(x, v); j = 2 * r + 2 * k
        if mutant_cube:  # cube's rate computed on the history WITHOUT the new square
            d2 = list(d); d2[j] = -1  # placeholder letter that is never equal to a real one
            # history for the cube: first j letters only, count also from j letters
            zc = d[j + 1]
            rc = Q(0) if not (zc != 0 and zc not in d[:j]) else div(p, nsub(avail(zc % R), used(d, j, zc % R)))
            return rate(d, j, d[j]) * rc
        return rate(d, j, d[j]) * rate(d, j + 1, d[j + 1])

    def draw(x, f, l, k, w, strict=False):
        if l == 0:
            return f(w)
        tot = Q(0)
        for a in range(p):
            for b in range(p):
                v = turn(w, k, a, b)
                c = charge(x, v, k, strict)
                if c:
                    tot += c * draw(x, f, l - 1, k + 1, v, strict)
        return tot / (p * p)

    def run(x, f, l, k, w, mutant_cube=False):
        if l == 0:
            return f(w)
        tot = Q(0)
        for a in range(p):
            for b in range(p):
                v = turn(w, k, a, b)
                c = density(x, v, k, mutant_cube)
                if c:
                    tot += c * run(x, f, l - 1, k + 1, v, mutant_cube)
        return tot / (p * p)

    def mask(x, j, f, strict=False):
        return lambda v: f(v) if under(path(x, v), 2 * r + 2 * j, strict) else Q(0)

    return dict(B=B, half=half, avail=avail, path=path, used=used, legal=legal, mass=mass, under=under,
                draw=draw, run=run, mask=mask, digit=digit, turn=turn, density=density)


def payoff(seed, B, low=None, nonneg=True):
    """Deterministic exact payoff of the words; if low is given, depends only on the low digits below 'low'."""
    def f(w):
        a, b = w
        if low is not None:
            a %= B**low; b %= B**low
        h = (a * 1000003 + b * 9176 + seed * 7919) % 1009
        v = Q(h, 97)
        return v if nonneg else v - 5
    return f


def main():
    rng = random.Random(236)
    cases = [(5, 2, 1, 2), (7, 2, 1, 2), (5, 3, 1, 2), (7, 4, 1, 2), (9, 2, 1, 2), (4, 3, 1, 2), (8, 3, 1, 2),
             (5, 2, 1, 3), (3, 2, 1, 2), (11, 2, 1, 2), (9, 4, 1, 2), (6, 5, 1, 2)]
    stats = dict(cut=0, drop=0, strict_drop=0, weighted=0, old=0, inc=0, norm=0, starts=0)
    mut = dict(strict_cap=0, cube_whole=0, J_next=0, retained_weak=0, old_without_hp=0, neg_drop=0, G_last=0)
    for (p, R, r, m) in cases:
        D = make(p, R, r, m)
        B, half = D['B'], D['half']
        for trial in range(8):
            # lower prefix: random letters, sometimes illegal or over the cap, mostly legal under the cap
            mode = trial % 7
            if mode == 0:
                x = [0, 0] if p > 1 else [0, 0]
            elif mode == 1:
                z = rng.randrange(1, B); x = [z, z]  # illegal: repeat
            else:
                x = rng.sample(range(1, B), 2 * r)
            w = (rng.randrange(B**m), rng.randrange(B**m))
            for k in range(0, m):
                stats['starts'] += 1
                d0 = D['path'](x, w); s0 = 2 * r + 2 * k
                M = D['mass'](d0, s0); J0 = D['under'](d0, s0)
                for n in range(0, m - k + 1):
                    for l in range(0, m - k - n + 1):
                        if p**(2 * (n + l)) > MAX_LEAVES:
                            continue
                        f = payoff(trial * 31 + n * 7 + l, B, nonneg=False)
                        lhs = D['run'](x, D['mask'](x, k + n, f), n + l, k, w)
                        inner = lambda v: D['run'](x, f, l, k + n, v)
                        rhs = D['draw'](x, inner, n, k, w) if J0 else Q(0)
                        assert lhs == rhs, ('cut_at', p, R, x, w, k, n, l)
                        stats['cut'] += 1
                        if l == 0:
                            assert M * D['draw'](x, f, n, k, w) == M * lhs; stats['weighted'] += 1
                        # mutant: strict cap in both mask and killed draw
                        # mutant: the mask passes only counts strictly below floor(p/2); killed draw unchanged
                        lhs_s = D['run'](x, D['mask'](x, k + n, f, strict=True), n + l, k, w)
                        if lhs_s != rhs:
                            mut['strict_cap'] += 1
                for n in range(0, m - k):
                    if p**(2 * (n + 1)) > MAX_LEAVES:
                        continue
                    f = payoff(trial + 5 * n, B, nonneg=True)
                    g = payoff(trial + 11 * n, B, low=k + n, nonneg=False)
                    if J0:
                        a = D['draw'](x, f, n + 1, k, w)
                        b = D['run'](x, D['mask'](x, k + n, f), n + 1, k, w)
                        assert a <= b, ('drop_last', p, R, x, w, k, n)
                        stats['drop'] += 1
                        if a < b:
                            stats['strict_drop'] += 1
                        fneg = payoff(trial + 5 * n, B, nonneg=False)
                        if D['draw'](x, fneg, n + 1, k, w) > D['run'](x, D['mask'](x, k + n, fneg), n + 1, k, w):
                            mut['neg_drop'] += 1
                    hp = half + 2 * (n + 1) + 1 <= p
                    old_l = M * D['draw'](x, g, n, k, w)
                    old_r = M * D['run'](x, D['mask'](x, k + n, g), n + 1, k, w)
                    if hp:
                        assert old_l == old_r, ('old_value', p, R, x, w, k, n)
                        stats['old'] += 1
                        L = M * D['draw'](x, f, n + 1, k, w) - old_l
                        diff = lambda v: f(v) - g(v)
                        Rt = M * D['run'](x, D['mask'](x, k + n, diff), n + 1, k, w)
                        assert L <= Rt, ('increment', p, R, x, w, k, n)
                        stats['inc'] += 1
                        Rn = M * D['run'](x, D['mask'](x, k + n + 1, diff), n + 1, k, w)
                        if L > Rn:
                            mut['J_next'] += 1
                        gl = payoff(trial + 13 * n, B, low=None, nonneg=False)  # G depends on the last pair
                        Lg = M * D['draw'](x, f, n + 1, k, w) - M * D['draw'](x, gl, n, k, w)
                        Rg = M * D['run'](x, D['mask'](x, k + n, lambda v: f(v) - gl(v)), n + 1, k, w)
                        if Lg > Rg:
                            mut['G_last'] += 1
                    elif old_l != old_r:
                        mut['old_without_hp'] += 1
                # normalisation
                for l in range(0, m - k + 1):
                    if p**(2 * l) > MAX_LEAVES:
                        continue
                    one = lambda v: Q(1)
                    room = D['legal'](d0, s0) and all(D['used'](d0, s0, c) + 2 * l <= D['avail'](c) for c in range(R))
                    val = D['run'](x, one, l, k, w)
                    if room:
                        assert val == 1, ('normalized', p, R, x, w, k, l); stats['norm'] += 1
                        if D['run'](x, one, l, k, w, mutant_cube=True) != 1:
                            mut['cube_whole'] += 1
                    if D['legal'](d0, s0) and J0 and half + 2 * l + 1 <= p:
                        assert val == 1
                    if D['legal'](d0, s0) and J0 and half + 2 * l <= p and val != 1:
                        mut['retained_weak'] += 1
    # the boundary example of the notes: p = 3, R = 2, history (2, 1), both next digits in bin zero
    D = make(3, 2, 1, 1)
    w = (0, 0)  # digit 0 of each word is 0, so the bin of the next digit is 0
    one = lambda v: Q(1)
    bval = D['run']([2, 1], one, 1, 0, w)
    print('boundary example p=3 R=2 x=(2,1) bins (0,0): run of 1 =', bval,
          'under:', D['under']([2, 1], 2), 'legal:', D['legal']([2, 1], 2))
    print('stats', stats)
    print('mutants (counts of failures; each must be > 0)', mut)


if __name__ == '__main__':
    main()
