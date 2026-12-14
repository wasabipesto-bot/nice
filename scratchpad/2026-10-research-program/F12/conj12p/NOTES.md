# conj12p: hand-over notes (package of line F12)

Integration repository: `~/research/leanc/conj12p/` on eventeo (`ssh claude@eventeo`); this directory is its mirror
on ivory (sources only). Library `F12`, ten modules. Authority for every definition and statement:
`F12/BLUEPRINT-F12.md` (Appendix C lists every statement, module by module; Appendix A the pitfalls met; §8 the
route for each lemma; §9 the legs). Skeleton S0: commit `f80911b`, full build exit 0 (2026-12-14 08:37 UTC), 89 statements, 82 with
`sorry`, 7 proved (`conj12_prime`, `core`, `core_hi`, `core_lo` among them, from the other statements).

## Layout and building

- `lakefile.toml`: package `conj12p`; requires mathlib `v4.36.0`, the conjectures repository pinned at
  `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` (`subDir = "conjectures/lean"`), `WeylTop` (`path = "../weyl-top"`).
  `.lake/packages` is a directory of absolute links into finished packages. **Never `lake update`, never
  `lake exe cache get`.**
- One module: `export PATH=$HOME/.elan/bin:$PATH; cd <your clone>; nice -n 10 timeout 1500 lake build F12.<Module>`
  (about 20 s per module with `sorry`; nothing of Mathlib is recompiled).
- All modules in order, one Lean process at a time: `./build.sh <logname>` (edit the `cd` line in your clone's copy
  or run the loop by hand). `Check.lean` ascribes `conj12_prime` to the target statement and prints its axioms:
  `lake env lean Check.lean`.
- Imports: `Defs` → `Digits` → `Forms` → `Bridge`; `Defs` → `Trig`; `Defs` → `Split`; `Forms` → `Expsum`;
  {`Trig`, `Expsum`, `Split`} → `Cert` → `Endgame`; {`Bridge`, `Endgame`} → `Main`.

## How to make a clone (r = your runner name in lower case)

```
cd ~/research/leanc && git clone -q conj12p c12-r && mkdir -p c12-r/.lake && ln -s ../../conj12p/.lake/packages c12-r/.lake/packages
```

Hand-in: `F12/BRIEF-LEG.md`.

## Legs and their statements (the table is the authority, not the launch message)

| leg | statements | status |
|---|---|---|
| BRIDGE | every statement of `Bridge` (12) | **done** (BR, 2026-12-14): all 12 proved, no `sorry` in `Bridge`; `sorryAx` only through `Digits` |
| CERT | every statement of `Cert` (4) | **done** (CE, 2026-12-14): all 4 proved, no `sorry` in `Cert`; `psi_expand`, `Vs_norm` axiom-clean; `mass`, `cert` `sorryAx` only through `Trig`, `Expsum`, `Forms` |
| DIGITS | every `sorry` of `Digits` (19) and of `Forms` (10) | **done** (DG, 2026-12-14): all 29 proved, no `sorry` in `Digits` or `Forms`, all axiom-clean |
| ENDGAME | every `sorry` of `Endgame` (11) | **done** (EG, 2026-12-14): all 11 proved, no `sorry` in `Endgame`; with the other legs in, `conj12_prime` shows only `propext`, `Classical.choice`, `Quot.sound` (`Check.lean`, integration `ab57825`) |
| TRIG | every statement of `Trig` (13); in `Split`: `median_split`, `majorant_unit`, `half_sample` | **done** (TR, 2026-12-14): all 16 proved, no `sorry` in `Trig`; all 16 axiom-clean (`propext`, `Classical.choice`, `Quot.sound`) |
| EXPSUM | every statement of `Expsum` (7); in `Split`: `distInt_ge`, `ap_sum`, `ap_sum_small` | **done** (EX, 2026-12-14): all 10 proved, no `sorry` in `Expsum`; all axiom-clean except `Us_gauss` (`sorryAx` only through `phase_eq`, `Forms`) |

`Split` is shared by TRIG and EXPSUM: each touches only its own three lemmas and puts its auxiliary lemmas
immediately above the lemma they serve, so that the two hand-ins merge.

## For the director

(nothing yet)

## Hand-over sections

(one per runner, newest last)

### BR (leg BRIDGE), 2026-12-14

- `F12/Bridge.lean`: all 12 statements proved, statements unchanged, no hypothesis added (80 → 539 lines, +459).
  `#print axioms`: `sqHi_one`, `cubeDig_one`, `sqHi_top1`, `cubeDig_top1` show only `propext`, `Classical.choice`,
  `Quot.sound`; the other eight add `sorryAx` only through the `Digits` statements they use (`dig_of_approx`,
  `tworun_val`, `tworun_bounds`, `tworun_mod`, `tworun_mod_sq`, `pow_b_mod_sq`, `pow_b_mod_cube`, `inv_pow_sq`,
  `inv_pow_cube`, `two_mul_choose_int`). Nothing of `Forms` is used.
- Auxiliary lemmas (top of `Bridge`): `tworun_D` ((4.1) with |D| ≤ m·b^v and n < b^L in ℤ, b = m + 1), `sq_gap`,
  `cube_gap` (|P² − M²|, |P³ − M³| < G from M = P − D), `two_mul_choose_two`, `choose_two_int`, `dvd_of_pow_dvd`,
  `hi_cube_res` (a³bᵏ mod m³ = `cubeNum` mod m³), `lo_div` (b^{i+1} ∣ mn + c for i < v).
- Route as in blueprint §4.4, with one simplification for the low ends: Z is defined as
  (m²n² − c²)/b^{i+1} resp. (m³n³ + c³)/b^{i+1}, divisibility from `lo_div` and (mn + c) ∣ (mn)³ + c³
  (`Odd.nat_add_dvd_pow_add_pow`); the residue by `Nat.ModEq.cancel_right_of_coprime` (square) and
  `IsCoprime.dvd_of_dvd_mul_right` with `Nat.isCoprime_iff_coprime` (cube, in ℤ). `hi_top` in ℤ with
  P = b^{L−2}: n ≥ (b² − 1)P.
- Pitfalls: none new. `zify` expands `((x ^ e : ℕ) : ℤ)`, so state helper equalities with the cast already pushed;
  `positivity` cannot prove `0 < m ^ 2` for a bare `m : ℕ` (use `pow_pos (by omega) 2`).

### CE (leg CERT), 2026-12-14

- `F12/Cert.lean`: all 4 statements proved, statements unchanged, no hypothesis added (61 → 339 lines, +278).
  `#print axioms`: `psi_expand`, `Vs_norm` show only `propext`, `Classical.choice`, `Quot.sound`; `mass` adds
  `sorryAx` through `Trig` (`ct_nonneg`, `Psi_zero`, `Psi_nonpos`, `cos_lt_of_not_dvd`); `cert` through those and
  `ct_zero`, `ct_res`, `cos_lt_of_digit_ne` (`Trig`), `Us_gauss`, `Us_res`, `Us_le` (`Expsum`),
  `cubeDig_eq_floor`, `phase_not_int` (`Forms`).
- Auxiliary lemmas (in `Cert`, above their users): `ee_re`, `norm_sq_sum_ee` (|Σe(aᵢ)|² as a double sum of
  cosines), `Psi_diff_nonpos`, `sum_Psi_diff_le`, `sum_Psi_diff_eq` (the mass identity), `cos_shift_eq_re`,
  `Psi_shift_eq` (pointwise expansion), `sum5_comm` (an innermost fifth sum moved outside four),
  `cert_sum_nonpos` (step 1), `freq_abstract` (step 2, for abstract E, V, U), `split_abstract` (step 5: the three
  kinds of frequency for abstract c, P, Q, V, U), `not_dvd_of_mem_Icc`, `res_P`, `Vs_le`.
- Route as blueprint §5.6. `cert` instantiates the two abstract lemmas with explicit `fun h => …` and
  `beta_reduce at` (Appendix A pitfall 2) — this kept the five-fold sums out of every tactic step.
- Pitfalls: `congr 1`/`congr 2` on goals with nested `Finset` sums times out (`whnf`); use
  `refine congrArg₂ (· + ·) ?_ ?_` or `congrArg (fun t => …)`. `simp only [Finset.mul_sum, Finset.sum_mul]`
  together reorder the indices of a product of double sums (k′ outermost): apply `sum_mul` first, then
  `mul_sum`.

### EX (leg EXPSUM), 2026-12-14

- `F12/Expsum.lean`: all 7 statements proved (57 → 230 lines, +173); in `F12/Split.lean`: `distInt_ge`, `ap_sum`,
  `ap_sum_small` proved (+77 lines; TRIG's three lemmas untouched, the merge with TR's hand-in was clean).
  Statements unchanged, no hypothesis added. `#print axioms`: every one shows only `propext`, `Classical.choice`,
  `Quot.sound`, except `Us_gauss`, which adds `sorryAx` only through `phase_eq` (`Forms`, leg DIGITS).
  Hand-in: integration commit `4cb0b80`, `./build.sh handin-ex` every module exit 0.
- Auxiliary lemmas (in `Expsum`, above their users): `ee_nat_mul` (e(kx) = e(x)ᵏ), `ee_eq_one_iff` (e(t) = 1 iff
  t ∈ ℤ, from `Complex.exp_eq_one_iff`), `ee_zero`, `quad_diff` (the real identity g(u₁) − g(u₂) =
  (c·d)·k′/m + const of §5.2).
- `gauss_fejer` went exactly as §5.2: `set g`, `set R`, `show` the goal as ‖Σ R k′‖; orthogonality
  (`quad_diff`, `ee_add`, `← Finset.sum_mul`, `sum_ee_full_period`); ‖R‖² in ℂ by
  `← Complex.normSq_eq_norm_sq, ← Complex.mul_conj` then `map_sum, Finset.sum_mul_sum, ee_mul_conj`; two
  `Finset.sum_comm`; then `norm_sum_le`, `sq_sum_le_card_mul_sum_sq`, `range_subset_range`, `sq_le_sq₀`.
  `Us_gauss` instantiates it and matches summands by `(congrArg norm ?_).trans_le key`, `phase_eq`,
  `push_cast; ring`. `Us_res`: `generalize` the integer `k(k−1)/2` after `unfold phase cubeNum`, then
  `push_cast; field_simp; ring`; `Complex.norm_conj`.
- Pitfalls: none new. Avoid `set A := fun i => …` when that lambda is the summand of a sum in the goal (`set`
  replaces it and later terms no longer match syntactically); write the summand out instead.

### TR (leg TRIG), 2026-12-14

- `F12/Trig.lean`: all 13 statements proved, statements unchanged, no hypothesis added (77 → 440 lines, +363).
  `F12/Split.lean`: `median_split`, `majorant_unit`, `half_sample` proved (+60 lines in the bodies, no
  auxiliary lemma). `#print axioms` of all 16: only `propext`, `Classical.choice`, `Quot.sound`.
- Auxiliary lemmas in `Trig` (each above its first user): `sum_Icc_one_eq_range` (Σ over `Icc 1 n` as Σ over
  `range n` of f (k+1)), `cos_sub_add_cos_add`, `delta_tel`, `fejer_tel_range`, `conj_tel_range` (the two
  telescopes in `range` form, N = n + 1, by induction), `pi_div_facts` (0 < π/b < π, sin(π/b) > 0), `ct_mul`
  (4b²c_h = (2b − h) + sin(h·π/b)/sin(π/b)), `ct_mul_refl` (= t − sin(tπ/b)/sin(π/b), t = 2b − h: gives
  `ct_nonneg` without a case split, and `ct_top` with t = 2), `ct_top1` (c_{2b−1} = 0), `Psi_brackets` (4b²Ψ as
  the brackets of (F) and (S) over `Icc 1 (2b−1)`), `sum_Icc_weights`, `cos_lt_of_abs` (1/2 < |z| < b − 1/2 ⇒
  cos(2πz/b) < cos(π/b); serves `cos_lt_of_not_dvd` and `cos_lt_of_digit_ne`).
- Route as blueprint §5.1. In the (S) step only cos(u ± x), sin(v ± y) are expanded (`simp only [cos_add,
  cos_sub, sin_add, sin_sub]; ring`, no sin² + cos²). `Psi_closed`: `generalize` the two bracket sums, then
  `linear_combination (cos x − cos y)·hF + (1 − cos x)·hS'` with hS' the (S′) identity divided by sin y.
  `Psi_zero` from `Psi_brackets` at θ = 0, (S) at x = 0 (the sine sum vanishes since cos(π/b) < 1).
- Pitfalls: `Int.emod_add_ediv` does not exist (`Int.emod_add_mul_ediv`); `le_or_lt` is gone (`le_or_gt`);
  `rw [hφ]` with φ = ⌊φ⌋ + fract φ also rewrites inside ⌊φ⌋: use `linear_combination c * Int.floor_add_fract φ`.

### DG (leg DIGITS), 2026-12-14

- `F12/Digits.lean`: all 19 statements proved (117 → 280 lines, +163); `F12/Forms.lean`: all 10 proved
  (64 → 281 lines, +217). Statements unchanged, no hypothesis added. `#print axioms` of all 29 (and `nice_five`):
  only `propext`, `Classical.choice`, `Quot.sound` (some without `Classical.choice`). So `Bridge`, `Cert`,
  `Expsum` no longer get `sorryAx` through `Digits`/`Forms`. Integration `e8f3c2a`, `build.sh handin-dg` exit 0 in
  every module; `sorry` left only in `Endgame`.
- Auxiliary lemmas. `Digits`: `choose_two_mul_two` (= Bridge's `two_mul_choose_two`, renamed to avoid the clash),
  `inv_pow_cube.two_mul_choose_int'` (a `where` copy, so the statement order is kept), `ofDigits_replicate_mul`
  ((b − 1)·ofDigits(cᵛ) = c(bᵛ − 1) in ℤ), `tworun_ofDigits`, `dig_eq_getElem`, `nice_nodup`. `Forms`:
  `mul_div_lt_of_lt'`, `sq_div_lt` (q < m), `div_nocarry`, `div_carry` ((m + 1)(mN + w)/m² = N resp. N + 1: the
  two cases of §4.5 as clean-context lemmas), `sqHi_form_aux`, `sqLo_form_aux` (b = m + 1), `natCast_mod_sub_dvd`.
- `sqLo_form` (the risky one) went as §4.5: name e := m − 1 − q, w := m − s with `obtain ⟨e, he⟩ : ∃ e, e = …`;
  the residue x²(im + m − 1) mod m² = mN + w via `Nat.modEq_iff_dvd` and one `linear_combination` from the
  three division identities; then the carry split on l + s < m. `dig_of_approx` exactly §4.1
  (`Nat.div_eq_of_lt_le`, `Nat.lt_of_mul_lt_mul_left`, `Nat.add_mul_div_left`, `Nat.add_mul_mod_self_left`).
- Pitfalls: `nlinarith` inside a proof with many `set` variables timed out (200000 heartbeats) on goals it proves
  at once in a clean lemma: move such arithmetic into small lemmas. `push_cast` turns `((Nat.ofDigits b l : ℕ) : ℤ)`
  into `Nat.ofDigits (b : ℤ) l` (`Nat.cast_ofDigits`): `generalize` the `ofDigits` first. `Int.dvd_sub_of_emod_eq`
  does not exist (use `Int.emod_def`). `List.getD_eq_getElem` takes `l d` explicitly.

### EG (leg ENDGAME), 2026-12-14

- `F12/Endgame.lean`: all 11 statements proved, statements unchanged, no hypothesis added (226 → 714 lines, +488).
  Integration `ab57825`, `build.sh handin-eg` exit 0 in every module, no `sorry` anywhere in the package.
  `Check.lean` (after `lake build F12`, which `build.sh` does not build): **`F12.conj12_prime` depends on axioms
  `[propext, Classical.choice, Quot.sound]`**.
- Auxiliary lemmas (above their users): `T_sin_ge` (T·sin(cπ/m) from `Real.sin_gt_sub_cube`, 0 < c ≤ 9),
  `kern_ge9`, `kern_eq8` (the two cases of (N3) for real m, T, a), `cos_pi_div_ten_le` (Probe2), `centred_res`
  (τ with X = mq + τ, 2|τ| ≤ m, from `Int.emod_add_mul_ediv`), `kappa_real` ((N2) for real variables),
  `half_real` ((N4) for real variables).
- Route as blueprint §5.7–5.8. Pattern that kept the numerics fast: state each numerical lemma for plain real
  variables, then instantiate with the casts (`set` of many local abbreviations plus `field_simp`/`positivity`
  timed out at `whnf`). `dirichlet_big`: `generalize b - 1 = m`, `generalize TT b = T`, rewrite each summand to
  ee(k·τ/m) (`ee_add`, `ee_intCast`), then `norm_sum_ee_range` and |sin| symmetric in the sign of τ.
  `endgame_arith`: σ³ = h³τ² from `Int.eq_zero_of_abs_lt_dvd`, 1 ≤ σ ≤ 7, then `interval_cases σ <;>
  interval_cases τ <;> omega` (210 cases, fast).
- Pitfalls: `Int.emod_add_ediv` and `Int.ediv_add_emod` do not exist (use `Int.emod_add_mul_ediv`);
  `push_cast` turns `((a % m : ℕ) : ℤ)` into `(a : ℤ) % m`, so keep such atoms un-pushed when a `ring`/
  `linear_combination` must match the goal (`rw [Nat.cast_pow] at e` instead); `push_neg` is deprecated (use
  `lt_of_not_ge`).

