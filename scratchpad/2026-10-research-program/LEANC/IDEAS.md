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
