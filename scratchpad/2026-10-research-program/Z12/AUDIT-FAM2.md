ACCEPTED WITH RESERVATIONS (984c6ba, SECOND AUDIT): `Niceness.Fam.every_large_base_const`, `many_nice_const`, `nice_multiples`, `every_large_base_comp40`, `many_nice_comp40`, `sites_grow`, `every_large_base_comp`, `many_nice_comp`, `every_large_base_two_primes`, `many_nice_two_primes`, `sites_`/`every_large_base_`/`many_nice_` OF `FWide`, `F3`, `F16`, `sites_of_comp`, AND `Niceness.Audit.Corollaries.every_large_base_of_sites`, `many_nice_of_sites`, `primePow_sites` COMPILE FROM COMMIT 984c6ba (TREE ecea8c00) BUILT AFRESH IN ONE PASS ON MATHLIB ALONE WITH LEAN 4.36.0 (522 MODULES, 0 FAILURES, NO SORRY); AXIOMS [propext, Classical.choice, Quot.sound]; `every_large_base_const` AND `nice_multiples` PRINT EXACTLY AS CLAIMED; THE PLAIN TYPES ARE CLOSED OVER UNCHANGED STATEMENT-FILE DEFINITIONS AND `mainTerm` ONLY; `Nice 10 69` AND `¬ Nice 10 68` COMPILE BY `decide`; THE `_of_sites` CLOSURES ASSUME NO PRIME POWER; THE `assembly` OF `cutoff`/`progression` IS DISCHARGED BY THE PROVED `eventually_nice_grow`/`eventually_many_grow`; SECOND KERNEL (nanoda) ON ONE EXPORT OF ALL 28 ROOTS: "Checked 61106 declarations with no errors"; 15 ADDED `set_option` LINES, LIMITS ONLY; K, B AND M ARE NOT NUMBERS. EVERY RESULT OF THE FIRST AUDIT REPRODUCED; NO DIFFERENCE OF SUBSTANCE (SECTION "Against the first audit")

# Second FAM audit: an independent re-audit of commit 984c6ba

*One label in the last section ("Source rule") was reworded by the research coordinator before publication (2026-12-30 20:28 UTC); nothing else in this report is changed.*

Written 2026-12-30 by one agent of this program, working alone; it took no part in the work or in any earlier audit.
Labels as in `Z12/AUDIT-LEAN.md`: **[verified]** = checked by me, with how; **[read]** = read only; **[observed]** = seen
in somebody else's record; **[claim]** = the builders' claim, unchecked; **[judgement]**. Evidence: `Z12/audit-fam2/`
(my scripts and check files) and `Z12/audit-fam2/eventeo-logs/` (logs, outputs); on eventeo `~/research/nice1-fam-audit2/`
(sources, build, checks) and `~/research/nice1-fam-audit2-cmp/` (export, nanoda). Every clock time is from `date -u`.
Every check file and script is my own, with two exceptions: the build driver is the first audit's `build-fam.sh` with
the directory changed (as allowed), and I re-ran the earlier port audits' statement files (`StmtN5`, `AuditN5B`,
`AuditN5`) unchanged, to diff against their records. I did not open the first audit's check files, scripts or outputs.

## State and next step

- **State (2026-12-30T20:25:43Z): the audit is finished (stages 1 and 2).**
  - Fresh build: PID 2086, 18:16:35Z → `ALL-DONE 19:12:20Z failures 0`.
  - Export: 20:11:29Z → 20:12:18Z. nanoda, redone by `run-nanoda-fam2.sh` (§E): 20:14:49Z → `ALL-DONE 20:15:55Z`.
  - `closure_export.py`: 20:17:50Z → 20:22:23Z, exit 0.
- Nothing of mine runs; my hold file is removed; `off_if_idle.sh` ran at 20:22:54Z and left eventeo up for another
  job's hold file. Deletable: `~/research/nice1-fam-audit2/` (~0.35 GB), `~/research/nice1-fam-audit2-cmp/` (~1.6 GB).

## The theorems in words (written from the printed statements, §B)

A nice number in base b is an n whose square and cube, written in base b, together use each digit 0..b−1 exactly once.
A whole component of b is t^v with t prime and t^v ∥ b. Admissible means b ≢ 3 (mod 4) and b ≢ 1 (mod 5).

- `every_large_base_const`: there are K and B such that every admissible b ≥ B whose whole components are all at least K
  has a nice number. `many_nice_const`: for such b (its own K, B), `niceList b` has at least 11/25 of the main term
  |A_b|·(b−1)·b!/b^b entries.
- `nice_multiples`: there is an M > 0 such that every positive multiple of M, used as a base, has a nice number.
- `every_large_base_comp` / `_comp40`: there is a B such that every admissible b ≥ B in which every whole component is at
  least b^(1/10) (resp. b^(1/40)) has a nice number; the statement writes this as b ≤ (t^v)^10 (resp. ^40).
  `many_nice_comp` / `_comp40`: the same bases, with the count.
- `every_large_base_two_primes` / `many_nice_two_primes`: the same for b = p·q, primes p < q ≤ p⁹, p·q ≥ B, admissible.
- **Family forms.** `every_large_base_X : ∃ B, ∀ b ∈ X, B ≤ b → ∃ n, Nice b n`, `many_nice_X`, `sites_X : Sites X`
  for X = FWide, F3, F16; `sites_of_comp`: `Sites Φ` for every Φ meeting the tenth-root condition with an odd prime
  factor from some point on; `sites_grow`: `Sites (FGrow F hF)` for every growing F; `every_large_base_of_sites` /
  `many_nice_of_sites`: the two conclusions for any family with `Sites`.

## Reservations

1. **No threshold is a number.** K, B and M are existential [verified, the printed statements].
   - `_const` takes K and N from the contributed `cutoff` (§F). `cutoff` argues by contradiction (`by_contra!`, then
     `choose` a sequence of counterexamples), so no witness can be read off [read].
   - `progression`/`multiples` make M = 20·(N+1)·(K!)^K from those K and N [read].
   - The B of `_comp`/`_comp40` is `max (max B₁ B₂) 8`, B₂ that of the prime-power theorem [read]. Exterior-site
     witnesses contain `max … (2^120000) …` [read]. I did not trace whether B ≥ 2^120000.
2. **Existence only.** No n is constructed or bounded; the count is a lower bound in terms of the main term. Nothing
   follows at a base one can compute with.
3. **Which bases [verified for the examples, read for the rest].**
   - **Covered, explicit infinite families:** 20^k = 2^(2k)·5^k, k ≥ 1 (proved in FWide, F16, F40, so under `_comp`
     and `_comp40`; its components 4^k, 5^k pass any K, so `_const` from some k on); every admissible prime power
     b ≥ B; M·j for `nice_multiples`.
   - **Residue classes:** the hypothesis of `_const` can hold in every admissible class mod 20 except b ≡ 2 (mod 4),
     where the component 2 must be ≥ K; the statement neither asserts nor excludes K ≤ 2. Every multiple of M is
     ≡ 0 mod 20 by the proof's M; the statement does not say so.
   - **Not covered:** every base with a whole component below K (resp. b^(1/10), b^(1/40)): b = 2ℓ once 2ℓ > 2^10
     (resp. 2^40), e.g. 1082 = 2·541 ∉ FWide, F16 (proved); a small prime to a small power (2·3^8 ∉ FWide, 2·3^30 ∉ F40,
     proved); b ≡ 3 (mod 4), b ≡ 1 (mod 5), b < B. Positive lower density (≥ 1/M) follows in words only.
4. **Machine only.** Proofs checked by Lean and nanoda; read by nobody. The sources are not published.
5. **A helper changed form [verified].** `Joint.pp_mem_primePow` now concludes `b ∈ primePowBase` (definitionally
   `b ∈ primePowFamily`).

## Setup and A. The fresh build **[verified]** (`audit-fam2/setup.txt`; `eventeo-logs/build.log`, `END`)

- **Tree** (read only): HEAD = `main` = `984c6ba360c22b2838a71e676ae6dde73b4928b8`, tree
  `ecea8c00d4639acf009d154a65ac859a8f5d505e`; clean, no remote and no `remote.*` configuration.
- **Archive.** `git archive` tar sha256 `5d33f20d…8712f4b`; 522 files, all `.lean`.
- **Order and completeness** (`order_check.py`, `order-check.out`):
  - the builders' order file has 522 lines, 522 distinct;
  - every `.lean` file of the archive is in it exactly once; no line without a file; no file outside it;
  - 796 project import edges, **0 violations**; external imports: 61, all `Mathlib`.
- **Driver** (`build-fam2.sh`): lock, `nice -n 10`, 12 GiB cap without swap, `timeout 7200`, Lean 4.36.0 611c117b.
  `LEAN_PATH` = the Mathlib packages and my `build/` only; no project module lies in those directories.
- **Result.** PID 2086, 18:16:35Z → `ALL-DONE 2026-12-30T19:12:20Z failures 0`; 522 modules, every exit 0;
  3,327 s compile time; `AuxNice3` 170 s; peak 7.20 GiB.
  - 0 "declaration uses 'sorry'".
  - 228 `depends on axioms` lines, all `[propext, Classical.choice, Quot.sound]`.
  - 46 "warning:" lines in 19 modules (`Fam.ConstTransfer` 1, `Fam.ConstExterior` 4): linter remarks and three
    "exponent … exceeds the threshold 256" notices.

## B. The statements **[verified]** (`AuditFam2.lean`, `MemFam2.lean`, logs in `eventeo-logs/`, both exit 0)

- **Names.** Every target name in the prompt exists; so do the helpers.
- **Statements match the claims.** `every_large_base_const` and `nice_multiples` print exactly as claimed (Lean's line
  breaks joined) and compile as `example`s with the claimed types typed out by me, also with `Nice` unfolded by hand to
  `(Nat.digits b (n^2) ++ Nat.digits b (n^3)).Perm (List.range b)`. `_comp`, `_comp40` likewise; the 10th-root form
  follows from the 40th by my derivation.
- **Axioms.** Exactly the three standard ones for all 23 targets, the seven helpers (`bridge_field_grow`,
  `exteriorSite_const`, `eventually_nice_grow`, `eventually_many_grow`, `high_first_const`, `transferRateAt_const`,
  `cleared_of_lumen`) and both `_primePow` theorems.
- **Printed.** `BaseFamily`, its instance, `Sites` (fields `bridge`, `exterior`, `band`, `upper`), `FWide`, `F3`, `F16`,
  `F40`, `FGrow`, `primePowBase`, `primePowFamily`, `TransferRateAt`, `lossRate`; contributed `grows`, `large`,
  `admissible`, `Cleared`, `loss`; `Nice`, `Pandigital`, `word`, `niceList`, `mainTerm`.
- **The earlier audits' statements, by `diff`** with their records (`earlier/*.log`): `StmtN5` (old five, `conj1`,
  definitions, axioms) and `AuditN5` (`_pp` pair, `ppFamily`) identical; `AuditN5B` except the `pp_mem_primePow` line.
- **Pinned files.** Full sha256 of `Basic`, `Lemmas`, `Machine`, `Statements` equal the outside sources' and the port
  audit's (`pinned-sha.out`).
- **The definitions in words** (printed; pinned files unchanged): `Nice b n` := `Pandigital b (word b 2 3 n)`;
  `word b 2 3 n` := `Nat.digits b (n^2) ++ Nat.digits b (n^3)` (Mathlib's digits); `Pandigital b w` :=
  `w.Perm (List.range b)` (each of 0..b−1 exactly once); `niceList b` := the nice n of `I b` = `lengthRoots b 2 3`
  (n < b^((b−2)/5+1), len(n²)+len(n³) = b), sorted; `mainTerm b` := |A b|·((b−1)·b!/b^b), A b those n of I b with
  n²+n³ ≡ b(b−1)/2 (mod b−1).
- **69 and 68.** `example : Nice 10 69 := by decide` and `example : ¬ Nice 10 68 := by decide` compile
  (69² = 4761, 69³ = 328509; 68² = 4624 repeats 4). Both also go through by unfolding to digit lists with `norm_num`
  and then `decide`. No `native_decide` anywhere.
- **Type closures of the plain targets.** 3 project constants (`Nice`, `Pandigital`, `word`) for the existence forms,
  17 for the count forms. All are unchanged from the outside sources; none is a family, a `Lumen` constant, `Plenty` or
  `Retained` (§F).
- **Membership** (`MemFam2.lean`): 54 examples, no `native_decide`, none of the first audit's numbers.
  - FWide ∋ 998 = 2·499, 133 = 7·19, 49, 72 = 2³·3², 129 = 3·43, 3·19583.
    FWide ∌ 1082 = 2·541, 3·19739, 2·3^8, 2^7 (no odd prime), 35 (mod 4), 41 (mod 5), 5 (< 8).
  - F16 ∋ 998, 133, 72, 129, 3·19583, 13·29. F16 ∌ 1082, 3·19739, 2·3^8, 7² and 2^7 (one prime factor), 35, 41.
  - F3 ∋ 133, 129, 3·19583 (19583 < 3^9), 7·31, 13·29, 5·17.
    F3 ∌ 3·19739 (> 3^9), 998 (even), 119 (mod 4), 161 (mod 5), 3·7·13, 49, 128.
  - F40 ∋ 998, 133, 49, 2·3^8, 3·19739, 72. F40 ∌ 2·3^30, 2^7, 35, 41, 5.
  - `fam20 : ∀ k ≥ 1, 2^(2k)·5^k ∈ FWide ∧ ∈ F16 ∧ ∈ F40` (axioms: the three).
- **The families in words.** FWide: admissible b ≥ 8, an odd prime factor, every component ≥ b^(1/10); F40: the same
  with b^(1/40); F16: admissible, ≥ 2 prime factors, every component > b^(1/10); F3: p·q, p < q < p⁹, ≡ 1 (mod 4),
  ≢ 1 (mod 5), so odd; FGrow F hF: members of F, ≥ 8, with an odd prime factor. F3 ⊆ F16 ⊆ FWide ⊆ F40 [read]; FWide,
  F16, F40 infinite (proved); F3 infinite by primes in progressions [judgement], no explicit subfamily.

## C. Escape hatches **[verified]** (`scan.py`; `scan-self.out`, `scan-vs-port.out`, `scan-vs-outside.out`, `setopt-pairs.out`)

- **Keywords**, each match classed as code, comment or string: `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`,
  `implemented_by`, `extern`, `opaque`, `partial`, `csimp`, `#eval`, `#exit`, `run_cmd`/`run_tac`/`run_elab`, `elab`,
  `macro`, `syntax`, notation forms, `initialize`, `set_option`, `debug.`, `bootstrap.`, `decide := true`,
  `ofReduceBool`, `trustCompiler`, `open … in`, `attribute [`, local/scoped instance, `Lean.Elab`/`Lean.Meta`.
- **Head, in code:** `set_option` 222, notation forms 228, `open … in` 17, `attribute` 9, local instance 1, everything
  else 0.
- **Against the port audit's sources:**
  - 15 `set_option` lines added and one comment word "notation" (`Fam/Low`); nothing removed; nothing else changed;
  - the nine increment files hold no keyword at all.
- **Against the outside sources:** the same 15, plus `LowBand` 434 (`exponentiation.threshold 512`, recorded earlier).
- **The 15 lines** are all resource limits:

| file:line | option value | scope | governs |
| --- | --- | --- | --- |
| `AuxDense` 1170 | exponentiation.threshold 1024 | section | `BandRatioAH` … `DataAH.band` (new section; the file's standing value) |
| `AuxDense` 1248, 1329, 1389, 1439 | exponentiation.threshold 1024 | section | `integrated_ofAH`, `rows_ofAH`, `progression_ofAH`, `weight_bridge_ofAH` |
| `AuxDense` 1507 | exponentiation.threshold 33000 | section | `dense_ofAH` (the old `denseAH` section: 33000) |
| `AuxSlopes` 900, 1990 | exponentiation.threshold 1024 | section | `SceneOfAG` …, `exceptional_ofAG` … |
| `UpperSlopeEnergy` 41 | exponentiation.threshold 2048 | `in` | `cell_energy_of` (old `cell_energy`: same) |
| `MiddleEstimate` 99 | maxHeartbeats 1600000 | `in` | `estimate_of` (old `estimate`: same) |
| `MiddleSelected` 60 | maxHeartbeats 1800000 | `in` | `selected_of` (old `selected`: same) |
| `SparseAll` 27 | maxHeartbeats 1000000 | `in` | `bridge_at_of` (old `bridge_at`, now line 120: same) |
| `Band` 6, `Separate` 11, `Pool` 23 | maxRecDepth 6000, 6000, 4096 | file, file, `in` | contributed, byte-identical to the public copy |

- In `SparseAll` the line diff pairs the two identical lines the other way round. The old file has exactly one, on
  `bridge_at`, so the added one is that on `bridge_at_of`.
- No option that is not a resource limit.

## D. Definitions **[verified]** (`defs.py`; `defs-vs-port.out`, `defs-vs-outside.out`; token diffs read on eventeo)

- **Since the port's accepted commit: 21 changed, 39 added, 0 removed.**
  - No class, inductive, notation, macro, syntax, opaque or axiom was added or changed.
  - Instances: `Membership ℕ BaseFamily` (ours); a `Decidable` instance in the contributed `Retention`.
- **Family parameter only (18).** `Circle.ActualFar`, `ActualMany`, `CommonEstimate`, `FarEstimate`, `ManyEstimates`,
  `MaskEstimates`, `SparseEstimate`; `Joint.Discrepancy`, `Mixing`, `FixedError`; `Many.Covered`, `LocalizedStep`,
  `Next`, `Prior`, `Top`, `Transition`; `Audit.Remaining`; `SparseWork.BridgeInput`. Token diff: `(Φ : BaseFamily)`
  inserted and `primePowFamily` → `Φ` (in `Covered`, Φ inserted as an argument).
- **`SparseWork.pack`.** Hypothesis `primePowFamily` → `primePowBase`; the body is delegated to the new `pack_of`.
- **In substance (2), both in no target's type closure (§F):**
  - `Bucket.Plenty` gains the hypotheses `Nat.gcd (R^15) d < R^5` and `Nat.gcd (R^15) (m a) < R^5`;
  - `UpperSlope.Retained` loses `dyadic : ∃ p e, p.Prime ∧ R = p^e` and gains `mkeep`/`dkeep`
    (`Nat.gcd (R^15) |m| < R^5`, `Nat.gcd (R^15) |d| < R^5`).
- **Added (39).**
  - From the first audited commit (27): 6 in target types (`BaseFamily`, its instance, `primePowBase`, `FWide`, `F3`,
    `F16`), 3 in `Sites`' type, 13 more of ours, 5 contributed.
  - From the increment (12): contributed `guard`, `height`, `Cleared`, `loss`, `tailBound`, `admissible`, `large`,
    `grows`; ours `lossRate`, `TransferRateAt`, `FGrow`, `F40`.
- **Cumulative against the outside sources:** 31 changed, 45 added, 0 removed.

## E. Second kernel **[verified]** (`run-cmp-fam2.sh`, `run-nanoda-fam2.sh`; `eventeo-logs/cmp/`)

- **Tools** read only from `~/research/cmp/` (lean4export 3.1.0, nanoda_lib 0.4.33).
- **Export**, one from my build, module `Fam.ConstFamilies`, 28 roots: the 23 targets, `every_large_base_primePow`,
  `many_nice_primePow`, `every_large_base`, `many_nice`, `conjecture_one`. Exit 0 at 20:12:18Z; 539,194,602 bytes;
  sha256 `f23a9dc2…a870047f`.
- **The first nanoda call failed (my slip).** My wrapper had printed its timing line into the export file as the last
  line, and nanoda stopped there ("expected value at line 1 column 1", exit 1, no verdict). `run-nanoda-fam2.sh`:
  - re-checked the recorded sha256 and that the last line is exactly the wrapper's;
  - dropped that line (10,180,930 lines, sha256 `65cd63e9…5b060b3165`, every line JSON);
  - ran nanoda again with the same configuration (permitted axioms exactly {propext, Classical.choice, Quot.sound};
    any other a hard error).
- **Verdict: "Checked 61106 declarations with no errors"**, exit 0, 62 s. The only axioms printed are the three.
- The count covers the union closure of all 28 roots, Mathlib and core included. That is why it is not the first audit's
  60,951 or 60,904 (two exports with fewer roots).

## F. The census and the assembly **[verified]** (`closure_export.py` on the export; `eventeo-logs/closure-export.log`)

- **Method.** My Lean `#eval` file `ClosureFam2.lean` ran out of time twice (560 s; 2400 s, ending 20:11:29Z, no
  output). `closure_export.py` reads the closures from the export instead (61,106 declarations, the set nanoda checked);
  project constants are the 18,335 names `ProjNames2.lean` reads from the headers of the 514 project modules.
- **Type closures.** Existence forms and `nice_multiples`: `Nice`, `Pandigital`, `word`. Count forms: those plus
  `niceList`, `I`, `A`, `lengthRoots`, `sieveRoots`, `len`, `rootBound`, `DigitSumOK`, two decidability instances (with
  `_proof_1`s), `mainTerm`: 17. All in the pinned `Basic` except `mainTerm`, whose block in `Estimate` is byte-identical
  to the outside sources; none in my changed/added lists.
- **Census, general targets.** `every_large_base_of_sites`: 55,449 constants, 4,485 project, **0 flagged**.
  `many_nice_of_sites`: 55,443 / 4,479, **0 flagged**. (Flagged = a type that mentions `primePowFamily`,
  `primePowBase`, `ppFamily`, `powTwoFamily`, or `Nat.Prime` with an equation to a power.)
- **Census, the family forms, `sites_of_comp` and `sites_grow`** (36,304 constants). They flag only `C3.regular_cost`
  (`LowArithmetic` 247), whose `q = p ^ a` is the modulus of a block count, not the base [read]. No prime-power theorem
  is reached.
- **Census, the plain targets**, with `every_large_base_primePow`, `many_nice_primePow` and `mem_primePow_of_two` as
  stops: each flags exactly those it reaches and `regular_cost`. The direct callers of the stops:
  - `_comp` / `_two_primes`: `every_large_base_comp` / `many_nice_comp`;
  - `_comp40`: itself;
  - `_const` and `nice_multiples`: `eventually_nice_grow` / `eventually_many_grow`.
  Each of these splits on `∃ q ∈ b.primeFactors, q ≠ 2` and uses the prime-power theorem only when there is no odd prime
  factor, i.e. b is a power of 2 [read]. Without stops: 67 flagged, the prime-power chain.
- **The assembly.**
  - `every_large_base_const` applies `cutoff` with `assembly` = `eventually_nice_grow`; `many_nice_const` with
    `eventually_many_grow`; `nice_multiples` applies `progression` with `eventually_nice_grow`.
  - The only other application found is `progression`'s own call of `cutoff`.
  - Both helpers are closed theorems with the three axioms; their statement is the assembly, proved.
  - `_comp40` and `sites_grow` contain no `cutoff`.
  - **Binders over ℕ → Prop in TYPES:** none in the nine plain targets, the family targets, the general targets,
    `primePow_sites` or five helpers. One in `sites_grow` (the family F); one each in `eventually_*_grow`
    (quantifying over F); two each in `cutoff`/`progression`. No target or helper carries the assembly as a hypothesis.

## G. The theorems in words, and the limits **[read, judgement]**

My sentences (top) come from the printed statements. I had read the first audit's report at the start, as allowed. Its
sentences say the same; mine add the meaning of `Nice` and the 20^k family.

**Against the record** (Z12.19, Z12.20 in `EXPERIMENTS.md`; item 3 of `PUBLIC/OPEN.md`):
- **What is proved.** Every sentence agrees with the printed statements: components ≥ b^(1/10) or ≥ K; multiples of M;
  prime powers, p·q with q ≤ p⁹, two to ten balanced components (at most ten can each be ≥ b^(1/10)); the 40th-root
  forms contain the tenth-root forms (my derivation compiles); density in words only.
- **Finding G1 (wording, no overstatement).** Z12.20 also states "every multiple of M is ≡ 0 mod 20",
  "M = 20·(N+1)·(K!)^K" and "no witness can be read off". These are true of the proofs [read], not contained in the
  statements; the record should mark them as read from the proofs.
- **A fine point in OPEN.md 3(d2).** "A component below K" is the exact complement for the unknown K. b = 2ℓ falls
  there only if K > 2; Z12.20 says "unless K ≤ 2", OPEN.md does not.
- I found no sentence that claims more about which bases have a nice number than the printed statements.

## H. The patch is the diff; the contributed files **[verified]** (`norm_diff.py`)

- **The patch.** The builders' cumulative patch for 984c6ba (not public; sha256 `9aff1098…cf2c87`) against my
  `diff -ruN` of the port audit's sources and my archive, normalised: both **104 files, 5,513 added and 497 removed
  lines, 8,368 lines, sha256 `fa14dde9…13c5829`: identical**. 24 new files (12 contributed, 12 `Fam/*`), 80 changed.
- **The twelve contributed files** (`Low`, `Pool`, `Retention`, `Selection`, `Band`, `Separate`, `Slack`, `Clearing`,
  `Components`, `Family`, `Guard`, `Transfer`): sha256 equal to the public working copy (clean, HEAD `0cf3b594`).

## Against the first audit

| item | agreement (my result = its record) |
| --- | --- |
| commit, tree, archive | `984c6ba360c2…`, `ecea8c00…`, tar `5d33f20d…12f4b`; clean, no remote |
| order | 522 distinct modules, 0 violations |
| build | 0 failures, 0 sorry, 228 axiom lines all standard; peak 7.20 GiB |
| statements | all targets print as claimed; axioms the three for targets and helpers |
| earlier statements | `StmtN5`, `AuditN5` identical; `AuditN5B` differs only in `pp_mem_primePow` |
| pinned files | sha256 `7070df0c…`, `a7670b22…`, `a1657185…`, `4cea6a1a…` |
| type closures | 3 resp. 17 project constants, unchanged statement-file definitions and `mainTerm` |
| census | `_of_sites` 55,449/4,485 and 55,443/4,479, 0 flagged; `sites_grow` 36,304; plain: stops + `regular_cost`; 67 without stops |
| prime-power entry | only for bases with no odd prime factor (`mem_primePow_of_two`) |
| assembly | `cutoff`/`progression` applied to the proved `eventually_*_grow`; `_comp40` without `cutoff`; no type carries it |
| escape hatches | 15 `set_option` added, limits, same lines and declarations; +`LowBand` 434 vs outside; none in the nine |
| definitions | 21 / 39 / 0 since the port; 31 / 45 / 0 cumulative; the same two in substance |
| patch, contributed | normalised 104 files, +5,513/−497, identical; twelve sha256 equal |
| limits | K, B, M not numbers; M = 20·(N+1)·(K!)^K; b ≡ 2 mod 4 needs K ≤ 2; density in words |

**Differences, in full:**

1. **Second-kernel count: 61,106 here, 60,951 and 60,904 there.** I made one export of 28 roots; the first audit made
   two of 17 and 6. A union closure is larger. A finding about neither audit.
2. **Off by one in the first audit's record.** It names 6 + 3 + "14 more of ours" + 5 added definitions, yet totals 27;
   there are 13 more of ours. The total is right, the "14" is a slip of the first audit. No consequence.
3. **Warnings.** The first audit records 28 warnings in 17 modules plus 5 lines in the increment. I count 46
   "warning:" lines in 19 modules (17 + the 2 new, 1 + 4): I counted lines, it counted warnings. Same modules, same
   kinds. A difference of method.
4. **Build shape.** The first audit built 513 modules, then the nine new ones on top; I built 522 in one pass. Both 0
   failures.
5. **Membership and the infinite family.** My numbers differ by design (20^k here, 45^k there); all compile.
6. **Public copy head.** `0cf3b594` now, `8da78a54` then; the twelve files are equal.
7. **`Nice 10 69` / `¬ Nice 10 68`.** Compiled here; the first audit records no such check. New evidence, no conflict.
8. **The first audit's sentences** carry the two proof-level facts that the record repeats (finding G1); they are true
   of the proofs.

## Not covered by this audit

- Proofs not read; Mathlib not rebuilt; `leanchecker --fresh` not run; nanoda's count not itemised; B ≥ 2^120000 not
  traced; no explicit infinite F3 family; type closures compared with the outside sources at source level (`defs.py`,
  `mainTerm`'s block, pinned-file hashes), not by hashing compiled constants of both builds.

## Rule notes

- No subagents. **ivory.** No Lean, lake, cargo or npm. Six short Python text runs under `nice -n 19` and `timeout 20` (file edits,
  a prime search, a syntax check, report edits). None used `ionice`/`ulimit`, and the load was read once (0.01):
  a slip against item 2 of the machine rules.
- **eventeo.** I wrote only in my two folders and my hold file. Every Lean process ran one at a time under the lock.
- **Slips.** (a) Stage 1: a launching ssh call outlived its 30 s timeout, so the harness kept its output in its own task
  folder under `/tmp` on ivory. (b) A `sleep 1` inside one remote launch call. (c) Early looks: three at the closure run
  at launch, about ten at `closure_export.py` while it ran (4.5 min). (d) The wrapper's line in the export (§E).
  (e) `ClosureFam2.lean` timed out twice (§F). (f) `ProjNames2.lean` and one `AuditFam2.lean` example needed a fix.
- **Source rule.** No source text, hunk or proof excerpt of the package is under the program directory. Absolute home paths
  in copied logs were replaced by `~`.
