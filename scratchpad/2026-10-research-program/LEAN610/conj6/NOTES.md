# `conj6`: hand-over notes (LEAN610, conjecture 6)

Integration repository `eventeo:~/research/leanc/conj6/` (library `Conj6`, namespace `Conj6`; local git, branch
`master`, no remote, `pull.rebase false`). Mirror of the sources (everything except `.lake`, `.git`): this directory.
This file lives on ivory only. Design: `LEAN610/BLUEPRINT-6.md` (the authority), checked by
`LEAN610/BLUEPRINT-6-CHECK.md`; brief: `LEAN610/BRIEF-T.md` + `LEANC/BRIEF-C.md`.

## State

- **S0-6 done** 2026-12-12 00:19 UTC (runner S0-6, commit `15a25c3`, identity `LEAN610 runner S0-6
  <noreply@anthropic.com>`, the e-mail of `digitsum-crude`'s commits and the name pattern of `conj10`).
  `nice -n 10 lake build` exits 0 (log `logs/s0-full1.log`, 2 min from the warm cache): 43
  `declaration uses 'sorry'` warnings and Mathlib's module-system notices, nothing else. No file of Mathlib is
  compiled (no `Built` line outside `Conj6`/`NicenessConjectures`; nothing under `weyl-top/.lake` or
  `digitsum-crude/.lake/build` written, checked with `find -newer`).
- 21 definitions, 66 theorems: **23 proved, 43 `sorry`**. Every definition and every statement of BLUEPRINT-6 §5 is
  present; the texts were compared mechanically (whitespace-normalised, comments dropped) with the blueprint's
  `lean` blocks: identical, except `es_stage2`, `es_stage3`, `es_chain`, whose blueprint text abbreviates the
  hypothesis `hS` as `…same…` (written out as in `es_stage1`, as in `scratch-6/Scratch6/Defs*.lean`).
- `theorem conj6_holds : Niceness.conj6 := conj6_of_T6 T6_holds` is in `Conj6/Main.lean`, stated against his
  imported definition (never restated); `conj6_of_T6` (`Bridge`) is proved; `T6_holds : T6` is the one `sorry`
  of the main theorem, to be proved at S7.
- `Check.lean` (`lake env lean Check.lean`, log `logs/s0-check.log`): `conj6_holds`, `T6_holds` and the 14 main
  intermediate theorems show `sorryAx` besides `propext`, `Classical.choice`, `Quot.sound`; `conj6_of_T6` and
  the 16 lemmas proved at S0 show only the standard axioms (`bonferroni4`: `propext`, `Quot.sound`).
- Packages directory: see Layout. Free disk on eventeo `/`: 24 GB after the build (31 GB before: another agent's
  `lake exe cache get` in `audit-a10` was running at the same time; nothing of this package is large).

## Layout

```
lakefile.toml        BLUEPRINT-6 §3.1 (scratch-6's, names changed to conj6 / Conj6); requires mathlib v4.36.0,
                     niceness-conjectures @ 7eb2feab… (subDir conjectures/lean), WeylTop ../weyl-top,
                     digitsumCrude ../digitsum-crude
lake-manifest.json   scratch-6's, only the package name changed ("conj6", line 146)
lean-toolchain       leanprover/lean4:v4.36.0
Conj6.lean           imports the thirteen modules
Conj6/Bridge.lean    T6, len_eq, digit_mem_digits, mem_I, card_le_distinctLetters, theta_ok, conj6_of_T6
                                                     ← Mathlib, NicenessConjectures.Statements
Conj6/Params.lean    ell lam kap LL ss TT good P2 P3; big_ell big_b params_ok good_spec numerics   ← Mathlib
Conj6/Lead.lean      lead_ok (D1)                                    ← Params (for LL)
Conj6/Digits.lean    digit_mod digit_pow_congr digit_step root_mod   ← DigitSumCore.Basic
Conj6/LinCong.lean   card_lin_cong_le int_gcd_mul_le gcd_pow_le_of_not_dvd card_prefix (D4.6) ← Mathlib
Conj6/Greedy.lean    greedy_step exists_completion (D4.10)           ← Digits, LinCong
Conj6/Fourier.lean   cen dcoef wt Freq Wt phase; F0–F8 (D3)          ← DigitSumCore.{Fourier,Dist}
Conj6/ExpSum.lean    sum_classes exists_class int_of_dist_lt weyl3_eq weyl2_eq inv3 inv2
                     es_stage1..3 es_chain (D2)                      ← WeylTop, DigitSumCore.Dist
Conj6/Phase.lean     EE lvl numE Res; phase_poly numE_spec lvl_ge EE_denom es_res_J2 es_res_J3 es_res
                     (D4.1–D4.4)                                     ← Fourier, ExpSum, Params (for kap)
Conj6/Resonance.lean resW; numE_not_dvd Res_congr card_res_le sum_resW_le exists_prefix (D4.5–D4.8)
                                                                     ← Phase, LinCong
Conj6/Equi.lean      joint_count (D4.9)                              ← Resonance
Conj6/Bonferroni.lean bonferroni4 sum_choose_count bonferroni_count  ← Mathlib
Conj6/Main.lean      root_spec count_ge T6_holds conj6_holds         ← Bridge Lead Greedy Equi Bonferroni Params
Check.lean           #print axioms (package root, not part of the library)
logs/                build logs (git-ignored on eventeo; mirrored here)
```

`.lake/packages` on eventeo is a real directory: symbolic links with absolute targets
`/home/claude/research/leanc/digitsum-crude/.lake/packages/{aesop,batteries,Cli,importGraph,LeanSearchClient,mathlib,plausible,proofwidgets,Qq}`
(each checked to resolve), plus `niceness-conjectures`, a `cp -a` copy of scratch-6's clone (HEAD
`7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`, `git status --short` empty before and after the builds). Nothing was
downloaded; no `lake update`, no `lake exe cache get`. `scratch-6` was not modified.

Module headers: `set_option linter.unusedVariables false`, `open Finset` (plus `WeylTop` where it is imported),
`namespace Conj6`. Theorems with `2 ^ 80`, `2 ^ 68`, … in ℝ (`es_stage1..3`, `es_chain`) carry
`set_option linter.constructorNameAsVariable false in` and `set_option maxRecDepth 20000 in` before the
docstring (blueprint §5 conventions, Appendix A); `inv3`, `inv2` only the first (as compiled in scratch-6).
The constants are literal (no `CC`/`QQ` definitions). `card_res_le`, `resW`, `sum_resW_le` are under
`open Classical in`, as designed (risk 5).

**Build one module:** `cd ~/research/leanc/t6-<milestone> && export PATH=$HOME/.elan/bin:$PATH &&
nice -n 10 lake build Conj6.<Module>` (e.g. `Conj6.Phase`: 37 s in the test clone, from the warm cache).

**Make a runner's clone** (lower case, e.g. `t6-s1`):
```
cd ~/research/leanc && git clone -q conj6 t6-<milestone> && mkdir -p t6-<milestone>/.lake && \
  ln -s ../../conj6/.lake/packages t6-<milestone>/.lake/packages
```
Tested with the clone `t6-test` (left in place): `lake build Conj6.Phase` exit 0 (log `t6-test/logs/test-phase.log`).
Hand-in as in `BRIEF-T.md` (pull `../conj6` into the clone, rebuild your modules, then under
`flock ~/research/leanc/integration.lock` pull the clone into `conj6` and run the full `nice -n 10 lake build`).
Clone names `t6-…` do not collide with `conj10`'s `t10-…`.

## Statements

Status: **proved** = no `sorry` of its own (S0 copied it from scratch-6 or it is a one-liner); "(via X)" = its
proof uses the `sorry`'d statement X. Milestones from BLUEPRINT-6 §6.

| module | name | kind | design § | status | milestone |
|---|---|---|---|---|---|
| Bridge | `T6` | def | §1.2 | def | (S0) |
| Bridge | `len_eq` | thm | §1.2 | proved | (S0) |
| Bridge | `digit_mem_digits` | thm | §1.2 | proved | (S0) |
| Bridge | `mem_I` | thm | §1.2 | proved | (S0) |
| Bridge | `card_le_distinctLetters` | thm | §1.2 | proved | (S0) |
| Bridge | `theta_ok` | thm | §1.2 | proved | (S0) |
| Bridge | `conj6_of_T6` | thm | §1.2 | proved | (S0) |
| Params | `ell`, `lam`, `kap`, `LL`, `ss`, `TT`, `good`, `P2`, `P3` | 9 defs | §5.11 | def | S6 |
| Params | `big_ell` | thm | §5.11 | proved | S6 |
| Params | `big_b` | thm | §5.11 | proved | S6 |
| Params | `params_ok` | thm | §5.11 | proved (S6) | S6 |
| Params | `good_spec` | thm | §5.11 (named, not stated) | proved (S6) | S6 |
| Params | `card_good` | thm | helper (S6) | proved | S6 |
| Params | `numerics` | thm | §5.11 | proved | S6 |
| Lead | `lead_ok` | thm | §5.1 | proved (S6) | S6 |
| Lead | `lead_reduce` | thm | helper (S6) | proved | S6 |
| Digits | `digit_mod` | thm | §5.2 | proved (S4) | S4 |
| Digits | `digit_pow_congr` | thm | §5.2 | proved (S4) | S4 |
| Digits | `digit_step` | thm | §5.2 | proved (S4) | S4 |
| Digits | `root_mod` | thm | §5.2 | proved (S4) | S4 |
| LinCong | `card_lin_cong_le` | thm | §5.3 | proved (S4) | S4 |
| LinCong | `int_gcd_mul_le` | thm | §5.3 | proved (S4) | S4 |
| LinCong | `gcd_pow_le_of_not_dvd` | thm | §5.3 | proved (S4) | S4 |
| LinCong | `card_prefix` | thm | §5.3 | proved (S4) | S4 |
| Greedy | `greedy_step` | thm | §5.4 | proved (S4) | S4 |
| Greedy | `exists_completion` | thm | §5.4 | proved (S4) | S4 |
| Fourier | `cen`, `dcoef`, `wt`, `Freq`, `Wt`, `phase` | 6 defs | §5.5 | def | S2 |
| Fourier | `cen_eq_image` | thm | helper (scratch `Try1`) | proved | S2 |
| Fourier | `abs_le_of_mem_cen` | thm | §5.5 | proved | S2 |
| Fourier | `sum_ee_cen` (F0) | thm | §5.5 | proved | S2 |
| Fourier | `digit_expand` (F1) | thm | §5.5 | proved (S2) | S2 |
| Fourier | `dcoef_zero` (F2) | thm | §5.5 | proved (S2) | S2 |
| Fourier | `norm_dcoef_le` (F2) | thm | §5.5 | proved (S2) | S2 |
| Fourier | `wt_nonneg` | thm | §5.5 | proved (one line, S0) | S2 |
| Fourier | `wt_le_inv` (F3) | thm | §5.5 | proved (S2) | S2 |
| Fourier | `wt_le_abs` (F4) | thm | §5.5 | proved (S2) | S2 |
| Fourier | `wt_eq_zero_of_dvd` (F5) | thm | §5.5 | proved (S2) | S2 |
| Fourier | `sum_wt_le` (F6) | thm | §5.5 | proved (S2) | S2 |
| Fourier | `joint_expand` (F7) | thm | §5.5 | proved (S2) | S2 |
| Fourier | `sum_Wt_le` (F8) | thm | §5.5 | proved (S2) | S2 |
| ExpSum | `sum_classes` | thm | §5.6 | proved (S1) | S1 |
| ExpSum | `exists_class` | thm | §5.6 | proved (S1) | S1 |
| ExpSum | `int_of_dist_lt` | thm | §5.6 | proved | S1 |
| ExpSum | `weyl3_eq`, `weyl2_eq` | thm | §5.6 | proved | S1 |
| ExpSum | `inv3`, `inv2` | thm | §5.6 | proved | S1 |
| ExpSum | `es_stage1` | thm | §5.6 | proved | S1 |
| ExpSum | `es_stage2` | thm | §5.6 | proved (S1) | S1 |
| ExpSum | `es_stage3` | thm | §5.6 | proved (S1) | S1 |
| ExpSum | `es_chain` | thm | §5.6 | proved (S1) | S1 |
| ExpSum | `mem_class`, `phase_quad`, `stage2_arith`, `phase_lin` | thm | helpers (S1) | proved | S1 |
| Phase | `EE`, `lvl`, `numE`, `Res` | 4 defs | §5.7 | def | S3 |
| Phase | `phase_poly` (D4.1) | thm | §5.7 | proved (S3) | S3 |
| Phase | `numE_spec` (D4.2) | thm | §5.7 | proved (S3) | S3 |
| Phase | `lvl_ge` (D4.2) | thm | §5.7 | proved (S3) | S3 |
| Phase | `EE_denom` | thm | §5.7 | proved (S3) | S3 |
| Phase | `es_res_J2` | thm | CHECK J2 (new) | proved (one line) | S3 |
| Phase | `es_res_J3` | thm | CHECK J3 (new) | proved (one line, via `lvl_ge`) | S3 |
| Phase | `es_res` (D4.4) | thm | §5.7 | proved (S3) | S3 |
| Phase | `le_lvl`, `res_of_g2`, `res_of_g1`, `g1_int`, `big_lt`, `big_le` | thm | helpers (S3) | proved | S3 |
| Resonance | `resW` | def | §5.8 | def | S5 |
| Resonance | `numE_not_dvd` (D4.5) | thm | §5.8 | proved (S5) | S5 |
| Resonance | `Res_congr` (D4.3) | thm | §5.8 | proved (S5) | S5 |
| Resonance | `card_res_le` (D4.7) | thm | §5.8 | proved (S5) | S5 |
| Resonance | `sum_resW_le` | thm | §5.8 | proved (S5) | S5 |
| Resonance | `exists_prefix` (D4.8) | thm | §5.8 | proved (S5) | S5 |
| Equi | `joint_count` (D4.9) | thm | §5.9 | proved (S5) | S5 |
| Bonferroni | `bonferroni4` | thm | §5.10 | proved | S6 |
| Bonferroni | `sum_choose_count` | thm | §5.10 | proved (S6) | S6 |
| Bonferroni | `bonferroni_count` | thm | §5.10 | proved (S6) | S6 |
| Bonferroni | `powersetCard_filter_card`, `sum_choose_bounds` | thm | helpers (S6) | proved | S6 |
| Main | `root_spec` | thm | §3.2 named, §5.12 step 4 (statement S0's) | proved (S7) | S7 |
| Main | `count_ge` | thm | §3.2 named, §5.12 step 6 (statement S0's) | proved (S7) | S7 |
| Main | `T6_holds` | thm | §1.2, §5.12 | proved (S7) | S7 |
| Main | `choose3_ge`, `bracket_ge`, `resW_congr`, `card_J_le` | thm | helpers (S7) | proved | S7 |
| Main | `conj6_holds` | thm | §1.2, §5.12 | proved | S7 |

Per module (defs / proved / `sorry`): Bridge 1/6/0, Params 9/3/2, Lead 0/0/1, Digits 0/0/4 (after S4: 0/4/0), LinCong 0/0/4 (after S4: 0/4/0, 1 helper),
Greedy 0/0/2 (after S4: 0/2/0, 5 helpers), Fourier 6/4/9 (after S2: 6/17/0, with 4 helpers), ExpSum 0/6/5 (after S1: 0/15/0, with 4 helpers), Phase 4/2/5 (after S3: 4/13/0, 6 helpers), Resonance 1/0/5 (after S5: 1/5/0), Equi 0/0/1 (after S5: 0/1/0), Bonferroni 0/1/2,
Main 0/1/3. Total 21 / 23 / 43.

## Deviations

From BLUEPRINT-6-CHECK (`LEAN610/BLUEPRINT-6-CHECK.md`, "Findings" and "What the formalisers must be told"):

1. **J2 and J3 inside `es_res`.** Neither had to become a hypothesis: `es_res` already carries
   `hT : s + lam + kap ≤ T` (J2 is `omega` from it) and `hlo`, from which `lvl_ge` (the conclusion of D4.2)
   gives J3. They are stated next to `es_res` in `Phase` as `es_res_J2 (hT) : s + kap + 1 ≤ 2 * T ∧ kap + 1 ≤ 3 * T`
   (2T − κ − 1 ≥ s, and the exponents of M₂, M₃ honest; proved, `unfold kap; omega`) and
   `es_res_J3 (pos) (h0 : fq ≠ 0) (hlo) : lam + 1 ≤ lvl pos fq - s` (μ − s ≥ λ + 1; proved from `lvl_ge` by
   `omega`). The statement of `es_res` is the design's, unchanged. The runner of S3 uses them in the proof.
2. **λ ≤ L − 1 (J4) in `good_spec`.** `good_spec` (named in §5.11 but not stated there) has as its first
   conjunct `lam b ≤ LL b - 1`; `root_spec` (Main) takes `hlL : lam ≤ L - 1` and gives
   `(c₀ * b ^ (L - 1) + a) % b ^ lam = a % b ^ lam`, which `Res_congr` needs in Main step 5.
3. **Prefix condition and injectivity kept exactly as designed.** `greedy_step`/`exists_completion`
   (`h1 : a % b = b - 1`), `exists_prefix` (conclusion `a' % b = b - 1`), and `hinj : Function.Injective pos`
   in `numE_not_dvd`, `card_res_le`, `sum_resW_le` are the design's text; module docstrings of `Greedy` and
   `Resonance` record why (the check's counterexample without injectivity: b = 6, pos = ((2,1),(2,1)),
   fq = (−17, −13)). The harmless slips S1 (`6·b^759` vs `6·b^758`) and S2 (`16 ≤ b` unused) change no statement.

Places where the compiled text differs in form from the design (none in meaning):

4. `Bridge.lean` is scratch-6's file with the proofs unchanged, but `T6_holds` and `conj6_holds` moved to `Main`
   (as §3.2/§5.12 and the brief place them; §1.2 lists them in the bridge block), and the unused imports
   `WeylTop`, `DigitSumCore` dropped (§3.3: Bridge imports only his `Statements`).
5. Imports beyond §3.3's graph: `Lead` imports `Params` (for `LL`; §5.1 allows this) and `Phase` imports `Params`
   (for `kap`, used in `Res` and `es_res`; §3.3 does not show this edge). `Params` imports only Mathlib, so the
   parallelism of §3.3 is unchanged.
6. `good_spec`, `root_spec`, `count_ge`: named (§3.2, §5.11 last paragraph, §5.12 steps 4 and 6) but not stated
   by the design; the statements are S0's, written from those steps (each checked on paper to be true under its
   hypotheses). `good_spec` also gives `p.1 = 2 → p.2 ∈ P2 b`, `p.1 = 3 → p.2 ∈ P3 b`, and
   `∀ i ∈ P2 b, i < 2 * LL b - 1`, `∀ i ∈ P3 b, i < 3 * LL b - 2` (positions below the lengths, with
   `lead_ok`'s `2 * LL b - 1 ≤ ℓ₂`, `3 * LL b - 2 ≤ ℓ₃`). `count_ge` writes the root as
   `c₀ * b ^ (LL b - 1) + a + x * b ^ ss b` (syntactically `n₀ + x * b ^ s` of `joint_count`) and the
   controlled set `S` out in full (no new definition). The S7 runner may restate them if the proof of `T6_holds`
   wants another form (they are internal to `Main`).
7. `es_stage2`, `es_stage3`, `es_chain`: the hypothesis `hS` written out (the design writes `…same…`);
   `es_stage2`'s conclusion is broken over two lines. Both options (`constructorNameAsVariable`, `maxRecDepth`)
   precede all four `es_stage*`/`es_chain` docstrings.
8. Helper `cen_eq_image` (proved in scratch `Try1`) kept in `Fourier` (not in §5's list). `wt_nonneg` proved at S0
   (`unfold wt; positivity`).
9. `lake-manifest.json`: the package name on line 146 changed from `scratch6` to `conj6` (as `conj10` did).

## For the director

- The design leaves three statements unwritten (`good_spec`, `root_spec`, `count_ge`; item 6 above). They are
  internal to `Params`/`Main`; S6 proves `good_spec` as S0 stated it (an `omega` lemma after `simp [good, P2, P3]`),
  S7 may adjust `root_spec`/`count_ge`.
- §1.2 puts `T6_holds`/`conj6_holds` in the bridge block and says the file is "copied unchanged"; §3.2/§5.12
  (and the brief) put them in `Main`. Followed the latter.
- §3.3's dependency graph omits `Params → Phase` (needed for `kap`). Harmless (Params is Mathlib-only).
- §6 row S0 says "the 14 modules" and "the five proved lemmas": the library has 13 modules plus `Check.lean` (as
  in §3.2's table), and scratch-6 had 13 proved lemmas besides the bridge (`int_of_dist_lt`, `bonferroni4`,
  `big_ell`, `big_b`, `numerics`, `weyl3_eq`, `weyl2_eq`, `inv3`, `inv2`, `cen_eq_image`, `sum_ee_cen`,
  `abs_le_of_mem_cen`, `es_stage1`; §5's own list). All were copied.
- The design's audit milestone is called "A", which collides with `conj10`'s "A"; in `LEAN610/README.md` the
  rows are S0-6, S1…S7 (6), A6.
- No disagreement between the design's text and the check report on the form of any statement was found.
- `es_res`, `card_res_le` and the other interfaces are untouched; nothing in the design was found false or
  ill-typed at S0 (every §5 statement type-checks as written).

## S1 (`ExpSum`): proof plan (runner S1, clone `t6-s1`)

**Done 2026-12-12 00:32 UTC** (commits `f9765d7`…`ae20a90` in `t6-s1`, integration at `3bb191f`): every statement
as stated, no deviation; D2 went through exactly as written (constants 2^68, δ⁻¹^22, 2^80, δ⁻¹^26 suffice;
the plan below is what was compiled). Axioms of `es_chain`, `exists_class`: `propext`, `Classical.choice`,
`Quot.sound`. Pitfalls met: the big-constant arithmetic was done after `generalize (2:ℝ)^80 = A at *` (and
the powers of δ⁻¹) or through `stage2_arith` with the constants as atoms — no recursion trouble with the
`maxRecDepth 20000` option; `ring` proves `2^80·e^26 = 2^16·e^6·(4·(2^31·e^10)^2)` and
`2^68·e^22 = 2^6·e^2·(2^31·e^10)^2` directly. In `exists_class`, Σ_r Y_r = X comes from `sum_classes` with
F = 1 (cast back with `exact_mod_cast`; do not `rw` the equation `X = Σ …` since X occurs inside the sum).

- `sum_classes`: `Finset.sum_fiberwise_of_maps_to` (g x = x % Q into `range Q`), then per r `Finset.sum_nbij'`
  y ↦ Q·y + r / x ↦ x / Q between `range ((X+Q-1-r)/Q)` and `{x < X | x % Q = r}`; `Nat.div_add_mod`, `omega`.
- `exists_class`: Y_r := (X+Q-1-r)/Q ≥ X/Q ≥ 1 and X < Q·(X/Q+1) ≤ 2Q·(X/Q) ≤ 2Q·Y_r for every r < Q;
  Σ_r Y_r = X by `sum_classes` with F = 1 (cast back to ℕ); by contradiction: ‖S‖ ≤ Σ‖S_r‖ < δ·ΣY_r = δX
  (`norm_sum_le`, `Finset.sum_lt_sum_of_nonempty`).
- `es_stage2`: Q₃² ≤ 2^62δ⁻¹^20 ≤ 2^80δ⁻¹^26M₂ < X² gives Q₃ ≤ X; `exists_class` with F = ee ∘ φ, Q = Q₃;
  rewrite ee(φ(Q₃y+r)) = ee(φ(r) + β y + Q₃²γ₂ y²) (difference (Q₃γ₃)·(Q₃²y³+3Q₃ry²+3r²y) ∈ ℤ, `ee_add`,
  `ee_intCast`), which is `weyl 2 γ' Y` (`weyl2_eq`, γ' i = if i=0 … ); `inv2`; then `int_of_dist_lt` with M₂:
  2^16δ⁻¹^6M₂·(2^64δ⁻¹^20) < X² ≤ 4Q₃²Y² ≤ 2^64δ⁻¹^20·Y².
- `es_stage3`: Q ≤ 2^68δ⁻¹^22 ≤ 2^80δ⁻¹^26M₁ < X; `exists_class` with Q; ee(φ(Qz+ρ)) = ee(φ(ρ) + (Qγ₁)z)
  (difference (Qγ₃)(Q²z³+3Qρz²+3ρ²z) + (Qγ₂)(Qz²+2ρz) ∈ ℤ); `linear_sum_bound`: δZ·d ≤ 1/2, so δX·d ≤ Q
  (X ≤ 2QZ); Q·M₁ ≤ 2^68δ⁻¹^22M₁ ≤ 2^80δ⁻¹^25M₁ < δX; so d·M₁ < 1; `int_of_dist_lt` with M₁.
- `es_chain`: `es_stage1` → Q₃; `h2 Q₃` → stage-2 hypothesis; `es_stage2` → Q'; Q := Q'·Q₃²
  (≤ 2^6δ⁻¹^2·2^62δ⁻¹^20); Qγ₃ = Q'Q₃·(Q₃γ₃), Qγ₂ = Q'·(Q₃²γ₂) ∈ ℤ; the M₁ clause is `es_stage3`.

## S2 (`Fourier`): proof plan (runner S2, clone `t6-s2`)

n = b^(t+1) throughout. Helpers (internal, new): `ee_fsum` (e of a `Finset` sum over any type = product),
`filter_digit_eq` ({k < b^(t+1) : digit_t k = c} = image of `range (b^t)` under k′ ↦ c·b^t + k′, for c < b),
`dcoef_eq` (dcoef = n⁻¹·e(−h·c·b^t/n)·Σ_{k′<b^t} e(−hk′/n)), `digit_mod_pow` (digit_t(m % b^(t+1)) = digit_t m,
`Nat.mod_mul_right_div_self`).
- `digit_expand`: unfold `dcoef`, `Finset.sum_mul`, `Finset.mul_sum`, `Finset.sum_comm`; inner Σ_h
  e(−hk/n)e(hm/n) = Σ_h e(h(m−k)/n) = n·[n | m−k] (`sum_ee_cen`); for k < n, n | m − k ↔ k = m % n
  (`Int.emod_emod_of_dvd`/`Int.ModEq`); `Finset.sum_ite_eq`; `digit_mod_pow`.
- `dcoef_zero`: `dcoef_eq` at h = 0: n⁻¹·b^t = b⁻¹.
- `norm_dcoef_le`: `dcoef_eq`, `norm_mul`, `norm_ee` (equality, so ≤).
- `wt_le_inv`: `norm_sum_le` + `norm_ee`: ‖Σ‖ ≤ b^t; b^t/b^(t+1) = b⁻¹.
- `wt_le_abs`: rewrite the sum as Σ e(−k·(h/n)); `DigitSum.distInt_eq_abs (h/n) 0` with |h/n| ≤ 1/2
  (`abs_le_of_mem_cen`), `DigitSum.norm_geom_ee_le`: ‖Σ‖ ≤ n/(2|h|).
- `wt_eq_zero_of_dvd`: h = b·h₁; the sum is `sum_ee_div (b^t) (−h₁)`; if b^t | −h₁ then b^(t+1) | h, h ≠ 0 gives
  |h| ≥ b^(t+1) > n/2, against `abs_le_of_mem_cen`.
- `sum_wt_le`: split h = 0 (`Finset.sum_erase_add`... via `add_sum_erase`), wt 0 ≤ b⁻¹; cen n \ {0} ⊆ P ∪ N with
  P = (Icc 1 n).image (↑), N = (Icc 1 n).image (−↑) (disjoint), wt h ≤ 1/(2|h|) on each; each part sums to
  ½·Σ_{j∈Icc 1 n} 1/j; total ≤ harmonic n ≤ 1 + log n = 1 + (t+1)·log b ≤ 1 + b(b−1)
  (`harmonic_le_one_add_log`, `Real.log_pow`, `Real.log_le_sub_one_of_pos`); 1/b + 1 + b² − b ≤ b².
- `joint_expand`: `Fintype.prod_boole` backwards; `digit_expand` per factor (m = n^e, `Nat.cast_pow`);
  `Finset.prod_univ_sum`; `Finset.prod_mul_distrib`; `ee_fsum`.
- `sum_Wt_le`: `(Finset.prod_univ_sum _ _).symm`, `Finset.prod_le_prod` (nonneg by `wt_nonneg`/`sum_nonneg`)
  with `sum_wt_le`, `Finset.prod_const`, `Finset.card_univ`.

### S2 result (runner S2, 2026-12-12 00:31 UTC)

All nine open statements proved exactly as stated (the `git diff` of `Fourier.lean` removes only the nine
`:= sorry`); D3 went through as written, no step needed an argument the design does not give. Helpers added
(internal, not in §5.5; not a deviation in meaning): `ee_fsum` (any index type), `digit_mod_pow`,
`filter_digit_eq` (needs `hb`, `hc : c < b`), `dcoef_eq` (dcoef = n⁻¹·(e(−h·(c·b^t)/n)·Σ_{k′<b^t} e(−hk′/n))).
Axioms of all nine: `propext`, `Classical.choice`, `Quot.sound` (`logs/s2-axioms.lean`). Module build ≈ 1 min.
Pitfalls met: (1) under `open Finset`, `Set.InjOn f (range n)` elaborates `range` as `Set.range` and gives a stuck
`AddCommMonoid ?m` — write `(↑(Finset.range n) : Set ℕ)` and pass the `InjOn` as a named `have` to
`Finset.sum_image`; (2) `simp only [Finset.mem_filter, …]` after `ext` on a filter left the membership unrewritten
(it then destructured a `List.Mem`): use `rw [Finset.mem_filter, Finset.mem_range, Finset.mem_image]` and
`simp only [Finset.mem_range]` for the binder; (3) `if_pos`/`if_neg` are deprecated in this toolchain: use
`ite_eq_left`/`ite_eq_right` (same arguments); (4) `omega` does not see through `|h|`: `rw [abs_of_neg]`/
`abs_of_pos` first; (5) `Finset.prod_le_prod₀` (not `prod_le_prod`) for products of nonnegative reals;
`harmonic_le_one_add_log` + `simpa only [harmonic_eq_sum_Icc, Rat.cast_sum, Rat.cast_inv, Rat.cast_natCast]`
gives Σ_{j∈Icc 1 n} (j:ℝ)⁻¹ ≤ 1 + log n.

## S4 (`Digits`, `LinCong`, `Greedy`): proof plan (runner S4, clone `t6-s4`, started 2026-12-12 00:32 UTC)

- `digit_mod`: unfold `DigitSum.digit`; `pow_succ`, `Nat.mod_mul_right_div_self` (m % (b^i·b) / b^i = m / b^i % b).
- `digit_pow_congr`: `digit_mod` on both sides; m^e % b^(i+1) = (m % b^k)^e % b^(i+1) (`Nat.pow_mod`,
  `Nat.mod_mod_of_dvd` with b^(i+1) ∣ b^k, `pow_dvd_pow`); rewrite with `h`.
- `digit_step`: (a + d b^k)² = a² + (2ad + d²b^k)·b^k (`ring`), `Nat.add_mul_div_right` (b^k > 0), then
  mod b: d²b^k = (d²b^(k−1))·b vanishes (`Nat.add_mul_mod_self_right`). Cube likewise with
  3a²d + 3ad²b^k + d³b^(2k). `ha` unused.
- `root_mod`: b^s ∣ b^(L−1) (`pow_dvd_pow`), so c₀b^(L−1) + x b^s = b^s·q; `Nat.mul_add_mod`, `Nat.mod_eq_of_lt`.
- `card_lin_cong_le` (D4.6 a): g = gcd(v, M) ≥ 1, M′ = M / g. Two solutions differ by a multiple of M′
  ((M:ℤ) ∣ (a₁−a₂)v ⇒ M′ ∣ (a₁−a₂)(v/g) with gcd(M′, v/g) = 1, `Int.gcd_div_gcd_div_gcd`, `IsCoprime`). So
  a ↦ a / M′ is injective on the solution set into `range g` (a₁ % M′ = a₂ % M′). Second bound: if empty trivial;
  else g ∣ u, so g ∣ gcd(u, M), and the first bound.
- `int_gcd_mul_le` (b): gcd(xy, m) ∣ gcd(xy, xm) = x·gcd(y, m) ⇒ ≤ (x·gcd(y,m) > 0 unless gcd(y,m)=0, then m = 0,
  y = 0, both sides 0).
- `gcd_pow_le_of_not_dvd` (c): induction, `Nat.gcd_mul_right_dvd_mul_gcd`, gcd(N, b^k) ∣ gcd(N, b)^k;
  g = gcd(N,b) ∣ b, g ≠ b, so g ≤ b/2 (b = g·q with q ≥ 2); `Nat.pow_le_pow_left`.
- `card_prefix`: image of `range (b^(lam−1))` under q ↦ b·q + (b−1), injective; filter ⊆ image and back.
- `greedy_step`: the bad d's are in the union of U.biUnion (sol. of b ∣ (c₂−u) + d·2a), U.biUnion (b ∣ (c₃−u) + d·3a²),
  and sol. of b ∣ (c₂−c₃) + d·(2a−3a²); counts ≤ gcd(2a,b) ≤ 2, gcd(3a²,b) ≤ 3, gcd(2a−3a², b) ≤ 5 (gcd(a,b)=1 from
  a ≡ −1; gcd(2a − 3a², b) = gcd(3a − 2, b) ∣ 5 since 3a − 2 + 5 = 3(a+1)). 5#U + 5 < b = #range b, so some d
  is outside: `Finset.exists_mem_notMem_of_card_lt_card`.
- `exists_completion`: `Nat.le_induction` from lam to s with the invariant (a < b^k, a % b^lam = a', a % b = b−1,
  the 2(k−lam) digits distinct); step `greedy_step` with U = the union, `digit_step`, `digit_pow_congr` for
  positions < k; card of the new union = old + 2 (`card_insert_of_notMem`).

### S4 result (runner S4, 2026-12-12 00:41 UTC)

All ten open statements proved exactly as stated (the `git diff` of the three files against `15a25c3` removes only
the ten `:= sorry`); D4.6 and D4.10 went through as written, no step needed an argument the design does not give.
Helpers (internal, new; not deviations in meaning): `LinCong.lin_cong_diff` (two solutions of M ∣ u + a v differ
by a multiple of M / gcd(v, M)); `Greedy.isCoprime_of_mod_eq_pred` (a % b = b − 1 ⇒ `IsCoprime (a:ℤ) b`),
`dvd_of_mod_eq`, `card_sol_le`, `nat_dvd_five_of_int`, and `greedy_core` (the greedy step with the carries c₂, c₃
as free natural variables, `2 ≤ b`, no `hU`, no `ha`; `greedy_step` is it applied to `a^2/b^k`, `a^3/b^k`).
Unused hypotheses (kept, as the skeleton has them): `digit_step`'s `ha`; `greedy_step`'s `ha`, `hU`, and
`16 ≤ b` beyond `2 ≤ b`; `exists_completion` uses `16 ≤ b` only through `greedy_step`. Axioms of all ten:
`propext`, `Classical.choice`, `Quot.sound` or fewer (`logs/s4-axioms.lean`). Module builds 5–10 s each.
Pitfalls met: (1) `Nat.cast_div` needs a division semiring: for `ℤ` use `Int.natCast_div`; (2) `rw [hv, hMz]`
with `v = v / g * g` loops into the `g` inside itself: state the target divisibility and `rw [← hMz, ← hv]`
instead; (3) `exact_mod_cast` on `↑(Int.gcd (2a − 3a²) b) ∣ 5` rewrote the subtraction to `Int.subNatNat`:
move the cast through a lemma with an opaque `G : ℕ` (`nat_dvd_five_of_int`); (4) `push_neg` is deprecated
here: `push Not`; (5) `Nat.Ico_succ_right_eq_insert_Ico` is the `Finset` lemma for `Ico a (b+1)`;
`Finset.exists_mem_notMem_of_card_lt_card`, `Finset.sum_le_card_nsmul`, `IsCoprime.of_isCoprime_of_dvd_left`
exist under these names.

## S3 (`Phase`): proof plan (runner S3, clone `t6-s3`, started 2026-12-12 00:33 UTC)

Checked on paper first: all five statements are true as stated (`hl`, `hfq` of `es_res` are unused).
- `phase_poly`: the RHS is `(n:ℝ)^2·E₂ + (n:ℝ)^3·E₃` with n = n₀ + x·b^s (`push_cast; ring`); unfold `phase`,
  `EE`, `Finset.mul_sum`, `← Finset.sum_add_distrib`, `sum_congr`, per i `rcases hpw i` and `simp [h]; ring`.
- `numE_spec`: `push_cast [numE]`, `EE`, `Finset.mul_sum`, termwise: fq i = 0 both 0; else t_i+1 ≤ lvl
  (`Finset.le_sup` on the filter), b^lvl = b^(lvl−(t+1))·b^(t+1) (`← pow_add`), `field_simp`.
- `lvl_ge`: `Function.ne_iff` → i with fq i ≠ 0; `Finset.le_sup`.
- `EE_denom`: z = Σ_i ite (fq i·b^(U−(t_i+1))) 0; `push_cast`, `Finset.mul_sum`, termwise as numE_spec.
- `es_res`: by contradiction; γ k := the four coefficients of `phase_poly` (an `if` chain on k), δ = (b^14)⁻¹,
  `es_chain` with M₃ = b^(3T−κ−1), M₂ = b^(2T−κ−1). Integrality by `EE_denom` (U = 3s+3T−κ−1, 2s+2T−κ−1; J2
  for 2T−κ−1 ≥ s). Size conditions proved in ℕ (2^80·b^364·b^(3T−366) < b^(3T) from 2^80 < b²), cast up.
  Q ≤ 2^68·b^308 ≤ b^365. Helpers: `res_of_g2` (Q·γ₂ ∈ ℤ, 2s+λ ≤ μ ⇒ b^λ ∣ Q(1·𝐀 + n₀·3𝐁)): multiply by b^μ,
  `numE_spec`, cast to ℤ, cancel b^(2s); `res_of_g1` (Q·γ₁ ∈ ℤ, s+λ+1 ≤ μ, gcd(n₀,b)=1 ⇒ b^λ ∣ Q(2𝐀 + n₀·3𝐁)):
  same, cancel b^s, `IsCoprime` of n₀ and b^(μ−s); `g1_int` (γ₁·b^(μ−s) = n₀(2𝐀+3n₀𝐁)) for the M₁ clause.

### S3 result (runner S3, 2026-12-12 00:44 UTC)

All five open statements proved exactly as stated (the diff of `Phase.lean` replaces only the five `:= sorry`, adds
`set_option maxRecDepth 20000 in` before `es_res`'s docstring, six helpers, and the module docstring's last
sentence). D4.1–D4.4 went through as written, with J2/J3 as the check gives them; the plan above is what compiled.
Helpers (internal, not in §5.7): `le_lvl` (fq i ≠ 0 → t_i+1 ≤ lvl), `res_of_g2`, `res_of_g1`, `g1_int` (statements as in
the plan), `big_lt (hb : 2^80 ≤ b) (m) : 2^80·(b^14)^26·b^m < b^(m+366)`, `big_le (hb) : 2^68·(b^14)^22 ≤ b^kap` (both
in ℕ; the ℝ size conditions are `rw [inv_inv]` + `exact_mod_cast` of them, after rewriting `m + 366 = T * 3` and
`pow_mul`). Axioms of all five: `propext`, `Classical.choice`, `Quot.sound` (`logs/s3-axioms.lean`). Module build ≈ 30 s.
Pitfalls met: none serious. γ is introduced as an opaque `∃ γ : ℕ → ℝ, γ 0 = … ∧ … ∧ γ 3 = …` (an `if` chain proved by
`simp`), so no `set`/unfolding noise; the casts ℝ → ℤ are done by stating the equation as `((… : ℤ) : ℝ) = ((… : ℤ) : ℝ)`,
`push_cast`, `rw [numE_spec …, ← hz, hlvl]`, `ring`, then `exact_mod_cast`; `ring` handles `b^(2s+λ+r)` with
symbolic exponents. `rw [pow_succ']` also hits `(b^14)^22` on the other side: use `← pow_mul, ← pow_succ'`. One
harmless warning remains (`big_le`, "exponent 309 exceeds the threshold 256 … not evaluated", from unifying
`b ^ (14 * 22 + 1) ≤ b ^ kap`). Unused section variable `[DecidableEq ι]` warnings come from the skeleton's
`variable` line (not changed). `hl`, `hfq` of `es_res` are unused.

## S5 (`Resonance`, `Equi`): proof plan (runner S5, clone `t6-s5`, started 2026-12-12 00:42 UTC)

- `numE_not_dvd` (D4.5): S = univ.filter (fq i ≠ 0) non-empty (h0, `Function.ne_iff`);
  `Finset.exists_mem_eq_sup` gives i* with lvl = t* + 1 (lvl unfolded directly; no use of the `sorry`'d `lvl_ge`).
  `hW` + `Finset.prod_ne_zero_iff` give wt t* (fq i*) ≠ 0, so ¬ b ∣ fq i* (`wt_eq_zero_of_dvd`, membership from
  `Fintype.mem_piFinset`). With e = (pos i*).1 (2 or 3 by `hpw`): numE e = fq i*·b⁰ + Σ_{i ≠ i*} (`add_sum_erase`);
  each other term is 0 (other power, or fq i = 0) or has exponent lvl − (t_i+1) ≥ 1 because t_i ≠ t* (injectivity)
  and t_i + 1 ≤ lvl (`le_sup`): b divides it. So b ∣ numE e ⇒ b ∣ fq i*.
- `Res_congr`: one direction suffices (symmetry); `Nat.ModEq.dvd` gives (b^λ:ℤ) ∣ a' − a; the new expression is
  the old one plus (a' − a)·(Q·3𝐁): `dvd_add`.
- `card_res_le` (D4.7): the filter ⊆ biUnion over (c, Q) ∈ {1,2} ×ˢ Icc 1 (b^κ) (in ℕ) of
  {a < b^λ : (b^λ:ℤ) ∣ ((Qc:ℕ):ℤ)·𝐀 + a·((3Q:ℕ)·𝐁)}; each ≤ 3·b^κ·(b/2)^λ by `card_lin_cong_le` (second bound
  if b ∤ 𝐀, first if b ∤ 𝐁; `numE_not_dvd`), `int_gcd_mul_le`, `gcd_pow_le_of_not_dvd`; `card_biUnion_le`,
  `sum_le_card_nsmul`; 2b^κ·3b^κ = 6b^(2κ); cast to ℝ with `Nat.cast_div_le`.
- `sum_resW_le`: `sum_filter` turns resW into Σ_{fq∈Freq} ite; `sum_comm`; for each fq the inner sum is
  Wt·#{a : fq ≠ 0 ∧ Res} ≤ Wt·C (0 if fq = 0 or Wt = 0, else `card_res_le`); Σ Wt ≤ (b²)^card (`sum_Wt_le`).
- `exists_prefix` (D4.8): 𝒫 = filter (· % b = b − 1) (range b^λ), #𝒫 = b^(λ−1) (`card_prefix`, λ ≥ 1 from hlam).
  Σ_{a∈𝒫} Σ_J resW_J ≤ Σ_J Σ_{a<b^λ} resW_J (`sum_comm`, `sum_le_sum_of_subset_of_nonneg`, resW ≥ 0)
  ≤ #𝒥·b⁸·C ≤ b^13·C ≤ #𝒫·(b^14)⁻¹ ⟸ 6·b^758 ≤ 2^λ (in ℕ: b < 2^(ℓ+1), so b^800 < 2^λ, and 6 ≤ b^42);
  `Finset.exists_le_of_sum_le`, then `single_le_sum`.
- `joint_count` (D4.9): count (in ℂ) = Σ_x Σ_{fq∈Freq} (∏ dcoef)·e(phase) (`sum_boole`, `Subtype.forall`,
  `joint_expand` with ι = ↥J) = Σ_fq (∏ dcoef)·S(fq) (`sum_comm`, `mul_sum`); the term fq = 0 is X·b^−#J
  (`dcoef_zero`, phase 0 = 0); the rest ≤ Σ_{fq≠0} Wt·‖S‖ ≤ Σ_{¬Res} Wt·δX + Σ_{Res} Wt·X ≤ δX·b⁸ + X·resW
  (`norm_dcoef_le`, `es_res`, trivial bound) ≤ 2X·b^−6.

## S6 (`Params`, `Bonferroni`, `Lead`): proof plan (runner S6, clone `t6-s6`, started 2026-12-12 00:45 UTC)

- `params_ok`: `big_b hb` gives 8·10⁸·(ℓ+1) ≤ b (ℓ an atom: everything is linear in b, ℓ); `2^100 ≤ b` as a
  literal; unfold `lam kap LL ss TT`, `omega` (h5 gives 5L ≥ b). `(good b).card`: a helper `card_good` =
  `card_union_of_disjoint` (first components differ) + `card_product` + `Nat.card_Icc`, then `omega`.
  Margins: 10000g − 7999b ≥ b − 10⁴(λ + κ + 9) and 20000(s−λ) − 1996b ≥ 4b − 10⁴(3λ + κ + 4): both need
  only b ≥ 10⁵·(ℓ+1)-ish; `big_b` gives 8·10⁸.
- `good_spec`: `simp [good, P2, P3, mem_union, mem_product, mem_Icc, mem_Ico]` then `omega` per conjunct with the
  linear facts of `params_ok`.
- `sum_choose_count`: per x, C(#(G.filter q_x), j) = #(powersetCard j (G.filter q_x)) = #{J ∈ powersetCard j G :
  ∀ p ∈ J, q_x p} (helper `powersetCard_filter_eq`); both sides become Σ_x Σ_J 1[∀ p ∈ J, val p x = v]
  (`card_eq_sum_ones`, `sum_filter`), `sum_comm`.
- `bonferroni_count`: RHS = Σ_x Σ_{v∈V} 1[c_v(x) ≠ 0] with c_v(x) = #(G.filter (val · x = v)); `bonferroni4` cast
  to ℝ gives 1[c ≠ 0] ≥ c − C(c,2) + C(c,3) − C(c,4); sum over x (swap with v), `sum_choose_count` for
  j = 1..4 turns Σ_x C(c,j) into Σ_{J ∈ powersetCard j G} N_J(v); bound each N_J by `h` (|J| = j, `abs_le`):
  lower for j = 1, 3, upper for j = 2, 4; `card_powersetCard`; sum over v ∈ V (constant in v).
- `lead_ok`: generic `lead_reduce` (from (R) with ℓ₂ = 2L−2+e₂, ℓ₃ = 3L−3+e₃: multiply the bounds on c₀, c₀+1 by
  (b^(L−1))^e) and four cases on (b+3) % 5 with r = `Nat.sqrt b` ≥ 8 (as §4 D1, J1); polynomial facts by
  `nlinarith` after writing r = r' + 1 etc.

### S6 result (runner S6, 2026-12-12 00:58 UTC)

All five open statements proved exactly as stated (the diffs remove only the five `:= sorry`, add helpers and a
docstring sentence per module); no deviation, no request. D1 went through as written (with J1: r = `Nat.sqrt b` ≥ 8
from b ≥ 81; t = 1 uses r ≥ 9 via `nlinarith`, t = 2 the chain (r+2)³ ≤ (2r)³ = 8r·r² ≤ r²·r² ≤ b²). The plan above is
what compiled. Helpers (internal, new): `Params.card_good` (#good = (2L−κ−4+1−(s+λ)) + (3L−κ−5+1−(s+λ))),
`Bonferroni.powersetCard_filter_card` (C(#(G.filter q), j) = #((G.powersetCard j).filter (∀ p ∈ J, q p))),
`Bonferroni.sum_choose_bounds` (two-sided bound on Σ_x C(c_v(x), j) for 1 ≤ j ≤ 4), `Lead.lead_reduce` (D1's
reduction to (R) with ℓ₂ = 2m+f₂+1, ℓ₃ = 3m+f₃+1, m = L−1). Axioms of all five: `propext`, `Classical.choice`,
`Quot.sound` (`logs/s6-axioms.lean`, `.log`). Module builds 10–25 s; `params_ok`/`good_spec` `omega` calls take
≈ 2 s each. Pitfalls met: (1) `unfold ss TT` in that order leaves `ss b` inside `TT` — unfold `TT` first;
(2) `generalize Nat.log 2 b = l at *` after `unfold ell at *` makes everything linear for `omega` (with `big_b`
and `2^100 ≤ b` as a literal from `norm_num at hb`); (3) `lead_reduce ?_ … n h1 h2` against a goal with literal
exponents `… + 0 + 1` fails to unify the numerals: pass `(m := …) (f₂ := …) (f₃ := …)` explicitly; (4) `set r :=
Nat.sqrt b` blocks `obtain ⟨q, rfl⟩ : ∃ q, r = q + 1`: introduce r by `obtain ⟨r, hr1, hr2⟩ : ∃ r, r*r ≤ b ∧ …`;
(5) `simp only [powersetCard_filter_card]` did not fire under the sum: `rw [sum_congr rfl (fun x _ => …)]`.
The tight inequalities of `params_ok` (10000g ≥ 7999b + 30000 and 20000(s−λ) ≥ 1996b) need only
b ≥ ≈ 10⁴·(3λ + κ + 9); `big_b` gives 10⁶·λ ≤ b, so nothing is near the edge.

### S5 result (runner S5, 2026-12-12 00:55 UTC)

All six open statements proved exactly as stated (`git diff bd4d0ff` of `Resonance.lean`, `Equi.lean` removes
only the six `:= sorry`); no helper lemmas, no deviation, no request. D4.5–D4.9 went through as written; the plan
above is what compiled. The dependent index type ↥J gave no trouble (no `Fin j` fallback): `Fintype.card_coe`,
`Subtype.val_injective`, and `Finset.single_le_sum (f := fun J => resW … (fun p : J => ↑p) a')` with `f` given
explicitly. Axioms of all six: `propext`, `Classical.choice`, `Quot.sound` (`logs/s5-axioms.lean`, run after
`Phase` was handed in). Module builds 5–9 s each. Pitfalls met: (1) `Function.ne_iff` gives `fq i ≠ 0 i`
(Pi zero): `simpa`; (2) in `joint_count`, which is not under `open Classical`, the `classical` tactic in the proof
was enough: `rw [Finset.sum_filter]` on `resW` and `simp only [hR]` matched the `ite` with the classical
instance; (3) `field_simp` closes `(b^14)⁻¹·b^8 = (b^6)⁻¹` alone (a following `ring` errors "no goals");
(4) `Finset.prod_le_prod₀` for the norm of a product of `dcoef`; (5) `if_pos`/`if_neg` deprecated: `ite_eq_left`/
`ite_eq_right` take the same arguments; (6) `Nat.lt_pow_succ_log_self (by norm_num) b` gives b < 2^(log₂ b + 1);
the exponent-threshold warning on `b ^ 800` is harmless. Remaining warning: `Res_congr` does not use the
section's `[DecidableEq ι]` (linter only; the statement is the design's).

## S7 (`Main`): fit check and proof plan (runner S7, clone `t6-s7`, started 2026-12-12 00:57 UTC)

**Fit check** (statements read against §2.2, §5.12 and the compiled statements they connect; done before proving):

- `exists_prefix`: `hlam` is `lam b` itself (`unfold lam ell`); 𝒥 := `(good b).powerset.filter (1 ≤ #J ≤ 4)`,
  `hJ` from `good_spec`; #𝒥 ≤ b⁵ via 𝒥 ⊆ ⋃_{j<5} `powersetCard j` (Σ_{j<5} C(g,j) ≤ 5b⁴ ≤ b⁵, g ≤ b). Fits.
- `exists_completion`: hypotheses `16 ≤ b`, `1 ≤ lam`, `lam ≤ s`, `10(s − lam) ≤ b` are in `params_ok`. Fits.
- `joint_count`: `hpw`, `hlo`, `hhi2`, `hhi3`, `hpb` are `good_spec`'s conjuncts on J ⊆ good b; `hT`, `hl` from
  `params_ok`; `hn₀` and `hW` at the root n₀ = c₀b^(L−1) + a. `hW` is given by `exists_prefix` at a′, so a
  helper `resW_congr` (same residue mod b^lam ⇒ same `resW`, from `Res_congr` by `filter_congr`) is needed; the
  residue fact n₀ % b^lam = a′ is `root_spec`'s second conjunct + `haa'`. The count's predicate is
  syntactically Bonferroni's `val p x = v` with `val p x := digit b p.2 ((n₀ + x·b^s)^p.1)`. Fits.
- `bonferroni_count`: `h` quantifies over `J ∈ G.powerset` with 1 ≤ #J ≤ 4 = membership in 𝒥. Fits.
- `lead_ok` (S6's, used as it stands): its interval is exactly `root_spec`'s third conjunct; `2L − 1 ≤ ℓ₂`,
  `3L − 2 ≤ ℓ₃` with `good_spec`'s position bounds give `∀ i ∈ P2 b, i < ℓ₂` etc. Fits.
- `digit_pow_congr` + `root_mod` (k = s, i < s): the controlled digits of a^e are those of n(x)^e. `root_mod`'s root
  is written `c₀b^(L−1) + x b^s + a`; reorder by `add_right_comm`. Fits.
- `numerics`: y = 2(s−λ)/b, G = g/b, β = 2/b + 8/b²; `hG` from `7999b + 30000 ≤ 10000g` needs 8/b² ≤ 1/b (b ≥ 8).
  The bracket of `bonferroni_count` ≥ G − G²/2 + (G−β)³/6 − G⁴/24 − β by `Nat.choose_le_pow_div` (j = 2, 4),
  6·C(g,3) = g(g−1)(g−2) ≥ (g−2)³ in ℝ, and ε·Σ_{j≤4} C(g,j) ≤ 2b⁻⁶·4b⁴. Fits.
- `root_spec` (S0's): true and of the right shape (coprimality, prefix, interval); kept. `count_ge` (S0's): true and
  exactly step 6 in the syntactic form of Bonferroni's `val` and T6's count; kept. `good_spec`: proved by S6, used
  as it stands.

**Verdict: no proved statement is too weak; all three open statements kept as stated.** Helpers to add in `Main`:
`resW_congr`, `card_J_le` (#𝒥 ≤ b⁵), `bracket_ge` (the real inequality of step 7), `choose3_ge`.

**Plan.** `root_spec`: n₀ % b = b − 1 (`Nat.add_mul_mod_self`-style, b ∣ b^(L−1)), coprime since gcd ∣ n₀ + 1 and
n₀; prefix by b^lam ∣ b^(L−1); interval: x·b^s + a < b^T·b^s = b^(L−1). `count_ge`: S ⊆ D(x) and the hit set ⊆
D(x), disjoint, `card_union_of_disjoint` + `card_le_card`. `T6_holds`: §5.12 steps 1–8 verbatim.

### S7 result (runner S7, 2026-12-12 01:11 UTC)

**`T6_holds : T6` proved, type unchanged; the package has no `sorry`.** `root_spec`, `count_ge` proved exactly as S0
stated them; `good_spec` used as S6 proved it; no statement restated, no deviation, no request. No proved statement
of another module was too weak: every hypothesis of `exists_prefix`, `exists_completion`, `joint_count`,
`bonferroni_count`, `lead_ok` is supplied by `params_ok`/`good_spec`/`root_spec`, and the conclusions chain as
§5.12 says. Helpers in `Main` (internal, not in §5.12): `choose3_ge` ((g−2)³ ≤ 6·C(g,3) in ℝ, via
`Nat.descFactorial_eq_factorial_mul_choose`), `bracket_ge` (the step-7 real inequality: hypotheses in the natural
numbers' shape, cast to ℝ, then `numerics`), `resW_congr`, `card_J_le`. Hand-ins: integration at `51722db` (Main)
and `2ca683e` (README), full builds exit 0 with no `sorry` warning (`logs/s7-handin.log`, `logs/s7-handin2.log`);
`lake env lean Check.lean` (`logs/s7-check.log`): `conj6_holds`, `T6_holds` and every other line
`[propext, Classical.choice, Quot.sound]` (`root_spec`: `[propext, Quot.sound]`); `Check.lean` unchanged (no
rename). Package `README.md` written. `Main` builds in ≈ 15 s. Pitfalls met: (1) `add_le_add_left h a` here gives
`b + a ≤ c + a`: use `add_le_add le_rfl h`; (2) `exists_prefix` needs `(lam := lam b)` named, or the
`unfold lam` in its `hlam` argument meets a metavariable; (3) `simpa [Nat.factorial]` on `choose_le_pow_div` hit
the recursion limit: rewrite `((2)! : ℝ) = 2` by `norm_num [Nat.factorial]` first; (4) one `field_simp; nlinarith`
in `bracket_ge` timed out the whole declaration: state `G²/2 = g²/2/B²` by `ring` and use
`div_le_div_of_nonneg_right`. `Finset.exists_le_of_sum_le` exists (to_additive of the product form).

## What to do next

Rounds of §6: S1 (`ExpSum`) ∥ S2 (`Fourier`); S3 (`Phase`) ∥ S4 (`LinCong`, `Digits`, `Greedy`); S5
(`Resonance`, `Equi`) ∥ S6 (`Lead`, `Bonferroni`, `Params`); S7 (`Main`, the package README); A6 (audit).
Each module depends only on the statements of its imports, so S4 and S6 can run at any time.

## Log

- 2026-12-12 00:19 UTC, runner S0-6: package created from scratch-6, 13 modules + `Check.lean`, build exit 0
  (43 `sorry`), `Check.lean` run, test clone `t6-test` built `Conj6.Phase`, commit `15a25c3`, mirror synced.
- 2026-12-12 00:31 UTC, runner S2: `Fourier` done (9 statements proved as stated, 4 helpers), clone `t6-s2`, handed in at
  `c6195be` (integration full build exit 0, 34 `sorry` left, none in `Fourier`; log `logs/s2-handin.log`), mirror synced.
- 2026-12-12 00:32 UTC, runner S1: `ExpSum` done (5 statements proved as stated, 4 helpers), clone `t6-s1`, handed in at
  `3bb191f` (integration full build exit 0, 29 `sorry` left, none in `ExpSum`; log `logs/s1-handin.log`), mirror synced.
- 2026-12-12 00:41 UTC, runner S4: `Digits`, `LinCong`, `Greedy` done (10 statements proved as stated, 6 helpers), clone
  `t6-s4`, handed in at `bd4d0ff` (integration full build exit 0, 19 `sorry` warnings left, none in S4's modules; log
  `logs/s4-handin.log`), mirror synced.
- 2026-12-12 00:44 UTC, runner S3: `Phase` done (5 statements proved as stated, 6 helpers), clone `t6-s3`, handed in at
  `2109655` (integration full build exit 0, 14 `sorry` warnings left, none in `Phase`; log `logs/s3-handin.log`), mirror synced.
- 2026-12-12 00:55 UTC, runner S5: `Resonance`, `Equi` done (6 statements proved as stated, no helpers, no deviation), clone
  `t6-s5`, handed in at `2ac851e` (integration full build exit 0, 4 `sorry` warnings left: `Lead` 1, `Main` 3; log
  `logs/s5-handin2.log`), mirror synced.
- 2026-12-12 00:58 UTC, runner S6: `Params`, `Bonferroni`, `Lead` done (5 statements proved as stated, 4 helpers, no
  deviation), clone `t6-s6`, handed in at `789fc9b` (integration full build exit 0, 3 `sorry` warnings left, all in
  `Main`; logs `logs/s6-handin-{params,bonf,lead}.log`), mirror synced.
- 2026-12-12 01:11 UTC, runner S7: `Main` done (`root_spec`, `count_ge`, `T6_holds` proved, statements unchanged, 4
  helpers, no deviation), clone `t6-s7`, handed in at `51722db` and `2ca683e` (README); integration full build exit 0,
  **0 `sorry`** (logs `logs/s7-handin.log`, `logs/s7-handin2.log`); `Check.lean`: `conj6_holds`, `T6_holds`:
  `propext`, `Classical.choice`, `Quot.sound`; package `README.md` written; mirror synced. Remains: audit A6.
