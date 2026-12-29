# Referee B, pull request 240 (`final-hits`): FIRST.md

Written 2026-12-29 07:03 UTC (date -u), after reading the brief, the assignment, the record's text (C4.36 §3.4, §4,
§5, §5.1; C4.44 §3.2; EXPERIMENTS C4.49 to C4.51) and the recorded definitions (C4.47 `path`, `digit`, `shift`,
`value`, `turn`, `odds`, `draw`; C4.49 `roll`; C4.51 `rate`, `under`, `room`, `density`, `run`), and the
contribution's NOTES.md statement paragraph only. Not yet read: the five Lean modules, `check.py`.

## The steps claimed, from the record, in my words

Setting (C4.36 §3.4, §5; C4.47/C4.51). p, R positive coprime, b = pR, h = n + 1. Two words of m letters in fixed
classes modulo R^m; a history of 2r lower letters and the first k letters of each word (2r + 2k letters), all nonzero
and distinct, at most ⌊p/2⌋ per bin (offset = letter mod R) at the start. For each of h pairs, at position t
(k ≤ t < k + h), first the square letter, then the cube letter: its bin is forced by the word's class modulo R^(t+1)
given the lower letters; the letter is uniform among the spare letters of that bin (nonzero, unused, the square of
the same pair counted as used for the cube); no kill at the cap ("continued"). X, Y = the letters at position
k + n = k + h − 1 of word 1 and word 2 (the last pair: the record's "final letters", §5.1).

Claims to test (for all such starts, all z, y in [0, b)):
1. The continued law of the endpoint equals the proposal average (each pair: a, b uniform in [0, p), the
   endpoint w + Σ b^t R^(m−t) a_t mod b^m) weighted by L = Π rates along the endpoint path, for EVERY payoff, with
   or without the cap and room conditions (an identity of measures, also when mass is lost).
2. L ≤ 3^(2h) on every endpoint path under 3(⌊p/2⌋ + 2h) ≤ 2p and the cap at the start (bin 0 included: p − 1
   nonzero letters).
3. Under the proposal, the l-letter blocks at position k are independent and uniform on
   {v < b^l : v ≡ ⌊w/b^k⌋ (mod R^l)}, l ≤ m − k, carries and wrap included.
4. The count N of class words with top letter z: N·R < p^n + R and p^n < (N + 1)·R; proposal probability N/p^(n+1)
   ≤ 2/b iff p^n ≥ R.
5. Pr(X = z), Pr(Y = y) ≤ 2·9^h/b and Pr(X = z, Y = y) ≤ 4·9^h/b², with total mass 1.

What would refute: one start (legal, under the cap, hypotheses met) and one (z, y) with exact probability above the
bound; any payoff where the two sides of 1 differ; a block value outside the class or a class value missed; a
count N outside the strict window.

Small exact cases: p = 9, R = 1, n = 0 (h = 1); p = 19..; n = 1 needs p in {21, 23, 24, 25, ...}
(3(⌊p/2⌋ + 4) ≤ 2p); R up to p (R ≤ p^n), composite R = 4, 6; starts at the cap; words wrapping modulo b^m;
nonzero frozen prefix k ≥ 1; m > k + h (carries into unread letters); the width condition failing (n = 0, R > 1).

Where I expect the weakness. (i) Not in the arithmetic, which is coarse: 2·9^h/b is vacuous unless b > 2·9^h, so the
single-hit bound is non-trivial only for large b, and small cases test it weakly; the mutant C = 9^n may be unable
to fail. (ii) The identification: is X the record's "final letter in its bin" (position k + n of the word, after
the carries), and is a bound on Pr(X = z) the input (5) needs? (5) needs the joint event "hit z AND the earlier n
pairs avoided a fixed set containing z" with a relative error (1 + O(D + 1/p)), a two-sided density; a coarse upper
bound with 9^h replaces only the middle bound of (4) (the O(1/b) single hit) and the double-hit sentence, not (5),
§5.2, or the low-discrepancy density λ^(−2n)(1 + O(D + 1/p)). (iii) The bin of residue 0 at the cap through the
whole block (the spare count p − 1 − used). (iv) The hypotheses jointly on the record's ranges (n = 800, R² ≤ p^15:
R ≤ p^n trivially; 3(⌊p/2⌋ + 2h) ≤ 2p needs p ≥ about 12h) and the bound below 1 only for b > 2·9^801.
