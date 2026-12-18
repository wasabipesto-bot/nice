# PR 90 referee A: first notes (written before reading the proof)

Statement (non-unit). For every integer m >= 10^9 with 5 ∤ m and m ≢ 2 (mod 4), and every digit 1 <= x < m with
g = gcd(m, x^2) > 1: if J(x) >= ceil(m/10) or K(x) >= ceil(m/10) (definitions of [C12] as in XII15 §0), then there
exist integers Q >= 1, A, tau with Q x^3 = g m A + tau, gcd(A, Q) = 1, and (g, Q, |tau|/g) one of the eleven triples
(3,1,3),(4,1,2),(4,1,4),(4,2,4),(7,1,7),(8,1,8),(9,1,3),(9,1,6),(9,2,3),(9,2,6),(9,3,3). (Same eleven classes as
XII15 (S+) with t = |tau|/g; XII15 proves this from 10^16, divisor-ranks from 9*10^12.)

Synthesis (conditional): if also PR 88 (every unit digit has both ends < ceil(m/10) for m >= 10^9, using PR 84)
holds, then the hypothesis of C12.59 holds for all 10^9 <= m < 9*10^12 with 5 ∤ m, m ≢ 2 mod 4, and with C12.59,
C12.55 (m >= 9*10^12) and XII14 Prop V (other residues) there is no nice two-run number for m >= 10^9.

What would refute (i): a base m >= 10^9 of the allowed shape and a non-unit digit with a long end whose (g, Q, t)
is outside the list (no relation with small Q). Small exact tests: impossible at the claim's range by brute force;
the finite ledger (19,720 + 2,826 combinations) can be recomputed exactly; lemmas tested at small moduli.

Expected weak points: (1) the Fourier constants (absolute weight of the spacing-g lift; factor g loss) evaluated
with tails — need exact/directed recomputation; (2) the margins at m = 10^9 (thin); (3) uniformity in m of each
ledger line (monotone in m?); (4) the g = 4 rows where XII15 Lemma C is used in two ranges; (5) the reduction to
eleven triples (Lemma G divisibility, and the rational-cube / resultant elimination Lemma R' whose size condition
was N0^3 Q^3 |tau| (tau^2 + Q^2 g^3) < m and now must hold at 10^9 with larger boxes).
