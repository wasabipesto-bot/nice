ACCEPTED WITH RESERVATIONS (CONDITIONAL THEOREMS): `Niceness.Audit.Corollaries.every_large_base_F2` AND `many_nice_F2`, WITH THE HELPERS NAMED BELOW, COMPILE AS TWO NEW LEAF MODULES `Fam.Common`, `Fam.TwoEll` ON THE AUDITED FRESH BUILD OF 984c6ba (TREE ecea8c00) WITH LEAN 4.36.0 (EXIT 0, NO SORRY, NO EXISTING MODULE CHANGED); AXIOMS [propext, Classical.choice, Quot.sound]; SECOND KERNEL (nanoda): "Checked 60058 declarations with no errors". THEY SAY: IF `CommonField F2` AND `Low.LowTransferBound F2` HOLD, THEN EVERY LARGE b = 2ℓ (ℓ AN ODD PRIME, ℓ % 5 ≠ 3) HAS A NICE NUMBER, AND niceList b HAS AT LEAST 11/25 OF mainTerm b ENTRIES. THE FIRST HYPOTHESIS IS, QUANTIFIER FOR QUANTIFIER, THE FIELD CF OF THE PAPER; THE SECOND IS IMPLIED BY THEOREM N8 AS STATED (WITH B₀ = 2^8192). NEITHER ASKS MORE THAN THE PAPER PROVES. NO FINDING OF THE FIRST RANK. THE TWO HYPOTHESES ARE NOT PROVED IN LEAN; THE THRESHOLD IS NOT A NUMBER

# E2L audit: the Lean theorem "at b = 2ℓ, two named hypotheses imply a nice number in every large base"

Written 2027-01-01 by one agent of this program, working alone; it took no part in the work audited or in any earlier
audit. Labels as in `Z12/AUDIT-LEAN.md`: **[verified]** = checked by me, with how; **[read]** = read only;
**[observed]** = seen in somebody else's record; **[claim]** = the builder's claim, unchecked; **[judgement]**.
Evidence: `Z12/audit-e2l/` (my check files, scripts, outputs; `eventeo-logs/`); on the build machine
`~/research/nice1-e2l-audit/` and `~/research/nice1-e2l-audit-cmp/`. Clock times from `date -u`. Every check file and
script is my own. I wrote `AuditE2L.lean` and had its output before I opened the builder's check file and output
(`Z12/e2l/`). I read the builder's short log first, as a list of claims.

## State

- **State (2027-01-01T09:36:20Z): the audit is finished.** Nothing of mine runs on either machine. The hold file was
  removed and the idle-off script ran at 09:36:01Z; it answered "eventeo powering off". Deletable:
  `~/research/nice1-e2l-audit/` (8 MB), `~/research/nice1-e2l-audit-cmp/` (496 MB, the export).

## The theorems in words (from the printed statements, §B)

A nice number in base b is an n whose square and cube in base b, written one after the other, use each digit 0..b−1
exactly once. F2 is the set of b = 2ℓ with ℓ an odd prime, ℓ ≢ 3 (mod 5), b ≥ 8.
- `every_large_base_F2`: if (H1) `CommonField F2` and (H2) `LowTransferBound F2` hold, there is a B such that every
  b ∈ F2 with b ≥ B has a nice number.
- `many_nice_F2`: under the same assumptions there is a B such that for every b ∈ F2 with b ≥ B the number of nice n in
  the search range is at least (11/25)·|A_b|·(b−1)·b!/b^b.

## Reservations

1. **Conditional.** Both targets take the two hypotheses as arguments. Neither is proved in Lean. That they hold at F2
   is the paper's claim, (H1) via Theorem 20′ and (H2) via Theorem N8, both on paper and refereed by AI referees only.
   A formal check cannot show that they are true, or that they are consistent. If either is false, the targets hold
   vacuously.
2. **Where the paper carries weight inside (H1).** The Lean Prop is exactly the paper's field CF (§B). That Theorem 20′
   gives CF rests on the paper identifying the compiled `functional p b` with A1's D(F) (Prop. 2.1(f); referee §2.2).
   That is a reading of definitions on paper, not a formal check.
3. **No threshold is a number.** B is existential. Inside the proof it comes from the N of (H1), the B₀ of (H2), the
   existential η₀ of `mixing_exponential`, and `max … (2^120000) …` in `exteriorSite_h1` [read].
4. **Existence only.** No n is constructed or bounded. Nothing follows at a base one can compute with.
5. **Machine only.** The proofs were checked by Lean and by nanoda and read by nobody. The sources are not published.

## A. The base and the compile **[verified]** (`setup.txt`, `lean-e2l.sh`, `eventeo-logs/compile-and-census.log`)

- **Base.** Tree at HEAD `984c6ba360c2…`, tree `ecea8c00d4639acf009d154a65ac859a8f5d505e` (the second family audit's
  hash), clean, no remote. My `git archive 984c6ba`: tar sha256 `5d33f20d…8712f4b` (that audit's), 522 files, `diff -r`
  against the base's sources empty. Base end marker "ALL-DONE 2026-12-30T19:12:20Z failures 0"; no build file newer.
- **The two modules**, copied from the builder's side folder: sha256 `4c67cd11…611bf` (Common), `4a411aa9…e0303`
  (TwoEll), equal to the copies on ivory.
- **LEAN_PATH** = the Mathlib packages, my `build/`, the base's `build/` (read only), in this order. Lean takes every
  `Fam.*` module from the first path directory with a `Fam/` folder, so my `build/Fam/` holds read-only symbolic links
  to the base's twelve `Fam/*.olean` beside my two new ones. Neither the builders' build nor the side folder is on it.
- **Compiles** (one per call, foreground, lock, nice 10, 12 GiB, timeout 540 s): `Fam.Common` exit 0, 42 s, 0 warnings;
  `Fam.TwoEll` exit 0, 8 s, 4 warnings (`hcut`, `hr` unused in `independent_bound_h1`, line 50; "exponent not evaluated"
  at lines 139, 157); 0 `sorry`. The builder records the same.
- **The increment is the two files.** The tree is unchanged. The order file (sha256 `fd099e16…`, 522 lines) equals the
  base's copy and has no line for them yet, as the builder says. None of their 31 names is declared in the head.

## B. The statements **[verified]** (`AuditE2L.lean` → `AuditE2L.out`, exit 0)

- **Axioms.** `#check` and `#print axioms` cover both targets and all 20 helpers of the prompt. Each depends on exactly
  [propext, Classical.choice, Quot.sound], as do `CommonField` and `LowTransferBound`; `F2` on [propext, Quot.sound].
- **The targets**, printed: `every_large_base_F2 : CommonField F2 → Low.LowTransferBound F2 → ∃ B, ∀ b ∈ F2, B ≤ b →
  ∃ n, Nice b n`; `many_nice_F2` the same with conclusion `11 * mainTerm b ≤ 25 * ↑(niceList b).length`. Both compile
  as `example`s typed by me, the first with `Nice` unfolded to `(Nat.digits b (n^2) ++ Nat.digits b (n^3)).Perm
  (List.range b)` and F2 as my own predicate.
- **Printed:** the hypotheses and the new definitions under them (`CommonField`, `CommonEstimateAt`, `CommonComparison`,
  `LowTransferBound`); the head definitions they reach (`Contour.Bounded`, `wordProduct`, `Discrepancy`,
  `Circle.Phased`, `functional`, `Test`, `Joint.Params`, `SparseWork.rate`, `Low.HighLaw`, `high`, `mixed`,
  `normalized`, `Joint.inventory`, `Joint.Target`); and `F2`, `BaseFamily`, `SitesC`, `Sites`, `ExteriorSite`,
  `BandSite`, `Many.Top`, `sparseWeight`, `CommonMask`, `ManySmall`, `CommonEstimate`, `SparseEstimate`, `Nice`,
  `Pandigital`, `word`, `niceList`, `mainTerm`.
- **The family.** Carrier `{b | ∃ l, Nat.Prime l ∧ l ≠ 2 ∧ l % 5 ≠ 3 ∧ b = 2 * l ∧ 8 ≤ b}`, the three fields proved. My
  `F2_iff` (with `Odd l` for `l ≠ 2`) compiles: the carrier is exactly {2ℓ : ℓ an odd prime, ℓ % 5 ≠ 3, 2ℓ ≥ 8}.
  Examples without `native_decide`, all compiling: members 10, 14, 22, 38, 202, 2018 = 2·1009; non-members
  ℓ ≡ 3 (mod 5): 46, 26, 6; ℓ = 2: 4; b odd: 15, 2023; b = 2·composite: 18, 50, 98; 4·prime: 44.
- **`SitesC`.** Its field `common` is the body of `CommonField` word for word. `exterior`, `band`, `upper` are typed as
  in the audited `Sites`; only `bridge : … BridgeInput Φ p (density p)` is replaced.
- **The first hypothesis against the paper** (`Z12/S2L-E1-EXISTENCE.md` Part 2; `Z12/S2L-E1-REFEREE.md` §2.1, §2.2,
  §3; Theorem 20′ in `Z12/S2L-A2-MINOR.md` §2.1). Printed, unfolded:
  ∀ p : Params (exactly two fields, C₀ and η), p.C₀ = `SparseWork.rate` (= 100000001 : ℝ) → 0 < p.η → p.η ≤ 1/20 →
  ∃ ρ c₁, 0 < ρ ∧ ρ ≤ 1 ∧ ρ/2·log(2/ρ) + ρ < c₁ ∧ ∃ N, ∀ b ∈ Φ, N ≤ b → ∀ f : Fin b → Fin b → ℂ, (∀ i d,
  ‖f i d‖ ≤ 1) → ∀ χ, Phased χ → ∀ T : Finset (Fin b), |T| ≤ ρ·b → (∀ i ∉ T, f i = χ) →
  ‖functional p b (∏ᵢ f i (x i))‖ ≤ exp(−c₁·b),
  with `Phased χ` := ∃ ξ : ℂ, ∃ β : ℝ, ‖ξ‖ = 1 ∧ ∀ d, χ d = ξ·exp(i·β·d). Symbol by symbol against CF:
  - **parameter:** C₀ = 100000001 ≥ 10⁸ (Theorem 20′'s condition), every η ∈ (0, 1/20];
  - **order of choice:** ρ, c₁ after p, then N, then the test;
  - **ρ, c₁:** 0 < ρ ≤ 1 and t(ρ) = (ρ/2)ln(2/ρ) + ρ < c₁, strict in both;
  - **threshold:** N comes before the test, so it is uniform in f, χ, T;
  - **class of tests:** masks bounded by 1, one phased χ off T, |T| ≤ ρb: 𝒞(ρ) ⊂ 𝒞*(ρ) of A1 (paper 2.1(e));
  - **functional:** the compiled `functional p b`, printed as |A_b|⁻¹(Σ_{n∈A_b} F(word n) − Σ_n Σ_{z∈strings}
    weight·F(rewritten n z)), evaluated on `sample b (word b 2 3 n)`;
  - **bound:** ≤ e^(−c₁b), the same, non-strict.
  **The printed Prop is CF, quantifier for quantifier, and asks nothing beyond it.** The paper proves CF from Theorem
  20′ with ρ = 10⁻⁶η² at every η (Prop. 2.1; referee §3). The Lean Prop asks only ∃ ρ c₁, so that choice serves [read].
- **The second hypothesis against the paper** (`Z12/N8-REFEREE-2.md` Point 4, Point 5; `Z12/N8-LOW-TRANSFER.md` §4).
  Printed: ∃ B₀, ∀ b ∈ Φ, B₀ ≤ b → ∀ g, 1152 ≤ g → 8g ≤ b → ∀ t : Joint.Target b, (t = none ∨ Even b) →
  HighLaw g 1152 t → (∀ j, 974 ≤ j → j ≤ 1152 → |normalized ν j − 1| ≤ 1/100) →
  |mixed ν g g − mixed ν g 1152| ≤ 2·|A_b|·(1/1000), where ν = `Joint.inventory b t`. Against N8:
  - **range of b:** take B₀ = 2^8192. Every b ∈ F2 is 2ℓ with ℓ prime, ℓ ≠ 2; F2's ℓ % 5 ≠ 3 only narrows this;
  - **guard g:** the same, 1152 ≤ g and 8g ≤ b, for every such g;
  - **target t:** every t. The Lean Prop adds `t = none ∨ Even b` (always true here), which only weakens it;
  - **high law:** the printed `HighLaw g T t` is ∀ μ ≤ ν, b ≤ size μ + 2T → |high μ g − a| ≤ a/20, at the same g,
    T = 1152, the same t: N8's hypothesis as Point 4 writes it;
  - **start:** depths 974 ≤ j ≤ 1152, two-sided, 1/100. The same;
  - **conclusion:** N8's 10⁻¹⁰·a is at most 2a/1000 (a ≥ 0). The Lean bound is weaker, and is the h₁ line of the compiled
    consumer (Point 5).
  **Theorem N8 as stated implies `LowTransferBound F2`, and the Prop asks nothing beyond N8.**
- **The closure of the TYPES** (my `typeClosure`: statement constants, transitively through types, values of
  definitions and constructors; libraries not entered): 81 project constants for `every_large_base_F2`, 87 for
  `many_nice_F2`. All but the target lie in the union of the closures of `Nice` (resp. `niceList`, `mainTerm`), `F2`,
  `CommonField`, `LowTransferBound`, `BaseFamily`: **0 others**; `Nice`, `niceList`, `mainTerm` close over the 17
  constants the second family audit recorded. (The closure of `CommonField` holds `Low.LowTransferBound._proof_2`, an
  auxiliary proof the elaborator shares within the module: a theorem, with no meaning of its own.)

## C. Escape hatches **[verified]** (`scan_e2l.py` → `scan-e2l.out`; comments and strings masked)

- In code, in both files: `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`,
  `partial`, `csimp`, `#eval`, `#exit`, `run_cmd`/`run_tac`/`run_elab`, `elab`, `macro`, `syntax`, notation forms,
  `initialize`, `set_option`, `debug.`, `bootstrap.`, `decide := true`, `ofReduceBool`, `trustCompiler`, `attribute`,
  `instance`, `Lean.Elab`, `Lean.Meta`: **0 each**; so no `set_option` governs any declaration. The `open` lines
  (Common 13, 158; TwoEll 15, 168) are plain, no `open … in`. The one local instance is a `let : NeZero b` in a proof.

## D. Definitions **[verified]** (`scan-e2l.out`; printed in §B)

- **Seven definitions are added** (no abbrev, instance, class, inductive, notation or macro); the other 24 declarations
  are theorems: `Contour.CommonComparison` (one phased character off ≤ ρb positions, bound e^(−c₁b)),
  `Contour.sparseWeight` (Σ over S ⊆ Fin b, |S| ≤ σb, of 2^|S|), `Circle.CommonEstimateAt` (CommonComparison for
  `functional p b` over Φ from some N on), `Low.LowTransferBound`, `Corollaries.CommonField`, `Corollaries.F2`, and the
  structure `Corollaries.SitesC` (fields `common`, `exterior`, `band`, `upper`).
- **No shadowing.** None of the 31 names exists in the head (`grep` over the 522 sources, 0 each), so nothing reopens or
  hides a head name. The statements' short names resolve as printed: `rate` to `SparseWork.rate`, `A` to
  `Niceness.A`, `Nice` to `Niceness.Nice`.

## E. Second kernel **[verified]** (`run-cmp-e2l.sh`; `eventeo-logs/export.log`, `nanoda.log`)

- **Tools**, read only from `~/research/cmp/`: lean4export built with Lean 4.36.0; nanoda_lib 0.4.33.
- **Export**, one from `Fam.TwoEll`, 26 roots (the 2 targets, the 20 helpers, `CommonField`, `LowTransferBound`, `F2`,
  `SitesC`): 09:30:03Z → 09:30:48Z, exit 0; 519,586,380 bytes, 9,794,824 lines, all JSON, sha256 `bb77b2c7…eacad6728`.
- **nanoda**, permitted axioms exactly {propext, Classical.choice, Quot.sound}, any other a hard error:
  **"Checked 60058 declarations with no errors"**, exit 0 (09:30:55Z → 09:31:54Z). Only the three axioms are printed;
  its statements of both targets, `CommonField`, `LowTransferBound`, `F2`, `CommonEstimateAt`, `CommonComparison` agree
  with Lean's. The count is the union closure of the 26 roots, Mathlib and core included.

## F. Census and non-vacuity **[verified]** (`census_e2l.py` on the export; `ProjNamesE2L.lean`: 18,210 project constants, 506 modules)

- **Full dependency closures** (types and values, proofs included): `every_large_base_F2` 58,643 constants (7,155
  project), `many_nice_F2` 58,637 (7,149). Both equal the builder's counts, which were made by another method.
- **Flags on project constants:** (A) a name among the prime-power families (`primePowFamily`, `primePowBase`,
  `ppFamily`, `powTwoFamily`, `family_primePow`, `primePow_sites`), the old bridge (`Sites`, `Sites.bridge`,
  `BridgeInput`, `SparseEstimate`, `SparseComparison`, `sparse_of_bridge`, `discrepancy_of_original`), the transfer rate
  (`TransferRate`, `TransferRateAt`, `transferRate_*`, `high_first_of`, `independent_bound_of`, `exteriorSite_of`/
  `_comp`/`_of_start`/`_const`) or the regression lemmas; (B) a type mentioning one of those; (C) a type with
  `Nat.Prime` and an equation to a power.
- **Results.** Both targets, `every_large_base_of_sitesC`, `many_nice_of_sitesC`, `eventual_bounds_of_sitesC`,
  `sitesC_F2`, `exteriorSite_h1`, the two `_budget` theorems: **A 0, B 0**. C flags only `C3.regular_cost`
  (`LowArithmetic` 247, reached through the start lemma), whose `q = p ^ a` is the modulus of a block count, not the
  base [read], as the second family audit found.
- **Positive controls** flag as they must: `sitesC_of_sites` 9 (`Sites`, `Sites.bridge`, `BridgeInput`, …),
  `lowTransferBound_of_rate` (`TransferRate`, `high_first_of`), `commonAt_of_sparse` (`SparseEstimate`).
- **The two hypotheses are USED** (my `usesArgs`/`mentions`): the proof terms of both targets and of `sitesC_F2` use
  both bound hypotheses; `sitesC_F2` mentions `exteriorSite_h1`, `inventory_start_upto`, `bandSite_any`,
  `upperSite_any`; `eventual_bounds_of_sitesC` reads all four `SitesC` fields and `discrepancy_of_original_budget`, not
  `discrepancy_of_original`; `exteriorSite_h1` uses `hT`; `independent_bound_h1` mentions neither `high_first_of` nor
  `TransferRate`.
- **Regression.** Both compile in my file: `every_large_base_of_sitesC (sitesC_of_sites primePow_sites)` gives
  `∃ B, ∀ b ∈ primePowBase, B ≤ b → ∃ n, Nice b n`, and the same holds with the count.
- **The transfer-rate lemma.** `lowTransferBound_of_rate` compiles (three axioms). It needs `∃ B₀, ∀ b ∈ Φ, B₀ ≤ b →
  ∃ N, 0 < N ∧ 1000·b ≤ N ∧ TransferRate b N`, false at F2 for every N ≥ 1 (paper, Prop. 4.1; not checked formally
  here). So it checks the shape of (H2) against the old interface and does not supply (H2) at F2.
- **What a formal check cannot show:** that (H1) and (H2) are true at F2. That is the paper's claim.

## G. Limits, in words **[judgement]**

- The record may say "a theorem in Lean, audited" only in this sense: at b = 2ℓ (ℓ an odd prime, ℓ ≢ 3 mod 5), two
  named hypotheses, true by the paper, imply a nice number in every large base, with the 11/25 count. It must not say
  that existence at b = 2ℓ is proved in Lean, nor give a threshold. Covered: F2 beyond an unknown B, an infinite set
  (primes ℓ ≡ 1 mod 5, Dirichlet). Not covered: 2ℓ with ℓ ≡ 3 (mod 5) (then 2ℓ ≡ 1 mod 5); every other base.

## Against the builder's record **[verified]**, compared after my results existed

- **Agreements.** Every line of the builder's check output that my file also prints is identical to mine (9 axiom
  lines, 6 `#print`s, 8 `#check`s); the closure counts (58,643, 58,637), the regression, warnings and times agree.
- **Differences of method.** The builder searched names only, with a prime-power target as control; I added the
  type-based flags B and C and three controls in the new modules. No difference of substance.

## Findings

- None of the first rank: neither hypothesis asks more than the paper proves. **E2L-1 (cosmetic):**
  `independent_bound_h1` keeps two unused hypotheses (`hcut`, `hr`), which only weaken it. **E2L-2 (wording):**
  `lowTransferBound_of_rate` does not supply (H2) at F2 (its hypothesis is false there, Prop. 4.1): a shape check.

## Not covered; rule notes

- **Not covered.** Proofs not read; Theorem 20′, N8, TV, Theorem A not read; Mathlib not rebuilt; no `leanchecker`.
- **Rule notes.** No subagents. On ivory no Lean; nine short Python text runs (edits, the scan, the comparison with
  the builder's output), each under `timeout 20` at nice 19; only the two scan runs also had `ionice`/`ulimit` and a
  load reading (0.19): a slip against item 2 of the machine rules. On the build machine I wrote only in my two folders
  and my hold file, one Lean or kernel process at a time under the lock.
- **Slips.** (a) One remote call held a no-op `sleep 0`. (b) My check file needed two syntax fixes and a fix for reading
  theorem values; my scan script one index fix. Nothing of the sources is under P beyond single printed statements.
