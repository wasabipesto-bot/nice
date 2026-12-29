"""Referee A, PR 238: exact checks written from the Lean definitions (Coordinates, CentreStep, LastHits)
and, separately, from the recorded definitions (C4.44 section 3.2, C4.36 section 5, record index: step I-1 -> I).
Exact rationals only. Size limit: CAP evaluations, then abort."""
from fractions import Fraction as Q
from itertools import product
import sys

CAP = 3_000_000
calls = 0


def tick():
    global calls
    calls += 1
    if calls > CAP:
        sys.exit("size limit reached")


# ---------- Lean side (notes index: i shorter depth, step i -> i+1) ----------
def density(b, d):
    return 1 - Q(2 * d, b)


def amp(weighted, w):
    return w if weighted else Q(1)


def age(weighted, due_q, i):
    return min(i, due_q) if weighted else i


def coord(b, weighted, due_q, i):
    return density(b, age(weighted, due_q, i))


def center(b, weighted, w, due, i):
    r = amp(weighted, w)
    for t in due:
        r *= coord(b, weighted, t, i)
    return r


def moves(weighted, due_q, i):
    return (not weighted) or i < due_q


def nactive(weighted, due, i):
    return sum(1 for t in due if moves(weighted, t, i))


def linear(b, weighted, w, due, j, i):
    return Q(2) * nactive(weighted, due, i) * center(b, weighted, w, due, j) / (b * density(b, j))


def budget(b, weighted, w, due, j, i):
    k = len(due)
    return 4 * amp(weighted, w) * nactive(weighted, due, i) * (k - 1) * (i + 1 - j) / Q(b * b)


# ---------- Record side (record index I = long depth; lambda_d = 1 - 2d/b) ----------
def rec_target(b, weighted, w, due, I):
    # C4.44 s3.2: u_I = w prod lambda_{min(I, j_q)}; C4.36 s5 (O tests): lambda_I^{a_H}
    if weighted:
        r = w
        for t in due:
            r *= 1 - Q(2 * min(I, t), b)
        return r
    return (1 - Q(2 * I, b)) ** len(due)


def rec_active(weighted, due, I):
    # C4.44: "only the k' coordinates with deadline >= I can be lost at the last pair" (step I-1 -> I)
    return sum(1 for t in due if t >= I) if weighted else len(due)


def centre_checks():
    stats = dict(cases=0, inactive=0, posErr=0, maxratio=Q(0), maxratio_at=None,
                 lam0=0, w0=0, rec_mismatch=0, rec_active_mismatch=0,
                 mut_eq_i=0, mut_a_eq_k=0, mut_a_eq_k_cannot=0, mut_half=0, mut_lower=0,
                 mut_ord_dead_vs_record=0, mut_ord_dead_cannot=0)
    bs = (4, 5, 6, 7, 8, 10, 12, 13, 20)
    for b in bs:
        imax = b // 2 - 1          # 2(i+1) <= b
        for i in range(0, imax + 1):
            dues = sorted(set(list(range(0, i + 3)) + [i + 7, 1000]))
            for k in range(0, 5):
                if k == 4 and b > 10:
                    continue
                for due in product(dues, repeat=k):
                    for weighted, w in ((False, Q(1, 3)), (True, Q(0)), (True, Q(1, 3)), (True, Q(2, 3)), (True, Q(1))):
                        tick()
                        ui = center(b, weighted, w, due, i)
                        ui1 = center(b, weighted, w, due, i + 1)
                        a = nactive(weighted, due, i)
                        W = amp(weighted, w)
                        if density(b, i + 1) == 0:
                            stats['lam0'] += 1
                        if weighted and w == 0:
                            stats['w0'] += 1
                        # record agreement (record I = i+1 for the long depth, I-1 = i)
                        if rec_target(b, weighted, w, due, i) != ui or rec_target(b, weighted, w, due, i + 1) != ui1:
                            stats['rec_mismatch'] += 1
                        if rec_active(weighted, due, i + 1) != a:
                            stats['rec_active_mismatch'] += 1
                        # ratio (needs 2i < b, true here)
                        x = density(b, i + 1) / density(b, i)
                        assert ui1 == ui * x ** a, ("ratio", b, i, due, weighted, w)
                        # mutant: deadline equal to i counted active
                        a_m = sum(1 for t in due if (not weighted) or i <= t)
                        if ui1 != ui * x ** a_m:
                            stats['mut_eq_i'] += 1
                        # mutant: a = k for weighted
                        if weighted:
                            if ui1 != ui * x ** k:
                                stats['mut_a_eq_k'] += 1
                            elif a != k:
                                stats['mut_a_eq_k_cannot'] += 1
                        # mutant: ordinary centre respecting deadlines, compared with the record's lambda^a
                        if not weighted:
                            mut = Q(1)
                            for t in due:
                                mut *= density(b, min(i, t))
                            if mut != rec_target(b, False, w, due, i):
                                stats['mut_ord_dead_vs_record'] += 1
                            elif any(t < i for t in due):
                                stats['mut_ord_dead_cannot'] += 1
                        # first_step
                        loss = ui - ui1
                        assert 0 <= loss <= W * a * Q(2, b), ("first_step", b, i, due)
                        for j in range(0, i + 1):
                            tick()
                            uj = center(b, weighted, w, due, j)
                            assert 0 <= uj - ui <= W * k * (i - j) * Q(2, b), ("block_bound", b, i, j, due)
                            err = linear(b, weighted, w, due, j, i) - loss
                            bud = budget(b, weighted, w, due, j, i)
                            assert 0 <= err <= bud, ("correction", b, i, j, due, weighted, w, err, bud)
                            stats['cases'] += 1
                            if a == 0:
                                stats['inactive'] += 1
                            if err > 0:
                                stats['posErr'] += 1
                                r = err / bud
                                if r > stats['maxratio']:
                                    stats['maxratio'] = r
                                    stats['maxratio_at'] = (b, i, j, due, weighted, str(w))
                                if err > bud / 2:
                                    stats['mut_half'] += 1
                                stats['mut_lower'] += 1   # reversed lower side (err <= 0) fails here
    return stats


# ---------- reproduce check.py's case counts by my own count of the same parameter set ----------
def same_set_counts():
    checked = inactive = pos = wrong_rows = wrong_per_j = 0
    for b in (6, 10, 13):
        for i in range(b // 2):
            for k in range(4):
                for due in product(range(i + 3), repeat=k):
                    for weighted, w in ((False, Q(1, 3)), (True, Q(0)), (True, Q(2, 3)), (True, Q(1))):
                        tick()
                        ui = center(b, weighted, w, due, i)
                        ui1 = center(b, weighted, w, due, i + 1)
                        a = nactive(weighted, due, i)
                        x = density(b, i + 1) / density(b, i)
                        wr = weighted and ui1 != ui * x ** sum(1 for t in due if t >= i)
                        wrong_rows += wr
                        for j in range(i + 1):
                            err = linear(b, weighted, w, due, j, i) - (ui - ui1)
                            checked += 1
                            inactive += (a == 0)
                            pos += (err > 0)
                            wrong_per_j += wr
    return dict(checked=checked, inactive=inactive, posErr=pos, wrong_rows=wrong_rows, wrong_per_j=wrong_per_j)


# ---------- sharpness of the constant 4: large b, ordinary, k = 2 ----------
def sharp():
    out = []
    for b, i, j, k in ((10**6, 1000, 0, 2), (10**6, 1000, 999, 2), (10**6, 1000, 1000, 2), (10**8, 10**4, 0, 3), (10**6, 1000, 0, 10)):
        due = (10**9,) * k
        err = linear(b, False, Q(1), due, j, i) - (center(b, False, Q(1), due, i) - center(b, False, Q(1), due, i + 1))
        bud = budget(b, False, Q(1), due, j, i)
        out.append((b, i, j, k, float(err / bud)))
    return out


if __name__ == "__main__":
    s = centre_checks()
    for key in sorted(s):
        print("centre", key, s[key] if key != 'maxratio' else float(s[key]))
    print("same-set", same_set_counts())
    for row in sharp():
        print("sharp b,i,j,k,err/budget", row)
    print("evaluations", calls)
