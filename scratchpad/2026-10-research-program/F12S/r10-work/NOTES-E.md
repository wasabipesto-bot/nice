# Notes of builder E (round 10), newest leg first

**For builder G (X5b `sq_mass_par`):** `R10X4Sq` contains `x5_gen` (X5 for a GENERAL weight `φ : ℤ → ℝ`, `φ ≥ 0`,
with hypothesis `∀ y : ℤ, Summable (k ↦ φ (y + k*(m+1))) ∧ ∑' k, φ (y + k*(m+1)) ≤ κ`, conclusion
`∑' h, φ h * ∑' i, ‖c(i − h/b)‖ * D_T((h − i)s/m) ≤ κ * L * m / T`). X5b is `x5_gen` with
`φ h = Fmin(h/b) * (if Even h then 1/√2 else 1)`, `κ = (1 + 1/√2)/2`; only the parity sum is left to G.
Also there: `x5_F_vals` (the four values of F on a period), `x5_F_sum` (`Σ_k F(t+k) = 1`), `x5_F_zero`,
`x5_F_nonneg`, `x5_orth`, `x4_DT_*`, `x4_fejer`. Status: compiled, DONE (L5 entry below). `x5_gen` remains available; X5 itself is not used by any consumer.

## L13 (`R10O2CaseI`: O2 `odd_caseI`) — DONE (02:38 UTC)

- Statement `odd_caseI`: textually identical to the sketch (`R10Four.lean`), not primed. No hypothesis left: every
  input DONE and imported (X0 `sq_prog`, X1 `cert1`, X2b `median_struct`, X3 `lemma8`, X4 `R10X4Sq`, X5b
  `sq_mass_par`, D's `R10O1Class` helpers). X4b is not used (V(0) is proved directly in `o2_V0`).
- Files (all in `src/`, prefix `o2_`; split for compile time), last compiles (inside the lock, exit 0):
  | file | lines | sha256 (16) | wall |
  |---|---:|---|---:|
  | `R10O2CaseIa` (imports `R10X4Sq`) | 710 | `9617f663c89452b7` | 33.7 s |
  | `R10O2CaseIb` (imports `R10O1Class`) | 356 | `8742130770005c53` | 28.1 s |
  | `R10O2CaseIc` (a, b) | 343 | `46acbea85bee5ed3` | 12.3 s |
  | `R10O2CaseId` (c) | 187 | `01d76057b21c7ea9` | 29.1 s |
  | `R10O2CaseI` (d, `R10X5bPar`) | 500 | `0f8d32b5988b66e6` | 19.2 s (02:37 UTC), 6,720 MB |
  | `R10CheckL13` | 3 | `1c7bed1390d473da` | 4.5 s |
- Axioms of `odd_caseI`: `[propext, Classical.choice, Quot.sound]`. No forbidden token in any part.
  `o2_core` carries `set_option maxHeartbeats 4000000 in`.
- Constants (exact rationals, π from Mathlib's bounds): L = 1.14 (unscaled sum ≤ 1.13 by FB §3.1's
  partial fractions + 35 rational pieces; dilation ≤ .001); `|V(jP)| ≤ 1.13·72.34/B² + .0101`; case I totals
  .2127 (q = 1) and .2407 (q ≥ 3) against `V(0)/2 ≥ .2481`; median subcase .357 + 3.51·.00708 < .5.
- Nothing of mine running on eventeo or ivory.

## L5 (`R10X4Sq`: X4 `sq_weight`, X4b `sq_expand`, X5 `sq_mass`) — DONE (01:40 UTC)

- `src/R10X4Sq.lean`: 799 lines, sha256 (16) `12d0fb35abfac491`; compile (lock) 01:37:29–01:37:46 UTC, exit 0,
  17.1 s, 6,675 MB. No `sorry`/forbidden tokens. Imports `R10Defs`, `Tent` (for `Lumen.Fejer.tent_identity`,
  and through it `F12.Expsum`).
- `src/R10CheckL5.lean`: 6 lines, sha256 (16) `0abfb6d6d32f46a2`; exit 0, 4.6 s, 6,517 MB. Axioms of `sq_weight`,
  `sq_expand`, `sq_mass`, `x5_gen`: `[propext, Classical.choice, Quot.sound]`.
- Statements X4, X4b, X5 copied verbatim from `R10Layer.lean` / `R10Amend1.lean`; no primed statement.
- Exported lemmas (for O2, O3, X5b): `x4_cSin_closed` (`cSin u * ↑(π(1 − 4u²)) = 1 + eX(−u)`),
  `x4_cSin2_closed` (`cSin2 u * ↑(4πu(1 − u²)) * I = 1 − eX(−u)`), `x4_cSin_bound`, `x4_cSin2_bound`
  (`‖c u‖ ≤ 1/u²` for `|u| ≥ 2`), `x4_summ`, `x4_fejer` (`Σ_{κ∈Ioo} wT κ · ee(zκ) = DT z`), `x4_fejer_shift`,
  `x4_DT_nonneg`, `x4_DT_le_one`, `x4_DT_neg`, `x4_DT_add_int`, `x4_vsum` / `x4_expand_gen` / `x4_weight_gen`
  (general `f`), `x5_gen`, `x5_F_*`, `x5_orth`, `x5_equiv`.
- Route: Mathlib `has_pointwise_sum_fourier_series_of_summable` on `AddCircle 1` for `f(t)e(yt)` (continuous, `f(0) =
  f(1) = 0`); coefficients from the closed forms (via `integral_exp_mul_complex`); X5 by the bijection
  `(l, u, k) ↦ (l + u + kb, u + k)` in `ℝ≥0∞`.
