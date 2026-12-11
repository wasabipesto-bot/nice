# digitsum-crude: hand-over notes

## Runner C0 (2026-12-11 17:14–17:27 UTC): the skeleton

**State:** C0 done. `nice -n 10 lake build` exits 0 (18308 jobs, no Mathlib file compiled; WeylTop's
modules replayed from `../weyl-top/.lake`), warnings only `declaration uses 'sorry'` (99) and Mathlib's
"module system" notice. 42 definitions (32 in `DigitSumCore`, 10 in `DigitSumCrude`), 111 statements:
`DigitSumCore` 96 (84 `sorry`, 12 proved), `DigitSumCrude` 15 (15 `sorry`). `lake env lean Check.lean`
prints `[propext, sorryAx, Classical.choice, Quot.sound]` for the ten statements listed there (expected).
Git: local repository, commit `ba76b9d`, no remote.

## Layout and how to build

On eventeo, `~/research/leanc/digitsum-crude/` (mirror of the sources here, without `.lake`, `.git`):

```
lakefile.toml        package digitsumCrude; libs DigitSumCore, DigitSumCrude;
                     requires mathlib (git, v4.36.0) and WeylTop (path ../weyl-top)
lake-manifest.json   every shared package at the same rev as weyl-top's manifest (mathlib fc4f59e5)
lean-toolchain       leanprover/lean4:v4.36.0
DigitSumCore.lean    root: imports the 14 Core modules
DigitSumCore/        Basic Dist Fourier Phi Envelope Arc Transfer Smooth Uniform Model Compare
                     Residue Generic PolySize
DigitSumCrude.lean   root: imports the 6 Crude modules
DigitSumCrude/       Unimodal Moments MaxLip Flat Params Main
Check.lean           #print axioms of the main statements (not in a library)
```

```
ssh -o BatchMode=yes claude@eventeo
export PATH=$HOME/.elan/bin:$PATH; cd ~/research/leanc/digitsum-crude
nice -n 10 lake build DigitSumCore.Compare     # one module (and what it imports)
nice -n 10 lake build                          # everything
nice -n 10 lake env lean Check.lean            # axioms
```

The dependency directory `.lake/packages` (7.4 GB) was **moved** from `~/research/leanc/scratch/.lake/`
(the scratch package is now sources only plus its small `.lake/build`); the manifest was made by copying
scratch's manifest and `lake update WeylTop` ("No files to download", 9117 files already decompressed).
Free on `/home` after C0: 33 GB.

Every file: `namespace DigitSum`, `open Finset WeylTop Polynomial`,
`set_option linter.unusedVariables false`. Imports exactly as BLUEPRINT §1.2/§1.3 except `Model`
(below). Filters over the non-decidable `InArc` use `open scoped Classical in` before the statement
(`arc_mass`, `arc_mass_full`); the filters on `1/T ≤ ‖Z h‖` use Mathlib's (classical) real order.

## Where each definition is

| module | definitions |
|---|---|
| Core.Basic | `digit`, `dsum`, `avg`, `prob`, `pval`, `sP`, `sEdge`, `sMid`, `nu`, `RP`, `PolyData`, `Zc`, `InArc`, `QT`, `VT`, `pT`, `sT` |
| Core.Phi | `phi` |
| Core.Envelope | `gam`, `env` |
| Core.Smooth | `BSmooth`, `StabIndex`, `xJ` |
| Core.Uniform | `U` |
| Core.Model | `chi`, `Fhat`, `FhatJ`, `chiJ`, `qmod` |
| Core.Compare | `CoreHyp`, `Ebig`, `Delta` |
| Crude.Params | `gE`, `Dcr`, `crL2`, `crM`, `crK1`, `crK2`, `crLam`, `crT`, `crW`, `crG` |

All are the text of BLUEPRINT §2 / `Scratch/Defs.lean` / `Scratch/Defs2.lean` verbatim (same binders,
same casts). Not created here (they belong to the exact package, X0): the definitions of §2.10 other
than `gE` (`lam`, `x0`, `B0`, `Params`, `params`, `epsU`, `cen`, `sig2`, `uB`, `nuP`, `nuM`, `epsB`,
`height`) and `Dker`.

## Every lemma

Milestones from BLUEPRINT §7 (C1 Compare, Generic; C2 Arc, Fourier, Dist; C3 Uniform, Model; C4 Phi,
Envelope; C5 Smooth, Transfer, Residue, PolySize, Basic; U1 Unimodal, Moments, MaxLip, Flat; C6 Params;
C7 `crude_C`; C8 `crude_C_tendsto`).

| module | name | blueprint | status | milestone |
|---|---|---|---|---|
| Core.Basic | `digit_lt` | §3.1 | proved (one line, C0) | C5 |
| Core.Basic | `digit_succ` | §3.1 | proved (copied from scratch) | C5 |
| Core.Basic | `dsum_succ` | §3.1 | proved (copied from scratch) | C5 |
| Core.Basic | `dsum_eq_digits_sum` | §3.1 | proved (copied from scratch) | C5 |
| Core.Basic | `sum_digit_mul_pow` | §3.1 | sorry | C5 |
| Core.Basic | `dsum_le` | §3.1 | sorry | C5 |
| Core.Basic | `dsum_modEq` | §3.1 | sorry | C5 |
| Core.Basic | `prob_eq_avg` | §3.1 | sorry | C5 |
| Core.Basic | `avg_mono` | §3.1 | sorry | C5 |
| Core.Basic | `prob_nonneg` | §3.1 | proved (one line, C0) | C5 |
| Core.Basic | `prob_le_one` | §3.1 | sorry | C5 |
| Core.Basic | `avg_const` | §3.1 | sorry | C5 |
| Core.Basic | `sP_eq` | §3.1 | sorry | C5 |
| Core.Basic | `sEdge_le` | §3.1 | sorry | C5 |
| Core.Dist | `distInt_neg` | §3.2 | sorry | C2 |
| Core.Dist | `distInt_sub_int` | §3.2 | sorry | C2 |
| Core.Dist | `distInt_le_abs` | §3.2 | proved (one line, C0) | C2 |
| Core.Dist | `distInt_add_le` | §3.2 | sorry | C2 |
| Core.Dist | `distInt_ge_sub` | §3.2 | sorry | C2 |
| Core.Dist | `distInt_eq_abs` | §3.2 | sorry | C2 |
| Core.Dist | `distInt_rat_ge` | §3.2 | sorry | C2 |
| Core.Dist | `norm_geom_ee_le` | §3.2 | sorry | C2 |
| Core.Fourier | `sum_ee_div` | §3.3 | sorry | C2 |
| Core.Fourier | `sum_digitProd` | §3.3 | proved (copied from scratch) | C2 |
| Core.Fourier | `digitProd_transform` | §3.3 | sorry | C2 |
| Core.Fourier | `digitProd_inversion` | §3.3 | sorry | C2 |
| Core.Fourier | `coeff_extract` | §3.3 | sorry | C2 |
| Core.Phi | `phi_add_int` | §3.4 | sorry | C4 |
| Core.Phi | `phi_neg` | §3.4 | sorry | C4 |
| Core.Phi | `norm_phi_le_one` | §3.4 | sorry | C4 |
| Core.Phi | `phi_zero` | §3.4 | sorry | C4 |
| Core.Phi | `norm_phi_le_inv` | §3.4 | sorry | C4 |
| Core.Phi | `norm_phi_sub_le` | §3.4 | sorry | C4 |
| Core.Phi | `prod_phi_pow` | §3.4 | sorry | C4 |
| Core.Phi | `norm_prod_sub_prod_le` | §3.4 | sorry | C4 |
| Core.Phi | `norm_phi_le_near` | §3.4 | sorry | C4 |
| Core.Phi | `norm_phi_le_rho` | §3.4 | sorry | C4 |
| Core.Phi | `tau_ineq` | §3.4 | proved (copied from scratch) | C4 |
| Core.Phi | `rho_pow` | §3.4 | proved (copied from scratch) | C4 |
| Core.Envelope | `env_nonneg` | §3.5 | sorry | C4 |
| Core.Envelope | `env_le_one` | §3.5 | sorry | C4 |
| Core.Envelope | `cell` | §3.5 | sorry | C4 |
| Core.Envelope | `norm_phi_le_env` | §3.5 | sorry | C4 |
| Core.Envelope | `sum_env_le` | §3.5 | sorry | C4 |
| Core.Arc | `rat_sep` | §3.6 | sorry | C2 |
| Core.Arc | `arc_close` | §3.6 | sorry | C2 |
| Core.Arc | `arc_mass` | §3.6 | sorry | C2 |
| Core.Arc | `arc_mass_full` | §3.6 | sorry | C2 |
| Core.Transfer | `transfer` | §3.7 | sorry | C5 |
| Core.Smooth | `xJ_fixed` | §3.8 | sorry | C5 |
| Core.Smooth | `den_sub_xJ_dvd` | §3.8 | sorry | C5 |
| Core.Smooth | `smooth_den_dvd` | §3.8 | sorry | C5 |
| Core.Smooth | `smooth_stab` | §3.8 | sorry | C5 |
| Core.Smooth | `smooth_unique` | §3.8 | sorry | C5 |
| Core.Smooth | `not_smooth_dist` | §3.8 | sorry | C5 |
| Core.Smooth | `dist_mul_step` | §3.8 | sorry | C5 |
| Core.Smooth | `not_smooth_recur` | §3.8 | sorry | C5 |
| Core.Smooth | `stabIndex_log` | §3.8 | sorry | C5 |
| Core.Uniform | `U_nonneg` | §3.9 | proved (one line, C0) | C3 |
| Core.Uniform | `U_zero` | §3.9 | sorry | C3 |
| Core.Uniform | `U_succ` | §3.9 | proved (copied from scratch) | C3 |
| Core.Uniform | `U_support` | §3.9 | sorry | C3 |
| Core.Uniform | `sum_U_mul` | §3.9 | sorry | C3 |
| Core.Uniform | `sum_U_mul'` | §3.9 | sorry | C3 |
| Core.Uniform | `sum_U` | §3.9 | sorry | C3 |
| Core.Uniform | `U_char` | §3.9 | sorry | C3 |
| Core.Uniform | `U_conv` | §3.9 | sorry | C3 |
| Core.Model | `chi_expansion` | §3.10 | sorry | C3 |
| Core.Model | `chiJ_expansion` | §3.10 | sorry | C3 |
| Core.Model | `chi_coeff` | §3.10 | sorry | C3 |
| Core.Model | `chiMod_coeff` | §3.10 | sorry | C3 |
| Core.Model | `inversion` | §3.10 | sorry | C3 |
| Core.Compare | `chi_sub` | §3.11 | sorry | C1 |
| Core.Compare | `norm_Zc_le_one` | §3.11 | sorry | C1 |
| Core.Compare | `norm_Fhat_le` | §3.11 | sorry | C1 |
| Core.Compare | `norm_FhatJ_le` | §3.11 | sorry | C1 |
| Core.Compare | `level_mass` | §3.11 | sorry | C1 |
| Core.Compare | `shells` | §3.11 | sorry | C1 |
| Core.Compare | `mid_nonsmooth` | §3.11 | sorry | C1 |
| Core.Compare | `mid_smooth` | §3.11 | sorry | C1 |
| Core.Compare | `mid_none` | §3.11 | sorry | C1 |
| Core.Compare | `mid_bound` | §3.11 | sorry | C1 |
| Core.Compare | `big_sum` | §3.11 | sorry | C1 |
| Core.Compare | `compare` | §3.11 | sorry | C1 |
| Core.Compare | `G_pow_le` | §3.11 | sorry | C1 |
| Core.Residue | `eval_modEq` | §3.12 | proved (one line, C0) | C5 |
| Core.Residue | `nu_bracket` | §3.12 | sorry | C5 |
| Core.Residue | `RP_zero` | §3.12 | sorry | C5 |
| Core.Generic | `core_main` | §3.13, App. B | sorry | C1 |
| Core.Generic | `core_B` | §3.13, App. B | sorry | C1 |
| Core.Generic | `core_rel` | §3.13 | sorry | C1 |
| Core.PolySize | `pow_sub_pow_le` | §3.14 | sorry | C5 |
| Core.PolySize | `poly_size` | §3.14 | sorry | C5 |
| Core.PolySize | `poly_mono` | §3.14 | sorry | C5 |
| Core.PolySize | `polyData_C` | §3.14 | sorry | C5 |
| Core.PolySize | `count_eq` | §3.14 | sorry | C5 |
| Crude.Unimodal | `U_symm` | §3.15 | proved (U1) | U1 |
| Crude.Unimodal | `U_unimodal` | §3.15 | proved (U1) | U1 |
| Crude.Unimodal | `U_tv` | §3.15 | proved (U1) | U1 |
| Crude.Moments | `U_var` | §3.15 | proved (U1) | U1 |
| Crude.Moments | `U_fourth` | §3.15 | proved (U1) | U1 |
| Crude.Moments | `U_lower` | §3.15 | proved (U1) | U1 |
| Crude.MaxLip | `U_le` | §3.15 | proved (U1) | U1 |
| Crude.MaxLip | `U_lip` | §3.15 | proved (U1) | U1 |
| Crude.Flat | `U_flat` | §3.15 | proved (U1) | U1 |
| Crude.Params | `crude_threshold` | §3.15 | sorry | C6 |
| Crude.Params | `log_le_G` | §3.15 | sorry | C6 |
| Crude.Params | `crude_coreHyp` | §3.15 | sorry | C6 |
| Crude.Params | `crude_Eadd` | §3.15 | sorry | C6 |
| Crude.Main | `crude_C` | §3.15, 5.1, App. B | sorry | C7 |
| Crude.Main | `crude_C_tendsto` | §3.15, 5.5 | sorry | C8 |

## Deviations in form from the blueprint's text (none in meaning of a final statement)

Final statements (`core_main`, `core_B`, `crude_C`) are `Scratch/Defs.lean` verbatim; `core_rel`,
`compare`, `transfer` are the blueprint's text with the binders written out.

1. **`Model` imports `Smooth`** (not in §1.2/§1.3): `FhatJ`, `chiJ` use `xJ`, which §1.2 puts in `Smooth`,
   and `chiJ_expansion` needs `xJ`'s periodicity (`xJ_fixed`). No cycle (Smooth imports only Dist).
2. **Hypotheses added to internal lemmas** where the blueprint's form omits one that is needed (each
   statement is false or unprovable without it; every use in the core has it from `CoreHyp`/`PolyData`):
   - `dsum_le`, `sEdge_le`, `chi_coeff`: `0 < b` (at `b = 0`, `digit 0 0 N = N`).
   - `sum_U`: `0 < b` (at `b = 0`, `N ≥ 1` the sum is empty, `= 0`).
   - `chiJ_expansion`, `chiMod_coeff`: the range clause `hR : ∀ t < M, 0 ≤ P(m₁+t) < b^w` (needed for
     `dsum_modEq` and `digitProd_inversion`; without it `s_P ≢ P (mod b − 1)` in general). `chi_expansion`,
     `inversion`, `RP_zero` take the same `hR` (the blueprint's "PD.range") instead of all of `PolyData`.
   - `smooth_stab`: `2 ≤ b` (its route goes through `smooth_den_dvd`, which has it).
3. **Forms chosen where §3 gives only words:** `prob_eq_avg` (`prob M p = avg M (fun t => if p t then 1
   else 0)`), `avg_mono` (pointwise on `t < M`), `prob_le_one`, `avg_const` (with `0 < M`); `sum_U_mul'`
   is the "also a ℂ version" of `sum_U_mul`; `qmod` is a named definition of the blueprint's inline
   `qmod v := …`; `pow_sub_pow_le` is the conjunction of its two inequalities; in `Moments`
   `(2x − N(b − 1))^k` is the real `(2 * (x : ℝ) - N * ((b : ℝ) - 1)) ^ k` and the right sides are real.
4. **`Compare` sub-lemmas** ("all under H, PD"): `chi_sub`, `level_mass`, `shells`, `big_sum`, `mid_bound`
   take `H` (and `hA, hd, PD` where Lemma 5.1 is used); `mid_nonsmooth`, `mid_smooth`, `mid_none` take `H`
   and explicit `h r J θ` with `hr : r.den ≤ b^K₁`, `hα : |α − r| ≤ b^K₂/b^w`; `norm_Zc_le_one`,
   `norm_Fhat_le`, `norm_FhatJ_le` need no `H`. `mid_bound`'s "Mid − Σ_J μ_J^N' Mid_J" is written as
   `∏_{Ico D (w−D)} φ(b^iα − θ) − Σ_J ∏_{Ico D (w−D)} (φ(x_J − θ)·φ(b^iα − x_J))` (the middle factor of
   `FhatJ`). `norm_FhatJ_le` bounds `φ(x_J − θ)` by 1 and has centre `x_J` on `Ico D (w − D)`, `θ` on the
   edge.
5. **Crude parameters** have no Lean names in §5.2: `crL2 crM crK1 crK2 crLam crT crW crG` (in
   `Crude.Params`). `crude_coreHyp`/`crude_Eadd` take `hd, hb1, hb2, 1 ≤ A, crW ≤ w` (and `w ≤ b^A` for
   `crude_Eadd`); the C6 runner may drop a hypothesis it does not use (never add one that `crude_C`
   cannot supply: `crude_C` has exactly `hb1, hb2, A = max 1 (clog b w)`, `w ≥ 10¹²D²`).
6. **`crude_C_tendsto`** is §5.5's sentence with hypotheses `2 ≤ d`, `2 ≤ b`, `natDegree = d`,
   `0 < leadingCoeff` (no `hpos`, no `H`) and `D` written out as `Dcr d b a' (max 1 (Nat.clog b w))`.
7. `distInt_rat_ge` takes `q : ℕ`; `rho_pow` (N7, `(24/25)^17 ≤ 1/2`, from `Scratch/Defs2.lean`) is
   added to `Phi` for `Crude.Params`.

## For the director (most serious first)

1. **`gE` has two homes.** §2.10 lists `gE` among the exact package's definitions, but `crude_C` needs it
   and the core must not see the exponents; it is in `Crude.Params`. The exact package imports only
   `DigitSumCore`, so X0 will define a second `DigitSum.gE`: harmless while no module imports both
   packages' modules, but two copies of one definition is exactly what the audit should not have to
   compare. Options: X0 imports `DigitSumCrude.Params` for `gE`, or `gE` moves into a tiny Core module
   that imports `WeylTop.Expo` (the core's statements still would not use it).
2. **Missing hypotheses in five internal statements** (Deviations 2): `chiJ_expansion` and `chiMod_coeff`
   as printed in §3.10 are false without the range clause (the low `w` digits of `P(n) ≥ b^w` are not
   `≡ P(n) mod b − 1`); `dsum_le`, `sEdge_le`, `sum_U`, `chi_coeff` are false at `b = 0`. Repaired by
   adding the hypothesis; no final theorem is affected.
3. **Import graph:** `Model` needs `Smooth` (for `xJ`), not in §1.3. This makes C3 (`Model`) and C5
   (`Smooth`) touch one interface: the C3 runner works against `Smooth`'s statements.
4. **`crude_coreHyp`'s hypothesis list is mine** (§3.15 says only "the CoreHyp instance of §5.2"). Check it
   against what `crude_C` (C7) can supply before C6 starts; the list above is exactly what §5.4 step 2
   provides.
5. Nothing found inconsistent in the definitions of §2.2–§2.9 or in the final statements: all of them
   compiled verbatim.

## Requests

None.

## Next

C1 (`Compare`, `Generic`) and the other milestones as the director assigns. Pitfalls met at C0: none
(every module compiled on the first build). `lake build` takes no `-j` option in this Lake.

## Director's decisions on runner C0's items (2026-12-11 17:29 UTC)

1. **`gE` gets one home in the core.** The runner of C6 (owner of `Crude/Params`) moves `gE` into a new small
   module `DigitSumCore/Exponents.lean` (imports `WeylTop.Expo` only; nothing else of the core imports it), so
   that the exact package, which imports only the core, uses the same definition. Until then nobody else
   defines a second `gE`.
2. **Accepted:** the range clause `hR` in `chiJ_expansion`, `chiMod_coeff` (false without it as printed in the
   blueprint §3.10), `0 < b` in `dsum_le`, `sEdge_le`, `sum_U`, `chi_coeff`, and `2 ≤ b` in `smooth_stab`. No final
   theorem changes. The audit (C9) compares the final statements with the blueprint §2, §5.1 again.
3. **`Model` imports `Smooth`** (for `xJ`): accepted. `Smooth` belongs to milestone C5 and `Model` to C3; the
   runner of C3 uses the statements of `Smooth` as they stand and puts any change it needs under "Requests".
4. **Before C6 starts proving,** its runner checks the hypothesis list of `crude_coreHyp` against what `crude_C`
   supplies (the blueprint §5.3, §5.4) and reports a mismatch before repairing it.
5. **How runners share the package** (from 17:29 UTC): `~/research/leanc/digitsum-crude/` is the integration
   repository; every runner works in its own clone `~/research/leanc/dc-<milestone>` whose `.lake/packages` is a
   link to the integration repository's (tested: a module with its imports builds in 45 s, a clone is 43 MB) and
   hands in with `git pull`. `LEANC/BRIEF-C.md` has the commands.


## Runner U1 (2026-12-11, from 17:35 UTC): Unimodal, Moments, MaxLip, Flat

Statements checked against D6 (all match; the real casts of `Moments` are the right ones). Proof plans:

- `U_symm`: from the definition; `f ↦ Fin.rev ∘ f` is an involution of `Fin N → Fin b` sending digit sum
  `t` to `N(b−1) − t`, so the two filters have equal card (`Finset.card_nbij'`).
- `U_unimodal`: induction on N, `x y` generalised. N = 0 by `U_zero`. Step: `U_succ` + telescoping gives
  `U_{N+1}(x+1) − U_{N+1}(x) = b⁻¹(U_N(x+1) − U_N(x+1−b))`, ≥ 0 when `2x+1 ≤ S'` by IH (M); then reflect x, y
  into the lower half with `U_symm` and chain (M) from y to x (induction on the gap).
- `U_tv`: split `Icc (-1) S` by `2x+1 ≤ S`; differences ≥ 0 on the lower part, ≤ 0 on the upper (unimodality);
  two telescoping sums over integer intervals, each `U(k) − 0` with `k = (S+1)/2`, `U(−1) = U(S+1) = 0`
  (`U_support`).
- `U_var`, `U_fourth`: induction on N with (R) = `U_succ` + shift `x = y + a` + `U_support` (helper
  `sum_succ_mul`); swap sums, expand `(z + ξ_a)^k`; power sums of `ξ_a = 2a − (b−1)` by closed forms
  (induction on the number of terms with a free constant c, then c := b − 1); `ξ_a⁴ ≤ (b−1)²ξ_a²`; `sum_U`.
- `U_lower`: D6.5 verbatim: Cauchy–Schwarz in squared form on `A₁ = {z² > V/4}` gives `π ≥ 3/16`; Chebyshev
  at `t = 5bR` gives `≤ 4/75`; on `B = A₁ ∩ {|z| < t}` each value ≤ `U(x₀)` (unimodality), `#B ≤ 6bR`.
- `U_le`: D6.6: `sum_ee_div` + `U_char` at `y = k/n`, `n = bR`, give `U(x₀) ≤ n⁻¹ Σ_{k<n} ‖φ(k/n)‖^N`;
  each term bounded by `ψ(k) + ψ(n−k)` (`norm_phi_le_near` + Bernoulli, or `norm_phi_le_inv`).
- `U_lip`: `U_conv`, pull out `U_{N₁} ≤ m₁`, reindex `y = x − v` into `Icc (-1) S₂`, `U_tv`.
- `U_flat`: D6.7 verbatim (`N₁ = N/2`, `R' = R/2`, `U_le` twice, `U_lip`, telescoping along the window,
  `Lo` = the least value (`Finset.exists_min_image`), `Hi = Lo + 6084 D/(bR²)`, `U_lower`).

## Runner C1 (2026-12-11, from 17:35 UTC): `Core/Compare`, `Core/Generic`

Clone `~/research/leanc/dc-c1` on eventeo. Proof plan (one entry per lemma; status kept in the table below
once proved):

- `norm_Zc_le_one`: `norm_mul`, `norm_sum_le`, `norm_ee`; `M = 0` gives `0`.
- `norm_Fhat_le` / `norm_FhatJ_le`: `norm_prod`, `Finset.prod_le_prod₀`; factor `i < w`: `cell` gives `z`,
  `norm_phi_le_env` (t = b^iα, c = θ or x_J); μ_J factor by `norm_phi_le_one`.
- `chi_sub`: `chi_expansion`, `chiJ_expansion` for each `J < b − 1` (`H.hb` gives `3 ≤ b`, `PD.range`),
  `Finset.sum_comm`, `Finset.sum_sub_distrib`, `Finset.sum_mul`.
- `level_mass`: `‖Δ‖ ≤ ‖F̂‖ + Σ_J ‖F̂_J‖`; each of the `b` envelope products reindexed by
  `Finset.prod_range_reflect` to `∏_{j<w} g j (digit b j h)` (for `F̂_J`: `g j = env x_J` if `w−1−j ∈ [D, w−D)`,
  else `env θ`); filter ⊆ `InArc` by `transfer`; `arc_mass_full` with `p = pT T'`, `s = sT T'`
  (`Nat.le_pow_clog`), `G ≥ 1` and `Σ env ≤ G` from `H.hG`, `sum_env_le`.
- `shells`: pointwise `|Z| ≤ Σ_{j<J} [1/T(j+1) ≤ |Z|]/T(j)` when `|Z| < 1/T 0`, `1/T J ≤ |Z|` (induction on
  `J`, no `Nat.find`); one `J` for all `h` (`Finset.sup`, `T j ≥ j`); swap sums, `level_mass` at `T (j+1)`,
  `H.hsmall`.
- `mid_nonsmooth`: `xJ_fixed` + `phi_add_int` turn the factor into `phi b (b^i(α − x_J))`; `prod_phi_pow`
  (Ico D (w−D) ↦ range N'), `norm_phi_le_inv` at base `b^N'`; `distInt(b^D(α−x_J)) ≥ 1/b^(K₁+1)` from
  `not_smooth_dist` (i = D), `distInt_ge_sub`, `|b^D(α − r)| ≤ b^(−K₁−2)` (`hw`, `hD`).
- `mid_smooth`: `norm_prod_sub_prod_le` over range N'; per factor both `b^iα − θ ≡ x_J − θ + b^i(α − r)` and
  `b^iα − x_J ≡ b^i(α − r)` mod 1 (`smooth_stab` with `H.hLam`, `i ≥ D ≥ Lam`; `xJ_fixed`), then
  `norm_phi_sub_le` twice and `phi_zero`; `b^(i+1) ≤ b^(w−D)`.
- `mid_none`: pick `J = (round(θ(b−1))) mod (b−1)`, `θ = x_J + n + θ'`, `|θ'| ≤ 1/(2(b−1))`;
  `not_smooth_recur` in each block of `K₁ + 2` positions gives `‖b^iα − θ‖ ≥ 1/(b+1) − b⁻³ − 1/(2(b−1)) ≥
  1/(3b)` (`tau_ineq`), `norm_phi_le_rho`; other factors ≤ 1; block induction over `N' / (K₁+2)` blocks.
- `mid_bound`: `transfer` at `T₀`, `H.hQ`, `H.hV` give `r`; case on a smooth `J*` (`smooth_unique`):
  `mid_smooth` + `mid_nonsmooth` for `J ≠ J*`; else `mid_none` + `mid_nonsmooth` for all `J`;
  `(b−1)·b^(K₁+1)/2 ≤ b^(K₁+2)`.
- `big_sum`: `Δ = Edge · (Mid − Σ_J Mid_J)` (split `range w`), `‖Z‖ ≤ 1`, `mid_bound`; edge envelope ≤
  `∏_{Ico (w−p) w} · ∏_{range s}` (`p, s ≤ D`, env ≤ 1); `arc_mass` (`H.hp`, `H.hs`, `H.hw`).
- `compare`: `chi_sub`, `norm_sum_le`, split the filter by `‖Z‖ < 1/T₀`, `shells` + `big_sum`.
- `G_pow_le`: D4's proof (`Nat.pow_pred_clog_lt_self`, `b^n < T'^g`, `lt_of_pow_lt_pow_left₀`).
- `core_main`: `inversion` with `E = Esmall + Ebig`, `compare`.
- `core_B`: `U_conv` (w = 2D + N'), `sum_U` ⇒ `Lo ≤ U_w(s) ≤ Hi`; `sEdge_le` ⇒ each model term in
  `[Lo, Hi]`; `|avg − ν U_w| ≤ ν(Hi − Lo) ≤ ν U_w (Hi − Lo)/Lo`; `core_main`.
- `core_rel`: `ϑ := (prob − X)/X`, `X ≥ mlow > 0`; `Eadd ≥ 0` (`Esmall ≥ 0` from `hsmall 0`, `Ebig ≥ 0`).

**U1 result (17:56 UTC): milestone complete.** All nine statements of `Unimodal`, `Moments`, `MaxLip`, `Flat`
proved, no `sorry` in the four modules; statements unchanged (no deviation); no request. Commits in
`dc-u1`: `e6b516c` (Unimodal), `c364565` + `2cea47d` (Moments), `ac6ecec` (MaxLip), `666c25a` (Flat), all
handed in; integration `lake build` exit 0. D6 went through as written; the only changes of route:
D6.6's `(1 − y)^N ≤ 1/(1 + Ny)` via `Real.add_one_le_exp` twice instead of Bernoulli; `‖k/n‖ = j/n` via a
local `distInt_of_le_half` (0 ≤ x ≤ 1/2 → distInt x = x, proved from `round`) and the reflection
`φ(k/n) = conj φ((n − k)/n)` (`phi_add_int`, `phi_neg`), so no `Core.Dist` lemma is used.

**Core statements used as they stand** (still `sorry` in their own files; the U1 proofs depend on them):
`U_zero`, `U_support`, `sum_U`, `U_char`, `U_conv` (Uniform), `sum_ee_div` (Fourier), `phi_zero`,
`phi_neg`, `phi_add_int`, `norm_phi_le_near`, `norm_phi_le_inv` (Phi). All were strong enough as stated.

**Auxiliary lemmas** (each module, public, in namespace `DigitSum`): Unimodal `sum_rev`, `U_succ_sub`,
`exists_low`, `U_step`, `tele`, `tele'`; Moments `sum_U_supp`, `sum_succ_mul` (the recursion (R)),
`psum1..3`, `xi1..4`, `pow2_sum`, `pow4_sum`, `z_succ`, `mass_far` (π ≥ 3/16 from the 2nd and 4th
moments for any probability weights), `mass_cheb`, `card_window`, `mass_split`; MaxLip
`distInt_of_le_half`, `U_le_fourier`, `phi_pow_le_near`, `phi_pow_le_far`, `psiM`, `phi_pow_le_psi`,
`phi_pow_le_psi2`, `sum_inv_sq`, `U_eq_zero_of`; Flat `lip_path`, `lip_int`.

**Pitfalls met:** `maxHeartbeats` is per declaration: the first one-piece `U_lower` timed out (whnf) with
many `set`s; splitting it into four generic lemmas fixed it. `rw [← e]` with `e : √u * √u = u` rewrites
inside the square roots too: use `linear_combination (k) * e`. `positivity` on a `set` variable can loop:
give the bound by `linarith` from a named positivity fact. `le_or_lt` is gone (use `le_or_gt`); `if_pos` /
`if_neg` are deprecated (use `simp only [h, ↓reduceIte]`). `Finset.card_nbij'` takes membership in the
`↑s` form (`simp only [mem_coe, mem_filter, ...]`). Git in a fresh clone needs
`git config user.name/user.email` (C0 used "LEANC runner C0" / noreply@anthropic.com).

### C1 result (17:57 UTC): complete, no `sorry` in `Compare` or `Generic`

Every lemma proved from the (still `sorry`) statements of the imported modules; handed in to the
integration repository (merge commit `24d6a67`, with U1's work); full `nice -n 10 lake build` exit 0,
74 `sorry` warnings, none in `Compare`/`Generic`. Commits in `dc-c1`: `e64d1f0` … `5fc0da3`.

| module | name | status |
|---|---|---|
| Core.Compare | `chi_sub`, `norm_Zc_le_one`, `norm_Fhat_le`, `norm_FhatJ_le` | proved |
| Core.Compare | `level_mass`, `shells`, `big_sum`, `compare` | proved |
| Core.Compare | `mid_nonsmooth`, `mid_smooth`, `mid_none`, `mid_bound` | proved |
| Core.Compare | `G_pow_le` | proved |
| Core.Generic | `core_main`, `core_B`, `core_rel` | proved |

Private helpers added (Compare): `range_split`, `disj_split` (range w = edge ∪ middle), `gJ` and `prod_gJ`
(the envelope weights of `F̂_{θ,J}` re-indexed by the digit index of `h`), `shell_point` (D4 pointwise,
by induction on `J`: no `Nat.find`; one `J` for all `h` from `Finset.sup` of `⌈1/|Z(h)|⌉₊` and `T j ≥ j`),
`prod_le_pow_of_blocks` (the block lemma of `mid_none`). Generic: `avg_mul_left`.

**Interfaces: `CoreHyp` and every imported statement held as stated.** No deviation, no request, no
statement of another module changed. Every field of `CoreHyp` is used (`hb` only via `mid_none`:
`norm_phi_le_rho`, `tau_ineq`; elsewhere `3 ≤ b` suffices). Facts the core derives instead of assuming:
`Lo ≤ Hi` (from `hflat 0`), `0 ≤ Esmall` (`hsmall 0`), `0 ≤ Ebig`, `1 ≤ G`, `1 ≤ Q_T`, `1 ≤ V_T`.

Pitfalls met: `Nat.pow_pred_clog_lt_self` takes `b` explicitly and **no** `1 < b` (`(b : ℕ) {x} (hx : 1 < x)`;
BLUEPRINT §2.8 lists a `1 < b` argument); `if_pos`/`if_neg` are deprecated (`simp only [h, ↓reduceIte]`);
`mul_le_one₀` deprecated; `rw [Finset.sum_filter]` rewrites a `set` filter on the wrong side (give
`(s := S)`); `∀ h, … (h : ℝ) …` elaborates `h : ℝ` (annotate `h : ℕ`); `omega` treats `k * (K₁ + 2)` as
an atom (fine); `mid_none` picks `J = round(θ(b − 1)) mod (b − 1)` with `Int.mul_ediv_add_emod`,
`Int.emod_nonneg`, `Int.emod_lt_of_pos`, `abs_sub_round`.

Next for the core: C2–C5 (their statements are now validated by use). Nothing in C1 is left.

## Runner C2 (2026-12-11, from 18:00 UTC): `Core/Dist`, `Core/Fourier`, `Core/Arc`

Clone `~/research/leanc/dc-c2` on eventeo. Proof plans:

- Dist: `distInt_neg`, `distInt_sub_int` by `distInt_le` both ways (`-round x`, `round x - z`); `distInt_add_le` by
  `distInt_le` at `round x + round y` and `abs_add`; `distInt_ge_sub` from `distInt_add_le` at `(x+y) + (-y)`.
  `distInt_eq_abs`: `≤` by `distInt_le`; if `round x ≠ n` then `|round x - n| ≥ 1` so `|x - round x| ≥ 1/2`.
  `distInt_rat_ge`: `(x - round x)·q = n - round x·q` is a non-zero integer, `Int.one_le_abs`.
  `norm_geom_ee_le`: `geom_sum_eq` with `z = ee(-t)`, `‖z^k - 1‖ ≤ 2`, `‖z - 1‖ ≥ 4 distInt t` (`distInt_neg`).
- Fourier: `sum_ee_div` by `geom_sum_eq` on `ee(t/n)` (≠ 1 iff `¬ n ∣ t`), `(ee(t/n))^n = ee t = 1`;
  `digitProd_transform` = `sum_digitProd` with `f i a · ee(-a b^i x)` after `ee(-N x) = ∏ ee(-digit_i b^i x)`
  (`sum_digit_mul_pow`, `ee` of a sum = product); `digitProd_inversion`: expand the product by the transform,
  swap sums, `sum_ee_div` at modulus `b^w` with `t = N - M`, only `M = N` survives; `coeff_extract`:
  `c s = n⁻¹ Σ_k (Σ_v c v e(kv/n)) e(-ks/n)` by `sum_ee_div`, then `norm_sum_le`.
- Arc: `rat_sep`: `r - r' = (num·den' - num'·den)/(den·den')`, numerator a non-zero integer.
  `arc_close`: D3 (a) verbatim (`rat_sep` forces `r = r'`). `arc_mass`: **route shorter than D3 (b),(c)**:
  `h ↦ (h / b^(w-p), h % b^s)` is injective on the arc set (same prefix ⇒ `|h - h'| ≤ 2V < b^s`, same residue
  mod `b^s` ⇒ equal), so the sum is `≤ Σ_{π<b^p} Σ_{l<b^s} A(π)B(l) = (∏Σg)(∏Σg) ≤ G^p G^s` (constant 1, the
  claimed 2 follows). `arc_mass_full`: if `p + s ≤ w` drop the factors outside `Ico (w-p) w ∪ range s` (g ≤ 1);
  else the whole sum is `∏_{i<w} Σ_a g ≤ G^w ≤ G^(p+s)`.

## Runner C3 (2026-12-11, from 17:58 UTC): `Core/Uniform`, `Core/Model`

Clone `~/research/leanc/dc-c3` on eventeo. Proof plan:

- `U_zero`: `Fin 0 → Fin b` is a singleton with digit sum 0; `simp` on the filter card.
- `U_support`: a nonzero `U` gives some `f` in the filter; `0 ≤ f i ≤ b − 1` termwise, `Finset.sum_le_sum`.
- `sum_U_mul`, `sum_U_mul'`: one counting lemma `∑ x ∈ S, card{f | Σf = x} • F x = ∑ f, F (Σf)` for any
  `AddCommMonoid` (`Finset.sum_fiberwise_of_maps_to`, the image of Σ lies in `Icc 0 (N(b−1))` ⊆ S), then
  divide by `b^N`.
- `sum_U`: `sum_U_mul` with `F = 1`, `card (Fin N → Fin b) = b^N`.
- `U_char`: `φ(−y) = b⁻¹ Σ_a e(ay)`, `Fintype.prod_sum`, `∏ e = e(Σ)`, then `sum_U_mul'` with `F x = e(yx)`.
- `U_conv`: count through `Fin.appendEquiv` (`Fin.sum_univ_add`): `card{g | Σg = x} = Σ_{f₁} card{f₂ | Σf₂ = x − Σf₁}`;
  the right side is `sum_U_mul` with `F v = U N₂ (x − v)`.
- `chi_coeff`: `sum_fiberwise_of_maps_to` with `g = sP` into `range (w(b−1)+1)` (`dsum_le`).
- `chi_expansion`: `digitProd_inversion` with `f i a = e(θa)`; `b⁻¹Σ_a e(θa)e(−a bⁱα) = φ(bⁱα − θ)`; swap `t`, `h`.
- `chiJ_expansion`: same with `f i a = if i ∈ [D, w−D) then μ_J e(x_J a) else e(θa)`; split `range w` into edge ∪
  middle; on the left `e(x_J·sMid) = e(−x_J sEdge)·e(J·P/(b−1))` because `(b−1) ∣ sP − P` (`dsum_modEq`, `sP_eq`)
  gives an integer `J(sP − P)/(b−1)` (`ee_intCast`); the cast of `xJ` by `push_cast`.
- `chiMod_coeff`: `U_char` at `y = θ − x_J` expands `μ_J^{N'}`; sum over `J` by `sum_ee_div` (modulus `b − 1`) gives
  `(b−1)·[(b−1) ∣ P − e − y]`; reindex `y = v − e` (sum over a superset of the support is unchanged, `U_support`;
  `Finset.sum_image`), `sEdge_le`, `P ≡ sP`.
- `inversion`: `coeff_extract` with `n = w(b−1)+1`, `c = p − q` (`chi_coeff`, `chiMod_coeff` at `θ = k/n`); for
  `0 ≤ s < n` translate `(b−1) ∣ sP − s ⟺ P ≡ s`; for `s` outside both terms are 0 (`dsum_le`, `sEdge_le`, `U_support`)
  and `0 ≤ E` from `hE 0`.

### C2 result (18:09 UTC): complete, no `sorry` in `Dist`, `Fourier`, `Arc`

Commits in `dc-c2`: `dbd9f92` (Dist), `5786c96` (Fourier), `5fd48e2` (Arc + a lint), merged with C3's work as
`4225508` and handed in; full `nice -n 10 lake build` in the integration repository exit 0 (52 `sorry` warnings,
none in these modules). Every statement proved exactly as C0 compiled it: no deviation, no request.

| module | name | status |
|---|---|---|
| Core.Dist | `distInt_neg`, `distInt_sub_int`, `distInt_le_abs`, `distInt_add_le`, `distInt_ge_sub` | proved |
| Core.Dist | `distInt_eq_abs`, `distInt_rat_ge`, `norm_geom_ee_le` | proved |
| Core.Fourier | `sum_ee_div`, `sum_digitProd`, `digitProd_transform`, `digitProd_inversion`, `coeff_extract` | proved |
| Core.Arc | `rat_sep`, `arc_close`, `arc_mass`, `arc_mass_full` | proved |

**Uses of unproved statements of other modules:** `digitProd_transform` uses `sum_digit_mul_pow` (Core.Basic,
C5) as stated; nothing else. Private helpers (Fourier): `ee_pow_eq` (`ee x ^ k = ee (k x)`), `ee_sum`
(`ee` of a finite sum is the product), `natDvd_sub_iff` (`(n:ℤ) ∣ a - c ↔ a = c` for `a, c < n`), `sum_ee_nat`
(`sum_ee_div` at `t = a - c`, as `if a = c`). None in Dist or Arc (Arc uses `set`/`generalize` locally).

**D1 / D3.** The D1 pieces of this milestone (`sum_ee_div`, `coeff_extract`, `digitProd_inversion`) went
through as written. D3 went through with a shorter route for (b)–(c): on the arc set, `h ↦ (h / b^(w−p), h % b^s)`
is injective (same prefix ⇒ `|h − h'| ≤ 2V < b^s` by `arc_close`; same residue mod `b^s` ⇒ equal), so the sum is
at most `(Σ_π A π)(Σ_l B l) ≤ G^p G^s`: constant **1**, the stated `2·G^(p+s)` follows (statement unchanged).
`T_π` and the two-element argument are not needed, nor are `1 ≤ G` and `g ≤ 1` in `arc_mass` (they are hypotheses
of the statement and stay).

**Pitfalls met:** `rw [← abs_of_pos hB]` with `hB : 0 < b^w` rewrites every `b^w` (also inside `h / b^w`) and
then times out: `generalize (b:ℝ)^w = B at …` first. `field_simp; ring` on an identity with `h / b^w` timed out;
`sub_mul, div_mul_cancel₀` then `ring` is instant. `omega` with `b ^ (w − p)` failed (it sees the ℕ power and its
ℤ cast as different atoms): `obtain ⟨U, hU⟩ : ∃ U, U = b ^ (w − p)` first. `rw` of an `↔` inside `if` fails
(motive / `Decidable` instance): rewrite the whole `ite` by a `by_cases … <;> simp [iff]` lemma (`sum_ee_nat`).
`Nat.pos_pow_of_pos` does not exist (use `pow_pos`); `Set.mem_setOf_eq` is deprecated (`Set.mem_ofPred_eq`);
`Rat.eq_iff_mul_eq_mul`, `Int.eq_zero_of_abs_lt_dvd`, `Nat.modEq_iff_dvd`, `Nat.mod_mul_right_div_self`,
`Nat.mod_mod_of_dvd`, `Finset.prod_Ico_eq_prod_range`, `Finset.prod_sdiff`, `Finset.sum_image` all exist as used.

Next for the core: nothing left in C2.

## Runner C4 (2026-12-11, from 18:10 UTC): `Core/Phi`, `Core/Envelope`

Clone `~/research/leanc/dc-c4` on eventeo. Proof plans:

- `phi_add_int`: termwise `ee(−a(t+z)) = ee(−at)·ee(−az)`, `−az` an integer (`ee_add`, `ee_intCast`).
- `phi_neg`: `conj (ee x) = ee (−x)` (`Complex.exp_conj`), `map_mul`, `map_sum`, `map_inv₀`, `Complex.conj_natCast`.
- `norm_phi_le_one`, `phi_zero`: `norm_sum_le`, `norm_ee`, `card_range`; `ee 0 = 1`, `b⁻¹·b = 1`.
- `norm_phi_le_inv`: `norm_geom_ee_le` (Dist) with `k = b`, then `‖b⁻¹‖ = 1/b`.
- `norm_phi_sub_le`: termwise `‖ee u − ee v‖ = ‖ee(u−v) − 1‖ ≤ 2π|u − v|` (`Real.norm_exp_I_mul_ofReal_sub_one_le`),
  `Σ_{a<b} a ≤ b²/2` (`Finset.sum_range_id_mul_two`).
- `prod_phi_pow`: `digitProd_transform` with `f = 1`, `w = k`, `x = b^D y`; `b^i·b^D = b^(D+i)`; cast `(b^k : ℂ)⁻¹ = ∏ b⁻¹`.
- `norm_prod_sub_prod_le`: induction on `n`; `∏x·x n − ∏y·y n = (∏x − ∏y)·x n + ∏y·(x n − y n)`.
- `norm_phi_le_near` (D2.1): `H = b/2`, `b = 2H + b%2`; `Finset.sum_range_add` twice gives
  `Σ = (1 + ee(−Ht))·Σ_{a<H} + Σ_{x<b%2}`; `‖1 + z‖² + ‖1 − z‖² = 4` (re/im), `four_distInt_le_norm_ee_sub_one`,
  `‖1+ee u‖ ≤ 2 − 4‖u‖²`; `‖Ht‖ = H‖t‖` by `distInt_eq_abs` at `n = H·round t`; `8H³ ≥ (b−1)³`.
- `norm_phi_le_rho` (D2.2): split at `‖t‖ ≥ 1/b` (`norm_phi_le_inv` ≤ 1/2) else `norm_phi_le_near` and
  `25(b−1)³ ≥ 18b³` (`b = 10 + k`).
- `env_nonneg`, `env_le_one`: unfold `gam`; `m ≥ 2` gives `0 < 1/(2(m−1)) ≤ 1/2`.
- `cell`: `w = i + 1 + m`, `z = h / b^(m+1)`; `b^i·h/b^w − z = (h % b^(m+1))/b^(m+1)`; `(h % b^(m+1))/b^m = digit`
  (`Nat.mod_mul_right_div_self`), `Nat.div_add_mod`.
- `norm_phi_le_env`: `k = ⌊b·fract c⌋₊ < b`; `t − c − n₀ ∈ ((j−1)/b, (j+1)/b)` with `n₀ = z − ⌊c⌋` (or `− 1` if
  `a < k`); helper: an `x` with `x − n₀ ∈ (lo, hi)`, `δ ≤ lo`, `hi ≤ 1 − δ` has `δ ≤ distInt x`; so
  `‖t−c‖ ≥ (m−1)/b` and `norm_phi_le_inv`; `m ≤ 1` by `norm_phi_le_one`.
- `sum_env_le` (D9, a shorter route): `a ↦ (a + b − k) % b` is a bijection of `range b` (injective + card);
  `gam(min j (b−j)) ≤ gam j + gam (b − j)`; `Σ_{j<b} gam j ≤ 2 + H_{b−1}/2`, `Σ_{j<b} gam(b−j) = 1 + H_{b−1}/2`,
  `H_{b−1} ≤ 1 + log(b−1) ≤ 1 + log b` (`harmonic_le_one_add_log`). No parity cases.

### C3 result (18:14 UTC): complete, no `sorry` in `Uniform` or `Model`

All 7 open statements of `Uniform` and all 5 of `Model` proved **as stated** (no deviation, no request; `Smooth`
not used at all: `chiJ_expansion` needs no `xJ_fixed`, the integer `J(s_P − P)/(b − 1)` comes from `dsum_modEq`).
Commits in `dc-c3`: `67c4980` (Uniform), `907a8e5` (Model); handed in (integration merge `e6c2b18`), full
`nice -n 10 lake build` exit 0, 47 `sorry` warnings, none in `Uniform`/`Model`. D1 went through as written.

| module | name | status |
|---|---|---|
| Core.Uniform | `U_zero`, `U_support`, `sum_U_mul`, `sum_U_mul'`, `sum_U`, `U_char`, `U_conv` | proved |
| Core.Model | `chi_expansion`, `chiJ_expansion`, `chi_coeff`, `chiMod_coeff`, `inversion` | proved |

Auxiliary lemmas (public, namespace `DigitSum`): Uniform `sum_fin_mem_Icc`, `sum_card_smul` (the counting identity
for any `AddCommMonoid`), `ee_sum` (`e(Σ) = Π e`), `card_append` (via `Fin.appendEquiv`, `Fin.sum_univ_add`); Model
`pval_cast`, `pval_lt` (from the range clause), `ee_dsum`, `local_transform` (`b⁻¹Σ_a e(ca)e(−ax) = φ(x − c)`),
`fJ` (a definition: the digit weights of `χ_J`), `mid_filter`, `edge_filter`, `edge_disj`, `fJ_transform`,
`fJ_prod`, `FhatJ_eq`, `phase` (the identity of Lemma 7.2), `sum_U_shift` (reindex `y = v − e` over a superset of
the support), `chiMod_term` (D1 (ii) for one `t`).

Imported statements used as they stand (still `sorry` in their modules at C3's start): `dsum_le`, `dsum_modEq`,
`sP_eq`, `sEdge_le` (Basic); `digitProd_inversion`, `sum_ee_div`, `coeff_extract` (Fourier, proved meanwhile by C2).
All were strong enough.

Pitfalls met: `simp only at h` with no lemmas fails ("no progress") when `digitProd_inversion`/
`sum_fiberwise_of_maps_to'` are applied to explicit lambdas: their types are already beta-reduced, just `rw`.
`Complex.ofReal_inv` (not `ofReal_div`) after `div_eq_inv_mul` inside `simp only`. `Finset.sum_fiberwise_of_maps_to'`
(the primed form, `f` of the fibre value) is the right tool for "group by the value". `linarith` multiplies out
products such as `(w − 2D)(b − 1)` (nonlinear monomials become atoms), so the support bounds needed no `nlinarith`.
Do not write to `/tmp` on eventeo (the brief: home only); build logs went to `~/research/leanc/c3build.log`.

## Runner C5a (2026-12-11, from 18:16 UTC): `Core/Basic`, `Core/Residue`, `Core/PolySize`

Clone `~/research/leanc/dc-c5a` on eventeo. Proof plans:

- `sum_digit_mul_pow`: induction on `w` generalising `N`; `sum_range_succ'`, `digit_succ`, `N%b + b·(N/b) = N`
  (`Nat.mod_add_div`); `b = 0` contradicts `N < 0^(w+1)`.
- `dsum_le`: `Finset.sum_le_card_nsmul`, `digit_lt` ⟹ `digit ≤ b − 1`. `sEdge_le`: same on both sums,
  `card (Ico (w−D) w) ≤ D`.
- `dsum_modEq`: cast `sum_digit_mul_pow`; `(b−1) ∣ Σ digit·(b^i − 1)` by `Finset.dvd_sum`, `sub_dvd_pow_sub_pow b 1 i`.
- `prob_eq_avg` (`Finset.sum_boole`), `avg_mono` (`sum_le_sum`, divide by `M ≥ 0`), `prob_le_one`
  (`card_filter_le`, `div_le_one`, `M = 0` gives 0), `avg_const` (`sum_const`, `card_range`).
- `sP_eq`: `Finset.sum_range_add_sum_Ico` (`D ≤ w`) and `Finset.sum_Ico_consecutive` (`D ≤ w − D ≤ w`).
- `nu_bracket`: count = Σ over residues `x < b − 1` with `P(x) ≡ s` of `#{t < M : t ≡ x − m₁}`; each count `c`
  satisfies `|(b−1)c − M| ≤ b − 1` (`Int.Ico_filter_modEq_card` or a direct floor argument); sum over `RP` residues.
- `RP_zero`: `P(m₁+t) ≡ P(x)` for `x = (m₁+t) mod (b−1)` (`eval_modEq`, `Int.emod_emod_of_dvd`), so no `t` counts
  for `ν`; `sP ≡ P(m₁+t)` (`dsum_modEq`, `pval` cast from `hR`), so `sP = s` is impossible too.
- `pow_sub_pow_le`: induction on `i` with `m^(i+1) − n^(i+1) = m(m^i − n^i) + n^i(m − n)`.
- `poly_size`, `poly_mono`: D7 verbatim (`eval_eq_sum_range`, split off the top term, `geom_sum_mul`).
- `polyData_C`: `poly_mono` at `m₁ + t ≤ m`, `P(m) < b^w` (`Nat.lt_base_pow_length_digits`), `b^(w−1) ≤ P(m)`
  (`Nat.base_pow_length_digits_le`) with `poly_size`.
- `count_eq`: `card_nbij'` by `n = m₁ + t`, `dsum_eq_digits_sum` with `PD.range`; `m · (c/m) = c` (`m = 0` trivial).

### C4 result (18:29 UTC): complete, no `sorry` in `Phi` or `Envelope`

Commits in `dc-c4`: `40fb418` (Phi, all ten), `9523e85` (Envelope, all five), both handed in; full
`nice -n 10 lake build` in the integration repository exit 0. Every statement proved exactly as C0 compiled
it: **no deviation, no request.** (One commit per module rather than per lemma: every lemma of each module
compiled in the first or second build.)

| module | name | status |
|---|---|---|
| Core.Phi | `phi_add_int`, `phi_neg`, `norm_phi_le_one`, `phi_zero`, `norm_phi_le_inv` | proved |
| Core.Phi | `norm_phi_sub_le`, `prod_phi_pow`, `norm_prod_sub_prod_le`, `norm_phi_le_near`, `norm_phi_le_rho` | proved |
| Core.Phi | `tau_ineq`, `rho_pow` | proved (C0) |
| Core.Envelope | `env_nonneg`, `env_le_one`, `cell`, `norm_phi_le_env`, `sum_env_le` | proved |

**D2** went through as written (pairing `a ↔ a + H` with `b = H + H + r`, `Finset.sum_range_add` twice; the
parallelogram identity by `re`/`im`; `‖Ht‖ = H‖t‖` by `distInt_eq_abs` at `n = H·round t`). **D9** went through
by a shorter route: `γ(min(j, b − j)) ≤ γ(j) + γ(b − j)`, then `Σ_{j<b} γ(j) = 2 + H_{b−2}/2` and
`Σ_{j<b} γ(b − j) = 1 + H_{b−1}/2` (reflection), total `≤ 3 + H_{b−1} ≤ 4 + log b`: no parity cases, no
`⌊b/2⌋`.

Private helpers: Phi `ee_zero'`, `conj_ee` (`conj (ee x) = ee (−x)` from `ee_mul_conj 0 x`), `norm_sum_ee_le`
(`‖Σ_{a<n} ee(g a)‖ ≤ n`), `norm_ee_sub_le` (`‖ee u − ee v‖ ≤ 2π|u − v|`), `norm_one_add_ee_le`
(`‖1 + ee u‖ ≤ 2 − 4‖u‖²`); Envelope `gam_nonneg`, `gam_le_one`, `gam_two`, `distInt_ge_of_mem`
(`x − n₀ ∈ (lo, hi)`, `δ ≤ lo`, `hi ≤ 1 − δ` ⇒ `δ ≤ ‖x‖`), `sum_gam_two` (`Σ_{j<m} γ(j+2) = H_m/2`).

**Pitfalls met:** `gcongr`/`congr 1` on goals with `(b:ℂ)⁻¹ * Σ …` and `phi (b^k)` timed out (`whnf`/`isDefEq`):
use `mul_le_mul_of_nonneg_left` and `congrArg (fun z => ((b:ℂ)^k)⁻¹ * z)` instead. `rw [inv_pow]` in `prod_phi_pow`
leaves `((b:ℂ)^k)⁻¹`, not `(b⁻¹)^k`. `push_cast` on `(((h / B : ℕ) : ℤ) : ℝ)` produced a real division of casts:
`rw [Int.cast_natCast]` and `generalize` the two casts first. `by have … := by exact_mod_cast hb; linarith`
on one line binds `linarith` to the inner `by`. `div_add_div_same` does not exist (use `← add_div`);
`Finset.sum_image` needs `(f := …)` when used with `exact … .symm`. `harmonic_succ`, `harmonic_le_one_add_log`,
`Finset.sum_range_reflect`, `Nat.mod_mul_right_div_self`, `Nat.ModEq.add_right_cancel'`, `min_choice`,
`div_le_div_iff₀`, `div_lt_div_iff₀`, `div_le_iff₀'`, `pow_le_pow_iff_left₀`, `Real.norm_exp_I_mul_ofReal_sub_one_le`
exist as used. A concurrent full build by another runner in the integration repository made one of my full
builds fail (`Params.olean` missing); a rebuild a minute later was clean.

Next for the core: nothing left in C4.

### C5a result (18:29 UTC): `Basic`, `Residue`, `PolySize` complete, no `sorry`

All 16 open statements proved **as stated** (no deviation, no request). Commits in `dc-c5a`: `1733e70` (Basic),
`5cb5edb` (Residue), `4507e64` + `7af44c4` (PolySize); handed in after each module; last integration merge
`946b692`, full `nice -n 10 lake build` exit 0, `sorry` warnings left only in `Smooth` (9), `Transfer` (1),
`Params` (4), `Main` (2).

| module | name | status |
|---|---|---|
| Core.Basic | `sum_digit_mul_pow`, `dsum_le`, `dsum_modEq`, `prob_eq_avg`, `avg_mono`, `prob_le_one`, `avg_const`, `sP_eq`, `sEdge_le` | proved |
| Core.Residue | `nu_bracket`, `RP_zero` | proved |
| Core.PolySize | `pow_sub_pow_le`, `poly_size`, `poly_mono`, `polyData_C`, `count_eq` | proved |

Auxiliary lemmas (public, namespace `DigitSum`): Basic `digit_le` (`digit ≤ b − 1`); Residue `count_res_bound`
(`|q·#{t < M : c + t ≡ x (q)} − M| ≤ q`, from Mathlib's `Nat.count_modEq_card` after reducing the condition to
`t ≡ ((x − c) % q).toNat [MOD q]`), `card_fiber_res` (the count of `P(m₁ + t) ≡ s` as a sum over the residues
counted by `R_P`, `Finset.card_eq_sum_card_fiberwise` with `t ↦ ((m₁ + t) % q).toNat`); PolySize `eval_split`
(`P(x) = ℓx^d + Σ_{i<d} γ_i x^i`), `low_sum_bound` (`2|Σ_{i<d} γ_i m^i| < m^d` for `m ≥ 2H + 1`, `geom_sum_mul`),
`two_H_lt` (`(dH)² ≤ m ⟹ 2H + 1 ≤ m`).

**D7 went through as written**, with one cosmetic change: the low terms are bounded over all `i < d` (the `i = 0`
term is 0), so the sum is `≤ d·H(d − 1)(m − n)m^(d−2)` and the step needs `m ≥ d(d − 1)H` (from `(dH)² ≤ m`)
instead of `H(d − 1)²`. Lemma 9.1: `b = 2` needed no separate case (modulus 1 is handled by the same count).

**`gE`:** nothing in `Basic`, `Residue` or `PolySize` uses `gE` or `WeylTop.Expo`; these modules do not need it.

Pitfalls met: `Finset.card_eq_sum_card_fiberwise`'s maps-to hypothesis arrives in the `↑s` (coe) form: include
`Finset.mem_coe` in the `simp only`, else `⟨_, _⟩` meets `List.Mem`. `rw [← ih]` with `ih : … = N / b` rewrites every
`N / b` in the goal: prove the side identity by `calc … _ = b * (N / b) := by rw [ih hN]`. In the integration
repository a `git pull` that needs a merge commit fails (no committer identity there): pull the integration
repository into the clone first so the hand-in fast-forwards. I set `pull.rebase false` in both repositories' local
config (Git now refuses divergent pulls without it).

## Runner C5b (2026-12-11, from 18:30 UTC): `Core/Smooth`, `Core/Transfer`

Clone `~/research/leanc/dc-c5b` on eventeo. Proof plans:

- `xJ_fixed`: `(b − 1) ∣ b^i − 1` (`nat_sub_dvd_pow_sub_pow` / `sub_one_dvd_pow_sub_one` in ℤ), `z = J·(b^i − 1)/(b − 1)`;
  `field_simp` with `(b : ℚ) − 1 ≠ 0`.
- `den_sub_xJ_dvd`: `Rat.sub_den_dvd` gives `∣ r.den * (xJ).den`; `(xJ).den ∣ b − 1` since `xJ·(b−1) = J` is an integer
  (helper: `q * n = z` with `n : ℕ`, `0 < n` ⟹ `q.den ∣ n`).
- `smooth_den_dvd`: `δ ∣ b^i`, `δ ∣ r.den·(b − 1)`, `Coprime (b^i) (b − 1)` ⟹ `Coprime δ (b − 1)` ⟹ `δ ∣ r.den`.
- `smooth_stab`: `δ ∣ r.den ≤ b^K` so `δ ≤ b^K`, `hS` ⟹ `δ ∣ b^Λ ∣ b^i`; `q·n` integer when `q.den ∣ n` (`Rat.mul_den_eq_num`).
- `smooth_unique`: `xJ J' − xJ J = y_J − y_{J'}` has den `∣ b^(i+i')` and `∣ b − 1`: coprime ⟹ den 1 ⟹ `(J' − J)/(b − 1)` an
  integer with `|J' − J| < b − 1` ⟹ `J = J'`.
- `not_smooth_dist`: `x = b^i·y`, `x·(r.den(b−1))` an integer; `x` not an integer (else `y.den ∣ b^i`); `distInt_rat_ge`.
- `dist_mul_step`: `z = n + η`, `|η| < τ`; `round(bz) ≠ bn` would give `‖bz‖ ≥ 1 − b|η| > τ`; so `‖bz‖ = |bη| = b‖z‖`.
- `not_smooth_recur`: by contradiction all `K + 2` values `< τ`; `dist_mul_step` iterated gives `‖b^(i₀+K+1)y‖ =
  b^(K+1)‖b^(i₀)y‖ ≥ b^(K+1)/(b^K(b − 1)) > 1/2`.
- `stabIndex_log` (D5): induction on `n`: `δ ∣ b^i ∧ δ < 2^n ⟹ δ ∣ b^n` via `γ = gcd δ b ≥ 2`; then `b^K < 2^(K(log₂b+1))`
  for `K ≥ 1` (`Nat.lt_pow_succ_log_self`), `K = 0` directly.
- `transfer`: `γ i := α·(taylor m₁ P).coeff i`; `weyl d γ M = M·Zc` (`taylor_eval`, `eval_eq_sum_range`, `natDegree_taylor`,
  `Int.toNat_of_nonneg`); `hA` at `δ = 1/T` gives `Q`; `r := round(Qℓα)/(Qℓ)`, `r.den ∣ Qℓ`; `|α − r| = ‖Qℓα‖/(Qℓ)`;
  `PD.size` ⟹ `1/(ℓM^d) ≤ 2b^κ₀/b^w`.

## Runner C6 (2026-12-11, from 18:30 UTC): `Crude/Params`, `Crude/Main` (C6, C7, C8)

Clone `~/research/leanc/dc-c6` on eventeo.

**Job 1 (director's decision 4): the hypothesis list of `crude_coreHyp` / `crude_Eadd` fits; no mismatch.**
`crude_C` supplies `hd`, `hb1`, `hb2` verbatim; `A := max 1 (Nat.clog b w)` gives `1 ≤ A` and `w ≤ b^A`
(`Nat.le_pow_clog`, `pow_le_pow_right₀`); `crW ≤ D² ≤ 10¹²D² ≤ w` (§5.3 last line) gives `hw`. Every field of
`CoreHyp` depends only on `d, b, a', A` except `hw : 2D ≤ w` (from `2D ≤ crW ≤ w`); `crude_Eadd` uses `hwA` for
term (i) and `crW ≤ w` for terms (ii), (iii). `core_B`/`core_rel` need exactly `CoreHyp … (Dcr d b a' A) (expA d)
(expE d) (expC d) (expF d) a' 1 …` with `InvTop d (expA d) …` (`WeylTop.invTop d`) and `PolyData b w d a' 1 P m₁ m`
(`polyData_C`): the instance's arguments are the ones `crude_C` uses (`D = Dcr d b a' A`, κ₀ = 1). Statement kept.

Proof plans:
- `crude_threshold`: n := ⌊log₂ b⌋ ≥ E := 2g·t, t := 2k + 3, k := ⌈log₂ g⌉ ≥ 4 (g ≥ 10 > 2³); claim
  (n+5)^(2g) ≤ 2^n for n ≥ E by `Nat.le_induction`. Base: E + 5 = 4gk + 6g + 5 ≤ 3·4^k ≤ 2^t (g ≤ 2^k, 4k ≤ 2^k);
  step: (μ+1)^K·(μ−K) ≤ μ^(K+1) for K ≤ μ (induction on K), with K = 2g, μ = n + 5 ≥ 4g. Then b ≥ 2^n.
- `log_le_G`: b < 2^(n+1) ⇒ log b < (n+1)·log 2 ≤ n + 1.
- `crude_coreHyp`: §5.3 field by field; facts: g ≥ 10, f ≥ e ≥ 2 (`expo_props`, `expE_ge_two`), 2^(2a+c+4) ≤ b,
  b < 2^L₂, A + 3 ≤ m₁, a' + 1 ≤ m₁. `hp`/`hs` by `Nat.clog_le_iff_le_pow`; `hLam` = `stabIndex_log`;
  `hsmall` by `G_pow_le` (k = 2, T(j+1) = (b^m₁·2^(j+1))², so G^n ≤ b^m₁·2^(j+1) by `pow_le_pow_left` inverse),
  G^(p+s) ≤ G^(2a'+4)·G^n, G^(2a'+4) ≤ b^(a'+1) (crude_threshold), geometric sum Σ 2^(−j) ≤ 2.
- `crude_Eadd`: p₀ + s₀ ≤ 2g(m₁ + a' + 1) ⇒ G^(p₀+s₀) ≤ b^(m₁+a'+1); the three terms ≤ b^(−2m₁) each (π ≤ 4;
  N′/(K₁+2) ≥ 34L₂m₁ and (24/25)^17 ≤ 1/2, 2^L₂ > b; N′ ≥ K₁ + 2 + 2m₁); 8b + 6 ≤ b².
- `crude_C` (§5.4): `polyData_C`, `count_eq`; `crude_coreHyp`, `crude_Eadd`; `U_flat` at N = w − 2D (window from
  25X² ≤ b²w in ℝ, R ≥ 0.9√w, √w ≥ 10⁶D; 8bN ≤ 2^(N/2) from 4j + 1 ≤ 2^j); U_w(s) ≥ Lo by `U_conv`+`sum_U`
  (as in `core_B`); (b−1)ν ≥ 1/2 from `nu_bracket` and m ≥ b² (`PD.size`, w ≥ D ≥ a' + 2d + 2); `core_rel` with
  mlow = 1/(96bR), Eadd = 1/b^(A+2); η-clause from `nu_bracket`; zero case from `RP_zero`.
- `crude_C_tendsto` (§5.5): D ≤ c₁(clog₂ w + c₂); k⁴/2^k → 0; P(m) ≥ ℓm^d/2 → ∞.

### C5b result (18:41 UTC): complete, no `sorry` in `Smooth` or `Transfer`; `DigitSumCore` has no `sorry`

Commits in `dc-c5b`: `f52b893` (Smooth, all nine), `9111db9` (Transfer); handed in after each module under the lock;
integration at `9111db9`, full `nice -n 10 lake build` exit 0, `sorry` warnings only in `Params` (4) and `Main` (2);
`grep -rn sorry DigitSumCore/ | wc -l` = 0. Every statement proved exactly as C0 compiled it: **no deviation, no request**.

| module | name | status |
|---|---|---|
| Core.Smooth | `xJ_fixed`, `den_sub_xJ_dvd`, `smooth_den_dvd`, `smooth_stab`, `smooth_unique` | proved |
| Core.Smooth | `not_smooth_dist`, `dist_mul_step`, `not_smooth_recur`, `stabIndex_log` | proved |
| Core.Transfer | `transfer` | proved |

**D5 went through as written** (induction on `n` with `γ = gcd(δ, b) ≥ 2`, then `b^K < 2^(K(log₂b + 1))` for `K ≥ 1`;
`K = 0` separately, where `b^K < 2^0` fails but `δ ≤ 1` forces `δ = 1`). Lemma 5.1 as in §3.7.

Auxiliary lemmas (public in `Smooth`, namespace `DigitSum`): `den_dvd_of_mul_eq` (`q·n = z`, `0 < n` ⟹ `q.den ∣ n`, via
`Rat.den_dvd` + `Rat.divInt_eq_div`), `mul_int_of_den_dvd` (converse, `Rat.mul_den_eq_num`), `coprime_pow_sub_one`
(`Coprime (b^i) (b − 1)`, `Nat.coprime_self_sub_right`), `xJ_mul` (`xJ·(b − 1) = J`), `dvd_pow_of_lt_two_pow` (D5's
induction). Private in `Transfer`: `den_le_of_mul_eq` (a copy of the first, since `Transfer` does not import `Smooth`),
`pval_eq_sum` (the values as `Σ_{i ≤ d} (taylor m₁ P).coeff i · t^i`).

Pitfalls met: `Polynomial.leadingCoeff_taylor` takes `r f` **explicitly** (`leadingCoeff_taylor m₁ P`; without them
"typeclass instance problem is stuck"); a `(J' : ℤ)` inside a rational expression leaves `↑↑J'` that `ring` does not
identify with `↑J'` (state it over ℚ and `exact_mod_cast` down). `distInt x = |x − round x|` is `rfl` (useful for
`dist_mul_step` and `transfer`).

Next for the core: nothing. The package's remaining `sorry`s are C6's (`Params`) and C7/C8's (`Main`).

**C6 hand-in 1 (18:45 UTC, at the director's request):** `gE` now lives in `DigitSumCore/Exponents.lean`
(imports `WeylTop.Expo` only; added to `DigitSumCore.lean`; commit `0fa92bf`), removed from `Crude/Params`; same
name, same definition. Handed in with `crude_threshold`, `log_le_G`, `crude_coreHyp` proved (integration
`57b86f4`, full build exit 0; `sorry` left: `crude_Eadd`, `crude_C`, `crude_C_tendsto`).

### C6/C7/C8 result (19:02 UTC): complete, no `sorry` in the package

Commits in `dc-c6`: `0fa92bf` (`gE` → `Core/Exponents`), `d74dd62` (`crude_threshold`, `log_le_G`), `d952353`
(`crude_coreHyp`), `434f5bb` (`crude_Eadd`), `56b811c` + `10b6c4a` (`crude_C`), `88195c9` (`crude_C_tendsto`),
`01ff141` (README). Last integration hand-in `01ff141`: full `lake build` exit 0, no `sorry` warning;
`lake env lean Check.lean` prints `[propext, Classical.choice, Quot.sound]` for all ten lines. `git diff 946b692`
on `Params`/`Main` removes only the `:= sorry`s (and the old `gE`): **no statement changed; no deviation; no request.**

| module | name | status |
|---|---|---|
| Core.Exponents | `gE` (definition, moved) | — |
| Crude.Params | `crude_threshold`, `log_le_G`, `crude_coreHyp`, `crude_Eadd` | proved |
| Crude.Main | `crude_C`, `crude_C_tendsto` | proved |

Helpers (public, namespace `DigitSum`): Params `four_mul_le_two_pow`, `succ_pow_mul_le`, `succ_pow_le_two_mul`,
`threshold_nat` ((n+5)^(2g) ≤ 2^n), `crude_arith` (every linear inequality of §5.3 between e, f, a′, A, L, m₁ as one
pure-ℕ lemma), `expo_facts`, `crude_b_ge` (b ≥ 2^60), `crG_ge_one`, `crG_pow_le`, `crude_hQ`, `crude_hV4`,
`crude_hp` (p₀ ≤ 2K₁ + 1, cruder than §5.3's 2K₁ − 1, enough), `crude_hs` (s₀ ≤ K₂ + 1), `crude_term` (one term of
`hsmall` ≤ 4·2^(−j)/b^(A+3)), `eadd_final`; Main `U_ge_of_flat` (the `Lo ≤ U_w(s)` step of `core_B`'s proof, which
is not exported), `crW_le_sq`, `four_mul_add_one_le`, `mul_le_two_pow_half`, `crude_R_facts`, `crude_D_facts`,
`m_large`, `eventually_sq_le_two_pow`.

§5.3/§5.4/§5.5 went through as written; route changes: p₀ ≤ 2K₁ + 1 and s₀ ≤ K₂ + 1 (no `2^(2a+1) ≤ b` needed);
8bN ≤ 2^⌊N/2⌋ via 2^c·N ≤ 2^⌊N/2⌋ for N ≥ 4c + 11 (c = D + 3); `crude_C_tendsto` takes H := 1 + Σ|γ_i| and
k := ⌈log₂ w⌉ with A ≤ k, D ≤ 2g(L₂+1)(a′+6)(k+1).

Pitfalls met: `nlinarith` inside a proof with many hypotheses (`hb1` with its huge power, `Polynomial` facts)
times out (`whnf`/`isDefEq`): move each numeric step into a small lemma over plain naturals/reals
(`crude_arith`, `crude_D_facts`, `eadd_final`) or give the product as a `have` and close with `linarith`.
`omega` sees `(2:ℤ)^K` as an atom that may be negative: add `have : 0 < 2 ^ K := by positivity`.
`Nat.pos_pow_of_pos` does not exist; `field_simp` already closes some goals (`ring` after it then errors).

Next: C9 (independent audit of `crude_C`, `crude_C_tendsto` against §2, §5.1, PROOF §0.4).
