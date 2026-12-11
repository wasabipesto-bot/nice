# WeylTop: Theorem A of `DAN12/C10U/PROOF.md` in Lean 4

An inverse theorem for the top coefficient of a Weyl sum with explicit exponents (PROOF.md §0.2, §1),
with the closed forms of the exponents, the table for d ≤ 6 and the four properties for d ≥ 2
(Lemma 1.5). Lean `v4.36.0`, Mathlib `v4.36.0`. No `sorry`; the main statements depend only on
`propext`, `Classical.choice`, `Quot.sound`.

## Build

```
lake exe cache get        # Mathlib's prebuilt cache (lake update also runs it)
lake build                # about 1 minute on 6 slow cores once Mathlib is cached
lake env lean Check.lean  # prints the axioms of every main statement
```

## Main statements

| Lean name | file | written proof |
|---|---|---|
| `expo`, `expA expE expC expF` | `WeylTop/Expo.lean` | the recursion of §0.2 |
| `top_coefficient_inverse` | `WeylTop/Main.lean` | Theorem A |
| `expE_closed` (`3·e_d = 2·(4^(d−1) − 1)`, d ≥ 1) | `WeylTop/Expo.lean` | Lemma 1.5(a) |
| `expF_closed` (`f_d = (d − 1)e_d + 2d`, d ≥ 2) | `WeylTop/Expo.lean` | Lemma 1.5(b) |
| `expo_table` (d = 1 … 6, by `decide`) | `WeylTop/Expo.lean` | the table of §0.2 |
| `expo_props` (`g_d ≥ 10`, `f_d ≥ e_d`, `f_d ≥ d`, `e_d + f_d ≥ 8`, d ≥ 2) | `WeylTop/Expo.lean` | Lemma 1.5(c) |

`distInt x = |x − round x|` is ‖x‖; `ee x = exp(2πix)` is e(x) (`WeylTop/Basic.lean`). The theorem's
hypothesis spells the sum out with `Complex.exp` and does not use `ee`.

## Outline against the written proof

| written | Lean |
|---|---|
| Lemma 1.1 (Dirichlet) | `dirichlet`, from Mathlib's `Real.exists_int_int_abs_mul_sub_le` |
| Lemma 1.2 (Vinogradov-type) | `vinogradov`; the counting in `count_good_le` (classes `h ≡ r + 1 mod q`) and `card_ap_near_int` (one class) |
| Lemma 1.3 (van der Corput) | `van_der_corput`, from `norm_sq_sum_eq` (induction on M) and `sum_pairs_reindex` (pairs m < m′ by h = m′ − m) |
| Lemma 1.4 (differencing) | `differencing`, for degree d + 1, with the coefficients written out |
| §1.1, d = 1 | `invTop_one`, via `linear_sum_bound` and the chord bound `four_distInt_le_norm_ee_sub_one` |
| §1.1, Step 1 | `many_good_shifts` (the count of good h), `shift_bounds` (the bounds after Theorem A for d − 1) |
| §1.1, Steps 2–3 | inside `main_case` (pigeonhole: Mathlib's `Finset.exists_le_card_fiber_of_nsmul_le_card_of_maps_to`) |
| §1.1, small M | `small_case` |
| §1.1, the induction | `invTop_step`, `invTop`; the exponent inequalities `step_f1 step_c1 step_ef2 step_ac2 step_ef3 step_ac3` |
| Lemma 1.5 | `expE_closed expF_closed expo_props`; `le_expF` for f_d ≥ d (d ≥ 1) |

## Constants

Exactly the recursion of §0.2: `e_d = 4e + 2`, `a_d = 2a + 6e + 5 + Nat.clog 2 d`, `f_d` and `c_d` the
maxima of three entries, with the two ceilings of quotients by d − 1 as natural-number ceiling divisions
`⌈/⌉`. The intermediate quantities of §1.1 are the written ones (X₁, X₂^(d−1), Q₀ = 2^(a+3e)δ^(−2e),
ε = 2^(c+3f)δ^(−2f)M^(−(d−1)), η = δ²/(4Q₀), H = M − 1).

## What differs from the written proof, and why

- **Natural-number subtraction** in the second and third entries of the maxima. Each maximum also contains a
  non-negative first entry, so `max(x, y − z)` in ℕ equals the integer one.
- **`expo 0`** is a junk value; every statement assumes d ≥ 1 (Lemma 1.5: d ≥ 2 where written so). In the
  definition the degree is `d + 2` and the divisor d − 1 is written `d + 1`.
- **The main case** is `M ≥ X₁` and `M^(d−1) ≥ X₂^(d−1)` (no real root is taken); this is the written
  condition.
- **d = 1** uses `|e(x) − 1| ≥ 4‖x‖` (from Mathlib's `|e^{iθ} − 1| = 2|sin(θ/2)|` and Jordan's
  inequality) and the geometric sum, giving `|S|·‖γ₁‖ ≤ 1/2`, instead of (A6); the conclusion is the
  same.
- **Lemma 1.2** is proved for `0 ≤ ε` (written: `0 < ε`). Its counting splits [1, H] into the classes of
  h − 1 mod q and bounds each class with u ≤ ⌊(H − 1)/q⌋; the total is the written bound
  `(|ν|H + 2q)(2ε/|ν| + 1)`.
- **f_{d−1} ≥ d − 1** (used in Step 1) is proved from the recursion's first entry (`f_d ≥ 2f_{d−1} + 4`)
  by induction (`le_expF`), not from Lemma 1.5(c).
- **Not formalised:** the remarks of Lemma 1.5 that are not in the target list — which entry of the
  maximum is largest (used inside the proof of `expF_closed`, not stated), that e_d, f_d, g_d increase,
  and `f_d ≥ e_d + 2d` (immediate from `expF_closed`).
