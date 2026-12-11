# LEANC: Lean proofs of the digit-sum theorem (opened 2026-12-11 15:57 UTC)

**Authority (the user, 2026-12-11, verbatim in `DECIDED.md`):** "Please proceed with the three items you outlined:
Theorem A, followed by C with cruder numbers, then another package with C as-written. […] Work on this continually
until all three are complete. You may use a Fable subagent if you think it would be beneficial".

**The mathematics** is `DAN12/C10U/PROOF.md` (one self-contained written proof; Theorems A, B, C). Its section
numbers are used below.

## The three packages (Lean v4.36.0, Mathlib v4.36.0: the versions cached on eventeo)

| package | directory | main statements | depends on |
|---|---|---|---|
| **A** `WeylTop` | `LEANC/weyl-top/` | Theorem A (§0.2, §1): the exponents by the recursion, the inverse theorem for the top coefficient, the closed forms, the table for d ≤ 6, the four properties for d ≥ 2 | Mathlib |
| **C-crude** `DigitSumCrude` | `LEANC/digitsum-crude/` | a generic form of Theorems B and C with abstract constants and a list of hypotheses on them (library `DigitSumCore`), and Theorem C with constants chosen for ease (`LEANC/BLUEPRINT.md` says which) | Mathlib, A |
| **C-exact** `DigitSumExact` | `LEANC/digitsum-exact/` | Theorems B and C exactly as written (§0.3, §0.4), the thresholds and tables of §11 | Mathlib, A, C-crude's core |

The generic core is what makes the third package cheap: the written proof already isolates its numerical
inequalities (Lemma 7.4 and the computations of §8, §9.3, §10.2); the core proves the theorem from them as
hypotheses, the crude package discharges them with easy constants, the exact package with the written ones.
If the blueprint shows this split does not work, it says so and proposes another.

## Definition of done (each package)

1. A Lake package with the main statements above, stated as in the written proof (the crude package: as in the
   blueprint), on the pinned versions.
2. `lake build` from a clean checkout succeeds; no `sorry`, no `admit`, no new `axiom`, no `native_decide`, no
   `unsafe`, no `implemented_by`/`extern`; `#print axioms` of every main theorem shows only `propext`,
   `Classical.choice`, `Quot.sound`.
3. A fresh agent that did not write the proof rebuilds it from the mirrored sources on another checkout,
   confirms item 2 by its own commands, and audits the statements: does each Lean statement say what the written
   theorem says (quantifiers, ranges, the meaning of every defined term), with nothing weakened or vacuous?
4. A README in the package: how to build, the outline against the written proof, the constants, what differs
   from the written proof and why.
5. The sources are mirrored in the directory above (no build products), which the fork's public branch
   carries; `DAN12/FOR-DAN.md`, the Claude doc and `DECISIONS.md` say what is now proved in Lean; the public
   repository is rebuilt (`python3 PUBLIC/publish.py --push "…"`; README section "The public repository").

## How it runs

- **Where:** eventeo (`ssh -o BatchMode=yes claude@eventeo`; 15 GB, 6 slow cores; no sudo; only `/home/claude`);
  toolchain under `~/.elan`; work under `~/research/leanc/`; hold file `~/research/keep-up.leanc` while the
  program runs. Builds under `nice -n 10`. At most two formalisers build at the same time.
- **Relay:** a formaliser works until about two thirds of its context is used, updates the package's `NOTES.md`
  (every lemma's statement and status, Mathlib names and pitfalls, what to do next), the milestone table below
  and the mirror, and hands back. I verify the hand-back (the build's last lines, the count of `sorry`s, the
  axioms) myself, then start the next runner. A two-hourly task in this session restarts what has stopped.
- **Models:** Opus for formalisers; Fable for the blueprint and for a lemma that has stopped two runners.
- **Opportunities:** every brief asks the runner to note, without pursuing them, simplifications, sharper
  constants, generalisations and lemmas of general use that it sees; collected in `LEANC/IDEAS.md`.
- **Rules:** no pushes to any git remote from eventeo; no contact with any service other than the Lean and
  Mathlib download hosts and GitHub; nothing is offered to any outside project (that would be the user's
  decision); times from `date -u`.

## Milestones and state

| id | content | state |
|---|---|---|
| A0 | package, the exponents, every lemma of §1 stated with `sorry`, builds | done 16:09 UTC (A-1) |
| A1 | Lemmas 1.1–1.4 (Dirichlet from Mathlib, the Vinogradov-type lemma, van der Corput, differencing) | done 16:17 UTC (A-1) |
| A2 | the induction step, the small-M case, Theorem A | done 16:28 UTC (A-1) |
| A3 | Lemma 1.5: closed forms, table, the four properties; README; mirror | done 16:33 UTC (A-1): no `sorry`, clean build, axioms standard |
| A4 | independent rebuild and statement audit | **done 16:44 UTC**: items 1–4 met, every difference from the written statements classified equivalent (`weyl-top/AUDIT.md`; logs `weyl-top/audit/`). **Package A is done.** |
| B0 | `LEANC/BLUEPRINT.md`: the generic theorem, the crude constants, the module layout, every lemma's statement | **done 17:12 UTC** (20,200 words; `blueprint_check.py` 0 fails; definitions and main statements compiled in the scratch package) |
| C0 | `digitsum-crude`: every definition and statement of `DigitSumCore` and `DigitSumCrude` with `sorry`; builds | **done 17:27 UTC** (C0): 42 definitions, 111 statements (Core 96: 84 `sorry` + 12 proved; Crude 15 `sorry`), `lake build` exit 0, `Check.lean`; Mathlib moved from scratch, not downloaded; `digitsum-crude/NOTES.md` |
| C1 | `Core/Compare`, `Core/Generic` from the unproved statements they import (the riskiest) | **done 17:57 UTC** (C1): all 13 + 3 proved, no `sorry` in either module; `CoreHyp` and every imported statement held as stated (no deviation, no request); handed in (merge `24d6a67`), full `lake build` exit 0 |
| C2 | `Core/Arc`, `Core/Fourier`, `Core/Dist` | **done 18:09 UTC** (C2): all 15 open statements proved (Dist 7, Fourier 4, Arc 4), no `sorry` in the three modules; statements unchanged, no deviation, no request; D1's pieces and D3 went through (D3 by a shorter injection, constant 1); handed in (merge `4225508`), full `lake build` exit 0 |
| C3 | `Core/Uniform`, `Core/Model` | **done 18:14 UTC** (C3): all 7 + 5 open statements proved as stated, no `sorry` in either module; no deviation, no request; D1 went through as written; `Smooth` not needed by `Model` after all; handed in (merge `e6c2b18`), full `lake build` exit 0 |
| C4 | `Core/Phi`, `Core/Envelope` | **done 18:29 UTC** (C4): all 10 + 5 open statements proved as stated, no `sorry` in either module; no deviation, no request; D2 went through as written, D9 by a shorter route (no parity cases); handed in (C4 commits `40fb418`, `9523e85`; integration at `946b692`), full `lake build` exit 0 |
| C5 | `Core/Smooth`, `Core/Transfer`, `Core/Residue`, `Core/PolySize`, rest of `Core/Basic` | first half **done 18:29 UTC** (C5a): `Basic` 9, `Residue` 2, `PolySize` 5 proved as stated, no `sorry` in the three modules, no deviation, no request; D7 as written; handed in (merge `946b692`), full `lake build` exit 0. Second half **done 18:41 UTC** (C5b): `Smooth` 9, `Transfer` 1 proved as stated, no deviation, no request; D5 as written; integration `9111db9`, full `lake build` exit 0; `DigitSumCore` has no `sorry` |
| U1 | `Crude/Unimodal`, `Moments`, `MaxLip`, `Flat` | **done 17:56 UTC** (U1): 9 statements proved, no `sorry` in the four modules (946 lines with auxiliary lemmas), integration commit `666c25a`, full `lake build` exit 0; uses the still-`sorry` Core statements `U_zero U_support sum_U U_char U_conv sum_ee_div phi_neg phi_add_int phi_zero norm_phi_le_near norm_phi_le_inv` as they stand |
| C6 | `Crude/Params` | **done 18:49 UTC** (runner C6): all 4 proved as stated; `gE` moved to `DigitSumCore/Exponents.lean` |
| C7 | `Crude/Main`: `crude_C`; no `sorry`; axioms; README; mirror | **done 19:02 UTC** (runner C6): `crude_C` exactly the blueprint's statement; no `sorry` in the package; `Check.lean` three standard axioms; `digitsum-crude/README.md`; integration `01ff141` |
| C8 | `crude_C_tendsto` | **done 19:00 UTC** (runner C6): proved as C0 stated it |
| C9 | independent rebuild and statement audit of the crude package | running since 19:05 UTC |
| X0 | `digitsum-exact`: `Defs` and every statement with `sorry` | **done 18:56 UTC** (X0): 17 definitions, 67 statements (63 `sorry`, 4 one-line/`decide`), all §2.10 definitions and Appendix-B statements verbatim; `lake build` exit 0 under the lock; `Check.lean` (29 statements); Mathlib linked, not downloaded (manifest = crude's + two path entries); clause-by-clause comparison of `theoremB_*`, `theoremC` with PROOF §0.3–0.4 in `digitsum-exact/NOTES.md`: all equivalent; local git `cd6a8e5` |
| X1 | `LLT.Kernel`, `LLT.Integrals`, `LLT.Main` (Lemma 8.1; the riskiest of this package) | |
| X2 | `Threshold`, `Lambda`, `Params`, `Eadd` | |
| X3 | `Edge`, `TheoremB` | |
| X4 | `Range`, `TheoremC` | |
| X5 | `Numbers` (§11) | |
| X6 | no `sorry`; axioms; README; mirror; independent rebuild and statement audit | |

## Log (newest first)

- 2026-12-11 19:05 UTC: **C6, C7, C8 complete: the crude package has no `sorry`** (checked by me on eventeo at `01ff141`: 0 `sorry` tokens in 21 modules, 5,202 lines, no forbidden construct; `lake env lean Check.lean` prints `[propext, Classical.choice, Quot.sound]` for `compare`, `inversion`, `core_main`, `core_B`, `core_rel`, `crude_coreHyp`, `crude_Eadd`, `U_flat`, `crude_C`, `crude_C_tendsto`; I read `crude_C` against the blueprint's §5.1: the two thresholds, the polynomial's hypotheses, m ≥ (dH)², both intervals, D = `Dcr`, w ≥ 10¹²D², the window as 25(2s − w(b − 1))² ≤ b²w, the error 4·10⁵·D/√w; Theorem A enters by import, not as a hypothesis). `gE` moved to `DigitSumCore/Exponents.lean`. **C9 (independent rebuild and statement audit) commissioned** from a fresh Opus agent, from the mirrors of both packages in its own root. X1 continues.
- 2026-12-11 19:02 UTC (runner C6): **C6, C7, C8 complete: the crude package has no `sorry`.** Statements of `crude_coreHyp` (hypothesis list checked: fits), `crude_Eadd`, `crude_C`, `crude_C_tendsto` unchanged; `gE` in `DigitSumCore/Exponents.lean`; integration `01ff141`, full `lake build` exit 0, no `sorry` warning; `lake env lean Check.lean`: `[propext, Classical.choice, Quot.sound]` for all ten. README written. No deviation, no request.
- 2026-12-11 18:57 UTC: **X0 complete** (checked on eventeo: `digitsum-exact` at `cd6a8e5`, 13 modules, 63 open proofs, no forbidden construct, no definition by `sorry`; I read the compiled `theoremC` against §0.4: m ≥ (d·height)², both intervals of n, w the digit length of P(m), A = max(1, log_b w), the window, the two cases, the error with D of `params d b a′ 1 A`). Its runner's clause-by-clause comparison found every clause of Theorems B and C equivalent to the written text. My decisions on its items are at the end of `digitsum-exact/NOTES.md`. C6 has handed in `Params` (crude package: `Main` 2 open). Runner X1 (the local limit theorem: `LLT/Kernel, Integrals, Main`) started.
- 2026-12-11 18:56 UTC (runner X0): **X0 complete**: `~/research/leanc/digitsum-exact/` (local git `cd6a8e5`, mirrored to `digitsum-exact/`), 13 modules, every definition of §2.10 and every statement of §3.16 (plus `theoremC_gaussian`, `height_spec`, `params_D_primePow`, `last_term_le`), `lake build` exit 0, 63 `sorry`; `gE` from the core's new `Exponents`; `LLT.Kernel` imports `Defs` (graph deviation); final statements compared clause by clause with PROOF §0.3–0.4: no weakening; items for the director in `digitsum-exact/NOTES.md`.
- 2026-12-11 18:42 UTC: **C5b complete: the generic core `DigitSumCore` has no `sorry`** (checked in the integration repository at `9111db9`: `grep -rn sorry DigitSumCore/` gives 0; 14 modules; every statement proved as the skeleton stated it, D5 as written). Open in the crude package: `Params` 4 and `Main` 2 (runner C6, asked by message to hand in the move of `gE` into the core first). Runner X0 (skeleton of `digitsum-exact`, with a clause-by-clause comparison of its final statements against the written §0.3, §0.4) started; it builds under the lock while the crude package is still being handed in.
- 2026-12-11 18:41 UTC (runner C5b): **C5 complete**: `Core/Smooth` (9) and `Core/Transfer` (1) proved as stated, no deviation, no request; D5 as written; integration `9111db9`, full `lake build` exit 0; `grep -rn sorry DigitSumCore/ | wc -l` = 0. Left in the package: `Params` 4, `Main` 2 (C6/C7/C8).
- 2026-12-11 18:30 UTC: **C4 and C5a complete** (checked against the integration repository at `946b692`: `Phi`, `Envelope`, `Basic`, `Residue`, `PolySize` have no `sorry`; 4,168 lines in the package; 16 open proofs left: `Smooth` 9, `Transfer` 1, `Params` 4, `Main` 2). No deviation, no request; D2 and D7 as written, D9 by a shorter route. Two full builds in the integration repository collided (a missing `.olean`; the rebuild passed): `BRIEF-C.md` now puts the hand-in under a lock file. Started: runner C5b (`Core/Smooth, Transfer`) and runner C6 (`Crude/Params`, the move of `gE` into the core, then `Crude/Main` = C7 and C8 if it has room).
- 2026-12-11 18:29 UTC (runner C5a): **C5 first half complete**: `Core/Basic` (9), `Residue` (2), `PolySize` (5) proved as stated, no deviation, no request; D7 as written; integration `946b692`, `lake build` exit 0, `sorry` left only in `Smooth` 9, `Transfer` 1, `Params` 4, `Main` 2. `gE` not needed by these modules.
- 2026-12-11 18:29 UTC (runner C4): **C4 complete**: `Phi` (10) and `Envelope` (5) proved as stated, no deviation, no request; full `lake build` of the integration repository at `946b692` exit 0. Two of my full builds failed only because another runner was building in the integration repository at the same moment (missing `.olean`); reruns clean.

- 2026-12-11 18:15 UTC: **C3 complete** (checked against the integration repository at `e6c2b18`: `Uniform` and `Model` have no `sorry`; 47 open proofs left, in `Basic` 9, `Envelope` 5, `Phi` 10, `PolySize` 5, `Residue` 2, `Smooth` 9, `Transfer` 1, `Params` 4, `Main` 2). No deviation, no request; the model's expansion needs nothing of `Smooth` but the definition `xJ`. C5 split in two: runner C5a (`Core/Basic, Residue, PolySize`) started beside C4; C5b (`Smooth, Transfer`) follows.
- 2026-12-11 18:15 UTC (runner C3): **C3 complete**: `Uniform` (7) and `Model` (5) proved as stated, no deviation, no request; D1 (finite Fourier inversion) as written; integration `e6c2b18`, `lake build` exit 0, 47 `sorry` warnings left elsewhere.
- 2026-12-11 18:10 UTC: **C2 complete** (checked against the integration repository at `4225508`: `Dist`, `Fourier`, `Arc` have no `sorry`; 52 open proofs left: `Basic` 9, `Envelope` 5, `Model` 5, `Phi` 10, `PolySize` 5, `Residue` 2, `Smooth` 9, `Transfer` 1, `Params` 4, `Main` 2, counting `sorry` tokens). No deviation, no request; the arc lemma went through by a shorter route with constant 1 (statement unchanged; `IDEAS.md`). `Uniform` is handed in by C3, which continues on `Model`. Runner C4 (`Core/Phi, Envelope`) started.
- 2026-12-11 18:09 UTC: **C2 complete** (runner C2): `Core/Dist`, `Core/Fourier`, `Core/Arc` free of `sorry`, statements as compiled by C0; integration `4225508`, full `lake build` exit 0, 52 `sorry` warnings left in the package (none in C2's modules). `digitProd_transform` uses `sum_digit_mul_pow` (Basic, C5) as stated.
- 2026-12-11 17:58 UTC: **C1 complete** (hand-back checked against the integration repository: `Compare` and `Generic` have no `sorry`; 74 open proofs left in the package). The riskiest milestone held: `CoreHyp` and every imported statement were sufficient as stated, no deviation, no request; one slip in the blueprint's list of Mathlib names. Runner C3 (`Core/Uniform, Model`) started beside C2. Left after these: C4 (`Phi, Envelope`), C5 (`Smooth, Transfer, Residue, PolySize, Basic`), C6 (`Params`), C7 (`Main`), C8, C9.
- 2026-12-11 17:58 UTC: **U1 complete** (hand-back checked by me: the four modules `Crude/Unimodal, Moments, MaxLip, Flat` have no `sorry`, 946 lines, no forbidden construct; the elementary route D6 went through as written; no deviation, no request). The integration repository is at `24d6a67` and already holds C1's commits with `Compare` and `Generic` free of `sorry` (its runner has not handed back yet). Runner C2 (`Core/Dist, Fourier, Arc`) started in its own clone.
- 2026-12-11 17:57 UTC: runner C1: `Compare` (13) and `Generic` (3) proved against the `sorry` statements of the modules they import; no interface defect: `CoreHyp` and all imported statements were used exactly as stated; private helpers for the edge/middle split, the reflected envelope weights, D4 without `Nat.find`, and the block lemma of "no J*". Integration repository at merge `24d6a67` (with U1), full build exit 0; mirrored.
- 2026-12-11 17:57 UTC: runner U1: milestone U1 complete (`U_symm U_unimodal U_tv U_var U_fourth U_lower U_le U_lip U_flat`, D6 formalised as written, no deviation, no request); handed in four times, last integration commit `666c25a`, full build exit 0; mirrored.
- 2026-12-11 17:29 UTC: C0's hand-back checked by me on eventeo (commit `ba76b9d`, 99 `sorry`s in 20 modules, 1,051 lines, no forbidden construct, no definition by `sorry`); my decisions on its four items are at the end of `digitsum-crude/NOTES.md`. **Parallel work set up:** the package directory is now an integration repository and every runner works in its own clone with the Mathlib directory linked, not copied (tested: 45 s for a module with its imports, 43 MB a clone); `BRIEF-C.md` has the commands. Started: runner C1 (`Core/Compare`, `Core/Generic`: the riskiest) and runner U1 (the crude package's four modules on sums of uniform digits), both Opus.
- 2026-12-11 17:27 UTC: runner C0: `digitsum-crude` skeleton builds on eventeo (local git `ba76b9d`, mirrored to `digitsum-crude/`); every definition of §2.2–§2.9 and every statement of §3.1–§3.15 in its module, proofs `sorry` except 12 copied from scratch or one-line; five internal statements needed an added hypothesis (`0 < b`, the range clause) and `Model` imports `Smooth`; `gE` placed in `Crude.Params` (the exact package will need it too). 33 GB free on eventeo.
- 2026-12-11 17:13 UTC: **blueprint received and read by me** (§0, §1.1, §1.3, §5.1, §7, §8; the lemma-by-lemma part is for the runners and is checked by Lean itself). The generic core stands: `core_main` under a structure `CoreHyp` of inequalities between naturals, Theorem A as the hypothesis `InvTop d a e c f` (package A's own Prop: names verified in the finished package), the law of the uniform sum entering through two bounds. **My decisions on its open choices:** O1 the crude package keeps its own elementary window |s − w(b − 1)/2| ≤ b√w/10 and does not wait for the local limit theorem (a wide-window corollary can be added after X1); O2 Theorem A as a hypothesis of the core; O3 `x0` by `sInf` with its characterising lemma; O4 decided at X5 (the written §11 is the target; what `norm_num` cannot do in reasonable time is listed, not dropped silently); O5 the designer's form of the limit statement, to be audited against the written sentence; O6 constant 2 in the arc lemma. Crude Theorem C as designed: b ≥ 2^max(2g(2⌈log₂ g⌉ + 3), 2a + c + 4) (2^220, 2^1380, 2^8284 for d = 2, 3, 4), D = 2g(⌊log₂ b⌋ + 2)(a′ + A + 5), w ≥ 10¹²D², error 4·10⁵·D/√w. Relay brief for both packages: `BRIEF-C.md`. Runner C0 (skeleton) started; nobody else builds until C0 does.
- 2026-12-11 16:48 UTC: **package A done** (the audit report was written at 16:44 by the file's time; its own header says 16:50, which the clock had not reached). The auditor (a fresh Opus agent, 10 minutes) rebuilt the mirror in its own checkout (exit 0, no Mathlib file compiled, no `sorry` warning), found no forbidden construct, printed the three standard axioms for the five main statements, proved that `expo` equals the written recursion for every d ≥ 1 (truncated subtraction, ceiling division, `Nat.clog`), compared each statement clause by clause (all equivalent), and gave an instance with content at d = 2 (γ₂ = 1/4, M = 4000, δ = 0.7: the theorem forces 4 | Q; I re-derived it by hand). Not in the package, as its README says: the side remarks of Lemma 1.5. `DAN12/FOR-DAN.md` and the Claude doc (rev 51) say Theorem A is in Lean; `DECISIONS.md` updated. Disk on eventeo: each checkout carries 7.4 GB of Mathlib; I removed the `.lake` of this audit's checkout and of the finished LEAN7 director check (sources kept): 33 GB free.
- 2026-12-11 16:35 UTC: hand-back of A-1 verified by me on eventeo (nine commits, 986 lines with `Check.lean`; no forbidden word; `lake env lean Check.lean` prints the three standard axioms for the five main statements; the statement of `top_coefficient_inverse` is the brief's, with `expA…expF` for the exponents; the table is proved by `decide`). 33 minutes of one Opus agent against my estimate of one to two days. A4 (independent rebuild and statement audit, `BRIEF-AUDIT.md`) commissioned from a fresh Opus agent.
- 2026-12-11 16:34 UTC: runner A-1: package A complete (A0–A3), 974 lines in five modules, no `sorry`, clean `lake build`, `#print axioms` = propext/Classical.choice/Quot.sound for Theorem A and Lemma 1.5; mirrored to `weyl-top/`; A4 open.
- 2026-12-11 16:10 UTC: formaliser A-1 (Opus) and the blueprint designer (Fable) running since 16:03; at 16:09 package A's skeleton was five files, 362 lines. Brief for the independent rebuild and statement audit written ahead (`BRIEF-AUDIT.md`). The daily routine's prompt carries the program.
- 2026-12-11 15:57 UTC: opened; brief for A (`BRIEF-A.md`), brief for the blueprint (`BRIEF-BLUEPRINT.md`).
