# FIRST (referee A, pull request 242), written before reading the Lean proofs

## The recorded step the contribution says it formalises

C4.36 §5.1 (second half, case D < 1/10) and C4.44 §3.2: from a retained prefix at pair depth j = i − h with
remaining set S, D = max over ALL tests H of |H(S) − λ_j^(a_H)| (the length-one bin tests among them, so for every
bin c modulo R: |#(S ∩ bin c)/p − λ_j| ≤ D, with the O(1/p) of zero's deletion), 3/4 ≤ λ_j ≤ 1 (C4.44: λ_j ≥ .8).
If D < 1/10, "no cap can intervene" in the h pairs for large p, and on distinct words in S the first n pairs of the
continued draw have density λ_j^(−2n)(1 + O(D + 1/p)) (C4.44: 1 + O(C_n(D_j + 1/p)), C_n ≤ exp(O(n²))) relative
to the two independent ordinary reference words, zero on other words. Both bounds (upper and lower), relative error.

My statement of what a formal version must say: for every legal start whose spare fraction in every bin is within
D of u ∈ [3/4, 1], D ≤ 1/10, and with a linear room condition t ≤ c·p, for every i ≤ t (in particular i = 2n
inside t = 2h = 2n + 2), the product L_i of the first i rates along every extension satisfies
|u^i L_i − 1[legal through i]| ≤ ε(i)(D + i/p)·1[legal], ε(i) explicit, at most exp(O(i)); and the transfer to
expectations: for every nonnegative payoff f (of the first i letters or of the end), |u^i P(f) − Q(I f)| ≤
ε·Q(I f), P the continued draw of C4.51 (`run`), Q the independent proposal average.

## What would refute it

- a legal path where u^i L_i is outside [1 − E_i, 1 + E_i] (e.g. a bin whose spare count drops by t, with
  q/p ≈ u − D − t/p, factor u·p/q larger than 1 + 2η?): check |y − 1| ≤ 2η where y = up/q, q/p ∈ [u − η, u + η]:
  |y − 1| = |u − q/p|/(q/p) ≤ η/(1/2) = 2η needs q/p ≥ 1/2, i.e. u − η ≥ 1/2: 3/4 − 1/4 = 1/2: ok at equality;
- the bin of residue 0 (p − 1 nonzero letters): if the spare count is the record's #S∩bin with zero counted, the
  bin-0 fraction differs by 1/p;
- the cube's count when square and cube are in the same bin (must be after the square's removal);
- an illegal path with nonzero likelihood (zero letter, repeat; the first letter illegal);
- the cap: 20t ≤ 3p must give used ≤ ⌊p/2⌋ throughout: used = avail − q ≤ p − p(u − η) ≤ p(1/4 + ... ) hmm:
  used_c(i) = m_c − q_c(i) ≤ p − p(u − η) ≤ p(1 − 3/4 + 1/4) = p/2: equality reachable; floor for odd p.

## Small exact cases

p = 16, R = 3, t = 2; p = 27, R = 4, t = 4; p = 40, R = 3, t = 6 with u = 3/4, D = 1/10 (all thresholds equal);
R = 1; composite R; the bin of 0; a frozen prefix; a start not balanced.

## Where I expect it to be weakest

(1) `Balanced` is a hypothesis: the record's D comes from the recurrence (6) and is not small enough for an
exp(O(t)) constant at t = 1602 unless D ≤ (2/3)^1602-ish; the record only says O(D + 1/p) with the O depending on
n (C4.44 allows exp(O(n²))) — so formally consistent, but a usable bound needs D·(3/2)^(2n) small. (2) Whether the
reference law is the record's: Q(I f) is the proposal (uniform digits, legality indicator), not "two independent
ordinary words in S"; the record then needs the test values to evaluate Q(I f). (3) Whether i < t is covered in
`transfer` (payoff of the first n pairs) or only via `relative`. (4) `unmask`/`unrestricted` mask and draw
conventions versus C4.51 `at_stop`.
