# FIRST.md, referee A, pull request 246 (written 2026-12-29 11:55 UTC, before reading the Lean proofs and check.py)

## The recorded statement, my own words (C4.36 section 5.1, display (5); C4.44 section 3.2)

Fix b = pR with gcd(p, R) = 1, a retained (legal) prefix at depth j with remaining letter set S (nonzero, unused
letters), the two lower roots fixing two classes for the final words. Draw h pairs by the projected law WITHOUT
killing (square letter first, then cube letter, in each pair; each letter uniform among the remaining letters of
the bin that the current offset prescribes, then deleted). Let n be the number of pairs before the last one of
interest (record: the "first n pairs", then the last pair; with h = n + 1 for the block of section 5).
For EACH slot sigma in {square, cube} of the last pair, for EACH z in S, and EACH fixed set F with |F| <= n
("the set can include z"; section 5.2 uses F = the whole tuple, which contains z):

  Pr[first n pairs use no letter of F, and slot sigma of pair n+1 equals z] = (b lambda_j)^(-1) (1 + O(D + 1/p)),

with lambda_j = 1 - 2j/b (deterministic, the record's target fraction), D = max over all tests H of
|H(S) - lambda_j^(a_H)| (bins, ordinary words, narrow words), D < 1/10 (else trivial), constants depending on n
only. Quantifiers: for all p, R coprime large enough (cap cannot intervene), all prefixes, z, F, sigma; the O is
uniform in everything except n. Equal final offsets are allowed (cube marginal by sampling without replacement).
The record's ingredients: density lambda^(-2n)(1 + O(D + 1/p)) of the first n pairs vs two ordinary words; the
reference law with the last offset prescribed (one narrow, one ordinary word); offset mass R^(-1)(1 + O(R/p^n));
final letter (p lambda)^(-1)(1 + O(D + 1/p)).

## What would refute the contributed form

- `probability` not the probability of this event under C4.51's run (other draw, killing, or event read not from
  the actual endpoint digits; the last pair required to avoid F; the cube not seeing the square's letter).
- u not equal to the record's lambda (e.g. u a free parameter: then the record's sentence needs u = lambda_j
  derived from the hypotheses, or the record's D measured against lambda; the zero deletion handled).
- A hypothesis that the application does not meet: `WordTests` as an absolute deviation for ALL classes (the
  record's D covers all tests, so probably met), `Windows`, 20T <= 3p, or an off-by-one in N = T - 1 = 2n + 1.
- The constant: K_n must depend on n only; exp(O(n)) is fine for fixed n but says nothing unless D + 1/p is below
  about K_n^(-1).

## Small exact cases

Enumerate every sequence of shifts of the continued draw from a frozen history at small p, R, n = 1 (and n = 2
if reachable): P for each slot, H, M, the identity M = H / p^(2(n+1)), `combine` both sides, the size of K_n.
Hypotheses such as 20T <= 3p, D <= 1/10 with u >= 3/4 need p >= 27 at n = 1; full enumeration at p ~ 30 and
n = 1 is about (p)^4 paths: feasible. n = 2 needs p >= 40 and ~p^6 paths: borderline; grouped counting needed.

## Where I expect a formal statement of this shape to be weakest

1. The identification: legality of the endpoint vs. "distinct digits in S and disjoint words"; the cube slot
   (classes exchanged; the square drawn first must be excluded from the cube's bin).
2. u: a free parameter in `Balanced` rather than lambda_j; D measured against u, not against lambda_j.
3. `WordTests` assumed for every class rather than derived; deviation absolute vs. the record's.
4. The constant K_n = exp(O(n)) with (4/3)^N and (3/2)^T: content only at astronomically small D + 1/p.
5. Offset mass R/p^n absorbed into 1/p via `Windows` (the R^(n+1) <= b^(n-1) step).
