"""X3 experiment E4: can a moment / class-count state prune a subtree, even given for free?

Enumerate every n with len(n^2) + len(n^3) = b (exact, small b).  Group the n by low-tree node N = n mod b^k.
For each node whose 2k certified digits are distinct, the remaining output digits of a nice member must be the
complement Q of the certified set, so for every statistic f the uncertified digits must satisfy
  sum f(d) = sum_{q in Q} f(q).
Statistics: f1 = d (first moment), f2 = d^2, fodd = [d odd], and the joint state (f1, f2, fodd).
A moment-state machine can prune the node only if NO member attains the required value.  Here the attained
values are computed by brute force over the members (i.e. the statistic is given for free, at no cost): this is
an upper bound on what any moment-state relaxation could prune.  Compared with "no member is nice" (truth) and
with the share of members that pass the joint moment test (selectivity).
Usage: python3 -I e4_moments.py b k
"""
import sys
from collections import defaultdict


def digits(x, b):
    out = []
    while x:
        out.append(x % b); x //= b
    return out


def nrange(b):
    # all n with len(n^2)+len(n^3) == b; lengths are monotone in n, so binary search the two ends
    def tot(n):
        return len(digits(n * n, b)) + len(digits(n ** 3, b))
    def first_ge(t):
        lo, hi = 1, 1
        while tot(hi) < t:
            hi *= 2
        while lo < hi:
            mid = (lo + hi) // 2
            if tot(mid) < t:
                lo = mid + 1
            else:
                hi = mid
        return lo
    return first_ge(b), first_ge(b + 1)


def main(b, k):
    lo, hi = nrange(b)
    nodes = defaultdict(list)
    bk = b ** k
    for n in range(lo, hi):
        nodes[n % bk].append(n)
    stats = dict(nodes=0, members=0, nice=0, nodes_with_nice=0,
                 prune_f1=0, prune_f2=0, prune_odd=0, prune_joint=0, pass_joint=0)
    for N, mem in nodes.items():
        d2 = digits(N * N % bk, b) + [0] * k
        d3 = digits(N ** 3 % bk, b) + [0] * k
        cert = d2[:k] + d3[:k]
        if len(set(cert)) < 2 * k:
            continue
        stats['nodes'] += 1
        stats['members'] += len(mem)
        Q = [d for d in range(b) if d not in set(cert)]
        R1, R2, Ro = sum(Q), sum(q * q for q in Q), sum(q & 1 for q in Q)
        a1 = a2 = ao = aj = False
        anynice = False
        for n in mem:
            u = digits(n * n, b)[k:] + digits(n ** 3, b)[k:]
            s1, s2, so = sum(u), sum(x * x for x in u), sum(x & 1 for x in u)
            a1 |= s1 == R1; a2 |= s2 == R2; ao |= so == Ro
            j = s1 == R1 and s2 == R2 and so == Ro
            aj |= j
            stats['pass_joint'] += j
            if len(set(u)) == len(u) and sorted(u) == Q:
                anynice = True; stats['nice'] += 1
        stats['nodes_with_nice'] += anynice
        stats['prune_f1'] += not a1; stats['prune_f2'] += not a2
        stats['prune_odd'] += not ao; stats['prune_joint'] += not aj
    s = stats
    print(f"b={b} k={k} n in [{lo},{hi}) nodes={s['nodes']} members={s['members']} nice={s['nice']} "
          f"nodes-with-nice={s['nodes_with_nice']}")
    print(f"  nodes prunable (no member attains): f1 {s['prune_f1']}  f2 {s['prune_f2']}  odd {s['prune_odd']}"
          f"  joint {s['prune_joint']}   (of {s['nodes']}; truth: {s['nodes'] - s['nodes_with_nice']} have no nice)")
    print(f"  members passing the joint moment test: {s['pass_joint']} ({s['pass_joint']/max(s['members'],1):.5f})")


if __name__ == '__main__':
    main(int(sys.argv[1]), int(sys.argv[2]))
