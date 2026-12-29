# Referee B, PR 254: the averaging inequality over a shared shift, on small exact examples of my own.
# Setting: H uniform on [0, p^d); rows i with weights w_i (a row = counted suffix outcome + visible data);
# suffix passes on good_i(H); prefix succeeds with probability pre(H) given the public data (H included).
# Joint = sum_i w_i * E_H[1_good_i(H) pre(H)] (private draws independent GIVEN H).
# Bound (joint): (sum w)(L/p)^d * min pre, valid when |good_i| >= L^d.  Mutant: product of the two
# unconditional probabilities, Pr[SUF] * Pr[PRE], which needs independence that is not there.
from fractions import Fraction as F
import itertools

def check(p, d, L, weights, goods, pre):
    n = p ** d
    joint = sum(w * F(sum(pre[h] for h in g), n) for w, g in zip(weights, goods))
    a = min(pre)
    assert all(len(g) >= L ** d for g in goods)
    bound = sum(weights) * F(L, p) ** d * a
    suf = sum(w * F(len(g), n) for w, g in zip(weights, goods))
    prep = F(sum(pre), n)
    return joint, bound, suf * prep

if __name__ == '__main__':
    # Example 1: one row, prefix negatively correlated with the suffix's good shifts.
    p, d, L = 3, 2, 2
    n = p ** d
    good = set(range(L ** d))                      # shifts 0..3 pass the suffix
    pre = [F(1, 10) if h in good else F(9, 10) for h in range(n)]
    j, bd, mut = check(p, d, L, [F(1)], [good], pre)
    print("ex1 joint", j, "bound", bd, "bound<=joint", bd <= j, "mutant product", mut, "mutant<=joint", mut <= j)
    # Example 2: exhaustive over all good sets of size L^d and all 0/1-valued-ish prefix laws in {1/10, 9/10}
    worst_mut = None; viol_bound = 0; viol_mut = 0; cases = 0
    for g in itertools.combinations(range(n), L ** d):
        for bits in itertools.product((F(1, 10), F(9, 10)), repeat=n):
            cases += 1
            j, bd, mut = check(p, d, L, [F(1)], [set(g)], list(bits))
            viol_bound += bd > j
            viol_mut += mut > j
    print("ex2 cases", cases, "bound violations", viol_bound, "mutant violations", viol_mut)
    # Example 3: two rows of unequal weight with different good sets; the prefix law is the same function of H
    weights = [F(2, 3), F(1, 3)]
    goods = [set(range(0, 4)), set(range(5, 9))]
    pre = [F(1, 20)] * 4 + [F(1, 2)] + [F(1, 20)] * 4
    j, bd, mut = check(p, d, L, weights, goods, pre)
    print("ex3 joint", j, "bound", bd, "bound<=joint", bd <= j, "mutant", mut, "mutant<=joint", mut <= j)
