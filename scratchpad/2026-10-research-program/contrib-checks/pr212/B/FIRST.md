# PR 212 (`own-window`), referee B: before reading the proofs

Written 2026-12-28 03:27 UTC (`date -u`), after reading NOTES.md §1 (statement) only.

**Claim in my words.** p prime ≥ p₀ (ineffective), Q with p^8 ≤ Q ≤ p^9, p ∤ Q, b = pQ, 10 | b, s = b/10 (so
rootLen b = 2s and the pinned s = rootLen/2 = s). Fixed absolute w ∈ (0, 1/25], H₀ = 4/w, C₀ = 4 log(2048 H₀),
m = ⌈C₀ s/log p⌉, J = 4000 m, I = {d < b : |d/b − 1/2| ≤ w/2}. Then #{η ∈ [0, p^s) : y = Q^s η satisfies (L) and
(W_J)} ≥ p^(s−1)/(20H₀)^s, where (L): the 2s digits dig(y², i), dig(y³, i), i < s, are pairwise distinct, ≠ 0, ∉ I;
(W_J): dig(y³, 2s + j) ∈ I for every 0 ≤ j ≤ s − J − 1. Consequence: E(y) ∩ {W(y)_j : j < s − J} = ∅ with W the pinned
window (x = 0: positions 2s..3s−1 of y³; at x with P^(2s) | x the window is the same, by the family-G window identity).
Not claimed: V > 0 (item 9 needs the top J positions too); nothing on 1(b), (Q), conjecture 4.

**Structure I will use.** Low digit i of y^k depends on y^k mod b^(i+1), i.e. on η mod p^(i+1) (Q^s | y, CRT).
Window: y³/b^(3s) = η³/p^(3s), so W(y)_j = (s − j)-th fractional base-b digit of η³/p^(3s); the top J (j ≥ s − J) are
the leading digits, i.e. the position of η/p^s in [0, 1) at precision b^(−J); the deep ones (j small) are
⌊Q^(s−j)·η³/p^(2s+j)⌋ mod b, arithmetic functions of η³ mod p^(2s+j+1)-ish, which share η with the low words. Random
model: P(L) ≈ ∏_{k<2s}(b − 1 − |I| − k)/b, P(W_j) ≈ |I|/b ≈ w; the claim (≈ p^s/(p·(20H₀)^s), 20H₀ ≥ 2000) is far
below the model count p^s·P(L)·w^(s−J), so it is not implausible in size.

**What would refute it / where such a proof breaks.** (1) Range: C4.36 (pr204) was checked for R ≤ p⁷ (b ≤ p⁸); here
b ≤ p^10: every exponent that used b ≤ p⁸ must be redone (the box count b^(2m) ≤ p^(16m) of §3.1 there). (2) The
interval I reserved in the low words changes the alphabet of C4.36 (bins, cap, λ ≥ 3/4): re-check. (3) §5 (first
target): the low-word event has probability e^(−O(s)) and the window event ≈ w^(s−J) ≈ e^(−3.2 s) or smaller; any
additive error of a Fourier/oscillation bound must be small RELATIVE to P(L)·w^(s−J), not to 1; the danger is an
error ε with P(L)·w^(s−J) ≪ ε ≪ 1, or a decoupling asserted for the deep window digits (which are arithmetic in
η³ mod p^(2s+j)) by an argument that is valid only for the leading digits (real position of η). Also: a bound per
position j, then a product over j, without a joint argument. (4) §6: from trig tests to digit indicators, leakage
at interval ends; whether J = O(s/log p) is what is lost. (5) Conditioning in both directions: fixing the low tree
(η mod p^(i+1) level by level) then asking the window, versus fixing window then low.

**Plan for the exact counts of (h)** (own Python, standard library, on the M4): splits (p, Q), p prime, p ∤ Q,
10 | pQ, enumerated exhaustively where p^s ≤ ~2·10^7: (5,2), (5,4), (3,10), (5,6), (2,15), (5,8), (3,20), (5,12),
(5,14), (2,35), (7,10), (5,16), (5,18), (3,40), (2,65), (3,50) if time allows. For each: N_L = #(L); N_j = #(W_j) for
each j < s; joint #(L ∧ W_j) per j; #(L ∧ all W_j, j < s − J′) for every J′; against N·P̂(L)·P̂(W_j) and N·P̂(L)·∏P̂(W_j)
(empirical marginals) and against the random-digit model. w: the claim's w ≤ 1/25 makes I = 1 or 2 digits at these
b, so I also run w ∈ {1/25, 1/10, 1/5, 1/3} (formulas only). Identity checks: low word = CRT formula from η mod p^s;
window = fractional digits of η³/p^(3s) (exact integer floor); "In particular": every counted η has E(y) disjoint
from W(y)_j, j < s − J′. **Mutants that must fail:** (M1) window read at a wrong position (start 2s − 1 or 2s + 1,
and positions s..2s−1): the fractional-digit identity must fail; (M2) η in the window replaced by an independent
random residue: joint/(product) must move to 1 within sampling, so any real correlation must disappear (if the real
data already sit at 1, this mutant shows what small splits cannot detect); (M3) I moved for the window only (centre
b/4): the "In particular" implication must fail on some η. (d): search, among η with (L), for classes where window
digits are forced (e.g. η in a short interval, η ≡ c mod p^t): measure P(W_j | L, class) against P(W_j | class).
Small splits test identities and the size of correlations at s ≤ 15; they cannot test the theorem (J ≥ s there, the
bound is vacuous) nor any asymptotic error term.
