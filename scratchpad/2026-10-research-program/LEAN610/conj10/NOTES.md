# `conj10`: hand-over notes (LEAN610, conjecture 10)

Integration repository `eventeo:~/research/leanc/conj10/` (library `Conj10`, namespace `Conj10`; local git, branch
`master`, no remote). Mirror of the sources (everything except `.lake`, `.git`): this directory. This file lives on
ivory only. Design: `LEAN610/BLUEPRINT-10.md` (the authority); brief: `LEAN610/BRIEF-T.md` + `LEANC/BRIEF-C.md`.

## State

- **S0 done** 2026-12-11 23:36 UTC (runner S0, commit `f2a8ee0`). `nice -n 10 lake build` exits 0 (log
  `logs/s0-full2.log`): 76 `declaration uses 'sorry'` warnings, the module-system notices of Mathlib, and one
  linter note `exponent 80000 exceeds the threshold 256` in `conj10_holds` (expected, Appendix A). No file of Mathlib
  is compiled (0 lines `Mathlib/` in the logs; a full build from the warm cache takes about 55 s).
- 24 definitions (incl. one instance), 92 theorems: **16 proved, 76 `sorry`**. Every definition and every statement
  of BLUEPRINT-10 §1.3 and §6 is present; the statement texts were compared mechanically (whitespace-normalised)
  with the blueprint's `lean` blocks: identical.
- `theorem conj10_holds : Niceness.conj10` is in `Conj10/Main.lean`, stated against his imported definition, and
  proved (no `sorry` of its own) from `main10` and the bridge lemmas, as in `Scratch10/Final.lean`. `main10` is
  proved from `hyp10`, `eadd10`, `chi_compare`, `inversion10`, `qmod_lower`, `card_cong_lower`, `invTwo`,
  `final_arith` (the scratch package's `main10'`).
- `Check.lean` (`lake env lean Check.lean`, log `logs/s0-check.log`): `sorryAx` appears for `conj10_holds`, `main10`,
  `I_structure`, `invTwo`, `chi_sub10`, `transfer10`, `compare10`, `chi_compare`, `inversion10`,
  `choose_near_central`, `hyp10`, `eadd10`, `card_cong_lower`, `qmod_lower`; only `propext`, `Classical.choice`,
  `Quot.sound` for `final_arith` and the eleven lemmas proved at S0 (`lowc_succ`, `countP_digits`,
  `structure_arith`, `lens_arith` (only `propext`, `Quot.sound`), `abel_bound`, `periodic_fourier`, `philow_eq`,
  `phase_poly`, `central_sq`, `g10_nonneg`, `g10_le_one`).

## Layout

```
lakefile.toml        BLUEPRINT-10 §2.1 (scratch-10's, names changed); requires mathlib v4.36.0,
                     niceness-conjectures @ 7eb2feab… (subDir conjectures/lean), WeylTop ../weyl-top,
                     digitsumCrude ../digitsum-crude
lake-manifest.json   scratch-10's, only the package name changed ("conj10")
lean-toolchain       leanprover/lean4:v4.36.0
Conj10.lean          imports the eleven modules
Conj10/Basic.lean    lowc, lowcE, Setup, Scnt, Sedge, Cong                  ← DigitSumCore.Basic
Conj10/Bridge.lean   the bridge lemmas, I_structure (D1)                    ← Basic, NicenessConjectures.{Statements,Lemmas}
Conj10/Weyl2.lean    InvTwo, invTwo (D3)                                    ← WeylTop, DigitSumCore.{Dist,Fourier}
Conj10/Local.lean    flow, mu, philow, g10 (D4)                             ← DigitSumCore.Envelope
Conj10/Expand.lean   Flow, FlowM, Delta10, Z10, chi10, chiM10, chi_sub10    ← Basic, Local, DigitSumCore.Model
Conj10/Transfer.lean transfer10 (D2.2)                                      ← Expand, Weyl2
Conj10/Compare.lean  Hyp10, eta10, Ebig10, compare10, chi_compare (D5, D6)  ← Transfer, DigitSumCore.{Arc,Smooth}
Conj10/Invert.lean   qmod10, inversion10 (D7)                               ← Expand
Conj10/Binom.lean    central_sq, choose_ratio, choose_near_central (D8)     ← Mathlib
Conj10/Params.lean   G10, T10, hyp10, eadd10                                ← Compare, DigitSumCrude.Params
Conj10/Main.lean     card_cong_lower, qmod_lower, final_arith, main10, conj10_holds ← Bridge, Weyl2, Params, Invert, Binom
Check.lean           #print axioms (package root, not part of the library)
logs/                build logs (git-ignored on eventeo)
```

`.lake/packages` on eventeo is a real directory: symbolic links with absolute targets
`/home/claude/research/leanc/digitsum-crude/.lake/packages/{aesop,batteries,Cli,importGraph,LeanSearchClient,mathlib,plausible,proofwidgets,Qq}`
(each checked to resolve), plus `niceness-conjectures`, a `cp -a` copy of scratch-10's clone (HEAD
`7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`, `git status --short` empty). Nothing was downloaded; no `lake update`,
no `lake exe cache get`. The builds replay `irArts` jobs of `WeylTop` and `NicenessConjectures` (Lake's module
system); nothing under `weyl-top/.lake` or `digitsum-crude/.lake/build` was written (checked with `find -newer`).

**Build one module:** `cd ~/research/leanc/t10-<milestone> && export PATH=$HOME/.elan/bin:$PATH &&
nice -n 10 lake build Conj10.<Module>` (e.g. `Conj10.Binom`: 23 s from the warm cache).

**A runner's clone** (BRIEF-T): `cd ~/research/leanc && git clone -q conj10 t10-<milestone> && mkdir -p
t10-<milestone>/.lake && ln -s ../../conj10/.lake/packages t10-<milestone>/.lake/packages` (lower case, e.g.
`t10-t1`). **Tested by S0:** clone `t10-test` made this way; `lake build Conj10.Binom` there exits 0, compiles no
Mathlib file, leaves `git status` clean. The clone `t10-test` is left in place (it may be deleted).

**Hand-in:** `flock ~/research/leanc/integration.lock sh -c 'cd ~/research/leanc/conj10 && git pull -q --no-edit
../t10-<milestone> master && nice -n 10 lake build'`; then the mirror:
`rsync -a --exclude .lake --exclude .git claude@eventeo:research/leanc/conj10/ LEAN610/conj10/` (never deletes this
file). Commits as in the earlier packages: `git -c user.name="LEAN610 runner <id>" -c user.email=noreply@anthropic.com commit`.

## Every statement

Milestones (BLUEPRINT-10 §7): T1 `Weyl2`; T2 `Basic`, `Bridge`; T3 `Local`, `Expand`; T4 `Transfer`, `Invert`,
`Binom`; T5 `Compare`; T6 `Params`, `Main`. "proved (S0)" = proved in the skeleton (copied from the scratch package).

| module | name | kind | blueprint | status | milestone |
|---|---|---|---|---|---|
| `Basic` | `lowc` | def | §6.1 | definition | T2 |
| `Basic` | `lowcE` | def | §6.1 | definition | T2 |
| `Basic` | `Setup` | def | §6.1 | definition | T2 |
| `Basic` | `Scnt` | def | §6.1 | definition | T2 |
| `Basic` | `Sedge` | def | §6.1 | definition | T2 |
| `Basic` | `Cong` | def | §6.1 | definition | T2 |
| `Basic` | `(instance) DecidablePred (Cong b N₁)` | def | §6.1 | definition | T2 |
| `Basic` | `lowc_succ` | theorem | §6.1 | proved (S0) | T2 (S0 done) |
| `Basic` | `lowc_le` | theorem | §6.1 | **sorry** | T2 |
| `Basic` | `Scnt_le` | theorem | §6.1 | **sorry** | T2 |
| `Basic` | `Sedge_le` | theorem | §6.1 | **sorry** | T2 |
| `Bridge` | `countP_digits` | theorem | §1.3 | proved (S0) | T2 (S0 done) |
| `Bridge` | `lowHalfCount_eq` | theorem | §1.3 | **sorry** | T2 |
| `Bridge` | `two_pow_mod_five` | theorem | §1.3 | **sorry** | T2 |
| `Bridge` | `digitSumOK_iff` | theorem | §1.3 | **sorry** | T2 |
| `Bridge` | `card_filter_shift` | theorem | §1.3 | **sorry** | T2 |
| `Bridge` | `len_eq_iff` | theorem | §1.3, §6.2 | **sorry** | T2 |
| `Bridge` | `sq_lt_iff_six` | theorem | §1.3, §6.2 | **sorry** | T2 |
| `Bridge` | `le_sq_iff_six` | theorem | §1.3, §6.2 | **sorry** | T2 |
| `Bridge` | `cube_lt_iff_six` | theorem | §1.3, §6.2 | **sorry** | T2 |
| `Bridge` | `le_cube_iff_six` | theorem | §1.3, §6.2 | **sorry** | T2 |
| `Bridge` | `lens_iff_six` | theorem | §1.3, §6.2 | **sorry** | T2 |
| `Bridge` | `lens_arith` | theorem | §6.2 (the `example` of D1 (c)) | proved (S0) | T2 (S0 done) |
| `Bridge` | `lens_of_sum` | theorem | §1.3, §6.2 | **sorry** | T2 |
| `Bridge` | `sixth_root_interval` | theorem | §1.3, §6.2 | **sorry** | T2 |
| `Bridge` | `structure_arith` | theorem | §1.3, §6.2 | proved (S0) | T2 (S0 done) |
| `Bridge` | `I_structure` | theorem | §1.3 | **sorry** | T2 |
| `Weyl2` | `InvTwo` | def | D3 (§4) | definition | T1 |
| `Weyl2` | `norm_ee_sub_le` | theorem | §6.3, D3 | **sorry** | T1 |
| `Weyl2` | `distInt_nat_mul_le` | theorem | §6.3, D3 | **sorry** | T1 |
| `Weyl2` | `abel_bound` | theorem | §6.3, D3 | proved (S0) | T1 (S0 done) |
| `Weyl2` | `periodic_fourier` | theorem | §6.3, D3 | proved (S0) | T1 (S0 done) |
| `Weyl2` | `weyl_three_eq` | theorem | §6.3, D3 | **sorry** | T1 |
| `Weyl2` | `weyl_two_eq` | theorem | §6.3, D3 | **sorry** | T1 |
| `Weyl2` | `cube_mod_periodic` | theorem | §6.3, D3 | **sorry** | T1 |
| `Weyl2` | `strip_cubic` | theorem | §6.3, D3 | **sorry** | T1 |
| `Weyl2` | `quad_top` | theorem | §6.3, D3 | **sorry** | T1 |
| `Weyl2` | `invTwo` | theorem | §6.3, D3 | **sorry** | T1 |
| `Local` | `flow` | def | §6.4, D4 | definition | T3 |
| `Local` | `mu` | def | §6.4, D4 | definition | T3 |
| `Local` | `philow` | def | §6.4, D4 | definition | T3 |
| `Local` | `g10` | def | §6.4, D4 | definition | T3 |
| `Local` | `philow_eq` | theorem | §6.4, D4 | proved (S0) | T3 (S0 done) |
| `Local` | `phi_eq_half` | theorem | §6.4, D4 | **sorry** | T3 |
| `Local` | `philow_sub_eq` | theorem | §6.4, D4 | **sorry** | T3 |
| `Local` | `norm_mu_le` | theorem | §6.4, D4 | **sorry** | T3 |
| `Local` | `norm_philow_le` | theorem | §6.4, D4 | **sorry** | T3 |
| `Local` | `norm_mu_phi_le` | theorem | §6.4, D4 | **sorry** | T3 |
| `Local` | `norm_philow_le_one` | theorem | §6.4, D4 | **sorry** | T3 |
| `Local` | `norm_mu_phi_le_one` | theorem | §6.4, D4 | **sorry** | T3 |
| `Local` | `philow_add_int` | theorem | §6.4, D4 | **sorry** | T3 |
| `Local` | `norm_philow_sub_le` | theorem | §6.4, D4 | **sorry** | T3 |
| `Local` | `norm_phihalf_le_g` | theorem | §6.4, D4 | **sorry** | T3 |
| `Local` | `g10_nonneg` | theorem | §6.4, D4 | proved (S0) | T3 (S0 done) |
| `Local` | `g10_le_one` | theorem | §6.4, D4 | proved (S0) | T3 (S0 done) |
| `Local` | `sum_range_two_mul` | theorem | §6.4, D4 | **sorry** | T3 |
| `Local` | `sum_g10_le` | theorem | §6.4, D4 | **sorry** | T3 |
| `Local` | `norm_phihalf_le_rho` | theorem | §6.4, D4 | **sorry** | T3 |
| `Expand` | `Flow` | def | §6.5, D2.1 | definition | T3 |
| `Expand` | `FlowM` | def | §6.5, D2.1 | definition | T3 |
| `Expand` | `Delta10` | def | §6.5, D2.1 | definition | T3 |
| `Expand` | `Z10` | def | §6.5, D2.1 | definition | T3 |
| `Expand` | `chi10` | def | §6.5, D2.1 | definition | T3 |
| `Expand` | `chiM10` | def | §6.5, D2.1 | definition | T3 |
| `Expand` | `ee_lowc` | theorem | §6.5, D2.1 | **sorry** | T3 |
| `Expand` | `lowc_expansion` | theorem | §6.5, D2.1 | **sorry** | T3 |
| `Expand` | `ee_lowcE` | theorem | §6.5, D2.1 | **sorry** | T3 |
| `Expand` | `lowcE_expansion` | theorem | §6.5, D2.1 | **sorry** | T3 |
| `Expand` | `cong_char` | theorem | §6.5, D2.1 | **sorry** | T3 |
| `Expand` | `norm_Z10_le_one` | theorem | §6.5, D2.1 | **sorry** | T3 |
| `Expand` | `chi_sub10` | theorem | §6.5, D2.1 | **sorry** | T3 |
| `Transfer` | `phase_poly` | theorem | §6.6, D2.2 | proved (S0) | T4 (S0 done) |
| `Transfer` | `Z10_eq_weyl` | theorem | §6.6, D2.2 | **sorry** | T4 |
| `Transfer` | `arc_of_dist` | theorem | §6.6, D2.2 | **sorry** | T4 |
| `Transfer` | `transfer10` | theorem | §6.6, D2.2 | **sorry** | T4 |
| `Compare` | `Hyp10` | def | §6.7, D5, D6 | definition | T5 |
| `Compare` | `eta10` | def | §6.7, D5, D6 | definition | T5 |
| `Compare` | `Ebig10` | def | §6.7, D5, D6 | definition | T5 |
| `Compare` | `shell_point'` | theorem | §6.7, D5, D6 | **sorry** | T5 |
| `Compare` | `shells_abs` | theorem | §6.7, D5, D6 | **sorry** | T5 |
| `Compare` | `prod_le_pow_of_blocks'` | theorem | §6.7, D5, D6 | **sorry** | T5 |
| `Compare` | `stabIndex_mono` | theorem | §6.7, D5, D6 | **sorry** | T5 |
| `Compare` | `norm_Flow_le` | theorem | §6.7, D5, D6 | **sorry** | T5 |
| `Compare` | `norm_FlowM_le` | theorem | §6.7, D5, D6 | **sorry** | T5 |
| `Compare` | `Flow_split` | theorem | §6.7, D5, D6 | **sorry** | T5 |
| `Compare` | `FlowM_split` | theorem | §6.7, D5, D6 | **sorry** | T5 |
| `Compare` | `norm_edge_le` | theorem | §6.7, D5, D6 | **sorry** | T5 |
| `Compare` | `mid_bound10` | theorem | §6.7, D5, D6 | **sorry** | T5 |
| `Compare` | `big_rat` | theorem | §6.7, D5, D6 | **sorry** | T5 |
| `Compare` | `level_mass10` | theorem | §6.7, D5, D6 | **sorry** | T5 |
| `Compare` | `big_sum10` | theorem | §6.7, D5, D6 | **sorry** | T5 |
| `Compare` | `compare10` | theorem | §6.7, D5, D6 | proved (S0) | T5 (S0 done) |
| `Compare` | `chi_compare` | theorem | §6.7, D5, D6 | proved (S0) | T5 (S0 done) |
| `Invert` | `qmod10` | def | §6.8, D7 | definition | T4 |
| `Invert` | `chi10_coeff` | theorem | §6.8, D7 | **sorry** | T4 |
| `Invert` | `mu_pow` | theorem | §6.8, D7 | **sorry** | T4 |
| `Invert` | `chiM10_coeff` | theorem | §6.8, D7 | **sorry** | T4 |
| `Invert` | `inversion10` | theorem | §6.8, D7 | **sorry** | T4 |
| `Binom` | `central_sq` | theorem | §6.9, D8 | proved (S0) | T4 (S0 done) |
| `Binom` | `choose_ratio` | theorem | §6.9, D8 | **sorry** | T4 |
| `Binom` | `choose_near_central` | theorem | §6.9, D8 | **sorry** | T4 |
| `Params` | `G10` | def | §6.10 | definition | T6 |
| `Params` | `T10` | def | §6.10 | definition | T6 |
| `Params` | `stabIndex_two_pow` | theorem | §6.10 | **sorry** | T6 |
| `Params` | `G10_eq` | theorem | §6.10 | **sorry** | T6 |
| `Params` | `G10_pow_le` | theorem | §6.10 | **sorry** | T6 |
| `Params` | `T10_strictMono` | theorem | §6.10 | **sorry** | T6 |
| `Params` | `hsmall_term` | theorem | §6.10 | **sorry** | T6 |
| `Params` | `hyp10` | theorem | §6.10 | **sorry** | T6 |
| `Params` | `eta10_le` | theorem | §6.10 | **sorry** | T6 |
| `Params` | `eadd10` | theorem | §6.10 | **sorry** | T6 |
| `Main` | `card_cong_lower` | theorem | §6.11, §1.3 | **sorry** | T6 |
| `Main` | `qmod_lower` | theorem | §6.11, §1.3 | **sorry** | T6 |
| `Main` | `final_arith` | theorem | §6.11, §1.3 | proved (S0) | T6 (S0 done) |
| `Main` | `main10` | theorem | §1.3, §6.11 | proved (S0) | T6 (S0 done) |
| `Main` | `conj10_holds` | theorem | §1.3, §6.11 | proved (S0) | T6 (S0 done) |

## Differences of form from the blueprint's text (none in meaning)

1. `lens_arith` (Bridge) is new as a name: it is the scratch package's anonymous `example` "the last step of D1 (c)"
   (blueprint §6.2, table row `lens_of_sum`), kept as a proved lemma so that T2 can use it.
2. The scratch package's helper `lowcE_le {w D} (hw : 2 * D ≤ w) (b N) : lowcE b w D N ≤ 2 * D` (in `Extra.lean`,
   not in the blueprint's §6) was not carried over: `Sedge_le` (§6.1) states the bound with no hypothesis on `w`.
   A runner of T2 may add a hypothesis-free `lowcE_le` as a helper.
3. `Check` is `Check.lean` at the package root importing `Conj10` (as in `digitsum-crude`, `digitsum-exact`), not a
   module `Conj10.Check` of the library: so `lake build` does not print axioms; run `lake env lean Check.lean`.
4. `Bridge` imports both `NicenessConjectures.Statements` and `NicenessConjectures.Lemmas` (§2.1; the table of §2.2
   names only `Lemmas`, which imports `Statements`). `Main` reaches his package through `Bridge` only.
5. Proofs taken from the scratch package lost their primes (`main10'` → `main10`, `compare10'` → `compare10`,
   `chi_compare'`, `philow_eq'`, `central_sq'`, `abel_bound'`, `periodic_fourier'`, `lowc_succ'`,
   `countP_digits'`); in `philow_eq` the deprecated `if_false` was replaced by `ite_false` (no other change).
6. `norm_Z10_le_one` is in `Expand` (§6.5), as the blueprint says (the scratch package had it among the Compare
   statements). `Scnt_le`, `Sedge_le` are in `Basic` (§6.1; the scratch package had them under Invert).

## For the director

- No statement was found that cannot be meant as written. Spot checks on paper (not proofs): `transfer10`'s
  `VT b (c + 2) f 2 T = 2^(c+3)·b²·T^f` covers the bound `7E/M²` of D2.2; `hyp10`'s numerals are consistent
  (`QT b 257 84 1 b⁶ = 2²⁵⁷b⁵⁰⁵ ≤ b⁵⁰⁶`, `VT b 709 232 2 b⁶ = 2⁷¹⁰b¹³⁹⁴ ≤ b¹³⁹⁵`, `1395 + 2 ≤ 1500`); `qmod_lower` holds
  without a `Setup` hypothesis (each summand needs only `Sedge ≤ 6000 ≤ b/2` and `2 ∣ b`).
- No vacuous or missing hypothesis seen. `Scnt_le` and `chiM10_coeff`/`inversion10` carry `w₂ + w₃ = b` and
  `4 * D ≤ b` explicitly, `chi_sub10` takes `Setup` (for `M ≠ 0` and `b − 4D = (w₂ − 2D) + (w₃ − 2D)`).
- Names: no `Conj10` name equals a public name of `Niceness`, `DigitSum` or `WeylTop` (mechanical comparison of all
  declarations). The one equal short name is `norm_ee_sub_le`, which is `private` in the core's `Phi.lean` (O4):
  no ambiguity. `Niceness` is never opened; nothing is declared in namespace `Niceness`.
- Decisions applied: O1 (import `NicenessConjectures.Lemmas` for `Niceness.mem_lengthRoots`), O2 (c = 1/8,
  B = 2^80000), O3 not done, O4 (`norm_ee_sub_le` restated in `Weyl2`; `Local` does not import `Weyl2`), O5
  (`InvTwo`/`invTwo` stay here).

## Requests

None.

## Log

- 2026-12-11 23:36 UTC, S0: package created from `scratch-10` (scratch package untouched), split into the 11 modules
  + `Check.lean`, built green, committed `f2a8ee0`, clone `t10-test` tested, mirrored.
