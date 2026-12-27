# Referee A, pull request 202: before reading the proof (written after NOTES.md §1 only; date -u 15:54 UTC)

**Statement in my words.** Write A_p = p^{v_p(b)}, c(b) = min_p A_p. There exist constants K and N (neither effective)
such that for EVERY integer b ≥ N with b mod 4 ≠ 3, b mod 5 ≠ 1 and c(b) ≥ K, base b has a nice number, conditional on
the Z12.15 census (with G1) and on uncompiled changes of statements and calls. No bound on the number ω(b) of
components; no lower bound on any component in terms of b. Consequence: an M with every positive multiple covered;
positive density.

**What would refute it** (as a proof, not as a statement): any step of the compiled chain whose error or saving is a
power of b, of the prime p, or of the scale R = b^g, now replaced by a quantity bounded only in terms of K. The record
until now needed components ≥ b^(1/40) (Z12.17 joint) or ≥ b^(1/10) (Z12.16); the jump to a constant is the claim.

**Weakest places expected.** (1) The transfer: in the record (Z12.16 §4) the per-step error is ≤ b^(−4) and the total
≤ b^(−3) — a saving that is a power of b. With a component of constant size A_p ≈ K the saving per step is at most a
power of K, a constant; a sum over a depth that grows with b (log b or more steps) of a constant error is not small
unless the errors decay geometrically in the depth AND the starting error is already o(1); and any count of terms (the
number of steps, τ(b), or the number of components) multiplying a constant error kills it. (2) The guard: the cut
window "4a ≥ ηb" — whether the clearing height is bounded independently of b. (3) Rows that use p^40 ≥ b (band
separation of Z12.17, retention with ≤ 9 components of Z12.16).

**Small exact tests possible.** The clearing inequality at cuts; the divisor charge τ(A_p^k) against A_p^ε at many
components; the weighted sum in exact fractions with depth up to large L and errors at constant K.
