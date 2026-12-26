# N3: dependency closure of the outside existence proof, and what an odd-prime-power version must touch

Report of leg N3 (`Z12/BRIEF-N3.md`). Working files: `Z12/n3/` on ivory, `~/research/n3/` on eventeo. One agent,
alone. Labels: **[C]** read off the compiled environment by our own Lean file; **[R]** read in the audit's tables or
in source text; **[J]** judgement.

## State and next step

- 2026-12-26 06:30 UTC (`date -u`): brief, rules, N2 §0, §1, §3, §4 and `AUDIT-LEAN.md` read. eventeo woken
  (06:31), hold file `~/research/keep-up.n3` created.
- 06:33–06:38 UTC: three compiles of `n3/N3Closure.lean` under the lock (one failed on a type annotation of mine,
  39 s; two ran, 103 s and 101 s). Outputs copied to `Z12/n3/`. 06:41: tables and §1–§5 below written.
- 06:42:40 UTC: hold file removed, `off_if_idle.sh` run on eventeo ("eventeo powering off"). Nothing of mine runs on
  ivory or eventeo (`ps` read after). The leg is finished. Next step: none of mine.

## 0. Verdict against the kill criterion

**The line continues: both conditions hold.** (a) Every declaration in the closure of
`Niceness.Audit.Corollaries.every_large_base` that consumes the family, `Even`/`Odd` of a variable, `Dyadic`, or an
equation `x = 2^y` falls under a leaf A1–A11, a pass-through of Table B, a row D1–D6 of Table D, or (three
declarations, all in the conjectures' author's corollary files that N2 did not read) a kind N2 already replaced
(A10 and A14). No consumer of an unlisted kind was found [C, with the limits of §5]. (b) **D10 is outside the
closure**: no declaration of `AuxInclusion` is in the closure of any of the five roots; nor are `divisor_rate`,
`loss_dichotomy`, `cancel_two`, the `AuxParameters` statements (D7), `guard_bounds`, `power_phase`, `phase_decay`,
`combined` (D8). So the q⁶ ∣ b block argument needs no replacement for b = p … p⁵ [C]. The only sub-digit scales in
the closure are the q³ ∣ b of `LowStart` (A6–A7) and `LowArithmetic` (D1), both replaced by N2's Lemma 2.7.

## 1. The measurement [C]

- File `n3/N3Closure.lean` (ours, proves nothing): imports `Audit` and `Corollaries` from the audit's compiled tree
  (`~/research/nice1-audit/build`, read only; same `LEAN_PATH`, no lake, nothing rebuilt), computes the closure
  (type and value constants, transitively, with constructors and recursors; the audit's method) of five roots,
  and for every project declaration in their union walks the whole proof term. For each binder (λ, ∀, let,
  anywhere in the term) whose type is DIRECTLY `b ∈ powTwoFamily` (F), `Even x` / `Odd x` / `Dyadic x` (E/O/Y, x a
  variable `v` or a term `t`), or `x = 2^y` (Q), it records the head of every application that receives the
  binder. A head whose own type carries the same kind of hypothesis is a pass-through; a bound variable (an
  assumed estimate `∀ b ∈ family, …`) counts as pass-through; anything else (`Exists.casesOn`, `congrArg`, `▸`,
  `omega`'s `ofNat_congr`, a Mathlib lemma) is a CONSUMPTION. No term exceeded the walk budget.
- Outputs: `n3/n3-direct.tsv` (7,743 rows: module, kind, name, membership in each closure, flags of type and value,
  source lines, binders, passes, consumptions), `n3/n3-decls.tsv` (first run, flags nested as well),
  `n3/analyse.py` → `n3/analyse.out`, `n3/consumers.txt`, compile logs `n3/out.log`, `n3/out2.log`, `n3/run.log`.

| Root | Constants | In the package (project modules) | Modules |
|---|---|---|---|
| `Corollaries.every_large_base` (a nice number in every large 2^k) | 58,831 | 7,666 (4,601 not auxiliary) | 466 |
| `Corollaries.many_nice` (11·M ≤ 25·#nice) | 58,790 | 7,626 | 465 |
| `Corollaries.eventual_bounds` | 58,741 | 7,581 | 465 |
| `Joint.finite_bounds` (Bounds ⟹ 11·M ≤ 25·observed ≤ 41·M) | 19,312 | 210 | 11 |
| `conjecture_one` (bare inequality) | 58,871 | 7,696 | 469 |

The two big closures equal the audit's (7,666 and 7,696) [C against R]. Of the package's 17,462 declarations the
existence closure holds 7,666 (44 %), 40,502 source lines in its 4,601 named declarations.

## 2. The consumers of the family in the closure of `every_large_base` [C; rows R]

74 declarations (auxiliary `._proof_N` folded into their parent), 1,873 source lines in all. Kinds: F membership
opened, Ev/Ot parity, Yv `Dyadic`, Qv `x = 2^y` with x a variable, Qt with x a term.

| Declarations (module) | Kind | N2 row | Status |
|---|---|---|---|
| `fraction_props` (SeparationPair) | F Qv | A2 | listed |
| `clear_dyadic`, `reduced_mem` (ClearDyadic) | F Qv Ot | A3 | listed |
| `rep_mem` (Diagonal) | Ev Ot | A4 | listed |
| `alphabet_gap` (PermAlphabet) | Ev | A5 | listed |
| `split_diff`, `low_failures` (LowStart) | Qv | A6–A7 | listed |
| `legal_bands` (Bands) | F Qv | A9 | listed |
| `full_sieve`, `band_count` (LowSieve); `sieve_lower` (Sieve) | F Q Ev | A10 | listed |
| `dual_cover` (IntegralCover) | F Qv | A11 | listed |
| `hist_swap` (Joint), `inventory_sum` (TokenKernel), `inventory_weight` (Compatibility) | Ev | A12 | listed; see §3 |
| `eventual_exterior`, `class_estimate`, `high_law`, `exterior_bound`, `exponent_cutoff` (LowComplete); `band` (MiddleBand); `upper_estimate` (UpperComplete); `bridge_input`, `bridge_at` (SparseAll) | F Qv | A13 / B | listed |
| `coefficient_of_indicator` (IntegralConclusion); `permutation_l1`, `mixing_exponential` (MixingTheorem) | F Qv | A14 | listed |
| `exterior`, `high_first`, `independent_bound` (LowExterior); `inventory_start`, `mean_start` (LowInit); `block_step`, `transfer` (LowTransfer); `block_mix` (LowMix); `large_base`, `bad_heads`, `head_initial`, `head_band` (LowHeadInit); `selected` (MiddleSelected); `Dyadic.mul/.pow/.pos/.dvd`, `Window.retained` (UpperSlopePowers) | Qv Qt Yv | B (A6–A8, A13) | listed |
| `weighted_line` (LowMix; `b^(k+1) = 2^e`) | Qt | Table C c1a (LowMix) | listed by module only |
| `regular_cost`, `block_slopes` (LowArithmetic) | Qv | D1 | `regular_cost` listed; `block_slopes` by module |
| `dyadic_three` (LowArithmetic), `Retained.no_small` (UpperSlopeDelta) | Qv | D2 | listed |
| `dyadic_divisors`, `cost_square` (LowFourier) | Qv Qt | D3 | `cost_square` by module only |
| `ready`, `root_cap`, `span_bounds`, `build_band`, `block_card`, `band_index` (LowBand); `leading_transfer`, `one_drop`, `bounded_drop` (LowHead) | Qt Qv (sizes `b = 2^s`) | D4 | 5 of 9 named; the rest by module |
| `boundAL` (Tariff) | Qv | D5 | listed |
| `denseAH`, `ratiosAH` (AuxDense); `ScaleAC.box` (AuxDistribution); `baseAI` (AuxSelection); `drop_shift` (AuxVertical); `smallAG`, `ratio_powAG`, `separateAG`, `section15AG` (AuxSlopes) | Qv | D6 | the AuxSlopes four counted, not named |
| `A_pos`, `digitSum_of_dvd` (SievePos, author's corollary file) | F Qt Qv Ev | **NOT LISTED**; kind A10 (k mod 4 cases; multiples of b − 1 in the digit-sum class) | replacement exists: N2 Lemmas 2.3, 2.4 (class of (b − 3)/2) |
| `many_nice` (Corollaries, author's) | F Qv | **NOT LISTED**; kind A14 (opens the family only to give `Even b` to `finite_bounds`) | replacement: as A12, §3 |
| `eventual_bounds`, `every_large_base` (Corollaries) | F | pass-through to an assumed estimate | — |

Counts: **71 listed** (by name or as named Table-B/D rows; 11 of them only by module or by count), **3 NOT LISTED**
(all in the author's two corollary files, which N2 did not read), **0 of an unlisted kind**. Excluded as not about b
(read): 21 declarations with `Even` of a term (parity of a cube-vertex set: `Dual`, `Carry*`, `IntegralNet`,
`ManyLayer`, `UpperDerivative`, `AuxCentered.faceAH`; N2 §1.4) and four `2^_` equations not about b (`choose_twoAC`,
`cubePower_scale`, `mixed_local`, `sign_scale`). Also 2-adic but without a binder of these kinds (V: `2^_ ∣ _` in the
type): `dyadic_split` (LowArithmetic; also used by LowFourier and AuxSlopes) and nine LowFourier statements
(`mode_block`, `primitive_modes`, `mode_reduction`, `active_count`, `actual_mixing`, `weighted_mixing`,
`reduced_low_mixing`, `dyadic_transfer_bound`, `low_pair_bound`): D3 and Lemma 2.8, 218 lines.

## 3. D7 to D10, and one correction to N2

- **D7** (`AuxParameters`): 0 declarations in any closure. **Out.**
- **D8**: `guard_bounds`, `power_phase`, `phase_decay` (AuxGuardPhases), `combined` (AuxEntropy): out. In the
  closure from these modules only `point`, `point_unit` and `χ`, none a consumer. **Out.**
- **D9**: `separated` and `cancel_two` of AuxSquare: out. AuxSquare has 18 declarations in the closure
  (`complex_blocks`, `remove_weight`, `near_powers`, `cuts`…), none a consumer. **Out.**
- **D10**: `AuxInclusion` 0 of 239 declarations in the closure; `unitsZ`, `baseZ`, `prefixZ`, `stepZ`, `lowZ`,
  `budgetZ`, `divisor_rate`, `loss_dichotomy` and the modules `AuxAvoidance`, `AuxComparison`, `AuxReserved`,
  `AuxUntwisted` are in no closure. **Out.** Its statement (`baseZ … (hq : q=2^a) (h4 : 4 ≤ q) (hd : q^6 ∣ b)`) is
  therefore not needed, and the question of a q with q⁶ ∣ b at b = p^a, a ≤ 5, does not arise. The only q-scales
  consumed are q³ ∣ b in LowStart and LowArithmetic (A6–A8, D1), for which Lemma 2.7 (valuations) stands.
- **Correction to N2's A12 ("NOT needed")**: `hist_swap`, `inventory_sum`, `inventory_weight` ARE in the closure of
  `every_large_base`, and `hist_swap` and `inventory_sum` are already in the 210-declaration closure of
  `finite_bounds`, whose statement takes `Even b`. Mathematically N2 may be right that the target `none` needs no
  parity, but a port cannot drop them: `finite_bounds` and the three declarations must be restated for the
  pandigital target (or split by target). A restatement, not a new argument [J].

## 4. Port estimate (measured counts; hours not estimated here) [C, J where marked]

- **Statements to restate**: 216 named declarations in the closure have F, Y, a `x = 2^y` binder, `Even` or `Odd`
  in their type (F 92, Q 78, E 46, Y 12, O 1; 4,523 source lines including proofs); 63 of them are consumers and
  **153 only pass the hypothesis on** (signature change, proof unchanged up to renaming). Add the 11 V-type 2-adic
  statements (218 lines) and the definitions `powTwoFamily`, `Dyadic`, `Joint.fractions`.
- **Proofs touched**: the 74 consumers, 1,873 lines. Of these, by kind [J from the rows]: mechanical (A13/B
  pass-throughs that open `b = 2^s` for exponent identities or sizes, c1a/c1b: about 45 declarations, ≈ 1,100
  lines); arithmetic of p in place of 2 with a written lemma (A1–A5, A9–A11, D2, D3, D5, D6, Dyadic: ≈ 22, ≈ 550
  lines); new argument (A6–A8 + D1, Lemma 2.7: `split_diff`, `low_failures`, `regular_cost`, `block_slopes`,
  `dyadic_three` and the LowStart/LowArithmetic chain, modules of 184 + 408 lines); restated for the pandigital
  target (A12 trio + `finite_bounds`, `many_nice`: ≈ 100 lines). The D3 LowFourier statements (module 2,142 lines)
  are stated with moduli 2^e: their proofs were not read, so their part of the cost is the least certain.
- **Total touched** [J]: about 290 declarations restated (216 + 11 + definitions + the 4 statements of A12/`finite_bounds`
  as split), of which 74 to 85 get new or adapted proofs; ≈ 2,100 lines of proof (1,873 + 218) plus ≈ 300 lines
  of signatures, out of 40,502 lines in the closure (≈ 6 %). The constant and thresholds are re-derived by the
  compiler, not by hand.
- **First three leaves in port order** [J], bottom-up in the import order so that each compiles before its users:
  1. **A1–A4 denominators** (`Joint.fractions` with "coprime to p" for "odd"; `fraction_props`, `reduced_mem`,
     `clear_dyadic`, `rep_mem`; Lemma 2.5): `fractions` is a definition under nearly every module.
  2. **The low initialisation A6–A8 with D1** (`LowArithmetic` → `LowStart`; Lemma 2.7): the only leaf with a
     new argument, and lowest in the regenerated import chain; do it early so a failure stops the port cheaply.
  3. **A9 + A10 + the author's `A_pos`** (bands and sieve size; Lemmas 2.2–2.4). Taking p ≠ 5 first keeps the
     package's three bands, so `legal_bands` becomes `5 ∤ b`; the fourth band of p = 5 is a later step.

## 5. Limits and slips

- The binder walk sees hypotheses by type at the binder. A use of the family through a STRUCTURE FIELD
  (e.g. `BaseAG.dy`, `ScaleAC` fields) is seen only where the field's value is bound to a variable (as in
  `smallAG`, `box`); a 2-specific fact used inside `decide`/`norm_num` with no binder (a literal `24 ≤ 2^5`) is not
  seen. The closure itself is exact. Consumers were mapped to N2's rows by name and module, not by re-reading
  every proof.
- Slips: the first compile failed on a missing `Nat` annotation of mine (39 s under the lock). The first run's
  flagging counted nested quantifier ranges as consumers; corrected in the second run (both outputs kept).
- Nothing of the outside package was modified, rebuilt or copied beyond single quoted statements. Nothing pushed.
