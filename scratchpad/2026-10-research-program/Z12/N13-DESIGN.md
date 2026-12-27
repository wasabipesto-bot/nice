# N13: design of the machine check of the candidate for bases with large prime-power components, with a pilot

Report of leg N13 (`Z12/BRIEF-N13.md`). One agent, alone. Files: `Z12/n13/` on ivory (ours only), `~/research/nice1-fam/`
on eventeo. Labels: **[C]** compiled or computed in this leg; **[R]** read; **[J]** judgement. This is a design: nothing of
the candidate (Z12.15 to Z12.17) is proved here, and no stage R1 to R4 is done; what compiled is listed in §2.

## State and next step

- State at 14:52 UTC, 2026-12-27 (`date -u`): the design is finished and the pilot compiled (eight Lean processes, all
  exit 0 at the first attempt, 71 s). The working tree on eventeo is back on its base (branch `main`, 498 modules, 0
  stale); the pilot is kept on branch `pilot` and as one patch. eventeo: hold file removed, idle-off script run, powering off at 14:52 UTC.
- Next step (the coordinator's): decide the start of R1 (legs A1, A2) and the questions of §6 (items 1, 3, 5, 6).

## 0. Verdict against the kill criterion: the line can start; none of (a) to (d) holds

- **(a) no fifth use found [C by script, R at the sites].** `primePowFamily` is named on 82 code lines in 46 modules:
  52 theorem hypotheses, 17 definitions and 9 theorem statements quantified over it, 4 others (`n13/census.out`). 64
  declarations hold a named membership (123 uses); it is opened (destructured, rewritten, projected) in four interface
  lemmas only: `family_primePow` (b = P^s), `family_two_le`, `family_mod_four`, `family_mod_five`; no line with simp,
  unfold, show, change, rw or delta names the family (`n13/opens.out`). `family_primePow` is called at four sites and
  nowhere else: `clear_dyadic`, `Low.eventual_exterior`, `Core.band`, `UpperLayout.upper_estimate`, the four places of
  Z12.12. The other three give 2 ≤ b, b mod 4 ≠ 3, b mod 5 ≠ 1: base-general, fields of the new structure. Every
  lemma that carries its own hypothesis "b = p^A" (or a structure field saying so) is fed from one of the four sites.
  Limits: textual; the 64 bodies were not all read (§7). G1 (`PairedLayout.Scale.locate`, a `tauto` with the
  membership in context) lies on the general path, below no site [C]: leg A1 compiles it with an opaque membership,
  which closes G1 or names the failure.
- **(b) not met [C, J].** The abstraction gives 17 definitions one more parameter (the family); the prime-power
  statements are their instances at `primePowBase` by definitional unfolding (pilot: a theorem over `primePowBase` is
  accepted where one over `primePowFamily` is expected, and conversely). `primePowFamily` itself is not changed. The
  largest of the 17 (`Discrepancy`) has at most 1,255 declarations downstream by modules, 114 by a closure over names;
  the tree has 7,104 (`n13/deps.out`). Later stages change `BoxAC` (≤ 1,633 by modules, 215 by names), `BaseAG`,
  `DataAH` (pure generalisations) and four definitions of the retention rule (≤ 610; not instances: §6.5).
- **(c) not met [C].** Everything downstream of the first changed module (`Joint`): 292 modules, 1,713 s of compile
  at the port's and the audit's measured times (five driver calls); the whole tree: 498 modules, 3,355 s.
- **(d) not met [C].** The pilot compiled at the first attempt (§2).

## 1. The central choice

Explicit hypotheses in two tiers, not a second concrete family:

```lean
structure BaseFamily where                 -- tier 0: what every family gives; defined in `Joint`
  carrier : Set ℕ
  mod_four : ∀ b ∈ carrier, b % 4 ≠ 3
  mod_five : ∀ b ∈ carrier, b % 5 ≠ 1
  eight_le : ∀ b ∈ carrier, 8 ≤ b
instance : Membership ℕ BaseFamily := ⟨fun Φ b => b ∈ Φ.carrier⟩
def primePowBase : BaseFamily := ⟨primePowFamily, _, _, _⟩   -- b ∈ primePowBase ↔ b ∈ primePowFamily by Iff.rfl
structure Sites (Φ : BaseFamily) : Prop where   -- tier 1: one field per place, each the statement of a site theorem
  bridge   : ∀ p, p.C₀ = rate → 0 < p.η → p.η ≤ 1/20 → BridgeInput Φ p (density p)   -- place 1
  exterior : Low.ExteriorSite Φ            -- place 2: the statement of `Low.eventual_exterior` with b ∈ Φ
  band     : Core.BandSite Φ               -- place 3: the statement of `Core.band` with b ∈ Φ
  upper    : Many.Top Φ (Many.upper radius)                                            -- place 4
```

Why: the four hypotheses speak a vocabulary defined far downstream of `Joint`, so they cannot be fields of the family
(circular); so the family is a parameter threaded through, and the four are a structure over it. They are stated at
the level of the four site theorems because that is the weakest form the general path consumes: one fixed set serves
pq, the family of Z12.16 and the reduction at 2ℓ. A second concrete family would need all of R2 before anything
compiles and would leave the census unchecked. Thresholds stay existential (`∃ B`); the numeric ones (2^120000, the
size condition of the low start) live inside the proof of `exterior`. The constant 11/25 is unchanged in R1 to R4: the
arithmetic that produces it (`finite_bounds_pp`) is on the general path and never opens the family. Compiled so far:
`BaseFamily`, `primePowBase`, `BandSite`; `Sites`, `ExteriorSite` and the three other field statements are not.

**Targets, exactly** (names of `Nice`, `mainTerm`, `niceList` as in the port's targets in `Corollaries`):

```lean
-- R1
theorem every_large_base_of_sites {Φ : BaseFamily} (h : Sites Φ) : ∃ B, ∀ b ∈ Φ, B ≤ b → ∃ n, Nice b n
theorem many_nice_of_sites {Φ : BaseFamily} (h : Sites Φ) :
    ∃ B, ∀ b ∈ Φ, B ≤ b → 11 * mainTerm b ≤ 25 * ((niceList b).length : ℝ)
theorem primePow_sites : Sites primePowBase   -- regression: the two targets of Z12.7/Z12.8 re-derived, word for word
-- R2 (R3: the same with F3', where q ≤ p ^ 39 replaces q < p ^ 9)
def F3 : BaseFamily := ⟨{b | ∃ p q, p.Prime ∧ q.Prime ∧ p < q ∧ q < p ^ 9 ∧ b = p * q ∧ b % 4 = 1 ∧ b % 5 ≠ 1}, _, _, _⟩
theorem sites_F3 : Sites F3
theorem every_large_base_F3 : ∃ B, ∀ b ∈ F3, B ≤ b → ∃ n, Nice b n
theorem many_nice_F3 : ∃ B, ∀ b ∈ F3, B ≤ b → 11 * mainTerm b ≤ 25 * ((niceList b).length : ℝ)
-- R4 (at most nine components follows from the last condition; even bases are in)
def F16 : BaseFamily := ⟨{b | b % 4 ≠ 3 ∧ b % 5 ≠ 1 ∧ 2 ≤ b.primeFactors.card ∧
    ∀ p ∈ b.primeFactors, b < (p ^ b.factorization p) ^ 10}, _, _, _⟩
theorem sites_F16 : Sites F16                 -- then every_large_base_F16 and many_nice_F16 as for F3
```

Below the sites (R2 to R4) the chains are generalised in place, the prime-power statements staying instances: a
hypothesis `b = p ^ A` becomes one such as `Comp κ b := ∀ p, p.Prime → p ∣ b → b < (p ^ b.factorization p) ^ κ`, and
a field saying "a power of one prime" becomes the property its readers use. Z12.16's 2^120000 bounds its own lemmas.

## 2. The pilot [C]

Place 3 (the middle band). Places 3 and 4 have two consumers each; place 3 was taken because its site theorem uses
the family in both ways (the residue facts through `normalize`, the one prime through `canonical`), so one slice
tests both tiers. Changes (branch `pilot`; the patch): a new module `FamilyBase` (`BaseFamily`, the membership instance,
`two_le`, `even_or`, `not_one`, `primePowBase`, `mem_primePowBase`; in R1 this goes into `Joint`); in `MiddleRate`
`normalize_of` over a family, with `normalize` kept word for word as its instance; in `MiddleBand` `band_of` over a
family with the bound of `canonical` as an explicit hypothesis, `band` kept word for word as its instance, the
definition `BandSite` and `bandSite_primePowBase : BandSite primePowBase`.

| # | compile (driver, own call, lock, nice 10) | exit | s | note |
|---|---|---|---|---|
| 1 | `FamilyBase` (new) | 0 | 37 | 0 warnings |
| 2 | `MiddleRate` | 0 | 5 | 0 warnings |
| 3 | `MiddleBand` | 0 | 5 | 18 linter warnings: 9 hypotheses of `band_of` unused (only `canonical` read them) |
| 4 | `MiddleFar` (unchanged consumer of `band`) | 0 | 5 | compiles untouched |
| 5 | `UpperNormalize` (unchanged dependant of `MiddleRate`) | 0 | 5 | compiles untouched |
| 6 | check file `Old.lean` against the working build | 0 | 5 | `#check` of `Core.band`, `Core.normalize`, `UpperLayout.normalize`, axioms of `band` |
| 7 | the same file against the port's snapshot | 0 | 5 | output of 6 and 7 identical: the old statements are unchanged |
| 8 | check file `Pilot.lean` | 0 | 4 | axioms of `band_of`, `bandSite_primePowBase`: propext, Classical.choice, Quot.sound |

First compile 14:26:54 UTC, last 14:29:13 UTC (`n13/fam.log`); 71 s in all. `Pilot.lean` also compiles four examples: a
definition quantified over a family holds for every family from the fields alone; a lemma stated over the set takes a
membership in the structure unchanged; a theorem over `primePowBase` is the theorem over `primePowFamily` by `:= h`;
a family with no prime power in it (b mod 8 = 2, b mod 5 ≠ 1, b ≥ 8) is accepted by `normalize_of`. So the choice is
confirmed on real code: the family threads as a parameter, old statements stay instances, unchanged dependants
compile untouched. Not tested: `MiddlePrior` (the second consumer of `band`; budget of eight), the `Sites` structure.

## 3. The work

One row per changed declaration (or group of like ones) and per new lemma: `n13/work-table.tsv` (54 rows: leg, stage,
module, declaration, place or wiring, kind of change, estimated lines, source). Lengths and use counts of the
declarations: `n13/decls.tsv`. In short, by place:

| place | changed (restated unless marked) | new from paper | source |
|---|---|---|---|
| family (R1) | 17 definitions gain `(Φ : BaseFamily)`; 52 hypotheses and 9 quantified statements switch to `b ∈ Φ`; the three interface lemmas become one-liners from the fields; nine declarations of place 1 and the two site theorems of places 2, 4 stay on `primePowBase`; `actual_far`, `prior`, `actual_many`, `of_two_windows`, `eventual_bounds_pp` take the fields | `BaseFamily`, `Sites`, `BandSite`, `ExteriorSite`, the two targets, `primePow_sites` | §1; N10 referee §5 |
| 1 clearing | `clear_dyadic`, `small_near`, `restore_coeff`, `pack`, `make_rows`, `bridge_at`, `bridge_input`, `sparse_comparison` | `clear_comp` (N12.1), 90 lines | N12 §1, §2.1 |
| 2 low start | `low_failures` (scale Λ explicit), `mean_start`, `inventory_start`, `inventory_low` | `comp_low` with its chain (one whole component p^a, scale ⌊p^⌈a/3⌉/4⌋; N12.2 is the case a = 1), 280 lines; at 2 and 3 in R4, 200 | N12.2; Z12.16 notes §3 |
| 2 transfer | eight statements of `LowFourier` (moduli and the active count as hypotheses), `mixCost`, `weighted_line`, `block_mix`, `block_step`, `adjacent`, `transfer`, `high_first`, `independent_bound`, `exterior`, `eventual_exterior` | `comp_active_count` (200), `comp_block_divisors` (120); R4: p ∈ {2, 3}, up to nine components (200) | N12.3; Z12.16 notes §4 |
| 3 middle | `BoxAC` (field `powers`), `rationalAC` and three readers; `BaseAG` (field `dy`), `separateAG` (re-proved) and eleven readers; `DataAH` (three fields) and eight readers; ten consumers up to `band` | `comp_no_small` (N12.4), 150; `comp_separate`, `comp_split` (N12.5), 110 | N12 §2.3 |
| 3 rewiring (R3) | `ratioAG` (a conjunction), `ratio_powAG`, `separateAG` (body), `quadAG`, `cube_fitAG`, `square_fitAG`, `SceneAG.cross`, `.lower`, `.paired`, `.far`, `.upper`, `ratiosAH`, `possible_blockAH`; and the rates of place 2 (§6.2) | none (contributed) | check A of 200, list G1′ |
| 4 upper | `Retained` (field `dyadic` → two gcd conditions), `Retained.no_small` (re-proved), `Window.retained`, `discarded`, `badD`, `Plenty`, `Selection.badD_mass`, `Selection.pool`, `pooled`, `square`, eight consumers up to `upper_estimate` | adapter only (30) | check A of 198 §1, §2 |

**Contributed Lean, imported unmodified [C for names and imports, R for the compile report].** The seven files go to
the root of the tree under their own module names (`Separate`, `Band`, `Slack`; `Retention`, `Selection`, `Pool`,
`Low`); none of these names is taken among the 498 modules, they import only Mathlib and each other by these names,
and their namespaces (`Lumen.Band`, `Lumen.Retention`) are free. Used: `Lumen.Band.separate`, `both`, `band_separate`,
`step_slack`; `Lumen.Retention.no_small`, `shift_count`, `discard_count`, `clear_selection`, `pooled`, `start`,
`third`, `kernel`, `tv_slack`, `transfer_slack`. `small_rate` of the package can stay (the contributed loss 58 is
below its 1028). **Adapters (new, ours):** `no_small_int`, the contributed `no_small` (naturals) carried to the
package's integers through `natAbs` (the cast adapter of check A of 198, about 25 lines, with `keep` for integers);
a cast of `Lumen.Band.separate` (integers) to `separateAG`'s mixed statement (about 25 lines, inside leg D1).

## 4. Legs

Lines are estimates [J]; recompile sets and seconds are computed from the import graph and the measured times [C]
(`n13/legs.out`). A leg's set is compiled in driver calls of at most 420 s of starts each. New lemmas from paper go
first into modules of their own (`Fam.*`, importing Mathlib or little of the package: about 40 s per compile, no
recompile set), then a wiring leg restates the package's declarations.

| leg | stage | edits | lines | recompile | s | calls | side by side with |
|---|---|---|---|---|---|---|---|
| A1 | R1 | `Joint`, the 45 other modules naming the family, the users of the 17 definitions; by script | 340 | 292 | 1,713 | 5 | nothing (first) |
| A2 | R1 | `BandSite`, `ExteriorSite`, `Sites`, consumers, targets, regression and census checks | 180 | 13 | 73 | 1 | nothing |
| B0 | R2 | reading only: the eight statements of `LowFourier` against N12.3 (§6.4) | 0 | 0 | 0 | 0 | A1, A2 |
| B1 | R2 | `Fam.Clear`; `ClearDyadic`, `LowCoeff`, `TierMass`, `AssembleCut`, `SparseAll` | 160 | 83 | 533 | 2 | C1, D1 |
| B2 | R2 | `Fam.Low`, contributed `Low`; `LowStart`, `LowInit` | 350 | 112 | 768 | 2 | C1, D1 |
| B3a | R2 | `Fam.Active`, `Fam.Tau` (stand-alone) | 320 | 2 new | 80 | 1 | any leg |
| B3b | R2 | `LowFourier` | 230 | 241 | 1,509 | 4 | C1, D1 |
| B4 | R2 | `LowMix`, `LowTransfer`, `LowExterior`, `LowComplete` | 270 | 114 | 783 | 2 | C1, D1 |
| C1 | R2 | `Fam.NoSmall`; `AuxDistribution` | 255 | 223 | 1,180 | 3 | B1 to B4, G1, G2 |
| C2 | R2 | `Fam.Separate`; `AuxSlopes`, `AuxDense`, `AuxCentered`, `AuxSelection`, four `Middle*` | 300 | 163 | 857 | 3 | nothing |
| C3 | R2 | contributed `Retention`, `Selection`, `Pool`; `Fam.Cast`; 14 `Upper*`, `Bucket*` modules | 295 | 116 | 595 | 2 | nothing |
| E1 | R2 | `F3`, `sites_F3`, targets, check files | 150 | 2 | 11 | 1 | nothing (last) |
| D1 | R3 | contributed `Separate`, `Band`, `Slack`; `AuxSlopes`, `AuxDense` | 200 | 163 | 857 | 3 | B1 to B4, G1, G2 |
| D2 | R3 | rates in `LowMix` to `LowComplete`; `F3'`, its sites and targets | 180 | 114 | 783 | 2 | nothing |
| G1 | R4 | `Fam.Low`, `LowStart`: the low start at 2 and 3 | 200 | 112 | 768 | 2 | C1, D1 |
| G2 | R4 | `Fam.Active`, `Fam.Tau`, `LowFourier`, `LowMix`: p ∈ {2, 3}, nine components | 200 | 241 | 1,509 | 4 | C1, D1 |
| G3 | R4 | `F16`, `sites_F16`, targets, check files | 150 | 2 | 11 | 1 | nothing (last) |

| stage | legs | est. lines | compile, one clean pass | wall time [J] |
|---|---|---|---|---|
| R1 | 2 | 520 | 1,786 s | about 1.5 h |
| R2 | 9 proving and 1 reading | 2,330 | 6,316 s | about 6.5 h in sequence; about 5 h with the B and C chains side by side |
| R3 | 2 | 380 | 1,640 s | about 1.5 h |
| R4 | 3 | 550 | 2,288 s | about 2 h |
| all | 16 proving, 1 reading | 3,780 | 12,030 s (3.3 h) | about 11.5 h |

Wall time per leg [J]: 25 to 35 minutes of writing and single-module compiles (the program's measured rate for
proving legs is 10 to 40 minutes for 300 to 900 lines) plus 1.3 times the clean pass of its set. It is agent time;
it needs eventeo up and the compile lock, which other lines share. "Side by side": two agents in two working trees
(the driver would take the tree from a variable: about ten lines, not made here); the lock serialises compiles, so
the gain is proving time only. Order: A1, A2; B0 to B4 and C1 to C3 in import order; E1; D1, D2; G1, G2, G3.

## 5. Set-up on eventeo, staleness, driver

- `~/research/nice1-fam/base/`: a read-only snapshot (write bits removed) of the port at commit `4b7358e`: its sources
  and its compiled outputs (the audit's, overlaid by the port's: 498 files). Copying them is sound as far as the port's
  own records are: before the copy the port's script reported 498 modules, 0 stale, on a clean tree; the exception is
  two leaves (§6.1). Same Lean and Mathlib (the port's search path file, copied).
- `~/research/nice1-fam/tree/`: the sources under their own git repository, no remote, nothing pushed: branch `main`
  (commit `81b9b1c`, the port's sources) and branch `pilot` (commit `82c2daa`). `build/` holds only modules compiled
  here (empty now; the pilot's five outputs are kept in `build-pilot/`); Lean searches `build/` before `base/build`.
- **Staleness** (`stale.py`, the port's script with its import parser corrected, §6.1): a module is valid if it has
  no output of its own and its source and those of all its imports equal the snapshot's, or if it has one, with a
  record `done/<module>.rec` holding the sha256 of the current source, and every import is valid and not newer.
  `STALE.txt` is every other module, in import order, rewritten after each compile; now: 0 lines.
- **Driver** `fam.sh` (from the port's `port.sh`; in `n13/`): `fam.sh MODULE…`, `--stale` (everything stale, in
  import order), `--one MODULE`. Each module in a Lean process of its own under the lock `~/research/pr-lean.lock`
  (wait at most 60 s), `nice -n 10`, a memory cap of 12 GiB, a timeout of 560 s less the time used; no module starts
  after 420 s; a module with a stale import is refused; a `sorry` is a failure; it stops at the first failure; a log
  per module and a line per compile in `fam.log`. A new module is a line in `order.txt`. `check.sh fam|base FILE.lean`
  compiles a check file likewise against the working build or the snapshot. Tested: eight calls. No `lake` was run.
- The patch: `~/projects/nice/scratchpad/2026-12-nice1-port/fam-pilot.patch` on ivory (three files, 180 lines), and
  nowhere else off eventeo. `n13/` holds scripts, tables, logs and two check files of ours that name declarations only.

## 6. Doubts and questions for the coordinator

1. **The port's staleness script misses imports [C].** Its parser stops at the second line of a head comment of
   several lines, so four modules had no imports in its graph (`AuditR3`, `AuditR3Cor`, `NicenessConjectures.Lemmas`,
   `NicenessConjectures.Statements`). Consequence in the port's tree: `AuditR3` and `AuditR3Cor` were never recompiled
   against the port's `Joined` and `Corollaries` (their only outputs are the audit's of 12-24; the two imports differ
   from the audit's and were compiled on 12-26), while `STALE.txt` says 0. They are leaves: no theorem of Z12.7 or
   Z12.8 depends on them, but "0 stale" in the port holds only up to these two. Corrected script: `n13/stale.py`; leg
   A1 recompiles both (they are downstream of `Joint`). Not tested: whether they compile against the port's sources
   (the budget of eight was spent). This report's numbers are from the corrected graph (before: 290 modules, 1,704 s).
2. **R3 is more than the rewiring of place 3 [R, J].** With components only above b^(1/40) the transfer gains
   b^(−11/10) per step (b^(−1/10) in all), so the port's statements `block_step` (1/b³), `transfer` (1/b²),
   `high_first` and the budget of `independent_bound` cannot stand as they are; check A of 200 says so in words, and
   its list G1′ names declarations of place 3 only. The design gives the rate as a parameter from leg B4 on, and R3
   its own leg D2. Above b^(1/10) the present statements hold as they are.
3. **The reduction at b = 2ℓ [R].** `BridgeInput` over those bases is false (Z12.13), so R1 instantiated there checks
   Z12.12's reduction as first stated, which is empty. The form that is not empty needs a weaker `bridge` field (the
   common phased character of Z12.13) and six declarations restated (`near_bound`, `common_of_split`, `sparse_band`,
   `common_of_character`, `two_bands`, `sparse_of_bridge`): a leg of 200 to 300 lines [J], not counted. Wanted in R1?
4. **The transfer needs no new formalisation of Proposition TV [R for the statements, J for the rest].** N12.3 rests
   on a proposition that exists on paper with one referee derivation; the package's compiled chain
   (`fejer_majorants`, `energyCap`, `padError`, `low_pair_bound`, `weighted_line`, `block_mix`, `block_step`,
   `adjacent`, `transfer`) is its Lean form. The base enters that chain through three things: moduli written as powers
   of the prime, the count `pp_active_count`, and a bound on the number of divisors of b^r. Leg B0 must confirm this
   by reading before B3b starts; if the prime enters elsewhere, B3b and the R2 estimate grow: the plan's largest risk.
5. **Place 4 by the contributed joint retention already in R2 [J].** It is prime-free and compiled, and replaces the
   paper lemmas of Z12.15 for that place; the upper field then holds for every family. The price: `Retained`,
   `discarded`, `badD`, `Plenty` change their rule for prime powers too (not instances; at most 610 declarations
   downstream; the targets do not name them). If instances are wanted, the rule becomes a parameter (about 40 lines).
6. **N12.5 is formalised in R2 only to be replaced in R3 [J].** `band_separate` holds at every base and is compiled.
   Question: wire it in leg C2 at once (R2 then reaches q ≤ p³⁹ on the middle side; leg D1 and about 110 lines fall
   away; D2 remains)?
7. Lesser points [R]: `no_smallAC` in its general form is false at composite b (N12.4 is about 3cj + A·a), so
   `BoxAC.powers` becomes the non-divisibility its reader uses; Z12.16's low start contains N12.2: formalised once.

## 7. Limits and slips

- Criterion (a) rests on scripts and on reading the four sites and the pilot's slice, not on a reading of all 64
  consumers; the scripts match short names, so collisions can only add uses, but a use through a renamed hypothesis
  inside a tactic block would be seen only by the compile of R1.
- Not read, against the brief: the two NOTES.md of the contributed results, the two CHECK-B reports, the referee and
  cross reports of N12. The wirings of §3 rest on the two CHECK-A reports and on the package's statements.
- This report was a stub from 14:24 UTC until this write; it was not kept current from the first quarter of an hour.
- Line estimates are judgement; only what §2 lists compiled. The pilot leaves 18 linter warnings in `band_of`.
- The view `chk/` on eventeo holds three symbolic links with absolute targets. On ivory this leg wrote nothing under
  /tmp; the harness may keep long tool outputs in its own folder there.
