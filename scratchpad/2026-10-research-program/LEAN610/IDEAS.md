
## 2026-12-11 23:20 UTC — blueprint 10 (noted while designing `BLUEPRINT-10.md`; none pursued)

**Strengthenings the redesign makes visible**

1. *The whole law, not one value.* `inversion10` holds for every s ≤ b: #{n ∈ A_b : S(n) = s} = q(s) ± M·b⁻², with
   q(s) = Σ_{n∈A_b} P(Bin(b − 6000, ½) = s − S_edge(n)). So the Lean proof gives `conj10` with `b / 2` replaced by any
   target within O(√b) of b/2 (same c up to a constant), and a matching upper bound C/√b (C(2m, x) ≤ C(2m, m) ≤ 4ᵐ),
   i.e. a two-sided local limit statement for S on A_b. Only `qmod_lower` and `final_arith` would change.
2. *All even bases.* T₁₀ uses b = 2ᵏ only in `stabIndex_two_pow`, `G10_eq` and the threshold. For every even
   b ≢ 1 (mod 5), b ≥ B, the same proof works with the core's `stabIndex_log` (Λ = K₁(⌊log₂ b⌋ + 1)) and an edge
   size D growing like log b; about 150 more lines in `Params`. (For odd b the two halves are unequal and the model
   has biased bits; not looked at.)
3. *Other digit statistics.* D4 (the local factor of [digit < b/2] is the uniform factor of base b/2 times a factor
   of modulus ≤ 1) has an analogue for [digit < b/q] with q | b, and for any fixed bit of the digit when b = 2ᵏ; the
   same package would then give exact-balance statements for those statistics.
4. *Threshold.* B = 2^80000 comes from G¹⁶⁰⁰ ≤ b, 1600 = 4·(2e + f) with (e, f) = (84, 232). Ratio-2 levels with cube
   roots (as written) would give 3·(2e + f) = 1200; smaller (e, f) need a sharper inverse theorem. Not worth Lean
   lines for `conj10`.

**Lemmas of general use that Mathlib (v4.36.0) does not have**

5. C(2m, m) ≥ 4ᵐ/(2√m), i.e. `16 ^ m ≤ (2m).choose m ^ 2 * (4 * m)` (`central_sq`; proved in the scratch package).
   Mathlib has only `4 ^ n ≤ (2n + 1) * centralBinom n`, `4 ^ n ≤ 2n * centralBinom n`, `4 ^ n < n * centralBinom n`,
   which lose a factor √n. (The brief's hope that such a bound would do for a crude c is not met: `conj10` asks for
   c/√b.) Also C(2m, m + y)·m ≥ C(2m, m)·(m − y²).
6. Abel's inequality for finite sums, |Σ y_u x_u| ≤ max|partial sums of x|·(1 + total variation of y) (Mathlib has
   the identity `Finset.sum_range_by_parts` only).
7. A Q-periodic function ℕ → ℂ of modulus ≤ 1 is a combination of the Q characters e(lm/Q) with coefficients of
   modulus ≤ 1 (`periodic_fourier`), in the `Finset.range` form.
8. `Nat.digits`: `countP p (digits b N) = ∑ i < length, [p (N / b^i % b)]` (`countP_digits`), the companion of the
   digit-sum lemma.
9. The abstract shell summation `shells_abs` (any index type); the core's `shells` could be re-proved from it.

**The inverse theorem**

10. `invTwo` (both top coefficients of a cubic Weyl sum, from `WeylTop.invTop 3` and `invTop 2` by a finite Fourier
    expansion of the periodic factor and Abel summation) generalises: the same step, iterated from degree d down to
    1, gives **one Q for all coefficients γ_d, …, γ_1** of a polynomial of any degree (the shift l/Q_d of the linear
    coefficient is killed by the common multiple). That is the full quantitative Weyl inverse theorem in the
    monomial basis with explicit exponents, as a corollary of Theorem A of perhaps 300 lines of Lean; it belongs
    in `WeylTop`.

**Remarks on the written proof (`DAN12/C10/PROOF.md`)**

11. The second conclusion of Proposition 4.4 (the linear coefficient, ‖qγ₁‖) is never used: Steps 1 and 4 of
    Proposition 4.5 use only the top coefficient of the quadratic sum. Half of the proof of 4.4 can be deleted.
12. Lemma 1.2 and the pigeonhole over residue classes in Lemma 6.1 can be replaced by the expansion of the
    congruence into characters modulo b − 1 (BLUEPRINT-10 D2); Lemma 1.1 has a description without real roots
    (I_b = {n : b^u ≤ n⁶ < b^v}, D1); Lemmas 3.1–3.3 follow from the uniform local factor of base b/2 (D4).
13. No gap was found in the written argument while re-deriving the steps the design uses; the steps taken over from
    the audited Lean packages (`invTop`, the core's arc and smoothness lemmas) were not re-read in the written form.
