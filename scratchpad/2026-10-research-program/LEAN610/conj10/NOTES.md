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
| `Basic` | `lowc_le` | theorem | §6.1 | proved (T2) | T2 done |
| `Basic` | `Scnt_le` | theorem | §6.1 | proved (T2) | T2 done |
| `Basic` | `Sedge_le` | theorem | §6.1 | proved (T2) | T2 done |
| `Bridge` | `countP_digits` | theorem | §1.3 | proved (S0) | T2 (S0 done) |
| `Bridge` | `lowHalfCount_eq` | theorem | §1.3 | proved (T2) | T2 done |
| `Bridge` | `two_pow_mod_five` | theorem | §1.3 | proved (T2) | T2 done |
| `Bridge` | `digitSumOK_iff` | theorem | §1.3 | proved (T2) | T2 done |
| `Bridge` | `card_filter_shift` | theorem | §1.3 | proved (T2) | T2 done |
| `Bridge` | `len_eq_iff` | theorem | §1.3, §6.2 | proved (T2) | T2 done |
| `Bridge` | `sq_lt_iff_six` | theorem | §1.3, §6.2 | proved (T2) | T2 done |
| `Bridge` | `le_sq_iff_six` | theorem | §1.3, §6.2 | proved (T2) | T2 done |
| `Bridge` | `cube_lt_iff_six` | theorem | §1.3, §6.2 | proved (T2) | T2 done |
| `Bridge` | `le_cube_iff_six` | theorem | §1.3, §6.2 | proved (T2) | T2 done |
| `Bridge` | `lens_iff_six` | theorem | §1.3, §6.2 | proved (T2) | T2 done |
| `Bridge` | `lens_arith` | theorem | §6.2 (the `example` of D1 (c)) | proved (S0) | T2 (S0 done) |
| `Bridge` | `lens_of_sum` | theorem | §1.3, §6.2 | proved (T2) | T2 done |
| `Bridge` | `sixth_root_interval` | theorem | §1.3, §6.2 | proved (T2) | T2 done |
| `Bridge` | `structure_arith` | theorem | §1.3, §6.2 | proved (S0) | T2 (S0 done) |
| `Bridge` | `I_structure` | theorem | §1.3 | proved (T2) | T2 done |
| `Weyl2` | `InvTwo` | def | D3 (§4) | definition | T1 |
| `Weyl2` | `norm_ee_sub_le` | theorem | §6.3, D3 | proved (T1) | T1 done |
| `Weyl2` | `distInt_nat_mul_le` | theorem | §6.3, D3 | proved (T1) | T1 done |
| `Weyl2` | `abel_bound` | theorem | §6.3, D3 | proved (S0) | T1 (S0 done) |
| `Weyl2` | `periodic_fourier` | theorem | §6.3, D3 | proved (S0) | T1 (S0 done) |
| `Weyl2` | `weyl_three_eq` | theorem | §6.3, D3 | proved (T1) | T1 done |
| `Weyl2` | `weyl_two_eq` | theorem | §6.3, D3 | proved (T1) | T1 done |
| `Weyl2` | `cube_mod_periodic` | theorem | §6.3, D3 | proved (T1) | T1 done |
| `Weyl2` | `strip_cubic` | theorem | §6.3, D3 | proved (T1) | T1 done |
| `Weyl2` | `quad_top` | theorem | §6.3, D3 | proved (T1) | T1 done |
| `Weyl2` | `invTwo` | theorem | §6.3, D3 | proved (T1) | T1 done |
| `Local` | `flow` | def | §6.4, D4 | definition | T3 |
| `Local` | `mu` | def | §6.4, D4 | definition | T3 |
| `Local` | `philow` | def | §6.4, D4 | definition | T3 |
| `Local` | `g10` | def | §6.4, D4 | definition | T3 |
| `Local` | `philow_eq` | theorem | §6.4, D4 | proved (S0) | T3 (S0 done) |
| `Local` | `phi_eq_half` | theorem | §6.4, D4 | proved (T3) | T3 done |
| `Local` | `philow_sub_eq` | theorem | §6.4, D4 | proved (T3) | T3 done |
| `Local` | `norm_mu_le` | theorem | §6.4, D4 | proved (T3) | T3 done |
| `Local` | `norm_philow_le` | theorem | §6.4, D4 | proved (T3) | T3 done |
| `Local` | `norm_mu_phi_le` | theorem | §6.4, D4 | proved (T3) | T3 done |
| `Local` | `norm_philow_le_one` | theorem | §6.4, D4 | proved (T3) | T3 done |
| `Local` | `norm_mu_phi_le_one` | theorem | §6.4, D4 | proved (T3) | T3 done |
| `Local` | `philow_add_int` | theorem | §6.4, D4 | proved (T3) | T3 done |
| `Local` | `norm_philow_sub_le` | theorem | §6.4, D4 | proved (T3) | T3 done |
| `Local` | `norm_phihalf_le_g` | theorem | §6.4, D4 | proved (T3) | T3 done |
| `Local` | `g10_nonneg` | theorem | §6.4, D4 | proved (S0) | T3 (S0 done) |
| `Local` | `g10_le_one` | theorem | §6.4, D4 | proved (S0) | T3 (S0 done) |
| `Local` | `sum_range_two_mul` | theorem | §6.4, D4 | proved (T3) | T3 done |
| `Local` | `sum_g10_le` | theorem | §6.4, D4 | proved (T3) | T3 done |
| `Local` | `norm_phihalf_le_rho` | theorem | §6.4, D4 | proved (T3) | T3 done |
| `Expand` | `Flow` | def | §6.5, D2.1 | definition | T3 |
| `Expand` | `FlowM` | def | §6.5, D2.1 | definition | T3 |
| `Expand` | `Delta10` | def | §6.5, D2.1 | definition | T3 |
| `Expand` | `Z10` | def | §6.5, D2.1 | definition | T3 |
| `Expand` | `chi10` | def | §6.5, D2.1 | definition | T3 |
| `Expand` | `chiM10` | def | §6.5, D2.1 | definition | T3 |
| `Expand` | `ee_lowc` | theorem | §6.5, D2.1 | proved (T3) | T3 done |
| `Expand` | `lowc_expansion` | theorem | §6.5, D2.1 | proved (T3) | T3 done |
| `Expand` | `ee_lowcE` | theorem | §6.5, D2.1 | proved (T3) | T3 done |
| `Expand` | `lowcE_expansion` | theorem | §6.5, D2.1 | proved (T3) | T3 done |
| `Expand` | `cong_char` | theorem | §6.5, D2.1 | proved (T3) | T3 done |
| `Expand` | `norm_Z10_le_one` | theorem | §6.5, D2.1 | proved (T3) | T3 done |
| `Expand` | `chi_sub10` | theorem | §6.5, D2.1 | proved (T3) | T3 done |
| `Transfer` | `phase_poly` | theorem | §6.6, D2.2 | proved (S0) | T4 (S0 done) |
| `Transfer` | `Z10_eq_weyl` | theorem | §6.6, D2.2 | proved (T4) | T4 done |
| `Transfer` | `arc_of_dist` | theorem | §6.6, D2.2 | proved (T4) | T4 done |
| `Transfer` | `transfer10` | theorem | §6.6, D2.2 | proved (T4) | T4 done |
| `Compare` | `Hyp10` | def | §6.7, D5, D6 | definition | T5 |
| `Compare` | `eta10` | def | §6.7, D5, D6 | definition | T5 |
| `Compare` | `Ebig10` | def | §6.7, D5, D6 | definition | T5 |
| `Compare` | `shell_point'` | theorem | §6.7, D5, D6 | proved (T5) | T5 (done) |
| `Compare` | `shells_abs` | theorem | §6.7, D5, D6 | proved (T5) | T5 (done) |
| `Compare` | `prod_le_pow_of_blocks'` | theorem | §6.7, D5, D6 | proved (T5) | T5 (done) |
| `Compare` | `stabIndex_mono` | theorem | §6.7, D5, D6 | proved (T5) | T5 (done) |
| `Compare` | `norm_Flow_le` | theorem | §6.7, D5, D6 | proved (T5) | T5 (done) |
| `Compare` | `norm_FlowM_le` | theorem | §6.7, D5, D6 | proved (T5) | T5 (done) |
| `Compare` | `Flow_split` | theorem | §6.7, D5, D6 | proved (T5) | T5 (done) |
| `Compare` | `FlowM_split` | theorem | §6.7, D5, D6 | proved (T5) | T5 (done) |
| `Compare` | `norm_edge_le` | theorem | §6.7, D5, D6 | proved (T5) | T5 (done) |
| `Compare` | `mid_bound10` | theorem | §6.7, D5, D6 | proved (T5) | T5 (done) |
| `Compare` | `big_rat` | theorem | §6.7, D5, D6 | proved (T5) | T5 (done) |
| `Compare` | `level_mass10` | theorem | §6.7, D5, D6 | proved (T5) | T5 (done) |
| `Compare` | `big_sum10` | theorem | §6.7, D5, D6 | proved (T5) | T5 (done) |
| `Compare` | `compare10` | theorem | §6.7, D5, D6 | proved (S0) | T5 (S0 done) |
| `Compare` | `chi_compare` | theorem | §6.7, D5, D6 | proved (S0) | T5 (S0 done) |
| `Invert` | `qmod10` | def | §6.8, D7 | definition | T4 |
| `Invert` | `chi10_coeff` | theorem | §6.8, D7 | proved (T4) | T4 done |
| `Invert` | `mu_pow` | theorem | §6.8, D7 | proved (T4) | T4 done |
| `Invert` | `chiM10_coeff` | theorem | §6.8, D7 | proved (T4) | T4 done |
| `Invert` | `inversion10` | theorem | §6.8, D7 | proved (T4) | T4 done |
| `Binom` | `central_sq` | theorem | §6.9, D8 | proved (S0) | T4 (S0 done) |
| `Binom` | `choose_ratio` | theorem | §6.9, D8 | proved (T4) | T4 done |
| `Binom` | `choose_near_central` | theorem | §6.9, D8 | proved (T4) | T4 done |
| `Params` | `G10` | def | §6.10 | definition | T6 |
| `Params` | `T10` | def | §6.10 | definition | T6 |
| `Params` | `stabIndex_two_pow` | theorem | §6.10 | proved (T6) | T6 done |
| `Params` | `G10_eq` | theorem | §6.10 | proved (T6) | T6 done |
| `Params` | `G10_pow_le` | theorem | §6.10 | proved (T6) | T6 done |
| `Params` | `T10_strictMono` | theorem | §6.10 | proved (T6) | T6 done |
| `Params` | `hsmall_term` | theorem | §6.10 | proved (T6) | T6 done |
| `Params` | `hyp10` | theorem | §6.10 | proved (T6) | T6 done |
| `Params` | `eta10_le` | theorem | §6.10 | proved (T6) | T6 done |
| `Params` | `eadd10` | theorem | §6.10 | proved (T6) | T6 done |
| `Main` | `card_cong_lower` | theorem | §6.11, §1.3 | proved (T6) | T6 done |
| `Main` | `qmod_lower` | theorem | §6.11, §1.3 | proved (T6) | T6 done |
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

## T1 (`Weyl2`): proof plan (runner T1, 2026-12-11 23:38 UTC; clone `t10-t1`)

**Done 2026-12-11 23:47 UTC** (commits `fafef9f`, `86e4a59`, `fdabd57`, `7500d2a`; handed in, integration build
exit 0, 68 `sorry` left, none in `Weyl2`). `#print axioms Conj10.invTwo`: `propext`, `Classical.choice`,
`Quot.sound`. D3 went through as written, with the 2π (telescoped) form of `strip_cubic`; no statement changed,
no deviation. Pitfalls met: `ring` cannot close `2^226·2^31 = 2^257` etc. (exponents > 256 are not evaluated):
prove the identity for a variable base `∀ t : ℝ, … t ^ 226 … = …` by `ring` and apply it at `t = 2`; a monotone
step `2^300 ≤ 2^707` by `pow_le_pow_right₀`. `nlinarith` hit "maximum recursion depth" on an inequality with
`2^74`, `2^79` (it was in fact false without `1 ≤ t`; once isolated over abstract `t, Z`, `linarith` does it).
`expA 3 = 31` etc.: `simp [expA, expE, expC, expF, expo_table.2.2.1]`.

- `norm_ee_sub_le`: copy of the core's private proof (`Phi.lean` l. 60): `ee u - ee v = ee v * (ee (u - v) - 1)`,
  `Real.norm_exp_I_mul_ofReal_sub_one_le`.
- `distInt_nat_mul_le`: `distInt_le (n*x) (n * round x)`; `|n x − n r| = n |x − r|`.
- `weyl_three_eq`, `weyl_two_eq`: unfold `weyl`, `Finset.sum_range_succ`, `simp`/`ring` per summand.
- `cube_mod_periodic`: r := m % Q, m = Q q + r; z m³/Q − z r³/Q = z (Q²q³ + 3Qq²r + 3qr²) ∈ ℤ; `ee_add`, `ee_intCast`.
- `strip_cubic` (riskiest, done first): z := round(Q₃γ₃), ν := Q₃γ₃ − z; f m := ee(z m³/Q₃) is Q₃-periodic
  (`cube_mod_periodic`), `periodic_fourier` gives c; ee(P(m)) = Σ_l c_l·y_m·x_l(m), y_m = ee(ν m³/Q₃),
  x_l(m) = ee(γ₀ + (γ₁ + l/Q₃)m + γ₂m²). Pick (l*, U*) maximising ‖Σ_{m<U} x_l‖ over range Q₃ ×ˢ range (M+1)
  (`exists_max_image`). `abel_bound` per l with X := that max, V := 2π·distInt·M³ (variation by `norm_ee_sub_le`,
  |ν|/Q₃ ≤ |ν|, telescoping Σ_{m<M−1}((m+1)³ − m³) = (M−1)³ ≤ M³ by `Finset.sum_range_sub`); sum over l < Q₃.
- `quad_top`: S := ‖Σ_{m<U}‖; M ≤ Y S and M ≥ 1 give S > 0, Y > 0; S ≤ U so U ≥ 1; δ₁ := S/U ∈ (0,1];
  `invTop 2` via `weyl_two_eq`; δ₁⁻¹ = U/S ≤ Y; δ₁⁻⁶U⁻² = U⁴/S⁶ ≤ M⁴/S⁶ ≤ Y⁶M⁻² (from M ≤ YS).
- `invTwo`: X := δ⁻¹; `invTop 3` → Q₃; `strip_cubic` with Q₃ → M ≤ 2¹¹⁰X³⁷·S (1 + 2π·2⁷⁴X²⁶ ≤ 2⁷⁹X²⁶);
  `quad_top` with Y := 2¹¹⁰X³⁷; Q := Q₂Q₃; `distInt_nat_mul_le` twice; powers only.

## T3 (`Local`, `Expand`): proof plan (runner T3, 2026-12-11 23:48 UTC; clone `t10-t3`)

**Done 2026-12-11 23:59 UTC** (commits `eb06063` Local, `d73ab25` + `07906df` Expand; handed in, integration at
`675d288`, full build exit 0; no `sorry` in `Local`, `Expand`). All 20 statements proved as stated; D4 and D2.1 went
through as written; no deviation. `#print axioms` of `chi_sub10`, `norm_phihalf_le_rho`, `sum_g10_le`,
`norm_philow_sub_le`, `norm_phihalf_le_g`: `propext`, `Classical.choice`, `Quot.sound`. Private helpers (not in the
blueprint): `Local`: `ee_zero''`, `philow_zero` (philow at θ = 0 is phi), `norm_one_sub_ee_le` (‖1 − e(u)‖ ≤ 2π|u|),
`cast_half` (`((b/2 : ℕ) : ℝ) = b/2` for even b); `Expand`: `ee_zero''`, `ee_count` (e(θ·#{i ∈ s : digit < b/2}) as a
product of `flow`, for any finset s: gives `ee_lowc` and the edge part of `ee_lowcE`). Pitfalls met: `congr 1` on
`(b:ℂ)⁻¹ * ∑ …` timed out again (`philow_add_int`): rewrite with `Finset.sum_congr rfl key` instead; `if_pos`/`if_neg`
are deprecated here (use `simp only [h, ↓reduceIte]`); hand-in pulls need `--no-rebase` and an identity
(`git -c user.name=… -c user.email=… pull --no-rebase --no-edit`) once the branches have diverged.

Every statement checked on paper against D4/D2.1 before starting: all true as stated (no repair expected).

`Local` (model: core `Phi.lean`, `Envelope.lean`):
- `phi_eq_half`: `philow_eq` at θ = 0 after `philow b 0 t = phi b t` (`flow b 0 a = 1` since `ee 0 = 1`).
- `philow_sub_eq`: rewrite `philow_eq`, `phi_eq_half`, unfold `mu`, generalise the exponentials, `ring`.
- `norm_mu_le`: `‖1 + ee θ‖ ≤ 1 + 1`, `norm_div`.
- `norm_philow_le`, `norm_mu_phi_le`: `philow_eq` / `phi_eq_half`, `norm_mul`; the second factor ≤ 1
  (`norm_add_le`, `norm_ee`), `mul_le_of_le_one_right`; for μφ: ‖μ‖ ≤ 1 and the second.
- `norm_philow_le_one`: previous + `norm_phi_le_one` (b/2 > 0). `norm_mu_phi_le_one`: `norm_mu_le`, `norm_phi_le_one`.
- `philow_add_int`: as the core's `phi_add_int`, termwise.
- `norm_philow_sub_le`: `philow_sub_eq`; ‖ee θ − 1‖ ≤ 2; ‖1 − ee(−b′t)‖ ≤ 2π b′|t| (from
  `Real.norm_exp_I_mul_ofReal_sub_one_le` via `ee_eq`, local lemma); ‖phi b′‖ ≤ 1; b′ ≤ b.
- `norm_phihalf_le_g`: core `norm_phi_le_env (b := b/2) (a := a/2) (c := 0)`; cell inequalities from
  `a = 2(a/2) + a%2`, `(b/2 : ℝ) = b/2` (`Nat.cast_div`).
- `sum_range_two_mul`: induction, `mul_succ`, `sum_range_succ` twice, `(2n)/2 = n`, `(2n+1)/2 = n`.
- `sum_g10_le`: `b = 2*(b/2)`, `sum_range_two_mul`, `sum_env_le`, `Real.log_le_log`.
- `norm_phihalf_le_rho`: core `norm_phi_le_rho (b := b/2)`; scalar `2/(3b) ≤ 1/(b+1) − 1/b³` for b ≥ 20.

`Expand` (model: core `Model.lean` `ee_dsum`, `fJ_prod`, `chi_expansion`):
- `ee_lowc`: `ee_sum`, termwise `split_ifs` (`ee θ`, `ee 0 = 1`).
- `lowc_expansion`: `ee_lowc`, `digitProd_inversion hb hN (fun _ a => flow b θ a)`; the factor is `philow` (`rfl`).
- `ee_lowcE`: `prod_ite`, `mid_filter`, `edge_filter`, `prod_const`, `Nat.card_Ico`; edge: `sum_union edge_disj`, `ee_sum`.
- `lowcE_expansion`: `ee_lowcE`, `digitProd_inversion` with `f i a := if mid then mu θ else flow b θ a`; local transform
  per `split_ifs` (`mul_sum`).
- `cong_char`: `sum_ee_div (b - 1)` at `t := (X : ℤ)`, cast `((b-1 : ℕ) : ℝ) = b - 1`, `Int.natCast_dvd_natCast`.
- `norm_Z10_le_one`: as the core's `norm_Zc_le_one`.
- `chi_sub10`: per t < M: `ee(θ Scnt) − μ^(b−4D) ee(θ Sedge) = Σ_{h∈R} Δ(h) e₂(h.1) e₃(h.2)` (two expansions each,
  `sum_mul_sum`, `sum_product`); `sum_filter` → `Σ_{t<M} [Cong]·…`; `cong_char`; exchange (`sum_comm`, `mul_sum`),
  `M · M⁻¹ = 1`, `ee_add` to merge the three phases.

## T2 (`Basic`, `Bridge`): proof plan (runner T2, 2026-12-11 23:50 UTC; clone `t10-t2`)

Every statement checked on paper against §1.3, §6.1, §6.2 and D1 before starting: true as stated (riskiest: `I_structure`
`hN`/`s2`/`s3`; D1 (d) argument rechecked, no off-by-one found).

`Basic`:
- `lowc_le`: `Finset.sum_le_card_nsmul` (each summand ≤ 1), `card_range`.
- `Scnt_le`: `lowc_le` twice, `hw`.
- `Sedge_le`: helper `lowcE_le : lowcE b w D N ≤ 2 * D` (summands ≤ 1, `card_union_le`, `Nat.card_Ico`, `w - (w - D) ≤ D`).

`Bridge`:
- `lowHalfCount_eq`: unfold `Niceness.lowHalfCount`, `Niceness.word`; `List.countP_append`; `countP_digits` twice; `h2`, `h3`.
- `two_pow_mod_five`: k = 4q + r; `2^(4q+r) % 5 = 2^r % 5` by induction on q (`pow_add`, `pow_mul`, `Nat.mul_mod`); r ∈ {1,2,3}.
- `digitSumOK_iff`: b = 2c; `b*(b-1)/2 = c*(b-1)`; `Nat.ModEq`, `Nat.modEq_zero_iff_dvd`.
- `card_filter_shift`: `Finset.card_nbij'` (t ↦ N₁ + t, n ↦ n − N₁).
- `len_eq_iff`: `Nat.digits_length_le_iff`, `Nat.lt_digits_length_iff`, `omega`.
- `sq_lt_iff_six` … `le_cube_iff_six`: `n^6 = (n^2)^3`, `b^(3w) = (b^w)^3` (`pow_mul`), `Nat.pow_lt_pow_iff_left`/`Nat.pow_le_pow_iff_left`.
- `lens_iff_six`: `len_eq_iff` twice + the four; `b^max ≤ y ↔ …` via `max_def` cases and `Nat.pow_le_pow_right`.
- `lens_of_sum`: n ≠ 0 (else lengths 0); ℓ₂, ℓ₃ ≥ 1; bounds by `len_eq_iff`, cross to sixth powers; `Nat.pow_lt_pow_iff_right`; `lens_arith`.
- `sixth_root_interval`: `Nat.find` on `x ≤ n^6` (witness x); monotone by `Nat.pow_le_pow_left`.
- `I_structure`: D1 (d) as written: N₁, N₂ from `sixth_root_interval (b^u)`, `(b^v)`; M := N₂ − N₁; his `Niceness.mem_lengthRoots`.


**T2 result (2026-12-11 23:56 UTC): `Basic` and `Bridge` complete, no `sorry`** (commits `d7443f7`, `ef70a47` in
`t10-t2`; handed in, integration at `77b8de7` (merge with T3's `Local`), full `lake build` exit 0, 26 `sorry` warnings
left, none in `Basic`/`Bridge`). All 16 statements proved exactly as written; no statement false, no deviation.
`#print axioms` of `I_structure`, `lowHalfCount_eq`, `digitSumOK_iff`, `card_filter_shift`, `Scnt_le`, `Sedge_le`:
`propext`, `Classical.choice`, `Quot.sound` (`two_pow_mod_five`: `propext`, `Quot.sound`).
- D1 went through as written. `I_structure` = `structure_arith` + `I_structure_aux`, a new helper stating D1 (d) for
  abstract `w₂ w₃` with the facts of `structure_arith` and `hlen : ∀ n, len² + len³ = b ↔ (len² = w₂ ∧ len³ = w₃)` as
  hypotheses (keeps `(2*b+3)/5` out of the context); u, v introduced as variables with defining equations.
- His names used by import, never restated: `Niceness.mem_lengthRoots` (membership in `I b`), `Niceness.len_eq_log`
  (lengths ≥ 1 in `lens_of_sum`), `Niceness.len`, `Niceness.lowHalfCount`, `Niceness.word`, `Niceness.DigitSumOK`,
  `Niceness.I`, `Niceness.lengthRoots`. Nothing worked around; `I b` (an `abbrev`) is unfolded by `change`.
- New public helpers: `lowcE_le` (Basic; hypothesis-free, as NOTES item 2 allowed), `bpow_max_le_iff`,
  `lt_bpow_min_iff`, `I_structure_aux` (Bridge). No clash with his, `DigitSum` or `WeylTop` names.
- Pitfalls: `Set.mem_setOf_eq` is deprecated here (`Set.mem_ofPred_eq`); `Finset.card_nbij'` leaves goals with `↑(filter …)`
  (`coe_filter`); `Nat.le_self_pow (hn : n ≠ 0) m : m ≤ m ^ n` exists; `git pull` needs `--no-rebase` when branches diverge.

## T4 (`Binom`, `Invert`, `Transfer`): proof plan (runner T4, 2026-12-12; clone `t10-t4`)

Statements checked on paper against D2.2, D7, D8 before starting: true as stated (no repair expected).

`Binom` (D8):
- `choose_ratio`: auxiliary `∀ y, y ≤ m → (C : ℤ)(m − y²) ≤ C(2m, m+y)·m` by induction on y (y² ≤ m implies
  y ≤ m). Step: cast `Nat.choose_succ_right_eq (2m) (m+y)` to ℤ with `2m − (m+y) = m − y`; multiply IH by m − y ≥ 0;
  identity (m−y²)(m−y) − (m−(y+1)²)(m+y+1) = y³+(y+1)³ ≥ 0 by `nlinarith`/`ring`; cancel m+y+1 > 0.
- `choose_near_central`: y := |x − m| (≤ d, 2y² ≤ m), `Nat.choose_symm` for x < m; in ℝ C(2m,x)·m ≥ C·(m − y²) ≥ C·m/2;
  `central_sq` cast to ℝ: (C·2√m)² = C²·4m ≥ 16ᵐ = (4ᵐ)², so C ≥ 4ᵐ/(2√m); combine.

`Invert` (D7; model core `chi_coeff`, `inversion`):
- `chi10_coeff`: `Finset.sum_fiberwise_of_maps_to` (maps to range (b+1) by `Scnt_le`), fibres constant, `filter_filter`.
- `mu_pow`: `mu θ = (1 + ee θ)/2`, `add_pow`, `ee θ ^ y = ee (θ y)`, `div_pow`, casts.
- `chiM10_coeff`: per t, `mu_pow` (N = b−4D), `ee_add`; rewrite Σ_{y≤N} as Σ_{v≤b} [Sedge ≤ v]·C(N, v−Sedge)/2ᴺ
  (shift with `Finset.sum_bij`/ extend by zeros: `Nat.choose_eq_zero_of_lt`, `Sedge_le`); `sum_comm`, cast of qmod10.
- `inversion10`: `coeff_extract (b+1)` with c v := c_v − q v; hypothesis from `hE (k/(b+1))`.

`Transfer` (D2.2; model core `transfer`):
- `Z10_eq_weyl`: γ i := [β₂N₁² + β₃N₁³, 2β₂N₁ + 3β₃N₁², β₂ + 3β₃N₁, β₃]; `weyl_three_eq`, `phase_poly`, `M·M⁻¹`
  (M = 0: both sides 0).
- `arc_of_dist`: r := (z(b−1) − Qj)/(Q(b−1)), z = round(Qβ); den ≤ Q(b−1) ≤ Qb (`den_le_of_mul_eq` restated);
  α − r = (Qβ − z)/Q.
- `transfer10`: `invTwo`-style use of `hW` with δ = 1/T; ‖Qβ₃‖ ≤ E/M³, ‖Qβ₂‖ ≤ 7E/M²; `S.s2`, `S.s3`; `arc_of_dist`
  with X := 7E/M^{e′}·…, then enlarge Q·b ≤ QT b a e 1 T.

## T6 (`Params`, `Main`): proof plan (runner T6, 2026-12-12; clone `t10-t6`)

**T6 result (2026-12-12 00:11 UTC): `Params` and `Main` complete; the package has no `sorry`.** Commits `22a51fd`
(Main), `fbbb24b` (Params), `ce2c67e` (README) in `t10-t6`; handed in, integration at `ce2c67e` (after merging T4's
`61f56f9`), full `lake build` exit 0, 0 `sorry` warnings (log `logs/t6-handin2.log`). `lake env lean Check.lean`
(log `logs/t6-check.log`): every line, `conj10_holds` included, prints `[propext, Classical.choice, Quot.sound]`
(`lens_arith`: `[propext, Quot.sound]`). All ten statements proved as stated; no deviation, no request; `hyp10` and
`eadd10` exactly as `main10` uses them. The plans below are what was compiled. New public helpers in `Params` (no name
clash): `two_pow_le_b`, `b_ge`, `G10_ge_two`, `two_mul_pow_le`, `hQ10`, `hV10`, `hp10`, `hs10`, `eta_term1`,
`esmall_le`, `eadd_final10`. Slack: `eadd10` uses p₀, s₀ ≤ 1500 (from `hp10`, `hs10`) and G^6000 ≤ (G^1600)^4 ≤ b⁴,
not the sharper 1011/1395 of §5.7. Tightest step at k = 80000: `G10_pow_le` (crude threshold at g = 1600, equality
2·1600·25 = 80000). Pitfalls met: `omega` hit "maximum recursion depth" with `2 ^ 26 ≤ b` in context (clear it after
deriving `67108864 ≤ b`); `lake` inside `flock … sh -c` needs `PATH` exported in the outer shell. Linter notes
"exponent 1227/1013/1396 exceeds the threshold" in `Params` are expected (nothing evaluated). `README.md` written.

Checked on paper against §5.5–5.7, §6.10–6.11 before starting: all ten true as stated. Numerals: never evaluate
2^k; one helper `two_pow_le_b (hk : 80000 ≤ k) (hb : b = 2^k) (hn : n ≤ 80000) : 2^n ≤ b` feeds every
`2^257 ≤ b`, `2^515 ≤ b`, `2^712 ≤ b`, `2^1227 ≤ b`, `2^26 ≤ b`.

`Main`:
- `card_cong_lower`: core `count_res_bound (q := b-1) M N₁ 0`: `M ≤ (b−1)·cnt + (b−1)`; cnt ≤ |A| (N₁+t ≡ 0 mod b−1 ⟹
  (b−1) ∣ n²+n³); `M ≥ b²` from `s2` and w₂ ≥ 6 (b⁶ ≤ b^w₂ ≤ b²M² ⟹ b² ≤ M), b ≥ 64 ⟹ M ≥ 2b ⟹ M ≤ 2b·cnt.
- `qmod_lower`: per t: s := Sedge ≤ 6000 ≤ b/2 (`Sedge_le`), so the `if` holds; b − 6000 = 2m, m = b/2 − 3000;
  `choose_near_central (d := 3000) (x := b/2 − s)` (2·3000² ≤ m from 2^26 ≤ b); 4^m/2^(2m) = 1; √m ≤ √b; `sum_le_sum`,
  `sum_const`.

`Params`:
- `stabIndex_two_pow`: blueprint's (dvd_prime_pow, exponent comparison).
- `G10_eq`: `Nat.log_pow`. `G10_pow_le`: crude `crude_threshold (g := 1600)` with `Nat.clog 2 1600 ≤ 11`
  (`Nat.clog_le_of_le_pow`, 1600 ≤ 2^11) ⟹ (k+5)^3200 ≤ b; (2(k+5))^1600 ≤ ((k+5)²)^1600.
- `T10_strictMono`: `strictMono_nat_of_lt_succ`.
- `hsmall_term`: core `G_pow_le (k := 4)`, (x²)² ≤ y² ⟹ x² ≤ y via `pow_le_pow_iff_left₀`; 2(p+s) ≤ 14 + 2n; T_j = b⁶4ʲ.
- `hyp10`: field by field; `hQ` (2^257 ≤ b), `hV` (2^710 ≤ b), `hp` (2Q² ≤ b^1013), `hs` (2V+1 ≤ 4V ≤ b^1396) as separate
  lemmas `hQ10`, `hV10`, `hp10`, `hs10`; `hLam` = `stabIndex_mono (stabIndex_two_pow k 506)`; `hsmall` by
  `sum_geometric_two_le`.
- `eta10_le`: term 1 ≤ π·b·b^1395/b^1500 ≤ 1/b^8; term 2: nb = (w−3000)/508 ≥ 136k because 2^k ≥ 2^20·4(k−20) (crude
  `four_mul_le_two_pow`), then `pow_le_pow_of_le_one`, `rho_pow`, (1/2)^(8k) = 1/b^8.
- `eadd10`: 64G¹⁴ ≤ G²⁰ ≤ G¹⁶⁰⁰ ≤ b; G^(2(p₀+s₀)) ≤ G^6000 ≤ (G^1600)^4 ≤ b⁴ (`hp10`, `hs10`: p₀, s₀ ≤ 1500);
  Ebig ≤ 4b⁴·6/b⁸ = 24/b⁴; 16/b³ + 24/b⁴ ≤ 1/b² — the last as a lemma over a real B.

**T4 result (2026-12-12 00:08 UTC): `Transfer`, `Invert`, `Binom` complete, no `sorry`** (commits `99d7fe8`,
`ff8c5b1`, `61f56f9` in `t10-t4`; handed in after each module; integration at `61f56f9`, full `lake build` exit 0, 10
`sorry` warnings left, all in `Params` (8) and `Main` (2)). All 9 statements proved exactly as stated; D2.2, D7, D8 went
through as written; no deviation. `#print axioms` of `transfer10`, `inversion10`, `choose_near_central`, `compare10`:
`propext`, `Classical.choice`, `Quot.sound`.
- New public helpers (no clash): `inArc_mono` (Transfer), `sum_shift_coeff` (Invert: the shift v = e + y of a
  coefficient sequence supported on [0, N] inside `range (b+1)`, via `Finset.sum_range_add` twice), `choose_ratio_aux`
  (Binom: D8 (b) for all y ≤ m), `central_ge` (Binom: C(2m,m) ≥ 4ᵐ/(2√m)); private `ee_pow_nat` in Invert (restated core).
- The plans above are what compiled. `den_dvd_of_mul_eq` (core `Smooth`) is reachable from `Transfer` without a new
  import. `Z10_eq_weyl`: γ as an `if` chain; after `congr 1`, `simp only [… ↓reduceIte …]; norm_num; ring`.
- Pitfall: `rw [sum_range_add]` without arguments also rewrites `range (N + 1)` on the other side; give `_ e`.

## Requests

None.

## Runner T5 (`Compare`, from 2026-12-11 23:38 UTC; clone `t10-t5`)

Proof plans (model: `DigitSumCore/Compare.lean`; imported statements of `Local`, `Expand`, `Transfer` used as
stated, still `sorry` in their files):

- `shell_point'`, `prod_le_pow_of_blocks'`: verbatim copies of the core's private proofs.
- `stabIndex_mono`: `(h δ hδ hi).trans (pow_dvd_pow b hΛ)`.
- `shells_abs` (D6): S' := S.filter (z < 1/T 0); J := S'.sup ⌈1/z⌉₊; per point: z ≤ 0 → RHS ≥ 0, else
  1/z ≤ ⌈1/z⌉ ≤ J ≤ T J (`StrictMono.id_le`) and `shell_point'`; multiply by Δ ≥ 0, `sum_comm`, the inner sum is
  over `S'.filter ⊆ S.filter` (Δ ≥ 0), `hlev`, `hE J`.
- `norm_Flow_le`, `norm_FlowM_le`: `norm_prod`, `prod_le_prod₀`, core `cell`, `norm_philow_le` /
  `norm_mu_phi_le` + `norm_phihalf_le_g` (at digit `w-1-i`), then `Finset.prod_range_reflect`.
- `Flow_split`, `FlowM_split`: restated `range_split`/`disj_split`, `prod_union`; for `FlowM` evaluate the `if`.
- `norm_edge_le`: as `hedge` of the core's `big_sum`, with `norm_philow_le` + `norm_phihalf_le_g`, `g10_le_one`.
- `mid_bound10` (D5): `by_cases BSmooth b (r - xJ b 0)`. Smooth: `smooth_stab` (J = 0, `hLam`, i ≥ D), `xJ b 0 = 0`,
  `philow_add_int`/`phi_add_int` to move to u = bⁱ(α − r), `norm_philow_sub_le` ≤ πb|u| ≤ πb^K₂/b^D,
  `norm_prod_sub_prod_le` with `norm_philow_le_one`, `norm_mu_phi_le_one`. Not smooth: blocks of length K₁+2,
  `not_smooth_recur` (J = 0), `distInt_ge_sub`, `norm_phihalf_le_rho` through `norm_philow_le` / `norm_mu_phi_le`;
  `prod_le_pow_of_blocks'` for both products; `norm_sub_le`; each case ≤ one summand of `eta10`.
- `big_rat`: `transfer10` at T₀, unfold `InArc`, `H.hQ`, `H.hV`.
- `level_mass10`: filter ⊆ (filter InArc₂) ×ˢ (filter InArc₃) (`transfer10`); ‖Δ‖ ≤ 2Γ₂Γ₃ (`norm_Flow_le`,
  `norm_FlowM_le`); `sum_product`, `sum_mul_sum`; `arc_mass_full` twice with `g i a := g10 b a`, `sum_g10_le`, `H.hG`.
- `big_sum10`: Δ = Edge₂(Mid₂ − Mid₂ᵐ)F₃ + F₂ᵐ Edge₃(Mid₃ − Mid₃ᵐ); ‖F‖, ‖Fᵐ‖ ≤ P (edge bound, middle ≤ 1);
  `big_rat` + `mid_bound10`; ‖Z‖ ≤ 1 (`norm_Z10_le_one`); subset of the arc product; `arc_mass` twice.

**T5 result (2026-12-11 23:49 UTC): `Compare` complete, no `sorry`** (commits `7816ef4`, `5779d10`, `446284d` in
`t10-t5`; handed in, integration at `97aa5db`, full `lake build` exit 0, 55 `sorry` warnings, none in `Compare`).
All 13 statements proved as written in §6.7 (no change of statement, no deviation): `shell_point'`, `shells_abs`,
`prod_le_pow_of_blocks'`, `stabIndex_mono`, `norm_Flow_le`, `norm_FlowM_le`, `Flow_split`, `FlowM_split`,
`norm_edge_le`, `mid_bound10`, `big_rat`, `level_mass10`, `big_sum10` (+ `compare10`, `chi_compare` from S0).
New public helpers in `Compare`: `range_split'`, `disj_split'` (restated private core lemmas; no name clash).
- D5 and D6 went through exactly as written; the plans above are what was compiled.
- **Interface check: no defect.** Used from other modules, as stated: `philow_add_int`, `norm_philow_sub_le`,
  `norm_philow_le(_one)`, `norm_mu_phi_le(_one)`, `norm_phihalf_le_g`, `norm_phihalf_le_rho`, `g10_nonneg`,
  `g10_le_one`, `sum_g10_le` (Local); `Flow`, `FlowM`, `Delta10`, `norm_Z10_le_one`, `chi_sub10` (Expand);
  `transfer10` (Transfer). Their hypotheses (`2 ∣ b`, `2 ≤ b`/`4 ≤ b`/`20 ≤ b`, `Setup`, `1 ≤ T`) were all at hand.
  Hence the results of `Compare` hold as soon as these are proved with their current statements: T3/T4 must not
  strengthen them (in particular `norm_FlowM_le` needs `norm_mu_phi_le` with only `2 ∣ b`, `2 ≤ b`, and
  `norm_mu_phi_le_one` with only `0 < b`).
- Pitfalls: `Finset.prod_le_one` is the ordered-monoid version; for reals use `Finset.prod_le_one₀`; `if_pos`/`if_neg`
  are deprecated here (use `simp only [h, ↓reduceIte]`); in `∀ w x, … (x : ℝ) …` Lean infers `x : ℝ`: write
  `∀ w x : ℕ`; `rw [norm_prod]` rewrites the first product norm it meets (the edge one), not the middle one.
- Fast loop: `lake env lean Conj10/Compare.lean` in the clone (9 s) instead of `lake build`.

## Log

- 2026-12-12 00:11 UTC, T6: `Params` (8) and `Main` (2) proved as stated; package has no `sorry`; handed in at `ce2c67e`, full build exit 0; `#print axioms Conj10.conj10_holds`: `[propext, Classical.choice, Quot.sound]`; `README.md` written; mirrored.
- 2026-12-12 00:08 UTC, T4: `Transfer`, `Invert`, `Binom` complete (9 statements), handed in at `61f56f9`, mirrored.
- 2026-12-11 23:57 UTC, T2: `Basic`, `Bridge` complete (16 statements), handed in at `77b8de7`, mirrored.
- 2026-12-11 23:49 UTC, T5: `Compare` complete (13 statements), handed in at `97aa5db`, mirrored.
- 2026-12-11 23:36 UTC, S0: package created from `scratch-10` (scratch package untouched), split into the 11 modules
  + `Check.lean`, built green, committed `f2a8ee0`, clone `t10-test` tested, mirrored.
