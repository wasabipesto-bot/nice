# LEAN610: Lean proofs of the conjectures repository's `conj10` and `conj6` (opened 2026-12-11 21:15 UTC)

**Authority (the user, 2026-12-11, verbatim in `DECIDED.md`):** "Proceed with the lean proofs for 6 and 10".

**Targets.** The two statements of `conjectures/lean/NicenessConjectures/Statements.lean` in
danstoyell/nice_numbers_research at commit `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` (unchanged upstream since
2026-12-01), **imported unchanged as a pinned Lake dependency**, exactly as `LEAN7/pkg/` did for `conj7`:

```lean
def conj10 : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∃ B : ℕ, ∀ b ∈ powTwoFamily, B ≤ b →
    c * (A b).card / Real.sqrt b ≤ ((A b).filter (fun n => lowHalfCount b n = b / 2)).card

def conj6 : Prop :=
  ∃ θ : ℝ, 1 - Real.exp (-1) < θ ∧ ∃ B : ℕ, ∀ b : ℕ, B ≤ b → Admissible b →
    ∃ n ∈ I b, θ * b ≤ distinctLetters b n
```

(`powTwoFamily` = {2ᵏ : k ≥ 3, 4 ∤ k}; `Admissible b` = b mod 5 ≠ 1 ∧ b mod 4 ≠ 3.) `conj6constructive` is open
mathematics and not part of this.

**The mathematics** (written proofs, each read three ways by AI agents, not by a human):
`DAN12/C10/PROOF.md` (conjecture 10: c = 0.79, k ≥ 36369; exact Fourier product formula over digit positions of n²
and n³, an inverse theorem for cubic Weyl sums in BOTH coefficients, arc mass, fair bits in the middle, Wallis)
and `DAN12/C6/PROOF.md` (conjecture 6, existence: θ = 0.635; low digits prescribed greedily, Weyl differencing
with exact rational coefficients, a divisor bound, the Fejér kernel, Bonferroni of order 4). The Lean statements
ask only for *some* c > 0 and *some* B (conjecture 10) and for *some* θ > 1 − 1/e and *some* B (conjecture 6): the
designs are free to use crude constants wherever the written proofs are sharp, except that conjecture 6 needs
θ > 0.63212…, where the written margin is thin (0.6378).

## Packages (Lean v4.36.0, Mathlib v4.36.0, on eventeo under `~/research/leanc/`)

| package | directory (mirror) | final theorem | may import |
|---|---|---|---|
| `conj10` | `LEAN610/conj10/` | `theorem conj10_holds : Niceness.conj10` | Mathlib; his package (pinned); `WeylTop` (`LEANC/weyl-top`); `DigitSumCore`, `DigitSumCrude` (`LEANC/digitsum-crude`) |
| `conj6` | `LEAN610/conj6/` | `theorem conj6_holds : Niceness.conj6` | the same |

What exists and can be reused (all proved, audited): van der Corput's inequality for finite sums, the
Vinogradov-type counting lemma, Dirichlet, the top-coefficient inverse theorem for every degree (`WeylTop`); the
Fourier product formula for digit-product functions and its inversion, lemmas on `distInt` and geometric sums of
`ee`, the arc-mass lemma, the dichotomy for rationals with b-smooth denominators, the law of a sum of uniform
digits with symmetry, unimodality, moments and flatness (`DigitSumCore`, `DigitSumCrude`); and the LEAN7 bridge
from his `splits` to embeddings (`LEAN7/pkg/`), which shows how his definitions (`word`, `I b`, `A b`, digits)
are handled.

## Definition of done (each package)

1. `theorem conjN_holds : Niceness.conjN` with his statement imported unchanged (a pinned dependency, compared
   byte for byte with a fresh clone by the auditor).
2. `lake build` from a clean checkout succeeds; no `sorry`, `admit`, new `axiom`, `native_decide`, `unsafe`,
   `implemented_by`/`extern`; `#print axioms conjN_holds` shows only `propext`, `Classical.choice`, `Quot.sound`.
3. A fresh agent that did not write it rebuilds it from the mirrored sources in its own root, confirms item 2
   by its own commands, and checks that nothing in the package redefines or shadows a name of his statement.
4. A README in the package: how to build, the outline against the written proof, the constants used, what
   differs from the written proof and why.
5. Mirrored here; `DAN12/FOR-DAN.md`, the Claude doc, `PUBLIC/README.md`, `DECISIONS.md` updated; published
   (`python3 PUBLIC/publish.py --push`; add `LEAN610` to its `COPY` table); the user told.

## How it runs

The method of `LEANC` (its `README.md`, `BRIEF-C.md`, `BRIEF-AUDIT.md`): a design ("blueprint") with every
definition and statement first, by one Fable agent per conjecture (`BRIEF-BLUEPRINT.md` here;
`BLUEPRINT-10.md`, `BLUEPRINT-6.md`); a skeleton in which every statement compiles with `sorry`; then parallel
proving legs (Opus), each in its own clone with the Mathlib directory linked, hand-ins under
`~/research/leanc/integration.lock`; an independent audit. At most two builders at once on eventeo (hold file
`~/research/keep-up.lean610`). The two-hourly check task of the director's session restarts what has stopped.
Runners note opportunities in `LEAN610/IDEAS.md`. Nothing is pushed to any git remote from eventeo; nothing is
submitted to the conjectures' site, posted or sent: that is the user's decision.

## Milestones and state

| id | content | state |
|---|---|---|
| B10 | `BLUEPRINT-10.md`: the design for `conj10` | **done 2026-12-11 23:26 UTC** (24,600 words; the bridge holds; `conj10_holds` already compiles from the main theorem and six bridge lemmas in the scratch package; `blueprint10_check.py` passes in 12 s) |
| B6 | `BLUEPRINT-6.md`: the design for `conj6` | **done 2026-12-11 23:53 UTC** (16,900 words; the bridge `conj6_of_T6 : T6 → Niceness.conj6` is proved in Lean without `sorry`; four departures from the written proof, new and read by no one: an independent check of its §4 is running before any proving leg starts) |
| S0 (10) | skeleton of `conj10` from `scratch-10`: 11 modules + `Check.lean`, every statement of BLUEPRINT-10 §6, `conj10_holds` against his statement | **done 2026-12-11 23:36 UTC** (commit `f2a8ee0`; build green; 24 defs, 16 proved, 76 `sorry`; `conj10/NOTES.md`) |
| T1 (10) | `Weyl2`: `invTwo` (D3) | **done** 2026-12-11 23:47 UTC (runner T1; no `sorry` in `Weyl2`, D3 as written) |
| T2 (10) | `Basic`, `Bridge`: the bridge lemmas, `I_structure` (D1) | **done** 2026-12-11 23:56 UTC (runner T2; no `sorry` in `Basic`, `Bridge`; D1 as written; no statement false, no deviation; integration at `77b8de7`, build exit 0) |
| T3 (10) | `Local`, `Expand`: D4, the two expansions, `chi_sub10` (D2.1) | **done** 2026-12-11 23:59 UTC (runner T3; no `sorry` in `Local`, `Expand`; all 20 statements as stated; D4, D2.1 as written; no deviation; integration at `675d288`, build exit 0) |
| T4 (10) | `Transfer`, `Invert`, `Binom`: `transfer10` (D2.2), `inversion10` (D7), D8 | **done** 2026-12-12 00:08 UTC (runner T4; no `sorry` in `Transfer`, `Invert`, `Binom`; all 9 open statements as stated; D2.2, D7, D8 as written; no deviation; integration at `61f56f9`, build exit 0) |
| T5 (10) | `Compare`: `shells_abs`, `mid_bound10`, `level_mass10`, `big_sum10` (D5, D6) | **done** 2026-12-11 23:49 UTC (runner T5; no `sorry` in `Compare`, from the unproved `Local`/`Expand`/`Transfer` statements as stated; D5, D6 as written; no interface defect) |
| T6 (10) | `Params`, `Main`: `hyp10`, `eadd10`, `card_cong_lower`, `qmod_lower` | **done** 2026-12-12 00:11 UTC (runner T6; all 10 as stated, no deviation; package has no `sorry`; integration at `ce2c67e`, build exit 0; `#print axioms Conj10.conj10_holds`: `propext`, `Classical.choice`, `Quot.sound`; package `README.md` written) |
| A (10) | audit of `conj10` (clean rebuild, axioms, his statement byte-identical, no shadowing, README) | |
| S0-6 | skeleton of `conj6` from `scratch-6`: 13 modules + `Check.lean`, every statement of BLUEPRINT-6 §5, `conj6_holds` against his statement (BLUEPRINT-6 §6 row S0) | **done 2026-12-12 00:19 UTC** (runner S0-6, commit `15a25c3`; build green; 21 defs, 23 proved, 43 `sorry`; J2/J3/J4 of the check built in; `conj6/NOTES.md`) |
| S1 (6) | `ExpSum` (D2; casts, `invTop` instantiation, class splitting) | **done** 2026-12-12 00:32 UTC (runner S1; no `sorry` in `ExpSum`; all 5 open statements as stated, D2 as written with the stated constants; four internal helpers, no deviation; integration at `3bb191f`, build exit 0, 29 `sorry` left in other modules) |
| S2 (6) | `Fourier` (D3) | **done** 2026-12-12 00:31 UTC (runner S2; no `sorry` in `Fourier`; all 9 open statements as stated, D3 as written; four internal helpers, no deviation in meaning; integration at `c6195be`, build exit 0, 34 `sorry` left in other modules) |
| S3 (6) | `Phase` (D4.1–D4.4; `es_res`, the longest proof) | |
| S4 (6) | `LinCong`, `Digits`, `Greedy` (D4.6, D4.10) | |
| S5 (6) | `Resonance`, `Equi` (D4.5–D4.9) | |
| S6 (6) | `Lead`, `Bonferroni`, `Params` (D1, PROOF §7.3–7.5) | |
| S7 (6) | `Main`, `Check`, the package README | |
| A6 | audit of `conj6` (clean rebuild, axioms, his statement byte-identical, no shadowing, README) | |

## Log (newest first)

- 2026-12-12 00:33 UTC: **S1 of `conj6` complete: `es_chain` is proved with the designed constants** (2^68·δ⁻¹^22 for Q, 2^80·δ⁻¹^26 for the size condition; checked in the integration repository at `3bb191f`: `ExpSum` and `Fourier` have no `sorry`; D2 as written, same stages and order of quantifiers). 29 statements open: `Bonferroni` 2, `Digits` 4, `Equi` 1, `Greedy` 2, `Lead` 1, `LinCong` 4, `Main` 3, `Params` 2, `Phase` 5, `Resonance` 5. Runner S3 (`Phase`: `es_res`) started beside S4.
- 2026-12-12 00:32 UTC, runner S1: `conj6` `ExpSum` done (`sum_classes`, `exists_class`, `es_stage2`, `es_stage3`, `es_chain` proved as stated; helpers `mem_class`, `phase_quad`, `stage2_arith`, `phase_lin`); handed in at `3bb191f`, full build exit 0 (29 `sorry`, none in `ExpSum`); axioms of `es_chain`: `propext`, `Classical.choice`, `Quot.sound`; mirror synced.
- 2026-12-12 00:32 UTC: **S2 of `conj6` complete** (checked in the integration repository at `c6195be`: `Fourier` has no `sorry`; all nine statements as stated; D3, the exact Fourier expansion of digit events, went through as written). 34 statements open. Runner S4 (`Digits`, `LinCong`, `Greedy`) started beside S1 (`ExpSum`); S3 (`Phase`) follows S1.
- 2026-12-12 00:31 UTC, runner S2: `conj6` `Fourier` done (F1–F8 proved as stated; helpers `ee_fsum`, `digit_mod_pow`, `filter_digit_eq`, `dcoef_eq`); handed in at `c6195be`, full build exit 0 (34 `sorry`, none in `Fourier`); axioms of the nine: `propext`, `Classical.choice`, `Quot.sound`; mirror synced.

- 2026-12-12 00:23 UTC: **`conj10` IS DONE AND AUDITED.** Audit A10 (a fresh Opus agent; `conj10/AUDIT.md`, evidence in `conj10/audit/`): rebuild from the mirrors in its own root with his repository fetched fresh by Lake at the pinned revision, exit 0, no Mathlib file compiled, no `sorry` warning; Lake's copy of his `conjectures/lean/` identical byte for byte to an independent clone at `7eb2feab`; upstream HEAD `8849265`: `Statements.lean` and `Basic.lean` unchanged since; `#check`: `Conj10.conj10_holds : Niceness.conj10`, the stored type is literally his constant; axioms `propext`, `Classical.choice`, `Quot.sound`; nothing declared in his namespace (all 227 `Niceness.*` constants come from his modules), no `open Niceness`; his statement read literally agrees with his prose; the theorem has content (|A_b| ≥ b/2); toy checks at b = 8 inside Lean. Items 1–4 of the definition of done met. `DAN12/FOR-DAN.md`, the Claude doc, `PUBLIC/README.md`, `DECISIONS.md` updated; `LEAN610` added to the public repository's sources; published; the user told. Runner S2 (`Fourier`) started beside S1 (`ExpSum`) on `conj6`.
- 2026-12-12 00:21 UTC: **S0 of `conj6` checked by me** on eventeo (integration repository at `15a25c3`: 13 modules, 43 statements open, no forbidden construct, nothing in his namespace; `conj6_holds : Niceness.conj6` in `Main` from the proved bridge `conj6_of_T6` and `T6_holds`, which is the `sorry` of the last leg). The three items of the independent check are in: J2 and J3 as proved one-line lemmas beside `es_res`, λ ≤ L − 1 as the first conjunct of `good_spec`, the prefix condition and injectivity as designed. **To watch at the last leg and in the audit:** `good_spec`, `root_spec`, `count_ge` in `Main` are the skeleton runner's own statements (the design does not state them). Runner S1 (`ExpSum`, the riskiest module of this package) started; S2 (`Fourier`) starts when the audit of `conj10` has finished building.
- 2026-12-12 00:20 UTC, runner S0-6: **skeleton of `conj6` done** (`eventeo:~/research/leanc/conj6`, commit `15a25c3`; mirror `LEAN610/conj6/`): 13 modules + `Check.lean`, every §5 statement of BLUEPRINT-6 present and textually identical to the design, `conj6_holds : Niceness.conj6` in `Main` from the proved bridge and `T6_holds` (`sorry`); full build exit 0, 43 `sorry`, no Mathlib file compiled; 21 defs, 23 proved, 43 `sorry`. Check findings J2/J3 as proved one-line lemmas `es_res_J2`, `es_res_J3` beside `es_res` (statement unchanged), J4 (`lam b ≤ LL b - 1`) in `good_spec`; prefix condition and injectivity as designed. `good_spec`, `root_spec`, `count_ge` were not stated by the design: stated by S0 (NOTES "Deviations", "For the director"). Clones `t6-<milestone>`; `t6-test` builds.
- 2026-12-12 00:12 UTC: **T6 complete: `conj10` has no `sorry`, and `Conj10.conj10_holds : Niceness.conj10` is proved** (checked by me on eventeo at `ce2c67e`: 0 `sorry` tokens in 11 modules, 2,671 lines; no forbidden construct, nothing in his namespace, no `open Niceness`; the only `set_option` is the unused-variable linter; his package at `7eb2feab…` with a clean status; `lake env lean Check.lean`: `[propext, Classical.choice, Quot.sound]` for `conj10_holds` and for 24 of the 25 other statements, `[propext, Quot.sound]` for `lens_arith`; log `logs/check-director.log` there). Every statement of the skeleton was proved as stated by every runner; the package README is written. (The line before this one was already out of date when written: T6 had handed in `Params` minutes earlier.) **Audit A10 commissioned** from a fresh Opus agent: a rebuild from the mirrors in its own root with his repository fetched fresh at the pinned revision and compared byte for byte with an independent clone; shadowing; what his statement says literally and whether the theorem has content. S0 of `conj6` is running.
- 2026-12-12 00:11 UTC, T6: **`Params`, `Main` complete; `conj10` has no `sorry`** (handed in at `ce2c67e`, full build exit 0, 0 `sorry` warnings); `lake env lean Check.lean`: `Conj10.conj10_holds` depends on `[propext, Classical.choice, Quot.sound]`, as do all main intermediate theorems; package `README.md` written. Remains: the audit.
- 2026-12-12 00:09 UTC: **T4 complete** (checked in the integration repository at `61f56f9`: `Transfer`, `Invert`, `Binom` have no `sorry`; all nine statements as stated; D2.2, D7, D8 as written). `conj10` has ten statements open, all with T6 (`Params` 8, `Main` 2). **Runner S0 of `conj6` started** (skeleton from the design, with the three items of the independent check built into the statements).
- 2026-12-12 00:08 UTC, T4: **`Transfer`, `Invert`, `Binom` complete** (9 statements + helpers `inArc_mono`, `sum_shift_coeff`, `choose_ratio_aux`, `central_ge`); handed in at `61f56f9`, full build exit 0; `sorry` left only in `Params` (8) and `Main` (2); `#print axioms` of `transfer10`, `inversion10`, `choose_near_central`, `compare10`: the three standard axioms.
- 2026-12-12 00:03 UTC: **the independent check of the `conj6` design is back: the four departures are sound** (`BLUEPRINT-6-CHECK.md`, experiments in `check6/`): no error; T6 with B = 2^100 and θ = 633/1000 follows from §4 as written. Four steps state an inequality without its one-line reason (supplied in the report: J1 the length table needs r ≥ 5 and r ≥ 8, true for every b ≥ 14; J2 2T − κ − 1 ≥ s from T ≥ s + λ + κ; J3 the case μ < 2s + λ needs μ − s ≥ λ + 1; J4 `Res_congr` needs λ ≤ L − 1). Slips without consequence (an exponent 759 for 758; an unused hypothesis b ≥ 16; B could be 2^80). Exact experiments that could have failed and did not: the lengths for every b ≤ 6000; 776 greedy completions including b divisible by 2, 3, 5, 6, 30; the Fourier facts exhaustively for b ≤ 12; the resonance statements on 548,010 frequency vectors (which also showed that the injectivity hypothesis is needed); the final bound on 128 bases from 2^100 to 2^1000. **For the formalisers:** §4 can be relied on; add J2 and J3 inside `es_res`, add λ ≤ L − 1 to `good_spec`, keep the prefix condition and the injectivity hypothesis. The skeleton of `conj6` starts when one of the two builders on `conj10` (T4, T6) hands back.
- 2026-12-12 00:00 UTC: **T3 complete** (checked in the integration repository: `Local` and `Expand` have no `sorry`; all 20 statements as stated; D4 and D2.1 as written), so `Compare` now stands on proved lemmas. Open: `Transfer` 3, `Invert` 4, `Binom` 2 (T4, running), `Params` 8, `Main` 2. Runner T6 (`Params`, `Main`, then the axioms check and the package README) started: the last proving leg of `conj10`. The hand-in command in `BRIEF-T.md` now carries a git identity and `--no-rebase` (two runners met a failed pull after branches diverged).
- 2026-12-11 23:59 UTC, runner T3: `Local` (13) and `Expand` (7) proved as stated, handed in at `675d288`; full `lake build` exit 0, 19 `sorry` warnings left (`Transfer` 3, `Invert` 4, `Binom` 2, `Params` 8, `Main` 2), none in `Local`/`Expand`. D4 and D2.1 as written; `chi_sub10` axioms standard.
- 2026-12-11 23:57 UTC: **T2 complete: the bridge to his definitions is proved** (checked in the integration repository: `Basic` and `Bridge` have no `sorry`; nothing in his namespace, no `open Niceness`; his `mem_lengthRoots` and `len_eq_log` used by import). All 16 statements as stated, none false; D1 (I_b through sixth powers) as written. `Local` is handed in by T3, which continues on `Expand`. Open: `Expand` 7, `Transfer` 3, `Invert` 4, `Binom` 2, `Params` 8, `Main` 2. Runner T4 (`Transfer`, `Invert`, `Binom`) started.
- 2026-12-11 23:57 UTC, runner T2: `Basic` (3) and `Bridge` (13) proved as stated, handed in at `77b8de7` (merged with T3's `Local`); full `lake build` exit 0, 26 `sorry` warnings left, none in `Basic`/`Bridge`. D1 went through as written (helper `I_structure_aux` over abstract w₂, w₃); his `Niceness.mem_lengthRoots` and `Niceness.len_eq_log` used by import; nothing of his worked around. New helpers: `lowcE_le`, `bpow_max_le_iff`, `lt_bpow_min_iff`, `I_structure_aux`.
- 2026-12-11 23:53 UTC: **the design for `conj6` is in** (`BLUEPRINT-6.md`; I read its verdict). The bridge is already proved in Lean. The theorem to prove (T6): B = 2^100, θ = 633/1000, every b ≥ B with b mod 5 ≠ 1. **It is a different proof from the written one in its equidistribution half:** exponential sums with rational coefficients from `WeylTop.invTop` (no divisor bound, which is what made the written B about 2^16000); an exact finite Fourier expansion of digit events (no Fejér kernel, no window ladder); a free prefix of O(log b) digits chosen by averaging, with resonances as congruences on the prefix (no finite list, no tree count). The method gives 0.6386·b − O(log b). Estimated 3,400 lines in 14 modules, six to seven legs. **Because these four departures were designed and proved on paper in one sitting and read by no one, an independent checker (Opus, reading and exact toy experiments, no Lean) is on §4 now** (`BLUEPRINT-6-CHECK.md`); the skeleton for `conj6` starts when a builder is free (T3 and T2 of `conj10` are building), the proving legs only after the check. If it stands, the result itself improves: the existence form of conjecture 6 from 2^100 on instead of about 2^16000.
- 2026-12-11 23:50 UTC: **T5 complete: `Compare` is proved** (checked in the integration repository at `97aa5db`: no `sorry` in `Compare` or `Weyl2`; 1,711 lines; 55 statements open: `Basic` 3, `Binom` 2, `Bridge` 13, `Expand` 7, `Invert` 4, `Local` 13, `Main` 2, `Params` 8, `Transfer` 3). No statement changed, no interface defect: every imported statement had exactly the hypotheses the comparison needs; D5 and D6 as written. Both legs without precedent are done. Runner T2 (`Basic`, `Bridge`: the bridge to his definitions) started beside T3.
- 2026-12-11 23:49 UTC, runner T5: `Compare` complete (13 statements proved + helpers `range_split'`, `disj_split'`), handed in at `97aa5db` (merge with T1's work); full `lake build` exit 0, 55 `sorry` warnings left, none in `Compare`/`Weyl2`. No interface defect found in the imported statements of `Local`, `Expand`, `Transfer`.
- 2026-12-11 23:48 UTC: **T1 complete: the two-coefficient inverse theorem `invTwo : InvTwo 257 84 707 232` is proved** (checked in the integration repository at `7500d2a`: `Weyl2` has no `sorry`; 68 statements open; the step without precedent, `strip_cubic`, took about 110 lines and went as the design wrote it). Runner T3 (`Local`, `Expand`) started beside T5 (`Compare`). The design for `conj6` has appeared as a file (`BLUEPRINT-6.md`); its designer has not handed back yet.
- 2026-12-11 23:47 UTC, runner T1: `Weyl2` complete (`invTwo : InvTwo 257 84 707 232` and the six open helpers proved, D3 as written, 2π form of `strip_cubic`); handed in at `7500d2a`, integration `lake build` exit 0 with 68 `sorry` left (none in `Weyl2`); mirrored.
- 2026-12-11 23:37 UTC: **S0 of `conj10` checked by me** on eventeo (integration repository at `f2a8ee0`: 11 modules, 1,053 lines, 76 statements open, no forbidden construct, nothing in his namespace, his package at `7eb2feab…`; `conj10_holds : Niceness.conj10` is in `Main`, derived from `main10` and the bridge lemmas with c = 1/8, B = 2^80000). Round 1 started, the two legs with the least precedent: runner T1 (`Weyl2`: the two-coefficient inverse theorem) and runner T5 (`Compare`), both Opus, in clones `t10-t1`, `t10-t5`. The designer for `conj6` is still at work.
- 2026-12-11 23:36 UTC (runner S0): **skeleton of `conj10` done.** `eventeo:~/research/leanc/conj10/` (local git, commit `f2a8ee0`) from `scratch-10` (untouched): linked `.lake/packages` + copied clone of his repository at `7eb2feab`; nothing downloaded, no Mathlib file compiled. 11 modules + `Check.lean`; every statement of BLUEPRINT-10 §1.3/§6 present and textually identical to the blueprint; 16 proved, 76 `sorry`; `conj10_holds : Niceness.conj10` proved from `main10` and the bridge lemmas. `lake build` exits 0; a runner clone (`t10-test`) builds. Mirror and statement table: `conj10/NOTES.md`.

- 2026-12-11 23:26 UTC: **the design for `conj10` is in** (`BLUEPRINT-10.md`; I read its verdict, architecture, milestones and open choices). The bridge holds: the written theorem implies his statement through his definitions, with one trap handled (`lowHalfCount` counts digits without padding, so the digit lengths must be exact). The theorem to prove (`main10`): for b = 2ᵏ, k ≥ 80000, on an interval of n with fixed digit lengths w₂ + w₃ = b, at least 1/(8√b) of the n with (b − 1) | n² + n³ have exactly b/2 digits below b/2; `conj10` follows with c = 1/8, B = 2^80000. Reused: `invTop` at degrees 3 and 2, the core's inversion, arc mass, cell, b-smooth and threshold lemmas, every `phi` lemma in base b/2. New: the bridge (I_b by sixth powers), a two-coefficient inverse theorem deduced from `invTop` by a finite Fourier expansion and Abel summation, expansion and transfer for two powers, the comparison, a discrete inversion, two binomial inequalities (no Wallis). Estimated 3,700 lines in 11 modules, seven legs. **My decisions on its open choices:** import his `Lemmas.lean` for `mem_lengthRoots`; constants as designed; powers of two only (the remark that the proof would cover every even base with b mod 5 ≠ 1 goes to `IDEAS.md`); `invTwo` stays in this package. Brief for the formalisers: `BRIEF-T.md`. Runner S0 (skeleton of `conj10`) started; the designer for `conj6` is still at work.
- 2026-12-11 22:45 UTC: both designers of 21:15 died at about 21:44 from an authentication failure of the session ("this login reached its time limit"), before either wrote blueprint text; the session was back by 22:45 and the user said "Try again". What they left: the scratch packages `scratch-10` and `scratch-6` on eventeo, built, with draft definitions and a draft bridge; `blueprint10_check.py` (its run hit the 300 s limit). **Two new Fable designers started**, told to continue from those drafts and to write the blueprint files early and grow them, so that a cut-off loses less. eventeo was up with its hold file throughout.
- 2026-12-11 21:15 UTC: opened; eventeo woken, hold file `keep-up.lean610`; brief `BRIEF-BLUEPRINT.md`; two
  designers started (one per conjecture).
