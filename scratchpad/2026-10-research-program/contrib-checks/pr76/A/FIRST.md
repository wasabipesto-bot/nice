# PR 76 (divisor-ranks), referee A: statement before the check

Order breach, stated first: the statement and the proof are one file (`PROOF.md`); I read it whole in one call
before writing this note. What follows is still written before any recomputation.

## Statement in my words

M = 9·10¹². For every integer m ≥ M (m = b − 1), every digit x of base b = m + 1:
(i) if gcd(x, m) = 1 (unit digit), then J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉;
(ii) if 5 ∤ m and m ≢ 2 (mod 4) and x is interior (0 < x < m) with J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉, then
(g, Q, t) is one of eleven triples (g = gcd(x², m), Q·x³ = g·m·A + τ, gcd(Q, A) = 1, t = |τ|/g);
(iii) consequently (with XII16 L₀, L′, [C3], [C4], [C8], [C9]): for every m ≥ M whose part H prime to 6 exceeds
10,560 there is no nice two-run number in base m + 1.
Synthesis (conditional): for every m ≥ M there is no nice two-run number, given the inputs of §5.

## What would refute it

A unit digit at some m ≥ M with an end ≥ ⌈m/10⌉; a nonunit class digit outside the eleven; a row of the ledger whose
rigorous cost reaches its margin at M (or a size condition that fails between M and ∞); an invalid step in the
rank lemma (product of gcds vs Z·Vandermonde); a wrong charge in (1) (e.g. leaders on outer blocks, both signs);
at g = 9, an H ≤ 10,560 with m ≥ M and R < 7,000·H, or 512C > D.

## Small exact tests

The rank lemma for arbitrary Z and windows of diameter ≤ 80 (random and constructed: Z with many small prime factors,
prime powers, CRT so that four letters share large gcds). The coverage of (Q, t) cells. The cube conditions for the
57 noncube cases. The §5.1 inequality 9·7000·H² ≤ M for H ≤ 10,560 (exact).

## Where I expect weakness

The diagonal (Q = 1, r = 5, claimed ratio 1.016): rounding and tails must be rigorous; the unit first pass (1253 vs
1314). The transfer from one M to all m ≥ M (every M-dependent term monotone). The §5 re-proofs, which cite algebra
from #64/#68 at different thresholds.
