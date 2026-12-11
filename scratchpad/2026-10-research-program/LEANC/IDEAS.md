# LEANC: opportunities noted by the runners (not pursued)

## Runner A-1 (package A, WeylTop), 2026-12-11

1. **A redundant hypothesis.** In Theorem A, `δ ≤ 1` follows from the others: every term has modulus 1, so
   `δM ≤ |S| ≤ M`. The statement could drop it at no cost.
2. **A shorter argument in §1.1.** The induction step needs `f_{d−1} ≥ d − 1`; the written proof gets it
   from Lemma 1.5(c). It follows from the first entry of the maximum alone (`f_d ≥ 2f_{d−1} + 4`, so
   `f_d ≥ d` by induction from `f_1 = 1`), with no closed form (`le_expF`).
3. **Slack at d = 1.** The geometric sum gives `|S|·‖γ₁‖ ≤ 1/2`, so the d = 1 conclusion holds with
   `2^{-1}` in place of `2^{c_1} = 1`. With integer exponents this cannot be recorded as `c_1 = −1`; it
   could if the exponents of c were allowed to be integers, and it would propagate through the recursion.
4. **Lemma 1.2 needs only ε ≥ 0** (written: ε > 0); the ν = 0 case is trivial.
5. **Lemmas of general use that are not in Mathlib** (all in `LEANC/weyl-top/WeylTop/`):
   van der Corput's inequality for finite sums in the form `|S|² ≤ M + 2Σ_h|S_h|` (`van_der_corput`,
   with the identity `norm_sq_sum_eq` and the reindexing `sum_pairs_reindex`); the chord bound
   `4‖x‖ ≤ |e(x) − 1|`; Dirichlet in the form `‖Qγ‖ ≤ 1/(N+1)` with ‖·‖ the distance to ℤ; the count of an
   arithmetic progression within ε of ℤ (`card_ap_near_int`) and of integers in a window (`card_int_le`);
   the Vinogradov-type lemma itself; the differencing of a polynomial given by a coefficient function.
6. **Generalisation, not free:** the proof gives only the top coefficient; all coefficients (or several
   variables) would need the usual downward induction on coefficients, which this argument does not supply.
7. **Unclear points in the written proof:** none found; every step went through as written, including the
   exact constants (the only rearrangement: the main case is stated as `M^{d−1} ≥ X₂^{d−1}`, avoiding a
   real root).

## Blueprint runner (blueprint for B and C), 2026-12-11

1. **W_low can be about four times smaller.** Lemma 3.2 proves |φ₁| ≤ 0.8287 but the proof then uses only
   ρ = 0.96, hence c_ρ = 17Y. With ρ = 0.8287 one has ρ⁴ ≤ 1/2 (0.4716), so c_ρ = 4Y suffices and
   W_low = 2D + (K₁ + 2)⌈4Y·L⌉. (The elementary bound of BLUEPRINT D2 gives 0.889 at distance 0.488/b: c_ρ = 6Y.)
2. **A lower threshold on the base at the price of a larger D.** (K) is used as G^(g/κ) ≤ b with κ = 1/3; the
   same proof works for any κ < 1 with m₀ of size (1.2A + …)/(1 − κ). κ = 1/2 gives the threshold
   x = 2g·ln(x + 4), which is e^91.1 = 2^131.4 for d = 2 instead of 2^218.4; κ → 1 tends to e^37.2 = 2^53.6. The crude
   package uses κ = 1/2 (with G = ⌊log₂ b⌋ + 5 its closed-form threshold 2^(2g(2⌈log₂g⌉+3)) is 2^220, 2^1380,
   2^8284 for d = 2, 3, 4).
3. **The comparison (Proposition 7.5) needs only b ≥ 10**, not b ≥ 128 or b ≥ B₀: (τ) holds with τ = 1/(b + 1)
   and slack b⁻³ from b = 10 on, and ρ = 24/25 from b = 10 on. Large b is needed only for (K) and for
   2^(2a+c+4) ≤ b. In the same place D ≥ K₂ + 2 suffices (written: K₂ + 4).
4. **The arc-mass lemma holds with the constant 2** (the written text notes "in fact at most 1·2" and keeps
   4): E_small and E_big halve, E_add could be b^(−1.2A−3/2) instead of 2b^(−1.2A−3/2).
5. **Lemma 10.1 has a two-line proof without derivatives** (P(m) − P(n) ≥ (m − n)m^(d−2)(m − H(d − 1)²)), and it
   holds for m ≥ max(2H + 1, H(d − 1)²), weaker than m ≥ (dH)².
6. **Theorem B (i) is really a statement about any two-sided bound for U_N on [s − 2D(b − 1), s]**
   (`core_B`: error (Hi − Lo)/Lo). Any sharper local limit theorem (an Edgeworth term, a wider window) can be
   plugged in without touching §§2–7; and with the elementary bounds of D6 one gets a Theorem C with no
   analysis at all (window 0.35 σ).
7. **Lemma 7.3 needs no integral and no sup over all θ**: the comparison is needed only at the w(b − 1) + 1
   points θ = k/(w(b − 1) + 1).
8. **Hypothesis a′ ≤ log₂ b**: not needed when the range condition is assumed directly (the crude theorem
   assumes w ≥ 10¹²D² and has no such hypothesis); this is the written Remark, made visible.
9. **Lemmas of general use absent from Mathlib:** the product formula for the discrete Fourier transform of a
   digit-product function (and Σ_N ∏_i f_i(digit_i N) = ∏_i Σ_a f_i(a), seven lines from
   `finFunctionFinEquiv`); `(Nat.digits b N).sum = Σ_{i<w} N / b^i % b` for N < b^w; |∏x_i − ∏y_i| ≤ Σ|x_i − y_i|
   for |x_i|, |y_i| ≤ 1; the elementary bound |Σ_{a<b} e(at)| ≤ b − (b − 1)³‖t‖²/2 for ‖t‖ ≤ 1/b; symmetric
   unimodality of a sum of uniform digits, sup U_N ≤ 13/(b√N), and a local limit theorem for it; the
   separation |r − r′| ≥ 1/Q² of rationals with denominators ≤ Q; "δ | b^i and δ < 2^n imply δ | b^n".
10. **Places where the written proof is thinner than a formal proof needs** (no error found): Lemma 4.1 (a)
    speaks of arcs of ℝ/ℤ while Lemma 5.1 delivers |α − r| in ℝ (the Lean statement uses the latter); the
    small-sum step needs T_j → ∞ and the finiteness of the set of h (used silently); Lemma 7.3 uses that the
    model is a trigonometric polynomial with frequencies in [0, w(b − 1)] (true, not stated); §9.2 uses
    U_w = U_{2D} ∗ U_N and 0 ≤ Σ^edge ≤ 2D(b − 1) for padded digits (stated in one clause each).
11. Several rounded intermediate constants of §9.3 have room: the final 25 and 0.43 survive with
    ε_U·e^u ≤ 1.41·10⁻⁴ instead of 1.03·10⁻⁴, and b²/(b² − 1) ≤ 1 + 10⁻⁸ instead of 1 + 10⁻¹³¹.
