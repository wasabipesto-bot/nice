"""Referee A, pull request 242: pointwise checks over bin sequences (legal paths: every letter fresh,
so the rate at step i in bin c is p / q_c(i), q_c(i) = spare_c minus prior uses of c in the block;
this is Lumen.Continue.rate on a legal path by Lumen.Law.remaining). Exact fractions, standard library.
Memory: one sequence at a time (itertools.product), no stored lists beyond R integers."""
from fractions import Fraction as F
from itertools import product
import json, sys


def err(i, a, c=4, form='pow'):
    if form == 'pow':
        return c * (F(3, 2) ** i - 1) * a
    return c * i * a                  # mutant: (3/2)^i replaced by 1 + i


def scan(p, R, spare, u, D, t, seqs=None):
    avail = [p - 1] + [p] * (R - 1)
    used0 = [avail[c] - spare[c] for c in range(R)]
    eta = D + F(t, p)
    worst = F(0); worst_ratio = F(0); fails = 0; cap_bad = 0; half_bad = 0; n = 0
    mut = dict(const2=0, onept=0, after=0, after_seq=None)
    it = seqs if seqs is not None else product(range(R), repeat=t)
    for seq in it:
        n += 1
        q = list(spare); L = F(1); La = F(1); ok_after = True
        for i, c in enumerate(seq, 1):
            L *= F(p, q[c])
            La *= F(p, q[c] - 1) if q[c] > 1 else F(0)
            q[c] -= 1
            dev = abs(u ** i * L - 1)
            if dev > err(i, eta): fails += 1
            if dev > err(i, eta) / 2: mut['const2'] += 1
            if dev > err(i, eta, form='lin'): mut['onept'] += 1
            if abs(u ** i * La - 1) > err(i, eta):
                mut['after'] += 1; mut['after_seq'] = mut['after_seq'] or (i, seq[:i])
            if dev > worst: worst = dev
            r = dev / err(i, eta)
            if r > worst_ratio: worst_ratio = r
            if 2 * min(q) < p: half_bad += 1
            if any(avail[cc] - q[cc] > p // 2 for cc in range(R)): cap_bad += 1
    return dict(p=p, R=R, t=t, u=str(u), D=str(D), spare=spare, eta=str(eta), sequences=n,
                bound_failures=fails, half_failures=half_bad, cap_failures=cap_bad,
                worst_dev=float(worst), worst_dev_over_E=float(worst_ratio), mutants=mut)


def balanced_ok(p, R, spare, u, D, t):
    return (F(3, 4) <= u <= 1 and D <= F(1, 10) and 20 * t <= 3 * p and
            all(abs(F(s, p) - u) <= D for s in spare))


if __name__ == '__main__':
    out = []
    # the notes' three rows (bin sequences)
    out.append(scan(16, 3, [14, 14, 15], F(11, 12), F(1, 24), 2))
    out.append(scan(27, 4, [21, 22, 22, 22], F(22, 27), F(1, 27), 4))
    out.append(scan(40, 3, [31, 26, 32], F(3, 4), F(1, 10), 6))         # all thresholds at equality
    out.append(scan(41, 3, [27, 27, 30], F(3, 4), F(1, 10), 6))         # odd p, floor of p/2
    out.append(scan(40, 1, [26], F(3, 4), F(1, 10), 6))                 # R = 1, bin 0 only
    out.append(scan(40, 6, [26, 26, 34, 30, 30, 30], F(3, 4), F(1, 10), 6, ))  # composite R
    for row in out:
        row['balanced'] = balanced_ok(row['p'], row['R'], row['spare'], F(row['u']), F(row['D']), row['t'])
    # threshold mutants (cap must fail): 20t <= 4p, and D <= 1/5, with R = 1 (bin 0, p-1 letters)
    mut = []
    # 20t<=4p: p=40, t=8, spare 26 (fraction .65 = 3/4 - 1/10), all 8 letters in bin 0
    mut.append(dict(name='20t<=4p', **scan(40, 1, [26], F(3, 4), F(1, 10), 8)))
    # D <= 1/5: p=40, t=6, spare 22 (fraction .55)
    mut.append(dict(name='D<=1/5', **scan(40, 1, [22], F(3, 4), F(1, 5), 6)))
    # search for the smallest p where the (1+t) mutant fails pointwise under Balanced (R = 1, one bin)
    first_lin = None
    for p in range(20, 2001, 20):
        t = (3 * p // 20) // 2 * 2
        s = -(-13 * p // 20)          # ceil(0.65 p): smallest spare with |s/p - 3/4| <= 1/10
        if s > p - 1: continue
        r = scan(p, 1, [s], F(3, 4), F(1, 10), t)
        if r['mutants']['onept']:
            first_lin = dict(p=p, t=t, spare=s, worst_dev=r['worst_dev'], E_ratio=r['worst_dev_over_E'],
                             lin_failures=r['mutants']['onept'])
            break
    mut.append(dict(name='(3/2)^t -> 1+t, first failure (R=1, u=3/4, D=1/10)', result=first_lin))
    # room of the constant at larger t: worst |u^t L - 1| / E_t for R = 1, p = 2000, t = 300
    r = scan(2000, 1, [1300], F(3, 4), F(1, 10), 300)
    mut.append(dict(name='room at p=2000 t=300', worst_dev=r['worst_dev'], ratio=r['worst_dev_over_E'],
                    failures=r['bound_failures']))
    print(json.dumps(dict(rows=out, mutants=mut), indent=1, default=str))
