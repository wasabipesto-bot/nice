# WeylTop notes (relay hand-over file for package A)

Started 2026-12-11 16:02 UTC by runner A-1. Package on eventeo: `~/research/leanc/weyl-top/` (git, local
only). Mirror of the sources: this directory. Lean/Mathlib v4.36.0; Mathlib from the cache (`lake update`
ran `cache get`).

## Build

```
ssh claude@eventeo
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/leanc/weyl-top
nice -n 10 lake build                  # whole package
nice -n 10 lake build WeylTop.Main     # one module
```

## Lean-level plan (A0)

| file | lemma | role |
|---|---|---|
| Expo | `expo`, `expA/E/C/F`, `*_succ` (rfl) | the recursion of §0.2 |
| Expo | `step_f1 step_c1 step_ef2 step_ac2 step_ef3 step_ac3`, `le_expF` | the exponent inequalities of §1.1 |
| Expo | `expE_closed expF_closed expo_table expo_props` | Lemma 1.5, table |
| Basic | `distInt`, `ee`, `distInt_*`, `norm_ee`, `ee_mul_conj`, `four_distInt_le_norm_ee_sub_one` | §0.1 |
| Basic | `dirichlet` | Lemma 1.1 (from `Real.exists_int_int_abs_mul_sub_le`) |
| Basic | `card_int_le card_nat_le card_ap_near_int` | counting for Lemma 1.2 |
| Vinogradov | `count_good_le`, `vinogradov` | Lemma 1.2 |
| VanDerCorput | `norm_sq_sum_eq sum_pairs_reindex van_der_corput` | Lemma 1.3 |
| VanDerCorput | `differencing` | Lemma 1.4 (degree written as d+1) |
| VanDerCorput | `linear_sum_bound` | the d = 1 geometric sum |
| Main | `weyl`, `InvTop`, `invTop_one`, `small_case`, `main_case`, `invTop_step`, `invTop`, `top_coefficient_inverse` | §1.1, Theorem A |

(Status per lemma: see the section "Status" at the end, kept current by each runner.)
