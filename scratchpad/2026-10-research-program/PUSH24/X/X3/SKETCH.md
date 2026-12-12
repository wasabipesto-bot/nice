# X3 sketch: carries as a finite machine (2026-12-12, 02:50 UTC)

## What is already closed, and what is left

The exact carry state is closed: two different suffixes never share an exact future (cross term 2·a·N), so
an exact DP over digit positions is the enumeration (`2026-08-carry-ladder/RESULTS.md`, live/dsig ≈ 1.00).
Truncated inclusion–exclusion over forbidden digits is closed by an identity (A2 I3). What the lens leaves is a
**relaxed** machine: a sound upper bound U(T) ≥ #nice(T) for a subtree T, computed from a compressed state,
with U(T) = 0 on subtrees the tree itself has not yet killed. Any such bound is a relaxation of "the output
digits are a permutation", and the only relaxations with a finite state are of two kinds:

1. **Set-valued domains + Hall.** Each output position gets a domain (the set of values it can take over T);
   prune when the domains admit no system of distinct representatives. The state is the vector of domains
   (or class counts: how many positions are confined to each residue class / interval). At the low end the
   digit recursion digit_k(m²) = (c₂ + 2a·d) mod b confines digit k of n² to a coset of gcd(2a₀, b)·ℤ_b
   *before* digit k of n is chosen (and digit k of n³ to a coset of gcd(3a₀², b)·ℤ_b): partial certificates
   one level beyond the tree node, which the view model of ROUND3 does not count. At the high end domains are
   intervals (the production MSD Hall filter already uses those).
2. **Moment / class-count states.** Track Σ f(d) over used digits for a few f, or counts per digit class. For
   certified digits these are implied by distinctness (the complement's moments are fixed); they can only add
   something if they can be propagated through uncertified positions, which needs a finite transducer for
   the digit functional. I will check which functionals have one (expected: only n mod b^r ± 1 type).

## The idea under test

Measure exactly, at bases 10–24, how much a low-end subtree bound built from (certified digits) + (domains of
the next r output positions, as a finite state computable from the node without enumerating its children)
+ Hall / class counting prunes **beyond** the exact-repeat test of the same node, and how much of the
depth-(k+r) tree's pruning it captures.

## Success

A relaxation that discards, at depth k, a fraction of nodes that the exact test only discards at depth k+1 or
later, large enough to give a factor ≥ 1.3 on the work of the low tree (or the pair term), or any subtree
exclusion that is not a union of tree nodes and occurs at a non-negligible rate.

## Kill criterion

If the domains beyond the certified depth are full (all b values) except for the coset effect, and the
coset/class-count Hall test removes < 5 % of the nodes surviving the exact test at every base 10–24 and every
depth (or its effect shrinks with b), the lens fails: the machine's compressed state carries no more than the
tree node, and the reason is structural (one free digit of n spreads each next output digit over a full coset).
