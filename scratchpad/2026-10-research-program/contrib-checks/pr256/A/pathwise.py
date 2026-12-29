"""Referee A, pull request 256: the pathwise statements on exact data (own code).

Objects as defined in moving-centres/LastHits.lean, Coordinates.lean and signed-sums/Terms.lean (read):
  fresh(d, n, x)  : x != 0 and x not in d[0:n]
  alive(i, a)     : for every coordinate q, letter fresh at 2*min(i, due_q)
  value(i)        : sum of weights of alive atoms;  centre(i): weighted (sum w)*prod lambda_min(i,due_q)
                    or ordinary lambda_i^arity, lambda_l = 1 - 2l/b
  dev(i) = value(i) - centre(i);  Z_i = dev(i+1) - dev(i)
  marginal(q, y) = sum of w_v over atoms with letter y at q;  M := p * max marginal (least M of ChargeBound)
Checked on every path and every depth with 2(i+1) <= b (paths arbitrary: zero, repeats allowed, as in Lean):
  charge_loss   0 <= lost_i <= charge(d[2i]) + charge(d[2i+1])
  center_step   0 <= centre(i) - centre(i+1) <= 2a/b
  range_change  -2aM/p <= Z_i <= 2a/b;   pointwise |Z_i| <= 2a(M+1)/p
  earlier_block |dev(j+n) - dev(j)| <= n * 2a(M+1)/p   (all j, n with 2(j+n) <= b)
Mutants counted (each must fail somewhere): P without +1; upper end a/b; lower end -aM/p;
earlier_block with (n-1)P/p; a per-atom mass bound in place of the per-coordinate one.
"""
import random
from fractions import Fraction as Fr

random.seed(256)
SHOW = False
fails = {k: 0 for k in ("charge_loss", "center_step", "range_change", "pointwise", "earlier_block")}
mut = {k: 0 for k in ("P_no_plus1", "upper_a_over_b", "lower_aM_over_p", "earlier_n_minus_1", "per_atom_M")}
checks = 0


def run_case(p, R, test, path):
    global checks
    b = p * R
    arity, atoms, due, weighted = test
    a = arity
    lam = lambda l: 1 - Fr(2 * l, b)

    def fresh(n, x):
        return x != 0 and x not in path[:n]

    def alive(i, letters):
        return all(fresh(2 * min(i, due[q]), letters[q]) for q in range(a))

    def value(i):
        return sum((w for letters, w in atoms if alive(i, letters)), Fr(0))

    def centre(i):
        if weighted:
            out = sum((w for _, w in atoms), Fr(0))
            for q in range(a):
                out *= lam(min(i, due[q]))
            return out
        return lam(i) ** a

    def dev(i):
        return value(i) - centre(i)

    def marginal(q, y):
        return sum((w for letters, w in atoms if letters[q] == y), Fr(0))

    def charge(y):
        return sum((marginal(q, y) for q in range(a)), Fr(0))

    def lost(i):
        s = Fr(0)
        for letters, w in atoms:
            hit = any(i < due[q] and (path[2 * i] == letters[q] or path[2 * i + 1] == letters[q]) for q in range(a))
            if alive(i, letters) and hit:
                s += w
        return s

    M = p * max((marginal(q, y) for q in range(a) for y in range(b)), default=Fr(0))
    Matom = p * max((w for _, w in atoms), default=Fr(0))
    L = len(path) // 2
    P = 2 * a * (M + 1)
    devs = [dev(i) for i in range(L + 1)]
    for i in range(L):
        if 2 * (i + 1) > b:
            break
        checks += 1
        lo = lost(i)
        Z = devs[i + 1] - devs[i]
        # identity Z = centre drop - lost (actual_change with exact_loss)
        assert Z == (centre(i) - centre(i + 1)) - lo
        if not (0 <= lo <= charge(path[2 * i]) + charge(path[2 * i + 1])):
            fails["charge_loss"] += 1
        drop = centre(i) - centre(i + 1)
        if not (0 <= drop <= Fr(2 * a, b)):
            fails["center_step"] += 1
        if not (-2 * a * M / p <= Z <= Fr(2 * a, b)):
            fails["range_change"] += 1
        if not (abs(Z) <= P / p):
            fails["pointwise"] += 1
        if abs(Z) > 2 * a * M / p:
            mut["P_no_plus1"] += 1
        if Z > Fr(a, b):
            mut["upper_a_over_b"] += 1
        if Z < -a * M / p:
            mut["lower_aM_over_p"] += 1
        if abs(Z) > 2 * a * (Matom + 1) / p:
            mut["per_atom_M"] += 1
        if SHOW:
            print("  i=%d Z=%s  -2aM/p=%s  2a/b=%s  P/p=%s  per-atom P/p=%s" % (
                i, Z, -2 * a * M / p, Fr(2 * a, b), P / p, 2 * a * (Matom + 1) / p))
    for j in range(L + 1):
        for n in range(0, L - j + 1):
            if 2 * (j + n) > b:
                continue
            if abs(devs[j + n] - devs[j]) > n * P / p:
                fails["earlier_block"] += 1
            if n >= 1 and abs(devs[j + n] - devs[j]) > (n - 1) * P / p:
                mut["earlier_n_minus_1"] += 1


def random_test(p, R, L):
    b = p * R
    a = random.randint(0, 3)
    k = random.randint(0, 5)
    pool = list(range(b))
    small = random.sample(pool, min(len(pool), random.randint(1, 6)))  # few letters: repeats across atoms
    atoms = []
    raw = [random.randint(0, 6) for _ in range(k)]
    tot = sum(raw) + random.randint(0, 6)
    for x in raw:
        letters = tuple(random.choice(small) for _ in range(a))
        atoms.append((letters, Fr(x, tot) if tot else Fr(0)))
    due = tuple(random.randint(0, L + 1) for _ in range(a))
    return (a, atoms, due, random.random() < 0.5)


cases = 0
for p, R in ((5, 1), (7, 1), (5, 2), (7, 2), (5, 3), (11, 1), (7, 3)):
    b = p * R
    L = min(4, b // 2)
    for _ in range(500):
        test = random_test(p, R, L)
        letters = sorted({y for atom, _ in test[1] for y in atom} | {0, 1})
        path = [random.choice(letters + [random.randrange(b)]) for _ in range(2 * L)]
        run_case(p, R, test, path)
        cases += 1

# Constructed cases.
SHOW = True
print("constructed (1): M=0, ordinary centre, arity 1, R=1, p=13")
# (1) M = 0, ordinary centre, arity 1, R = 1: |Z| = 2/p, so P needs the +1.
p = 13
run_case(p, 1, (1, [], (5,), False), [1, 2, 3, 4])
# (2) per-atom bound useless: 50 atoms of weight 1/50 share letter 4 at coordinate 0 (p = 101).
print("constructed (2): 50 atoms of weight 1/50 sharing letter 4 in coordinate 0, p=101")
atoms = [((4, 5 + v), Fr(1, 50)) for v in range(50)]
run_case(101, 1, (2, atoms, (9, 9), True), [4, 1, 2, 3])
# (3) lower end -2aM/p attained up to the centre term; earlier_block (n-1)P/p mutant.
p = 101
Mw = Fr(2, p)
atoms = [((y,), Mw) for y in (1, 2, 3, 4)]
print("constructed (3): four atoms of weight 2/p on letters 1..4, p=101, arity 1, path 1,2,3,4")
run_case(p, 1, (1, atoms, (9,), True), [1, 2, 3, 4])
print("random cases", cases, "depth checks", checks)
print("failures of the statements:", fails)
print("mutant failures (each must be > 0):", mut)
