# PR 12, referee A: statement before reading the proof

Written before reading PROOF.md beyond its theorem statement (lines 1-14).

## Statement, every quantifier

For every integer b with m = b - 1 >= 10^8,000,000, for every pair of digits a in [1, m], c in [0, m]
(a = c allowed), for every pair of run lengths u, v >= 1 with u + v = L = ceil(b/5): with
n = sum of a*b^(v+i), i<u, plus sum c*b^j, j<v (the base-b word a^u c^v), the number D_b(n) of distinct
values among all base-b digits of n^2 and of n^3 (no padding) is at most (1 - 10^-700000) * b.

## Consequence claimed

Nice n in base b: digits of n^2 and n^3 together are a permutation of 0..b-1, so total length = b and D = b.
Length l of n gives len(n^2) in {2l-1, 2l}, len(n^3) in {3l-2, 3l-1, 3l}, so b in [5l-3, 5l]. The interval
[b/5, (b+3)/5] has length 3/5 < 1, so at most one l; l = ceil(b/5) when b mod 5 != 1, none when b = 1 mod 5
(5 ceil(b/5) = b + 4). So a nice two-run root has length exactly L and D = b > (1 - delta) b: excluded. Two-run
includes one run (c = a). The deduction looks sound; to compare with pr2's length lemma.

## What would refute it

A single (b, a, c, u) with b - 1 >= 10^8e6 and D > (1-delta) b. Not computable directly. Refutation must be of
the proof: a step that fails, or a constant that depends on m.

## Small exact cases

- the excess bookkeeping (padding, deletion never increases excess, 51 positions omitted);
- the binomial expansion (mn)^p = (a b^L + (c - a) b^v - c)^p: check the identity m*n = a b^L + (c-a) b^v - c;
- local digit formula of the powers on intervals between junctions (the X, U, P(k) model) against exact digits
  for moderate b;
- any numeric inequality in the error budget (exponents of T = 10^10, delta, m threshold): exact recomputation;
- Young-inequality constants (l^(101/100)) on small examples.

## Where a proof of this shape is likely weakest

- uniformity in m of the "l^(101/100)" Fourier estimate (constants hidden in Young's inequality, number of
  intervals/blocks growing with b);
- the spacing / single-bin isolation: counts over one block silently replacing a count over all blocks;
- the chain rule with an only-approximately-idempotent integer complement: edits paid by an excess budget delta*b
  that must dominate an error whose size may scale with m or with the number of blocks;
- the case split at m / T^25 (shortest run small vs both large), including u or v = 1 and a = c, c = 0.
