# FIRST.md (referee B, pull request 370), written from the record only, before reading any contributed file

Written 06:03 UTC on 2027-01-02, from C4.38 §2 (`contrib/lumen/full-heads/NOTES.md`, lines 79 to 278) and the
coordinator's paragraph on 370 only. No NOTES, Lean or script of 370 read yet.

## The sentences 370 is offered for

C4.38 §2.4, second paragraph: (i) "At most 4j more long children reuse a previous digit, by uniqueness per
coordinate in this parent." (ii) "For within-pair repeats, omit parents meeting |t − 2/3| ≤ b^(−1/2) ...
Elsewhere |(t² − t³)′| ≫ b^(−1/2) with constant sign on the parent. If the next digits agree then
|b^(j+1)(t² − t³) − b(⌊b^j t²⌋ − ⌊b^j t³⌋)| < 1. Both floors are fixed. The affected length is O(b^(−j−1/2)),
so at most O(√b) long children are lost." (iii) "This leaves at least 0.005b clean long children of each
nonexceptional clean long parent, for sufficiently large b at fixed j." Also §2.2's "same-pair repeat is
impossible for large b" (first level).

## My own derivation (fast units; slow coordinate y = G(x) along the cut, G increasing, G′ = a)

Let a child be a fast unit [r, r + 1) (r an integer of the cut) carrying a long portion [x₀, x₀ + d] ⊆ [r, r + 1]
on which ⌊G⌋ = s is constant. Fast digit r − bP_F, slow digit s − bP_S (P_F, P_S the parents' integer indices).
Digits equal ⇔ r − s = c := b(P_F − P_S), one integer for the whole cut.

Put k(x) = G(x) − ⌊x⌋. On a unit, k rises by G(r + 1) − G(r) ≤ sup G′; at each integer it drops by 1. If
G′ ≤ 1 − 1/K throughout, then m_r := k(r) satisfies m_(r+1) ≤ m_r − 1/K. A repeat at r means k ∈ [−c, −c + 1) on
the whole portion. With δ := G(x₀ + d) − G(x₀) (the slow span of the portion):
m_r ≤ k(x₀) < −c + 1 − δ and m_r ≥ k(x₀ + d) − (1 − 1/K) ≥ −c + δ − 1 + 1/K. For the first and last repeats r₀ ≤ r₁:
(r₁ − r₀)/K ≤ m_(r₀) − m_(r₁) < 2 − 2δ − 1/K, so #repeats ≤ r₁ − r₀ + 1 < K(2 − 2δ). Hence:
- if δ ≥ 1/2 (slow span of a long portion at least half a slow unit): #repeats ≤ K (strictly fewer than K + 1);
- with no lower bound on δ only #repeats < 2K; with only "k in the slow unit at one point" the count is ≤ 2K + 1.
So "at most K" needs the long-portion slow span ≥ 1/2 (the record has a·d(a) > 1/2), or a different counting
(e.g. an open-interval bound on x − G(x) and integers in it). The slope bound must hold on the whole stretch
between the first and last repeat (the whole cut), not only at the reference point.

Loss by history: a set H of previously used digits. A child is hit if its fast digit or its slow digit is in H.
Fast digits of distinct children are distinct (distinct units of one cut, cut shorter than b); slow digits of
distinct LONG children are distinct if every long portion has slow span > 1/2 and portions are disjoint (two
portions in one slow unit would need slow length > 1). So hits ≤ 2#H; with #H = 2j this is the record's 4j.
A child hit in both coordinates by the same digit is charged once or twice: either way ≤ 2#H.

Survivors: #both − K − 2#H ≥ 0.006b − 0.001b = 0.005b when 1000(K + 2#H) ≤ b. Pure arithmetic; natural
subtraction in Lean is harmless only if the inequality is stated as survivors + loss ≥ both or similar.

## What would refute it; small exact tests

A straight or curved G with sup G′ ≤ 1 − 1/K and K + 1 repeats of long children; a history digit hit by two
long children in one coordinate (needs a slow span ≤ 1/2); a cut longer than b so fast digits wrap. Tests: G
linear of slope a = 1 − 1/K with every phase offset (exact rationals), G = scaled t^(3/2), t^(2/3) chords on
actual parents; the slope-one control (a = 1: repeats unbounded along the cut, ~ cut length); ties where
x₀ + d hits an integer or G hits an integer at an endpoint (half-open floors).

## Where I expect a formal statement of this shape to be weakest

(1) The hypothesis "slope ≤ 1 − 1/K" asserted at one point or on the portion only, not on the whole interval
between repeats. (2) "Repeat" defined with the slow digit at one point (left end) rather than on the portion,
changing the count from K to 2K. (3) The K bound needing δ ≥ 1/2 that is not among the hypotheses. (4) The
uniqueness of slow digits among long children assumed, not derived from 368's objects. (5) Where `Away` can
hold: near t = 2/3 the slow slope reaches 1, so K must grow like √b or the strip must be removed elsewhere (claim
373); the record's O(√b) strip and count are then NOT delivered by this pull request. (6) The record's
|t² − t³| bound (first level) and the j-dependence (4j) are replaced by the parameters K and #H.
