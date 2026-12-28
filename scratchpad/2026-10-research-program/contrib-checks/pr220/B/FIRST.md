# PR 220, referee B: statement before reading the proofs (written 2026-12-28 11:50 UTC)

Read so far: `W3/C4-QS.md` whole; the pinned `Statements.lean` §4 and `Basic.lean` definitions; NOTES §1 and §2.

**Pinned objects.** 10 | b, L = rootLen b = (b+3)/5 = b/5, s = L/2 = b/10, B = b^s, n = xB + y.
`JoinPasses b x y` = n ∈ A b ∧ forcedDigits nodup ∧ no forced digit in `joinWindow` (all s cube digits at
positions L..L+s−1 of n³). forcedDigits = lowDigits(n², s) ++ lowDigits(n³, s) ++ commonTop squares ++ commonTop
cubes (capped at s). E(y) = the two low words (depend on y only since B | xB); D(x) = the two commonTops.

**What is claimed, in my words.** b = pQ, p > 5 prime, p ∤ Q, 10 | b, p⁶ ≤ Q ≤ p^A, 7 ≤ A = O((log log p)^(1/10)).
Public data, drawn once: a uniform permutation of the b digits giving ordered markers M (d ≤ ⌊b/100⌋),
Z (⌊3b/4⌋ letters), T (the rest); a uniform residue r mod b−1.
(i) For every fixed V ⊆ M: Pr_{public, private}[SUF(V) returns y] ≥ 2^(−o(b)) (and the background is "suitable"
for P), y = Q^s η < B, y ≡ r, E(y) repeat-free, V ⊆ E(y) ⊆ T ∪ V. The quantifier order is
∀V: E_pub[p_V(pub)] ≥ 2^(−o(b)); NOT ∀pub ∀V p_V(pub) ≥ 2^(−o(b)) (which is what Proposition E asks: fixed
data, per-vector bound), and not even "with probability 1 − o(1) over pub, p_V(pub) ≥ 2^(−o(b))".
(ii) With P and a shared random shift H: for fixed (U, V) and fixed I of size o(b), Pr[both trials succeed and the
window at every position of I lies in T ∖ E(y)] ≥ 2^(−o(b)); quantifier ∀(U,V) single pair.
(iii) §9: a pinned-type running bound for the join whose window test is restricted to a computable set of o(b)
positions would refute randomized OV.

**What would refute it.** (i) a vector V for which E_pub p_V is 2^(−Ω(b)) (e.g. the trial's slot tests force an
impossible letter pattern, or the root count N = p^(s−1) times success is too small). (ii) the window at a
position in I depending on x (then "all retained cross-pairs satisfy the selected window" cannot be checked per
side, and a per-pair probability does not give all N² pairs at once). (iii) the reduction needing a per-vector
guarantee for ONE public draw for all N vectors at once: an average over public data does not give that a single
draw serves all N vectors with probability bounded below; the expected encoding cost Σ_u 1/p_u(pub) has no finite
mean if p_u(pub) = 0 with positive probability. Also: one-sided error — a "yes" answer is forced only if the
modified predicate holds exactly on orthogonal pairs, for every pair, under the drawn data.

**Small exact cases.** p = 7, Q = 10, b = 70, s = 7: roots u mod 7^7 = 823543, N = 7^6 = 117649 roots starting
at u ≡ 2 mod 7; count of "clean" roots (repeat-free nonzero E); the shift counts; the window formula under the
shift at another split (e.g. p = 11 or Q = 20) exhaustively; the match counts on seven symbols.

**Where I expect it to break.** (1) the passage from averaged public data to a decision reduction (§9);
(2) whether the selected window is a function of one side only for every pair (the shift identity); (3) §3:
O re-derived only for A ≤ 9 with fixed block sizes, here growing A and n with absorbed exp(O(n²)) constants;
(4) §7: P proved for a deterministic background and the homogeneous grid, used here with random Z and a translate.
