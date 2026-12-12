# `digitsum-low`: hand-over notes

Integration repository `claude@eventeo:~/research/leanc/digitsum-low/` (local git, no remote,
`pull.rebase false`); this directory is its mirror (sources only; `NOTES.md` lives here only).
Authority: `PUSH24/T/BLUEPRINT-T.md` (cited "§"). Designer's notes: `PUSH24/T/NOTES.md`.

## Log (UTC, `date -u`)

- 2026-12-12 06:15–06:21 **TH, second leg** (audit gap H1): new module `DigitSumLow/HeadlineBest` (`dy_kbest`, `digit_sum_local_limit_pow2_best`, `digit_sum_local_limit_gaussian_pow2_best`: stage 3 for every b ≥ 2^28, 2^166, 2^848, d = 2, 3, 4, at k = 40, 332, 1272); compiled first time; integration build exit 0 (18350 jobs); axioms clean; commit `2e09b73` (fast-forward).
- 2026-12-12 05:15–05:43 **TH** (audit G1, headline forms): new module `DigitSumLow/Headline` (1116 lines,
  design `PUSH24/TH/DESIGN.md`), sorry-free; per stage the case "w ≥ b" under (R), the ε-form local limit
  theorem and its Gaussian form; stage 3 at k = 4 for b ≥ 2^40, 2^237, 2^1190; no existing statement or
  definition changed; integration build exit 0 (18348 jobs); all 17 new `Check.lean` lines print only propext,
  Classical.choice, Quot.sound; commit `78ea8f6` (fast-forward).
- 2026-12-12 03:36–03:48 **D3** (stage S3): `Dyadic/Main` sorry-free (`sum_lin_geom`, `low_coreHypD`,
  `low_EaddD`, `low_C_dy` + 10 aux.); no statement or definition changed; integration build exit 0,
  18340 jobs, **0 `sorry` warnings, no `sorry` in any source of the package**; `low_C_dy` prints only
  propext, Classical.choice, Quot.sound; commit `4d85fd0` (merge `667bc6d`).
- 2026-12-12 03:33–03:41 **W3** (Expo2, Main): all eleven statements proved, no statement or definition
  changed (no † restated); +302/−13 lines; integration build exit 0 (18340 jobs, 4 `sorry` warnings, all in
  `Dyadic/Main`); `invTopLow` and `DigitSum.low_C` print only propext, Classical.choice, Quot.sound
  (**stage S2 done**); commits `6675a93`, `19fcf71` (merge `706fdcf`).
- 2026-12-12 03:04–03:15 **T0** (skeleton): package created from `scratch-t` (scratch untouched); every
  definition and statement of §3 in the modules of §3.1; full build exit 0 (50 `sorry` warnings, no
  error, no Mathlib file compiled); `Check.lean` runs; commits `3d916b3`, `2f5210a`; clone `tl-test`
  made and left (builds `WeylLow.Expo2` in 23 s).
- 2026-12-12 03:26–03:35 **D1** (stage S3): `Dyadic/Level` sorry-free (`transfer_dy`, `level_mass_dy`,
  `massD_le`; statements unchanged); +312/−3 lines (392 in the file); integration build exit 0, 19 `sorry`
  warnings (none in `Dyadic/Level`, `Big`, `Generic`); `shells_dy`, `low_C_gen_dy` now print only
  propext, Classical.choice, Quot.sound; commit `6835940` (merge `37a0820`).
- 2026-12-12 (start not recorded)–03:32 **D2** (stage S3): `Dyadic/Big` and `Dyadic/Generic` sorry-free (13 statements
  + new `low_B_dy`, `low_C_gen_dy`); integration build exit 0, 22 `sorry` warnings; merge `f0f3ac5`.
- 2026-12-12 03:17–03:24 **T23** (T2, T3): `epsB_le_gen`, `main_lower_gen`, `low_B`, `low_C_gen`
  proved (+ aux. `eadd_low`); 285 lines; integration build exit 0, 46 `sorry` warnings (was 50), none
  in `Flat`/`Main`; commits `c75e5c2`, `d1c5de5`.
- 2026-12-12 03:16–03:26 **T1** (Params): all nine statements proved, no statement or definition
  changed; +337 lines (418 in the file); integration build exit 0, 37 `sorry` warnings, none in
  `Params`/`Flat`/`Main`; `low_C_written` prints only propext, Classical.choice, Quot.sound; commit
  `f6f6b95` (merge `063cd66`).
- 2026-12-12 03:22–03:31 **W1** (Vinogradov2): `coprime_approx`, `vinogradov2` proved, statements
  unchanged; +265 lines (269 in, 4 out); integration build exit 0, 35 `sorry` warnings, none in `Vinogradov2`; both print
  only propext, Classical.choice, Quot.sound; commit `59385fd` (merge `2c7c357`).

## Layout

```
lakefile.toml        package digitsumLow; requires mathlib v4.36.0, WeylTop (../weyl-top),
                     digitsumCrude (../digitsum-crude), digitsumExact (../digitsum-exact);
                     libraries WeylLow, DigitSumLow (default targets)
lake-manifest.json   = scratch-t's with the package name changed (same revisions as digitsum-exact,
                     plus the path entry digitsumExact)
lean-toolchain       leanprover/lean4:v4.36.0
.lake/packages       symbolic link -> ../../digitsum-crude/.lake/packages (not in git)
WeylLow.lean         root: imports the four WeylLow modules
WeylLow/Vinogradov2  Lemma V′                                   (S2, W1)
WeylLow/Quadratic    Theorem A′ for d = 2                       (S2, W2)
WeylLow/Expo2        exponents of Theorem A′                    (S2, W3)
WeylLow/Main         Theorem A′                                 (S2, W3)
DigitSumLow.lean     root: imports the seven DigitSumLow modules
DigitSumLow/Params   parameters, CoreHyp instance, errors       (S1, T1)
DigitSumLow/Flat     §9.3, §9.4 for any D                       (S1, T2)
DigitSumLow/Main     Theorem T (low_B, low_C_gen, low_C_written: S1, T3; gL, low_C: S2, W3)
DigitSumLow/Dyadic/Level    QD, VD, massD, transfer_dy, level_mass_dy, massD_le   (S3, D1)
DigitSumLow/Dyadic/Big      CoreHypD and the copied big half of Compare          (S3, D2)
DigitSumLow/Dyadic/Generic  shells_dy, compare_dy, core_*_dy                     (S3, D2)
DigitSumLow/Dyadic/Main     lowParamsD, low_coreHypD, low_EaddD, gD, low_C_dy    (S3, D3)
DigitSumLow/Headline        headline forms at the lower thresholds (all stages; TH, audit G1)
DigitSumLow/HeadlineBest    stage 3 at the best k: b ≥ 2^28, 2^166, 2^848 (TH, audit H1)
Check.lean           #print axioms of the final and main intermediate theorems (not in a library)
```

Imports (the dependency graph): `Vinogradov2` ← `WeylTop.Vinogradov`; `Quadratic` ← `WeylTop.Main`,
`Vinogradov2`; `Expo2` ← `Mathlib`; `WeylLow.Main` ← the three. `Params` ← `DigitSumCore.Generic`,
`DigitSumExact.Lambda`; `Flat` ← `DigitSumExact.Edge`, `DigitSumExact.TheoremB`; `DigitSumLow.Main` ←
`Params`, `Flat`, `DigitSumCore.PolySize`, `WeylLow.Main`; `Level` ← `DigitSumCore.Compare`; `Big` ←
`DigitSumCore.Compare`, `Level`; `Generic` ← `DigitSumCore.Generic`, `Level`, `Big`; `Dyadic.Main` ←
`Generic`, `DigitSumLow.Main`.

## How to build

On eventeo, `export PATH=$HOME/.elan/bin:$PATH`. Never `lake update`, never `lake exe cache get`.

- One module, in your clone: `nice -n 10 lake build DigitSumLow.Params` (or `WeylLow.Quadratic`, …).
  A first build in a fresh clone replays ≈ 18,250 jobs and takes ≈ 25 s for `WeylLow.Expo2`; a module
  of `DigitSumLow` ≈ 1 min.
- Whole package (integration repository only, under the lock): see the hand-in below. First full build
  here: 54 s, 18,340 jobs, nothing of Mathlib compiled (only `WeylLow.*`, `DigitSumLow.*` "Built").
- Axioms: `nice -n 10 lake env lean Check.lean` after a full build.

## How to make a clone (one per milestone)

```
cd ~/research/leanc && git clone -q digitsum-low tl-<milestone> && mkdir -p tl-<milestone>/.lake \
  && ln -s ../../digitsum-crude/.lake/packages tl-<milestone>/.lake/packages
cd tl-<milestone> && git config pull.rebase false
```

Tested: `tl-test` (left in place; `lake build WeylLow.Expo2` exit 0 in 23 s). Hand-in:

```
flock ~/research/leanc/integration.lock sh -c 'cd ~/research/leanc/digitsum-low && git -c user.name="<runner>" \
  -c user.email="$(git -C ~/research/leanc/digitsum-crude log -1 --format=%ae)" pull -q --no-rebase --no-edit \
  ../tl-<milestone> master && nice -n 10 lake build'
```

`.gitignore`: `.lake/`, `*.log`, `logs/` (write build logs under `logs/` of your clone).

## Every statement

Status: **sorry**; **proved** (no `sorry` of its own); **instance** (a one-line application of a
sorried theorem). † = a sub-lemma the blueprint names without a compiled statement (§3.3); the
statement here is T0's and a leg may restate it (none is a final theorem). Stage S2/S3 legs wait for
`PUSH24/T/CHECK.md` (the independent check of §1.3–§1.6, §2.2–§2.3).

| module | name | § | status | milestone | stage |
|---|---|---|---|---|---|
| WeylLow/Vinogradov2 | `coprime_approx` † | 3.3 | **proved** (statement unchanged) | W1 | S2 |
| WeylLow/Vinogradov2 | `vinogradov2` | 1.3 | **proved** (+ aux. `m_near`, `good_class_card`, `good_zero_card`, `good_card_le_pos`, `good_card_le`, private `distInt_neg'`) | W1 | S2 |
| WeylLow/Quadratic | `claim_R` † | 1.4 (ii) | **proved** (W2, statement unchanged) | W2 | S2 |
| WeylLow/Quadratic | `sum_inv_sqrt_le` † | 1.4 (iii) | **proved** (W2, statement unchanged) | W2 | S2 |
| WeylLow/Quadratic | `quad_main` | 1.4 | **proved** (W2) | W2 | S2 |
| WeylLow/Quadratic | `invTop_two` | 1.4 | **proved** (W2) | W2 | S2 |
| WeylLow/Expo2 | `lowExpo`, `lowA`, `lowE`, `lowC`, `lowF` (defs) | 1.5 | def | — | S2 |
| WeylLow/Expo2 | `lowExpo_table` | 1.5 | **proved** (`decide`, from scratch) | — | S2 |
| WeylLow/Expo2 | `lstep_f1`, `lstep_c1` † | 1.5 | **proved** (W3, statement unchanged; axioms clean) | W3 | S2 |
| WeylLow/Expo2 | `lstep_ef1`, `lstep_ac1` † | 1.5 | **proved** (W3, statement unchanged; axioms clean) | W3 | S2 |
| WeylLow/Expo2 | `lstep_ef2`, `lstep_ac2` † | 1.5 | **proved** (W3, statement unchanged; axioms clean) | W3 | S2 |
| WeylLow/Expo2 | `le_lowF` † | 3.3 | **proved** (W3, statement unchanged; axioms clean) | W3 | S2 |
| WeylLow/Expo2 | aux. `lowE_succ`, `lowA_succ`, `lowF_succ`, `lowC_succ` (rfl), `lowE_le_lowF`, `lowA_le_lowC`, **`six_le_lowE_add_lowF`** (6 ≤ e′_d + f′_d = `gD d`, d ≥ 2; for D3) | 1.5 | **proved** (W3; axioms clean) | W3 | S2 |
| WeylLow/Expo2 | `lowExpo_props` | 1.5 | **proved** (W3, statement unchanged; axioms clean) | W3 | S2 |
| WeylLow/Main | `main_case2` | 1.5 | **proved** (W3, statement unchanged; axioms clean) | W3 | S2 |
| WeylLow/Main | `invTopLow_step` † | 3.1 | **proved** (W3, statement unchanged; axioms clean) | W3 | S2 |
| WeylLow/Main | `invTopLow` | 1.5 | **proved** (W3; axioms clean with W2's `invTop_two`) | W3 | S2 |
| DigitSumLow/Params | `LowParams`, `lowParams`, `lowT` (defs) | 2.1, App. A | def | — | S1 |
| DigitSumLow/Params | `G_le` † | 2.2 | **proved** (T1; axioms clean) | T1 | S1 |
| DigitSumLow/Params | `b_ge` † | 2.2 | **proved** (T1; axioms clean) | T1 | S1 |
| DigitSumLow/Params | `G_c0_le` † | 2.2 | **proved** (T1; axioms clean) | T1 | S1 |
| DigitSumLow/Params | `two_pow_le` † | 2.2 | **proved** (T1; axioms clean) | T1 | S1 |
| DigitSumLow/Params | `bn_lt` † | 1.2, 3.2 | **proved** (T1; axioms clean) | T1 | S1 |
| DigitSumLow/Params | `G_pow_low` † | 1.2 | **proved** (T1; axioms clean) | T1 | S1 |
| DigitSumLow/Params | `geom` † | 3.3 | **proved** (T1; axioms clean) | T1 | S1 |
| DigitSumLow/Params | `low_coreHyp` | 2.2 | **proved** (T1; axioms clean) | T1 | S1 |
| DigitSumLow/Params | `low_Eadd` | 2.2 | **proved** (T1; axioms clean) | T1 | S1 |
| DigitSumLow/Params | aux. `G_one_le`, `G_four_le`, `low_term`, `low_hQ`, `low_hV4`, `low_hp`, `low_hs`, `lowT_mono`, `lowT_zero` (T1) | 1.2, 2.2 | **proved** (axioms clean) | T1 | S1 |
| DigitSumLow/Flat | `epsB_le_gen` | 2.2, 3.2 | **proved** (T23; axioms clean) | T2 | S1 |
| DigitSumLow/Flat | `main_lower_gen` | 2.2, 3.2 | **proved** (T23; axioms clean) | T2 | S1 |
| DigitSumLow/Main | `eadd_low` (aux., T23) | 2.2 | **proved** (axioms clean) | T3 | S1 |
| DigitSumLow/Main | `low_B` | 2.1 | **proved** (T23; `sorryAx` only via `b_ge`, `low_coreHyp`, `low_Eadd` of Params) | T3 | S1 |
| DigitSumLow/Main | `low_C_gen` | 2.1 | **proved** (T23; `sorryAx` only through `low_B`'s Params uses) | T3 | S1 |
| DigitSumLow/Main | `low_C_written` | 2.1, App. A | instance of `low_C_gen` (from scratch); **axioms clean since T1's hand-in (stage S1 done)** | T3 | S1 |
| DigitSumLow/Main | `gL` (def) | App. A | def | — | S2 |
| DigitSumLow/Main | `low_C` | 2.1, App. A | instance of `low_C_gen`, `invTopLow`, `lowExpo_props` (from scratch); **axioms clean (propext, Classical.choice, Quot.sound) since W3's hand-in: stage S2 done** | W3 | S2 |
| Dyadic/Level | `QD`, `VD`, `massD` (defs) | 1.6 | def | — | S3 |
| Dyadic/Level | private `range_split`, `disj_split`, `gJ` (def), `prod_gJ` | 3.2, App. B | **proved** (verbatim copies of `Core/Compare`) | — | S3 |
| Dyadic/Level | `transfer_dy` | 1.6 | **proved** (D1; axioms clean) | D1 | S3 |
| Dyadic/Level | `level_mass_dy` | 1.6 | **proved** (D1; axioms clean) | D1 | S3 |
| Dyadic/Level | `massD_le` † | 1.6, 3.3 | **proved** (D1; axioms clean; T0's statement kept) | D1 | S3 |
| Dyadic/Level | aux. `arc_class_mass`, `bn_lt_dy`, `class_pow_le`; private copies `den_le_of_mul_eq`, `pval_eq_sum` (`Core/Transfer`) (D1) | 1.6 | **proved** (axioms clean) | D1 | S3 |
| Dyadic/Big | `CoreHypD` (structure) | 3.4 | def | — | S3 |
| Dyadic/Big | `chi_sub_dy` | 1.6, 3.1 | **proved** (D2; axioms clean) | D2 | S3 |
| Dyadic/Big | `mid_nonsmooth_dy` | 1.6, 3.1 | **proved** (D2; axioms clean) | D2 | S3 |
| Dyadic/Big | `mid_smooth_dy` | 1.6, 3.1 | **proved** (D2; axioms clean) | D2 | S3 |
| Dyadic/Big | private `prod_le_pow_of_blocks` | 3.1 | **proved** (D2, verbatim) | D2 | S3 |
| Dyadic/Big | `mid_none_dy` | 1.6, 3.1 | **proved** (D2; axioms clean) | D2 | S3 |
| Dyadic/Big | `mid_bound_dy` | 1.6, 3.1 | **proved** (D2; axioms clean) | D2 | S3 |
| Dyadic/Big | `big_sum_dy` | 1.6, 3.1 | **proved** (D2; axioms clean) | D2 | S3 |
| Dyadic/Generic | private `shell_point` | 3.2 | **proved** (D2, verbatim) | D2 | S3 |
| Dyadic/Generic | private `avg_mul_left` | App. B | **proved** (verbatim copy) | — | S3 |
| Dyadic/Generic | `shells_dy` | 1.6, 3.3 | **proved** (D2; `sorryAx` only via `level_mass_dy`) | D2 | S3 |
| Dyadic/Generic | `compare_dy` | 3.3 | **proved** (D2; `sorryAx` only via `level_mass_dy`) | D2 | S3 |
| Dyadic/Generic | `core_main_dy` | 3.3 | **proved** (D2; via `level_mass_dy`) | D2 | S3 |
| Dyadic/Generic | `core_B_dy` | 3.3 | **proved** (D2; via `level_mass_dy`) | D2 | S3 |
| Dyadic/Generic | `core_rel_dy` | 3.3 | **proved** (D2; via `level_mass_dy`) | D2 | S3 |
| Dyadic/Generic | `low_B_dy`, `low_C_gen_dy` (new at D2) | 2.1, 2.3 | **proved** (D2; `sorryAx` only via `level_mass_dy`) | D2 | S3 |
| Dyadic/Main | `sum_lin_geom` † | 1.6, 3.3 | **proved** (D3; statement unchanged; axioms clean) | D3 | S3 |
| Dyadic/Main | `lowParamsD`, `gD` (defs) | 2.3, App. A | def | — | S3 |
| Dyadic/Main | `low_coreHypD` | 2.3, 3.1 | **proved** (D3; T0's statement unchanged; axioms clean) | D3 | S3 |
| Dyadic/Main | `low_EaddD` | 2.3, 3.1 | **proved** (D3; T0's statement unchanged; axioms clean) | D3 | S3 |
| Dyadic/Main | aux. `sum_lin_geom_eq`, `classes_le`, `low_termD`, `low_N_le`, `lowE_step`, `lowF_step`, `one_le_lowF`, `gD_ge`, `lowE_le_lowF'`, `lowA_le_lowC'` (D3) | 1.5, 1.6, 2.3 | **proved** (axioms clean) | D3 | S3 |
| Dyadic/Main | `low_C_dy` | 2.1, App. A | **proved** (D3; statement unchanged; **axioms clean after the hand-in: stage S3 done**) | D3 | S3 |
| Headline | `lowParams_D_le`, `lowParams_W_le`, `lowParamsD_D_le`, `lowParamsD_W_le` (D(A) ≤ A·D(1), W(A) ≤ A²·W(1), A ≥ 1) | TH | **proved** (axioms clean) | TH | all |
| Headline | `A_cases`, `C_sq_le`, `range_large` ((R) ⇒ W ≤ w and (C+1)D/√w ≤ 10⁻³ for every w ≥ b) | TH | **proved** (axioms clean) | TH | all |
| Headline | `A_le_log`, `range_tendsto` (all large w: range hypotheses + error ≤ e) | TH | **proved** (axioms clean) | TH | all |
| Headline | `low_gaussian` (= `theoremC_gaussian` with 4096 ≤ b for B₀(d) ≤ b), `b_ge4096`, `hK_mono`, `gL_ge`, `gE_ge` | TH | **proved** (axioms clean) | TH | all |
| Headline | `low_headline_core`, `low_local_limit_gen`, `low_local_limit_gaussian_gen` (generic in the stage, through its Theorem T) | TH | **proved** (axioms clean) | TH | all |
| Headline | **`low_C_written_large`, `digit_sum_local_limit_written`, `digit_sum_local_limit_gaussian_written`** | TH | **proved** (axioms clean) | TH | S1 |
| Headline | **`low_C_large`, `digit_sum_local_limit_low`, `digit_sum_local_limit_gaussian_low`** | TH | **proved** (axioms clean) | TH | S2 |
| Headline | **`low_C_dy_large`, `digit_sum_local_limit_dy`, `digit_sum_local_limit_gaussian_dy`** | TH | **proved** (axioms clean) | TH | S3 |
| Headline | `dy_k4`, **`digit_sum_local_limit_pow2`, `digit_sum_local_limit_gaussian_pow2`** (stage 3, k = 4, b ≥ 2^40, 2^237, 2^1190) | TH | **proved** (axioms clean) | TH | S3 |
| HeadlineBest | `dy_kbest`, **`digit_sum_local_limit_pow2_best`, `digit_sum_local_limit_gaussian_pow2_best`** (stage 3, b ≥ 2^28, 2^166, 2^848 at k = 40, 332, 1272) | TH (H1) | **proved** (axioms clean) | TH | S3 |

Counts (theorems; defs separately). S1: 3 defs, 14 theorems, 0 proved, 1 instance, 13 sorry.
S2: 6 defs, 19 theorems, 1 proved, 1 instance, 17 sorry. S3: 6 defs + private `gJ`, 24 theorems, 4
proved (verbatim private copies), 20 sorry. Total 57 theorems, 50 `sorry` (= the build's warnings).

Not stated (informal in the blueprint, left to the leg): `good_class_card`, `good_card_le` (W1);
`quad_vdc`, `off_class_le`, `on_class_le` (W2; note: `1/(2‖βh‖)` is `0` in Lean when `‖βh‖ = 0`, so
`min M (1/(2‖βh‖))` needs a case or the form `2‖βh‖·w_h ≤ 1`). (T1: `low_term` stated and proved; the
three bracket bounds are the local `t1`, `t2`, `t3` inside `low_Eadd`, not separate lemmas.)

## Deviations of form from the blueprint (none in meaning of a blueprint statement)

1. `coprime_approx` has the hypothesis `1 ≤ N` (that of `WeylTop.dirichlet`; false at `N = 0`) and
   types `q : ℕ`, `z : ℤ`.
2. `bn_lt` has the hypothesis `0 < n` (`n = p_T + s_T − c₀`): "b^n < T^g" is false at `n = 0`, `T = 1`;
   the core's proof of `G_pow_le` has the same case split.
3. The copies in `Dyadic/Big`, `Dyadic/Generic` carry the suffix `_dy` (`chi_sub_dy`, `mid_*_dy`,
   `big_sum_dy`, `core_main_dy`, `core_B_dy`): the originals are in scope (the blueprint says "one name
   changed").
4. Imports: `WeylLow/Quadratic` also imports `WeylLow.Vinogradov2` (`coprime_approx`, §5 row W2);
   `Dyadic/Big` also imports `Dyadic/Level` (`CoreHypD.hsmall` mentions `massD`); `Dyadic/Generic`
   also imports `DigitSumCore.Generic` (`avg`, `inversion`, `sEdge`); `Dyadic/Main` imports
   `DigitSumLow.Main` (for `LowParams`, `lowT`, the reduction lemmas).
5. `lowExpo_props` is in `Expo2` (as §3.1 says; scratch had it after `invTopLow`).
6. `Check.lean` prints 25 theorems, not only the four of §3.1.
7. `E_small″` is written out in `low_coreHypD`, `low_EaddD` (no new definition), as scratch writes
   `E_small` in `low_coreHyp`.

## For the director

1. **`low_coreHypD` and `low_EaddD` had no compiled statement** (§3.3 lists them only in §3.1). T0's
   hypotheses: `2 ≤ k`, `5 ≤ e + f`, (K″_k) `(ln b + 4)^(k(e+f)) ≤ b^(k−1)`, `5·2^(2a+c+4) ≤ b`,
   `a ≤ c + 1`, `e ≤ f`, `1 ≤ A`, `W ≤ w` (and `w ≤ b^A` for `low_EaddD`). `5 ≤ e + f` gives
   b > 1024 (hence `10 ≤ b`, L ≥ 8 of §2.3, `G^c₀ ≤ b^(a′+κ₀+1)`) the way `5 ≤ 2e + f` does in S1.
   **Consequence for D3:** `lowExpo_props` gives `5 ≤ 2e′ + f′`, `e′ ≤ f′`, `a′ ≤ c′ + 1` but not
   `5 ≤ e′ + f′`; the leg of `low_C_dy` needs one more fact (`5 ≤ gD d` for `d ≥ 2`; true: gD = 6, 24,
   92, and f′_d ≥ 2f′_{d−1} + 2e′_{d−1} + 2 for d ≥ 3), e.g. a fifth conjunct of `lowExpo_props` or a
   lemma `gD_ge` in `Expo2`. Not added at T0 (no unnamed lemmas).
2. Stage 3 has no generic-in-exponents theorem (`low_C_gen` analogue): D3 must redo the reduction
   (`polyData_C`, `count_eq`, `nu_bracket`, `RP_zero`) inside `low_C_dy`, ≈ the body of `low_B` +
   `low_C_gen` again. A `low_B_dy` / `low_C_gen_dy` pair (statements of `low_B`, `low_C_gen` with
   `lowParamsD`, `e + f`, `hb3`) would keep D3 small; the director may want it added before D3.
3. `big_sum`'s copy uses `arc_mass … G hG1 … (sum_env_le …).trans H.hG`; with `G = ln b + 4` the last
   step becomes `le_refl`: the copies need small edits, not pure renames (and `level_mass` is not
   needed by `big_sum`, checked).
4. Nothing inconsistent found between the blueprint's statements and the scratch file; all scratch
   statements are verbatim. Disk on eventeo: 31 GB free.
5. **TH (G1):** the case "every w ≥ b" is proved under the explicit condition (R) only, because at the
   lowest stage-3 thresholds it is false for Theorem T (squares, k = 4, 2^40 ≤ b < 2^47: the least admissible
   w ≈ 2·10¹² exceeds b); elsewhere (R) holds at the least admissible powers of two (`PUSH24/TH/DESIGN.md` §0).
   The ε-form and the Gaussian form need no extra hypothesis. The separate 2-power hypothesis (audit G2) is
   still carried by every new theorem (not derived from (K_k)), except in the k = 4 corollary, where it is
   proved from b ≥ 2^40, 2^237, 2^1190.

## T23 (2026-12-12, milestones T2, T3)

- `Flat`: both proofs are the bodies of `epsB_le` (`Exact/Edge`) and `main_lower` (`Exact/TheoremB`)
  verbatim after their `HypB` preamble, with the preamble replaced by the hypotheses (`hb : 1000 ≤ b`
  gives `64 ≤ b`; in `main_lower_gen`, `M_ge_sq hb2 PD hwd`). Compiled first time.
- `Main`: `low_B` = `theoremB_iii`'s pattern: `b_ge` → b > 1024; from the definitions (`rfl` on the
  fields of `lowParams`) D ≥ 6, 2D ≤ w, w − 2D ≥ 136 (`Nat.mul_le_mul` chain), a′ + 2d + κ₀ + 2 ≤ w
  (d·2 ≤ f·k·m); then `epsB_le_gen`, `edge_pair`, `main_lower_gen`, `core_rel … (low_coreHyp …) …
  (low_Eadd …)` with E_add = 2/b^(2A+1). The last term is the new lemma `eadd_low`:
  E_add/m_low ≤ 0.02·w^(−1/3) (via b^(2A) ≥ w², w^(−2) ≤ w^(−1/3−1.1535)·w^(−1/2), √w ≥ 1000).
  `low_C_gen` = `theoremC_core`'s reduction (`height_spec`, `polyData_C`, `count_eq`, `nu_bracket`,
  `RP_zero`, `Nat.le_pow_clog`) then `low_B` at κ₀ = 1.
- Uses from Params (T1): `b_ge`, `low_coreHyp`, `low_Eadd` only. `#print axioms`: `epsB_le_gen`,
  `main_lower_gen`: propext, Classical.choice, Quot.sound; `low_B`, `low_C_gen`, `low_C_written`: the
  same + `sorryAx` (from those three Params statements; disappears when T1 hands in).
- Nothing false or inconsistent found; no statement or definition changed. Pitfall met: `rw [mul_inv]`
  needs `div_eq_mul_inv` first.


## T1 (2026-12-12, milestone T1)

- `Params` is the pattern of `Crude/Params` (`crude_hQ`, `crude_hp`, `crude_hs`, `crude_term`,
  `crude_coreHyp`, `crude_Eadd`) with G = ln b + 4. `bn_lt` is lines 729–760 of `Core/Compare`
  (`G_pow_le`) verbatim in ℕ. `G_pow_low`: case n = 0, else ((G^n))^(kg) ≤ (b^n)^(k−1) <
  ((X^k)^g)^(k−1) = (X^(k−1))^(kg) and `lt_of_pow_lt_pow_left₀`. `low_term` takes k = k′ + 1 and
  closes the shell identity with `field_simp; ring`. `geom` = Mathlib's `sum_geometric_two_le`.
- In `low_coreHyp`/`low_Eadd`: `set P := lowParams …` and `rfl` equations for its fields
  (`P.K₁ = e*k*P.m + a' + 1`, …); omega then treats `e*k*P.m` as an atom. `low_hp` is stated as
  `pT + 1 ≤ 2*(e*k*m + a' + 1)` so that it rewrites to `2*P.K₁` without natural subtraction.
- E_big is bounded by 6/b^(2A+3) (each bracket term ≤ b^(−Y)) and then ≤ 1/b^(2A+1) (needs only b ≥ 3),
  so the sum is ≤ 2/b^(2A+1) with room to spare (the blueprint's b^(−(2A+2)) is not needed).
- Pitfalls: in a `b = 0` case `rw … at hK` leaves `Real.log ↑0` in one hypothesis and `Real.log 0` in
  the other (linarith then fails; rewrite only the right-hand side into a separate equation); a
  `nlinarith` on 6 ≤ B² inside the large context of `low_Eadd` timed out (replaced by
  `mul_le_mul_of_nonneg_left`); `low_Eadd` carries `set_option maxHeartbeats 400000 in`
  (build of the module ≈ 46 s).
- Nothing false or inconsistent found.

## W1 (2026-12-12, milestone W1)

- `coprime_approx`: `dirichlet`, z₀ := round(Qβ), g := gcd(z₀, Q); q := Q/g, z := z₀/g;
  `Int.gcd_ediv_gcd_ediv_gcd_of_ne_zero_right`, `Nat.cast_div`, `Int.cast_div`, `div_le_self`.
- Sub-lemmas (all public, in `WeylLow/Vinogradov2`; m_h := q·round(hβ) − h·z):
  `m_near` (|hν − m_h| = q‖hβ‖ for qβ = z + ν); `good_class_card` (any set of good h with one value w of
  m_h: ≤ 2ε/|ν| + 1; same residue mod q from `Int.dvd_of_dvd_mul_left_of_gcd_one` + `Nat.modEq_iff_dvd`,
  injection h ↦ h/q, `card_nat_le`); `good_zero_card` (m_h = 0: injection h ↦ h/q into Icc 1 ⌊ε/ν⌋₊);
  `good_card_le_pos` (ν > 0: `card_filter_add_card_filter_not` on m_h = 0, then
  `card_eq_sum_card_image` with image ⊆ `Icc 1 ⌊Hν + 1/2⌋`); `good_card_le` (ν ≠ 0, via −β, −z).
  `vinogradov2` then follows the end of `WeylTop.vinogradov` with the new count (no strict inequalities
  needed: |ν| ≤ η/8 suffices).
- `distInt_neg` exists in `DigitSumCore/Dist` but `WeylLow` does not import digitsum-crude, so a private
  copy `distInt_neg'` is in the file.
- Hypotheses not used: `hη1` of `vinogradov2` (η ≤ 1). Nothing false or inconsistent found.



## W2 (2026-12-12, milestone W2)

- `WeylLow/Quadratic` sorry-free (579 lines); `claim_R`, `sum_inv_sqrt_le`, `quad_main`, `invTop_two`
  proved with statements unchanged; axioms propext/Classical.choice/Quot.sound (after W1's hand-in).
- Sub-lemmas (public): `quad_vdc` (1): ∃ w, 0 ≤ w_h ≤ M, `w_h * distInt (h*(2γ₂)) ≤ 1/2`, |S|² ≤ M + 2Σw
  (the product form, so ‖βh‖ = 0 needs no case; `differencing 1`, `van_der_corput`, `linear_sum_bound`);
  `off_point` (one h with q ∤ h: w ≤ (2q/3)(1/r + 1/(q−r)), r = hz mod q, via `min_emod_le_distInt`,
  `distInt_add_ge`); `fiber_card_le` (one class of hz mod q in [1, M): ≤ M/q + 1, injection h ↦ h/q);
  `sum_inv_reflect`, `sum_inv_Ico_le` (`harmonic_le_one_add_log`); `off_class_le` (i): ≤ (20/3)M(1 + ln 4M);
  `on_point`, `on_class_le` (iii): S ≤ M²/q and S²|ν| ≤ 2M²/q (ν := qβ − z, so q²|ξ| = q|ν|);
  `abs_le_distInt` (|x| ≤ 1/2 → |x| ≤ ‖x‖), `inv_sqrt_succ_le`.
- **Route differs from §1.4 (i) in one bound, not in any statement:** 1/min(ρ, q−ρ) ≤ 1/ρ + 1/(q−ρ)
  and H_{q−1} ≤ 1 + ln 4M, i.e. ln 4M where the blueprint has ln 2M. Claim R holds with ln 4M
  (`claim_R4`: 213.5 ≤ 256 at u = t = 1); `claim_R` as stated is derived from it and is not used.
- Nothing false or inconsistent found.

## D2 (2026-12-12, milestone D2, stage S3)

- `Dyadic/Big`: the bodies of `chi_sub`, `mid_nonsmooth`, `mid_smooth`, `prod_le_pow_of_blocks`,
  `mid_none`, `mid_bound`, `big_sum` (`Core/Compare`) pasted under T0's statements by a script; the only
  edits: `mid_*` → `mid_*_dy` in the calls, and in `big_sum_dy` `G := Real.log b + 4` (`hG1` from
  `Real.log_nonneg`; the envelope bound is `sum_env_le hb2 θ` itself, no `.trans H.hG`). Private
  `range_split`, `disj_split` copied verbatim into `Big` (used by `big_sum_dy`). Compiled first time.
- `Dyadic/Generic`: `shell_point` verbatim; `shells_dy` = `shells` with
  `level_mass_dy hA hd H.hb H.hw PD θ (T (j+1)) _` and the summand `massD … (T (j+1)) / T j` (exactly
  `H.hsmall`); `compare_dy`, `core_main_dy`, `core_B_dy`, `core_rel_dy` = the core's bodies with `_dy`
  names (`hG0 : 0 ≤ ln b + 4` in `core_rel_dy`). Compiled first time.
- **New (for D3), in `Dyadic/Generic`; `Generic` now also imports `DigitSumLow.Main`:**
  `low_B_dy` and `low_C_gen_dy` = `low_B`, `low_C_gen` for any `H : CoreHypD b w D a e c f a' κ₀ K₁ K₂
  Lam T₀ T Esmall` with `hE : Esmall + Ebig … T₀ (ln b + 4) ≤ 2/b^(2A+1)` and the size facts
  `hb : 1000 ≤ b`, `hD4 : 4 ≤ D`, `hN64 : 64 ≤ w − 2D`, `hwd : a′ + 2d + 3 ≤ w` (κ₀ = 1 in
  `low_C_gen_dy`). Conclusion of `low_C_gen_dy` = that of `low_C_dy` verbatim. **D3's `low_C_dy`** is then
  `low_C_gen_dy d _ _ _ _ (WeylLow.invTopLow d _) hd b hb P … A hAdef D K₁ K₂ (⌈lam b * K₁⌉₊)
  (b^(k*m)) (lowT b k m) Esmall″ hD4 hN64 hwd (low_coreHypD …) (low_EaddD …) C … ` after `subst hD`
  (with `p := lowParamsD (lowE d) (lowF d) k b a' 1 A`): `hb` from `b_ge hk (gD ≥ 5) hK`; `hD4`,
  `hN64`, `hwd` by the same `rfl`-definitions + `Nat.mul_le_mul` + `omega` block as in `low_B`
  (`DigitSumLow/Main`); `A ≥ 1` and `w ≤ b^A` from `hAdef` as in `low_C_gen`. Still needed from the
  director's note 1: `5 ≤ gD d`, and `a ≤ c + 1`, `e ≤ f` for the low exponents.
- `#print axioms`: Big's seven: propext, Classical.choice, Quot.sound. Generic's: the same + `sorryAx`,
  which enters only through `level_mass_dy` (D1, used in `shells_dy`). `Check.lean` (not mine) does
  not print `low_C_gen_dy`; worth adding at D3.
- Nothing false or inconsistent found; no statement or definition of the blueprint changed.

## D1 (2026-12-12, milestone D1, stage S3)

- `transfer_dy`: the body of `transfer` (`Core/Transfer`) with the private helpers `den_le_of_mul_eq`,
  `pval_eq_sum` copied; after Theorem A's `Q`, `i := Nat.log 2 Q` (`Nat.pow_log_le_self`,
  `Nat.lt_pow_succ_log_self`, `Nat.log_mono_right` for `i ≤ I_T`); den ≤ Q·L ≤ 2^(i+1)·b^a′ = `QD` (`rfl`);
  the distance chain ends at `V_T·ℓ` and then `V_T ≤ (V_T/2^i + 1)·2^i ≤ VD·Q` (`Nat.lt_div_mul_add`).
- `level_mass_dy`: new public helper `arc_class_mass` (the body of the core's `level_mass` for any finset
  `S` of frequencies all on the arcs `(Q, V)`, G = ln b + 4, `sum_env_le` directly); each `h` of the level
  set gets a class by `Classical.choose` of `transfer_dy`, and `Finset.sum_fiberwise_of_maps_to` splits the
  sum into the `I_T + 1` classes, each bounded by `arc_class_mass` (= the summand of `massD`).
- `massD_le` (T0's statement kept, no restatement): `bn_lt_dy` (ℕ: b^(n_i) < T^(e+f), the chain of §1.6:
  2^i ≤ 2^a T^e ≤ V_T, x := V_T/2^i ≥ 1, 2(x+1)+1 ≤ 5x, x·2^i ≤ V_T) and `class_pow_le` (= `G_pow_low`'s
  proof with e + f for 2e + f); then termwise `Finset.sum_le_sum` and `sum_const`. Only 5·2^(a+c+4) ≤ b
  (§1.6's form) is used, not §2.1's 5·2^(2a+c+4).
- Pitfall: `rw [← nsmul_eq_mul, ← card_range, ← sum_const]` on the goal gave a stuck `AddLeftMono ?m`;
  `le_trans (Finset.sum_le_sum (g := const) …) (le_of_eq (by rw [sum_const, card_range, nsmul_eq_mul]))`
  works. Everything else compiled first time.
- Nothing false or inconsistent found; no statement or definition changed.

## W3 (2026-12-12, milestone W3, stage S2)

- `Expo2`: `rfl` equations `lowE_succ`, `lowA_succ`, `lowF_succ`, `lowC_succ` (with `- lowE (d + 3)`,
  `- lowA (d + 3)` inside the maxima so `omega` sees one atom), then the six `lstep_*` exactly as
  `WeylTop/Expo` (`omega`; `le_smul_ceilDiv` for `ef2`, `ac2`). `le_lowF`, `lowE_le_lowF`:
  `Nat.le_induction` from 2 with `lstep_f1` (goals need `show … (m + 3)`: omega treats `m + 2 + 1` and
  `m + 3` as different atoms). `lowA_le_lowC` is not inductive: the table at d = 2, 3; for d ≥ 4 the second
  entry of c′ (`lstep_ac1`), `4X + 4m ≤ (m + 4)X` and `clog 2 (m + 4) ≤ m + 3` (`Nat.clog_le_of_le_pow`,
  `Nat.lt_two_pow_self`). (The first entry alone does not give a′ ≤ c′ + 1: it would need clog ≤ 0.)
- **For D3:** `WeylLow.six_le_lowE_add_lowF (d) (hd : 2 ≤ d) : 6 ≤ lowE d + lowF d`, i.e. `6 ≤ gD d`
  after `unfold gD` (CHECK.md gap 2; gives the `5 ≤ e + f` of `low_coreHypD`/`low_EaddD`).
- `Main`: `main_case2` = `WeylTop.main_case` with: M ≥ 2⁴δ⁻² from `hX1` (so δ²M ≥ 4, M ≥ 16); ηM ≥ 4 from
  `hX1` via 4/η = 2^(a+3e+4)δ⁻¹^(2e+2); η(M−1) ≥ 2 from M − 1 ≥ M/2; `vinogradov2` for `vinogradov`;
  the last bound 4ε/(η(M−1)) ≤ 4ε/(η·M/2), then `field_simp; ring`. Compiled first time.
  `invTopLow_step d`: introduce k = d + 1, rewrite d + 2 = k + 1, d + 3 = k + 2 in `ih`, the goal and the
  step inequalities, then `invTop_step`'s body with `main_case2`, `lstep_ac1/ef1` (first small case) and
  `lstep_ac2/ef2` (second). `invTopLow`: `Nat.le_induction` from 1, `invTop_two` at 2, the step above.
- Nothing false or inconsistent found.

## D3 (2026-12-12, milestone D3, stage S3)

- `low_coreHypD` = `low_coreHyp` (Params) with `b_ge`/`G_le` at g = e + f; `hsmall` from D1's `massD_le`
  at X = b^m·2^(j+1) (`low_termD`: one shell ≤ 2^k·b·G^c₀/b^m · (A₀ + B₀j)/2^j with
  A₀ = a + 1 + ek(m(L+1)+1), B₀ = ek; the class count via `classes_le`: Nat.log 2 (2^a·T^e) ≤
  a + ek(m(L+1)+j+1) from b ≤ 2^(L+1), `Nat.log_mono_right`, `Nat.log_pow`), then `sum_lin_geom`
  (closed form `sum_lin_geom_eq` by induction: Σ = 2A₀ + 2B₀ − (2A₀ + B₀(2J+2))/2^J).
- `low_EaddD` = `low_Eadd` with two changes: E_small″ via `low_N_le` (N ≤ b^(k₂+h+4) where m = 2h; uses
  a + 1 ≤ 2^a ≤ b, e < 2^e ≤ 4^(e+f) ≤ G^(e+f) ≤ b, k < 2^(k+1) ≤ b^k₂, L + 1 ≤ b, 2h + 2 ≤ b^(h+1);
  the exponent budget is then exactly m = 2h), and E_big with G^(k(2e+f)) ≤ G^(2k(e+f)) ≤ (b^(k−1))²
  (CHECK gap 2: the exponent stays 2e + f, paid by the 2(k−1)m in Y). `hac`, `hef` unused there.
- `low_C_dy` = `low_C_gen_dy` after `subst hD`, as D2's recipe says. Exponent facts: `gD_ge`
  (6 ≤ gD d for d ≥ 2) is proved **from the definitions alone** (`lowE_step` is `rfl`, `lowF_step` is
  the first entry of the max, `one_le_lowF` by cases d = 2 / d + 3; the d = 2 cases by `decide`), so it
  does not use W3's `six_le_lowE_add_lowF`; e ≤ f, a ≤ c + 1, d ≤ f from `lowExpo_props` as stated
  (enough: no request).
- `Check.lean` (not mine) does not print `low_C_dy`, `low_C_gen_dy`: worth adding.
- Compiled first time; module build ≈ 70 s. Nothing false or inconsistent found.

## TH (2026-12-12, audit gap G1: the headline forms)

Design (written first): `PUSH24/TH/DESIGN.md`; numbers `PUSH24/TH/range_large.py` → `range_large_out.txt`.
All in the new module `DigitSumLow/Headline` (imports `DigitSumLow.Dyadic.Main`, `DigitSumExact.Headline`).
For each stage s (S1 written exponents / S2 Theorem A′ / S3 dyadic), with the stage's own hypotheses
(K_k) `(ln b + 4)^(k·g) ≤ b^(k−1)` (g = gE, gL, gD) and its separate 2-power condition:

- (i) `low_C_written_large` / `low_C_large` / `low_C_dy_large`: the stage's Theorem T verbatim with `hW`,
  `hlam` replaced by **`b ≤ w`** and **(R)**: `4·10⁶·D₁²·(2 + 0.44·ln b) ≤ b ∧ 4·W₁ ≤ b`, D₁, W₁ the stage's
  parameters at A = 1 (same a′). (R) is implied by the thresholds at the least admissible 2-power in every
  row d = 2, 3, 4, k = 2, 3, 4, 8, 16 except S2 d = 2 k = 16 and **S3 d = 2, k ≥ 4** (S3, k = 4: hK from 2^40,
  (R) from 2^47); at 2^40 "every w ≥ b" is genuinely false for Theorem T (w = b: 1119/2^20 > 10⁻³).
- (ii) `digit_sum_local_limit_written` / `_low` / `_dy`: `DigitSumExact.digit_sum_local_limit` verbatim with
  `B0 d ≤ b` replaced by the stage's two hypotheses (k a parameter). (iii) `digit_sum_local_limit_gaussian_*`:
  the same for `digit_sum_local_limit_gaussian`. No range condition: `range_tendsto` uses D(A) ≤ A·D₁,
  W(A) ≤ A²·W₁, A ≤ 1 + 2 ln w (v = w^(1/30): w = v³⁰, √w = v¹⁵, ln w ≤ 30v).
- Corollary (stage 3, k = 4): `digit_sum_local_limit_pow2`, `digit_sum_local_limit_gaussian_pow2` for
  (d = 2, b ≥ 2^40), (d = 3, b ≥ 2^237), (d = 4, b ≥ 2^1190): hK at the base point by
  (ln 2^n + 4) ≤ 32, 169, 829 (`Real.log_two_lt_d9`) and 32²⁴ = 2¹²⁰, 169⁹⁶ ≤ 2⁷¹¹, 829³⁶⁸ ≤ 2³⁵⁷⁰ (ℕ,
  `norm_num` under `set_option exponentiation.threshold 4000 in` on `dy_k4` only), then `hK_mono`
  (k·g ≤ (k−1)(ln b₀ + 4) ⇒ (K_k) persists above b₀).
- Reused by import: `low_C_written`, `low_C`, `low_C_dy`, `G_le`, `gD_ge`, `lowExpo_table`, `expo_props`,
  `U_gaussian`, `epsU_le`, `poly_size`, `height_spec`, `one_le_lam`, `le_pow_toNat`, `abs_mul_one_add_sub`,
  `abs_prod_sub_one`. Re-proved: `theoremC_gaussian` (as `low_gaussian`: it used B₀(d) ≤ b only for
  4096 ≤ b), `theoremC_tendsto` (as `range_tendsto`), `headline_core` (as `low_headline_core`, generic).
- Names: stage 2's ε-form is `digit_sum_local_limit_low` (`digit_sum_local_limit` is digitsum-exact's).
- Pitfalls: `nlinarith` on `lowParams` fields timed out until `clear_value p q` after the `rfl` field
  equations (then `linarith` with `Nat.le_mul_of_pos_left` hints, 10 s); `rw [mul_add]` hit
  `17 * (K₁ + 2)` first (use `calc`); `Nat.pow_pred_clog_lt_self` takes `b` explicitly and needs `1 < w`;
  `push_cast` evaluates `((2^40 : ℕ) : ℝ)` to a literal (use `Nat.cast_pow, Real.log_pow`).
- Nothing false or inconsistent found in the existing package.

## TH, second leg (2026-12-12, audit gap H1: the best k)

- The least 2^n for which stage 3's hypotheses hold for every b ≥ 2^n (for some k) is **2^28, 2^166, 2^848**
  (d = 2, 3, 4): the ceilings of the k → ∞ infima 2^27.05, 2^165.37, 2^847.08, so the infima are not attained,
  but these integer exponents are reached at a finite k. The least k reaching them is 40, 328, 1091; Lean uses
  **k = 40, 332, 1272**, because the reduced base-point inequalities are then small:
  23.41²⁰ ≤ 2⁹¹, 119.07⁴⁸ ≤ 2³³¹, 592¹³⁸ ≤ 2¹²⁷¹ (raised to the powers 12, 166, 848), with ln 2^n + 4 ≤
  23.41, 119.07, 592 from `Real.log_two_lt_d9`. Monotonicity in b by `hK_mono`. The separate condition
  holds (5·2^23 ≤ 2^28, 5·2^93 ≤ 2^166, 5·2^379 ≤ 2^848). Script `PUSH24/TH/h1_best.py`, `h1_red.py`
  (exact integer checks; outputs `*_out.txt`).
- **D at the chosen k** (a′ = 0, A = 1, b = 2^n, λ = 1): **13399, 488655, 6339607** (against 1119, 4383,
  17055 at k = 4; at the least k 40, 328, 1091 it would be 13399, 422423, 5437503). The ε-form does not show D,
  but m₀ starts much later: the range needs roughly w ≳ 10⁶·D²·(C+1)².
