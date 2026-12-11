# WeylTop notes (relay hand-over file for package A)

Runner A-1, 2026-12-11 16:02–16:33 UTC. Package on eventeo: `~/research/leanc/weyl-top/` (git, local only,
8 commits, last `4b8af12 README`). Mirror of the sources: this directory (no `.lake`). Lean/Mathlib v4.36.0;
Mathlib from the cache (`lake update` ran `cache get`, nothing compiled).

**State: complete.** No `sorry`; `lake build` from a clean `.lake/build` succeeds; `lake env lean Check.lean`
shows `[propext, Classical.choice, Quot.sound]` for all five main statements. Remaining milestone: A4
(independent rebuild and statement audit, not by this runner).

## Build

```
ssh claude@eventeo
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/leanc/weyl-top
nice -n 10 lake build                  # ~70 s after a clean of .lake/build
nice -n 10 lake env lean Check.lean    # #print axioms of the main statements
```

## Every lemma and its status (all proved)

| file | lemma | statement (short) |
|---|---|---|
| Expo | `expo`, `expA expE expC expF` | `(a_d, e_d, c_d, f_d)`; `expo 0 = expo 1 = (0,0,0,1)`; degree `d+2` from `d+1` |
| Expo | `expE_succ expA_succ expF_succ expC_succ` (rfl) | the recursion component-wise |
| Expo | `step_f1 step_c1` | first entries: `2f+4e+4 ≤ f_D`, `2a+6e+3f+c+11 ≤ c_D` |
| Expo | `step_ef2 step_ac2` | `D(4e+4) ≤ e_D+f_D`, `D(2a+6e+11) ≤ a_D+c_D` |
| Expo | `step_ef3 step_ac3` | `D(2e+2f+2) ≤ (D−1)(e_D+f_D)`, `D(a+3e+c+3f+6) ≤ (D−1)(a_D+c_D)` (via `le_smul_ceilDiv`) |
| Expo | `le_expF` | `1 ≤ d → d ≤ f_d` |
| Expo | `expE_closed_aux expE_closed` | `3e_{k+1}+2 = 2·4^k`; `3e_d = 2(4^(d−1)−1)` |
| Expo | `expE_ge_two expF_closed_aux expF_closed` | `f_d = (d−1)e_d + 2d`, d ≥ 2 |
| Expo | `expo_table` | d = 1..6 by `decide` (kernel evaluates `Nat.clog` fine) |
| Expo | `expo_props` | the four properties, d ≥ 2 |
| Basic | `distInt ee distInt_* ee_* norm_ee` | ‖x‖ and e(x) |
| Basic | `four_distInt_le_norm_ee_sub_one` | `4‖x‖ ≤ |e(x)−1|` |
| Basic | `dirichlet` | Lemma 1.1 |
| Basic | `card_int_le card_nat_le card_ap_near_int` | integers within r of c: ≤ 2r+1; AP near integers |
| Vinogradov | `count_good_le vinogradov` | Lemma 1.2 (ε ≥ 0 allowed) |
| VanDerCorput | `norm_sq_sum_eq sum_pairs_reindex van_der_corput` | Lemma 1.3 |
| VanDerCorput | `differencing` | Lemma 1.4 for degree d+1, explicit coefficients |
| VanDerCorput | `linear_sum_bound` | `|Σ e(γ₀+γ₁m)|·‖γ₁‖ ≤ 1/2` |
| Main | `weyl InvTop` | the Weyl sum; the conclusion of Theorem A for given exponents |
| Main | `invTop_one small_case eight_pow many_good_shifts shift_bounds main_case invTop_step invTop` | §1.1 |
| Main | `top_coefficient_inverse` | Theorem A, the brief's statement with `expA d` etc. for `a d` etc. |

## Mathlib names and pitfalls (v4.36.0)

- `round_le`, `abs_sub_round`, `round_add_intCast`; `Real.exists_int_int_abs_mul_sub_le`;
  `Complex.norm_exp_I_mul_ofReal_sub_one` (`‖exp(I x) − 1‖ = ‖2 sin(x/2)‖`); `Real.mul_le_sin` (Jordan);
  `Complex.exp_int_mul_two_pi_mul_I`; `Complex.normSq_add`, `Complex.sq_norm`, `Complex.re_le_norm`;
  `Finset.card_eq_sum_card_image`, `Finset.card_eq_sum_card_fiberwise`, `Finset.card_le_card_of_injOn`,
  `Finset.exists_le_card_fiber_of_nsmul_le_card_of_maps_to` (give the `show … • b ≤ …` explicitly, else the
  type of `b` is stuck); `Finset.sum_comm'` (needs `t'`, `s'` named); `Nat.le_pow_clog`;
  `le_smul_ceilDiv`, `ceilDiv_le_iff_le_mul` (root namespace, not `Nat.`); `Int.card_Icc`, `Int.toNat_eq_max`;
  `div_le_div₀`, `pow_le_pow_iff_left₀`, `one_le_inv₀`.
- `ring` cannot prove `8^n = 2^(3n)`: never let a numeral other than 2 carry a symbolic exponent
  (`eight_pow`; rewrite `(x^p)^n` with `mul_pow, ← pow_mul` instead of `ring`).
- `field_simp` leaves `δ⁻¹ ^ n` and `M⁻¹ ^ k` uncancelled: `simp only [inv_pow]` first.
- `positivity` uses hypotheses `0 < δ`, `0 < (M:ℝ)` in context (needed for `δ⁻¹`, `M⁻¹`).
- `(fun h : ℕ => …)` inside `.filter` must be parenthesised when followed by `).card`.
- `Set.mem_setOf_eq` and `push_neg` are deprecated here (`Set.mem_ofPred_eq`, `push Not`).
- `k + 1 + 2` vs `k + 2 + 1`: defeq, not syntactic; `have h' : … (n+1+1) … := ih` converts.
- `omega` treats `q * u` (two variables) as an atom: fine when the same product appears everywhere.
- The "imports Mathlib … module system" warning on every file is harmless.

## Next

A4 (independent rebuild from this mirror and statement audit), then package C (see `LEANC/README.md`).
