# PR 242, referee B: statement before reading the proofs (written 07:12 UTC, 2026-12-29, from `date -u`)

Sources read so far: the assignment's summary of the claim, C4.36 (`offset-words/NOTES.md` §2, §4, §5, §5.1, §5.2),
C4.51 (`continued-draw/NOTES.md`, `FreeLetter.lean`, `FreePair.lean`, `FreeRun.lean`) and the C4.47 definitions
(`shift`, `digit`, `path`, `turn`, `fresh`, `legal`, `used`, `spare`; `offset` and `available` of `bin-signs`).

## The recorded objects (B rebuilds these)

b = pR, p, R coprime. Words (w1, w2) in Z/b^m. A pair step at position k proposes a, b' in [0, p): w1 + b^k R^(m-k) a,
w2 + b^k R^(m-k) b'; digit k of the result runs bijectively through the bin (residue mod R) of the current digit k.
Path = lower prefix x (2r letters), then square digit, cube digit, position by position. m_c = p - [c = 0];
q_c(n) = uses of bin c among the first n letters (all letters, legal or not). rate(d, n, z) = p/(m_c - q_c(n)) if z is
nonzero and unused among the first n letters, else 0. Pair density = rate(square, before it) * rate(cube, after the
square). run = average over proposals of the product of pair densities times f(terminal words). Q = the same average
with every density replaced by 1 = two independent uniform ordinary words (class of w mod R^m kept).

## The claim in my words (every quantifier)

For all coprime p, R >= 1, every lower prefix x, every pair start k, every starting words w such that the path is
legal at the start and, for EVERY bin c, |(m_c - q_c(start))/p - u| <= D, with 3/4 <= u <= 1, 0 <= D <= 1/10 and
20t <= 3p (t = number of new letters, 2h for h pairs):
1. for every proposal path (legal or not) and every i <= t and every c, |(m_c - q_c(start+i))/p - u| <= eta := D + t/p,
   and eta <= 1/4; no bin reaches floor(p/2)+1 uses (no cap) and every bin keeps a spare at every legal step;
2. for every proposal path and every i <= t, with L_i the product of the first i rates and I_i the indicator that the
   first i new letters are legal: |u^i L_i - I_i| <= 4((3/2)^i - 1) eta I_i (so L_i = 0 off legal);
3. for every f >= 0 on terminal words: |u^t P(f) - M| <= 4((3/2)^t - 1) eta M with M = Q(I f), no normalisation;
   with coprimality, P(1) = 1 (`certain`); masks and the killed draw (C4.51 `at_stop`) agree with P (`unmask`,
   `unrestricted`).

## What would refute it

A legal balanced start and one proposal path where |u^i L_i - I_i| exceeds E_i eta I_i; a balanced start where some
bin passes floor(p/2) uses inside t letters, or a fresh letter meets an empty bin; a payoff with the transfer bound
violated; a definition of the spare fraction that differs from the record's test-1 value |S cap bin|/p (zero deleted,
S the remaining set), or a target u that is not lambda_j = 1 - 2j/b of the starting depth.

## Small exact cases

p in [8, 40], R in {1, 2, 3, 4, 6}, t in {2, 4}; starts with a nonzero frozen prefix, bins chosen to put the square
and the cube in one bin, the bin of residue 0, all three thresholds at equality (u = 3/4, D = 1/10, 20t = 3p: p = 40,
t = 6 needs 3 pairs); full enumeration of all p^t proposal paths (and of the digit-word process for small m).
Mutants as in point (h).

## Where I expect the weakness

(i) `Balanced` is a hypothesis: the record has D only as the actual discrepancy of the fixed prefix, max over the
test family (which includes the bins), with the case split D >= 1/10 vs D < 1/10 in §5.1; nothing derives a SMALL
D, and the contribution's error (3/2)^t (D + t/p) is useless at t = 1602 unless D < 10^(-280).
(ii) t/p instead of 1/p: harmless only for fixed t. (iii) The bound is the density relative to the PROPOSAL Q on
legal endpoints, not the record's statements (4)/(5) with the narrow word, the offset mass and the product loss.
(iv) Constants: the crude |x| <= 3/2 in the telescoping gives (3/2)^t; the true worst case should be close to
(1 + 2 eta)^t - 1; mutants on the constant 4 or (3/2)^t may be unable to fail.
