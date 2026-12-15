# Referee C, pull request 14 (bounded-runs): notes written before reading the proof

Written 2026-12-15, started 03:13 UTC (`date -u`), after reading only §1 of `PROOF.md` (statement, consequence,
sequence form) and the first sentence of §2. CHECK-A.md, CHECK-B.md, `A/`, `B/` not opened.

## The statement, with every quantifier

Notation: base b, m = b − 1, L = ⌈b/5⌉. A root is an integer n whose base-b expansion has exactly L digits
(leading digit non-zero). D_b(n) = number of distinct digit values among the base-b digits of n² and of n³
together (0 ≤ D ≤ b). C_k(n) = number of positions of the expansion of n covered by its k longest maximal
constant runs (all of it if there are fewer than k runs).

> ∀ k ≥ 1  ∃ ε > 0  ∃ δ > 0  ∃ B  ∀ b ≥ B  ∀ n with exactly L = ⌈b/5⌉ digits in base b:
> C_k(n) ≥ (1 − ε)·L  ⟹  D_b(n) ≤ (1 − δ)·b.

ε, δ, B depend on k only. Nothing is said about how they depend on k. The digits outside the k runs are free.

Negation: ∃ k ∀ ε, δ, B ∃ b ≥ B ∃ n (L digits): C_k(n) ≥ (1 − ε)L and D_b(n) > (1 − δ)b. Taking
ε = δ = 1/j, B = j gives a sequence (b_j, n_j) with b_j ≥ j, L_j − C_k(n_j) ≤ L_j/j, D/b > 1 − 1/j, that is

    m → ∞,  L/m → 1/5,  D_b(n)/b → 1,  L − C_k = o(m),  k fixed.                    (1)

Conversely a sequence with (1) refutes the theorem for that k (given ε, δ, B, take j large). So the theorem for k
is *equivalent* to "no sequence satisfies (1) for this k". The ε of the theorem is therefore never chosen
explicitly: it is produced by the contradiction, after k and before nothing else; "ε fraction of free positions"
in the theorem and "o(m) free positions" in the sequence form are the same statement. This reduction is sound and
I will not come back to it except to check the proof really refutes *every* sequence with (1) (it may pass to
subsequences, since a subsequence of a sequence with (1) has (1)).

Consequence claimed: a nice root (n² and n³ together use each digit exactly once) has 5L − 3 ≤ b ≤ 5L, hence
L = ⌈b/5⌉ when..., and D = b, so for b ≥ B(k) it has C_k < (1 − ε)L: more than εL positions outside its k longest
runs; in particular more than k runs. To check: the length bookkeeping (n² has 2L − 1 or 2L digits, n³ has 3L − 2,
3L − 1 or 3L; sum b), and that b ≤ 5L with 5L − 3 ≤ b gives L = ⌈b/5⌉ (5L − 3 ≤ b ≤ 5L ⟹ b/5 ≤ L ≤ (b+3)/5 <
b/5 + 1: yes).

## What would refute it

For one k, bases b → ∞ and roots of length ⌈b/5⌉ made of k constant runs plus o(b) free digits whose square and
cube together show (1 − o(1))·b distinct digit values. Finite searches cannot refute a qualitative statement with
unnamed constants; they can only test lemmas.

## Mechanism I expect (my own derivation, to compare with the proof)

n = P(b)/(b − 1) with P(x) = Σ_j (a_{j+1} − a_j) x^{L−j}, P(1) = 0, the non-zero coefficients confined to at most
k + 1 clusters of total width o(m). n² = P(b)²/(b − 1)², n³ = P(b)³/(b − 1)³. P² has its coefficients in at most
(k+1)(k+2)/2 clusters, P³ in at most C(k+3,3) clusters, each of width o(m), so o(m) positions in all; between
clusters the quotient polynomials have coefficients that are *linear* (square) and *quadratic* (cube) in the
position, with integer coefficients that depend on everything to the left. Reduction to digits (carries) turns
these into "value mod m" up to bounded corrections. So outside o(m) positions the digits of n² are ≈ (α − βE) mod
m on ≤ O(k²) intervals and those of n³ ≈ (quadratic in E) mod m on ≤ O(k³) intervals.

- The o(m) exceptional *output* positions can carry at most o(m) distinct digit values, so they cannot repair a
  deficit of δ′·m found on the regular intervals: D ≤ D_regular + o(m). This is the answer I expect to point (2),
  **provided** the proof really bounds the number of exceptional positions of n² and n³ (not of n) by o(m), with
  carries included. A carry chain through a regular interval is the thing to watch.
- The free digits do, however, set the *coefficients* (slopes, quadratic coefficients) of every regular interval:
  those are arbitrary residues mod m, not living in a fixed compact space. The compactness must come from finitely
  many dichotomies / normalised parameters per interval, and the number of intervals is bounded in terms of k.

## Which convergence is needed (my own lemma, to be used as the yardstick)

Let ν = (1/m) Σ_{positions p of n², n³} δ_{digit_p/m}, a measure on [0, 1] of total mass (len n² + len n³)/m → 1.

**Lemma U.** If ν → μ weakly along a sequence, then limsup D/m ≤ (μ ∧ Leb)([0,1]) = ∫ min(1, ρ) dx, ρ the density
of the absolutely continuous part of μ. (Proof: for an interval I with μ(∂I) = 0 the number of distinct digit
values d with d/m ∈ I is ≤ min(m|I| + 1, m·ν(I)); sum over a partition, let m → ∞, then refine the partition.)
Since μ has mass 1: ∫ min(1, ρ) = 1 iff μ = Leb. Hence

    D/b → 1  ⟹  every weak limit point of ν is Lebesgue measure on [0, 1].

So *weak convergence of the digit marginal is enough for an upper bound on D* (the count of distinct values is
upper semicontinuous in this sense), but only if the proof's contradiction is "the limit of the total digit
measure is not Lebesgue". Weak convergence gives **no lower bound** on collisions inside a piece whose marginal is
uniform: a piece of length λm that takes each of λm/2 values twice and a piece that takes λm values once have the
same weak limit. So a "uniform background" of density c is harmless for the argument if and only if the rest of
the argument shows that the remaining pieces cannot have density exactly 1 − c almost everywhere (or uses a finer
statement about the background than its weak limit).

## Where I expect the proof to be weakest

1. The mixed regime gcd(X, m) → ∞ and m/gcd(X, m) → ∞ for the quadratic coefficient X of a cube interval: is
   "uniform in the limit" proved by Weyl sums with the linear term arbitrary, uniformly over sub-intervals of
   length ≍ m, and is only the weak limit used afterwards?
2. After subtracting a constant background c, the structured pieces must be shown not to sum to 1 − c a.e.
   In the two-run proof presumably c = 0 or the pieces were few; here the number of pieces grows with k and c can
   be anything in [0, 1): the old "deficit" argument may not transfer verbatim.
3. Linear (square) intervals with slope β: its residue mod m is arbitrary; dichotomies (bounded order /
   bounded gcd / both diverge) must be exhaustive after passing to a subsequence, and each case needs its own
   limit law. Bounded gcd is *not* equidistributed (β = 1 gives a consecutive block), so Weyl cannot be applied
   blindly.
4. Finitely many extractions: the number of intervals must be bounded by a function of k *before* any
   subsequence is taken, otherwise the diagonal is not available.
5. Carries: bounded corrections to "value mod m" do not change weak limits, but the proof must say so, and the
   carry into a regular interval from the cluster below it must be bounded or absorbed.
6. Intervals of length o(m) of the root that were discarded (zero limit length): they join the gaps; fine if
   the number of selected intervals is fixed (≤ k) first.
7. The statement D ≤ (1 − δ)b versus digits in [0, m]: m versus b normalisation, harmless.

## Small exact cases worth testing (own code, light)

- The identity n = P(b)/(b − 1) and the linear/quadratic form of the pre-carry coefficients, on random words with
  few runs, small b.
- Digit of n² on a regular interval ≡ linear form mod m up to a bounded correction: measure the correction.
- Mixed-regime cube interval: empirical digit histogram at moderate b (weak uniformity) and its distinct count
  (to see that uniform marginal does not mean few collisions or many).
