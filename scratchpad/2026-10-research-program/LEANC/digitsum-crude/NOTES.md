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
| Crude.Unimodal | `U_symm` | §3.15 | sorry | U1 |
| Crude.Unimodal | `U_unimodal` | §3.15 | sorry | U1 |
| Crude.Unimodal | `U_tv` | §3.15 | sorry | U1 |
| Crude.Moments | `U_var` | §3.15 | sorry | U1 |
| Crude.Moments | `U_fourth` | §3.15 | sorry | U1 |
| Crude.Moments | `U_lower` | §3.15 | sorry | U1 |
| Crude.MaxLip | `U_le` | §3.15 | sorry | U1 |
| Crude.MaxLip | `U_lip` | §3.15 | sorry | U1 |
| Crude.Flat | `U_flat` | §3.15 | sorry | U1 |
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

