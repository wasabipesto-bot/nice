# N2: odd admissible prime-power bases, from the outside proof of conjecture 1

Report of assignment N2 of `Z12/BRIEF-N.md`. Working files: `Z12/n2/`. Written by one agent of this program, alone.
Labels: **[P]** proved here, **[C]** computed (program and range), **[J]** judgement, **[L]** a lead from elsewhere (a
statement of the outside Lean package or of the outside paper, read by me, not compiled, not re-proved; until
`Z12/AUDIT-LEAN.md` has a verdict every statement about the package is [L]).

## State and next step

- 2026-12-24 05:02 UTC (`date -u`): file created. Read so far: `Z12/BRIEF-N.md`, `TOOLS/IVORY-RULES.md`, the rules of
  `W3/BRIEF.md`, `Z12/CONSEQUENCES.md` in full, the interim `Z12/READING-MATH.md`, the author's README of the
  package. Nothing is claimed yet.
- 2026-12-24 05:07 UTC (`date -u`): read the package's `README.md`, `GUIDE.md`, all eight `notes/*.md`, `Joint.lean`,
  `FiniteBound.lean`, `Assembly.lean`, `Bands.lean`, heads of `ClearDyadic.lean`, `SeparationPair.lean`,
  `IntegralCover.lean`, `LowSieve.lean`; `Z3/READING-PAPER.md` in full. Text censuses made (`n2/census.py`,
  `n2/uses.py`, `n2/interface.py` and their outputs in `n2/`).
- 2026-12-24 05:19 UTC (`date -u`): §1 (the table of kinds) is written below. Read in addition: `LowStart.lean`,
  `LowComplete.lean`, `IntegralEntropy.lean`, `IntegralCompress.lean`, `UpperSlopePowers.lean` in full; parts of
  `LowMix`, `PermAlphabet`, `Compatibility`, `Diagonal`, `TokenKernel`, `IntegralNet`, `IntegralMatrix`,
  `IntegralSparse`, `Dual`, `UpperSlopeDelta`, `MiddleBand`, `UpperComplete`, `PermBands`, `ManyAddresses`,
  `MixConstants`, `MiddlePositions`; of the regenerated layer parts of `LowArithmetic`, `LowFourier`, `LowBand`,
  `Tariff`, `AuxSlopes`, `AuxDense`, `AuxSelection`, `AuxDistribution`, `AuxVertical`.
- Next step: write §2 (the replacement lemmas, each with its proof), then read the outside paper's sections for §3,
  then §4 (the result: the exact list of what is missing).
- Nothing of mine runs anywhere. No PID recorded. The M4 and eventeo were not used.

## 0. Result in brief

(Filled in at the end; see §4.)

## 1. Every use of the family and of evenness in the package, sorted into kinds

All statements about the package in this section are **[L]**: read in the pinned copy
`Z12/src-df752ab/conjectures/submissions/1-perfperfperf/Niceness-1-Lean-494/` (452 `.lean` files, 39,088 lines
[C, `wc`]) and in the regenerated conjecture-3 layer `Z12/audit-lean/gen39/` (39 modules, 60,746 lines [C]), as
text. Nothing was compiled or run.

### 1.0 How the table was made [C]

- `n2/census.py` lists every declaration whose text matches one of: `powTwoFamily`; `b = 2^…` or `Dyadic`;
  `Even`, `Odd`, `% 2`, `2 ∣`; `b / 2`; `Coprime`/`gcd`. Outputs `n2/census-pkg.tsv` (428 declarations),
  `n2/census-gen39.tsv` (543).
- `n2/uses.py` lists, for every declaration that has a HYPOTHESIS of the form `_ ∈ powTwoFamily`, `Even _`,
  `_ = 2^_`, `Dyadic _`, `Odd _`, the lines of its proof in which that hypothesis is named. Outputs
  `n2/uses-pkg.txt` (181 declarations), `n2/uses-gen39.txt` (235 declarations). A hypothesis is CONSUMED where it is
  destructured (`obtain ⟨k,…⟩ := hf`, `rw [he]`); everywhere else it is only handed to another lemma.
- `n2/interface.py` lists which declarations of the regenerated layer are named from the archive files
  (`n2/interface.tsv`).
- Counts by plain `grep` over the archive files: `powTwoFamily` in 72 files (136 lines); `Even` in 38 files (88
  lines); `Odd` 2 files; `Dyadic` 10 files (19 lines); `b = 2^` 13 files (27 lines); `% 2` 1 file (`Joint.lean`).
  In the regenerated layer: `powTwoFamily` in 2 files; `b = 2^` in 21 files (205 lines).
- Limits: text patterns, not elaborated terms. A use through `omega`/`simp` with a hypothesis in the local context
  that is not named on the line is not seen by `uses.py`; I closed this gap for the leaves by reading each leaf's
  proof (the files are named in the State section), not for the 235 declarations of the regenerated layer, which
  are sorted by their statements and by samples (§1.5).

### 1.1 Table A: the leaves (declarations where the family or evenness is actually consumed)

"Needed" = needed for the statement aimed at (pandigital target `none` only, lower bound only).

| # | Kind | File : declaration | What is used | Needed |
|---|---|---|---|---|
| A1 | denominators coprime to b | `Joint.lean` : `Joint.fractions` (definition) | the frequency set is all reduced u₁/u₂ with u₂ ≤ height = ⌊e^(C₀b)⌋ and `u.2 % 2 = 1` (odd denominator) | yes |
| A2 | denominators coprime to b | `SeparationPair.lean` : `Joint.fraction_props` | b = 2^k and u₂ odd ⟹ `b.Coprime u.2` | yes |
| A3 | denominators coprime to b | `ClearDyadic.lean` : `SparseWork.reduced_mem` (`hd : Odd d`), `SparseWork.clear_dyadic` | every q ≤ height ≤ b^a is 2^i·d with d odd (`Nat.exists_eq_two_pow_mul_odd`); 2^i ≤ b^a = 2^(ka) ⟹ 2^i ∣ b^a; hence r·b^a/q ≡ a point of the spectrum mod 1 | yes |
| A4 | denominators coprime to b | `Diagonal.lean` : `Perm.rep_mem` | b even ⟹ b − 1 odd ⟹ every reduced a/(b − 1) lies in `fractions` | yes |
| A5 | even split of the alphabet | `PermAlphabet.lean` : `Perm.alphabet_gap` | b = a + a; the sum Σ_{d<b} e(xd) is (1 + e(xa))·Σ_{d<a} e(xd); gives ‖·‖ ≤ (199/200)·b for 1/10 ≤ \|x\|b, \|x\| ≤ 1/2 | yes |
| A6 | 2-adic root counts, low initialisation | `LowStart.lean` : `split_diff`, `unit_square`, `unit_cube` (hypothesis `q = 2^a`, `q^3 ∣ b`) | among q consecutive roots at most 2 have a given last digit of the square and at most 3 of the cube (difference of two/three roots divisible by a power of 2) | yes |
| A7 | 2-adic root counts, low initialisation | `LowStart.lean` : `low_failures` (`he : b = 2^s`, `6 ≤ s`) | the scale q = 2^⌊s/3⌋ with q³ ∣ b; failure count ≤ b^k·startCost/q | yes |
| A8 | 2-adic root counts, low initialisation | regenerated `LowArithmetic.lean` : `dyadic_split`, `units_separate`, `step_cost`, `regular_cost` (named from `LowStart`) | 2^(a+c) ∣ xy ⟹ 2^a ∣ x ∨ 2^c ∣ y; regular roots (q ∤ x, q ∤ x − 1, q ∤ 3x − 2); `Coprime 2 3` to pass from q ∤ x to q ∤ 3x | yes |
| A9 | other: band structure | `Bands.lean` : `Joint.legal_bands` | b = 2^k ⟹ 5 ∤ b ⟹ b ≠ 5·rootLen b ⟹ only THREE length patterns (len n², len n³) | yes |
| A10 | other: size of the sieve | `LowSieve.lean` : `Low.full_sieve`, with `band_count`, `band_two`, `band_three` (`Even b`) and `Sieve.lean` : `sieve_lower` (`Even b`, b = c²) | k mod 4 ∈ {1, 2, 3} ⟹ b mod 5 ∈ {2, 4, 3}; b even ⟹ b(b−1)/2 ≡ 0 mod (b − 1) ⟹ the multiples of b − 1 lie in the digit-sum class ⟹ \|A_b\| ≥ b^(L−2) | yes |
| A11 | other: block size of the net | `IntegralCover.lean` : `Circle.dual_cover` | a fixed block size D = 2^k divides b = 2^n (`B * D = b`, `Fin B × Fin D ≃ Fin b`) | yes |
| A12 | other: label pairs of the swap targets | `Joint.lean` : `qty`, `hist_swap`; `Compatibility.lean` : `inventory_weight`; `TokenKernel.lean` : `Joint.inventory_sum`; `Levels.lean` : `swaps`, `evens`, `odds`, `HasProfile`, `atLevel_zero_iff_nice`, `card_swaps`, `mem_*`; `Assembly.lean` : `multiplicity`; `IntegralJoint.lean` : `inventory_exceptional`; `Exact.lean` : `last_two_labels_expanded` | b = 2m: the labels d ↦ ⌊d/2⌋ pair the digits; a swap target (i, j) doubles one pair and omits another | NO: for the target `none` each of these is used without evenness (the inventory is "every digit once", its sum is b for every b) |
| A13 | other: the hypothesis `b = 2^s` handed to the regenerated layer | obtained in `LowComplete.lean` : `Low.eventual_exterior`; `MiddleBand.lean` : `band` (`dy : ∃ u, b = 2^u`); `UpperComplete.lean` : `upper_estimate` (`Dyadic b`); the caller of `SparseAll.bridge_at` | see Table C (§1.5) for what the regenerated layer does with it | yes |
| A14 | other: `Even b`, `2 ≤ b` derived from the family for the statements | `FiniteBound.finite_conclusion`, `Joint.uniform_of_projection`, `Levels.conj1_of_profiles`, `IntegralConclusion.coefficient_of_indicator`, `MixingTheorem.permutation_l1`, `mixing_exponential`, `TokenKernel.pointwise_of_tokens`, `Consequences.aggregate_error`, `LowComplete.high_law`, `LowExterior.independent_bound`, `exterior`, `LowInit.inventory_start`, `inventory_low`, `Sieve.big_square_base`, `Ratio.sieve_pos_on_family` | `even_two.pow_of_ne_zero`, `Nat.lt_two_pow_self`: only to feed A4, A5, A10, A12 | only through A4, A5, A10 |

### 1.2 Table B: declarations that only pass the hypothesis on, by the leaf they reach [L, C]

(From `n2/uses-pkg.txt`; a declaration is listed under every leaf it reaches directly.)

| Reaches | File : declarations |
|---|---|
| A2 `fraction_props` | `BlockPairs` : `spaced_sub`, `spaced_choice`; `BridgeWeights` : `factor_weight`; `Decode` : `decode`; `InnerMass` : `sample_l1`; `LargeSieve` : `separated_reduced`; `SeparationPair` : `diag_of_coincidence`. Behind these: `BlockPairs.block_witness`; `BlockSeries.block_series`; `SignedBlocks.decode_inj`; `BridgeIdentity.shifted_formula`, `compare_formula`; `BridgeConclusion.shifted_band`, `sparse_band`; `LargeSieve.large_sieve`; `LargeSievePair.large_sieve_pair`; `InnerMass.sample_l2`; `GridGram.echo_off`; `GridRestore.restore`; `PermMasks.masked_energy`, `reserved_masks`, `absolute_masks`, `absolute_four_blocks`; `PermMass.segment_energy`, `dense_bound`; `PermExterior.exterior_shifted`, `exterior_bound`; `PermProjection.complex_projection_bound`, `real_projection_bound`, `projected_mask_bound`; `PermInside.inside_bound`; `PermFar.projected_far`; `PermMany.many_band`; `MixingRange.decay_per_pair`, `permutation_numerical`; `SparseSeries.sum_at_ref`, `sparse_bound`; `MixBoth.two_ranges` |
| A3 `clear_dyadic` | `ClearDyadic` : `small_near`; `LowCoeff` : `restore_coeff`; `TierMass` : `pack`; `AssembleCut` : `make_rows`; `SparseAll` : `bridge_at` |
| A4 `rep_mem` | `Diagonal` : `diagonal_subset`, `exact_kernel`, `token_formula`, `mixing_of_error`; `SeparationPair` : `diag_of_coincidence`; `BlockSeries` : `block_series`; `FrequencySum` : `unit_frequency_estimate` |
| A5 `alphabet_gap` | `PermTokens` : `good_pair`, `weighted_pairs`, `pairs`; `PermDense` : `dense_weighted`, `dense_decay`; `PermReserve` : `reserve_decay`; `PermMass` : `dense_bound`; `MixingRange` : `decay_per_pair`; `MixBoth` : `two_ranges` |
| A6–A8 low initialisation | `LowStart` : `unit_hits`, `first_clean`, `prefix_clean`, `clean_step`, `clean_bound`; `LowInit` : `mean_start`, `inventory_start`, `inventory_low`; `LowExterior` : `independent_bound`, `exterior` |
| A9 `legal_bands` | `Bands` : `has_room`; `LowComplete` : `same_lengths`, `band_roots`, `single_class`, `class_estimate`; `SparseAll` : `all_lengths`, `bridge_at`; `ManyAddresses` : `place_lt`, `arg_grids`; `ManyRetain` : `retain_band`; `MiddlePositions` : `quarter`; `MixConstants` : `exterior_small`, `mix_room`; `PairedLayoutF` : `Scale.factor_eq`; `PairedLayoutChoice` : `Scale.locate`, `Scale.choose`; `PairedLayoutFinal` : `final`; `PairedLayoutWeighted` : `Scale.identify`, `Scale.weighted_bound`; `StripPieces` : `Scale.limits`, `Scale.factor_eq`; `Joined` : `Scale.identify`, `Scale.weighted_bound`, `Pick.weighted`; `PermBands` : `two_bands`, `functional_bound`, `long_cores`; `WeylMasked` : `mask_sizes`, `masked_average`; `WeightedRows` : `response_saves`; `AssembleCut` : `apply_rows`; through `has_room`: `FiniteBound.finite_bounds`, `IntegralConclusion.coefficient_of_indicator`, `LowSieve.decouple_relative`, `PermFar.projected_far`, `PermMany.many_band` |
| A10 `full_sieve` | `LowSieve` : `decouple_relative`; `ManyTail` : `tail_cost`; `MiddleRate` : `normalize`; `UpperNormalize` : `normalize`; `PairedNormalize` : `normalize`; `WeylMasked` : `mask_sizes`, `normalization`; `MiddleBand` : `band` |
| A11 `dual_cover` | `IntegralProducts` : `uniform_approx`, `coefficient_from_products`; `IntegralConclusion` : `coefficient_from_masks` |
| A12 swap labels (not needed) | `Joint` : `extract`, `actual_extract`, `projected_extract`, `discrepancy_eq`; `Words` : `test_indicator`, `rewrite_indicator`, `sum_words`; `IntegralJoint` : `sample_indicator`, `observed_apply`, `value_apply`, `functional_eq`; `TokenKernel` : `size_facts`, `local_as_sum`, `local_tokens`; `Compatibility` : `actual_compatible`, `residual_card`, `freq_read`, `order_mod`; `Diagonal` : `order_card`, `token_formula`; `PermCode` : `sparse_decay`; `PermSparse` : `mark_mean`, `sparse_size`, `good_mark`, `marks`; `PermTokens` : `residual_mean`, `good_pair`, `weighted_pairs`; `PermDense` : `dense_weighted`; `LowExterior` : `low_first`; `Levels` : `q_zero_eq_niceList`, `q_one_bound`; `FiniteBound` : `finite_bounds` |
| A13 `b = 2^s` to the regenerated layer | `AssembleCut` : `make_rows`; `TierMass` : `pack`; `LowComplete` : `single_class`, `class_estimate`, `high_law`, `exterior_bound`, `exponent_cutoff`; `LowExterior` : `high_first`, `independent_bound`, `exterior`; `LowHeadInit` : `large_base`, `bad_heads`, `head_initial`, `head_band`; `LowInit` : `mean_start`, `inventory_start`, `inventory_low`; `LowMix` : `block_mix`; `LowTransfer` : `block_step`, `adjacent`, `transfer`; `MiddleEstimate` : `estimate`, `canonical`; `MiddleSelected` : `selected`; `UpperSlopePowers` : `Dyadic` and `Dyadic.mul`, `.pow`, `.pos`, `.dvd`, `.comparable`, `Window.retained`, `Nuisance.of_cube`; `UpperSlopeDelta` : `Retained`, `Retained.no_small`; `UpperSlopeComplete` : `Blocks.dyadic_average`; `UpperSlopeEnergy` : `cell_energy`; `UpperSlopeMean` : `cell_mean`; `UpperFinal` : `cell_actual`; `UpperLayoutMoment` : `Pick.cell`; `UpperLayoutPlenty` : `Pick.plenty`, `plenty` |

### 1.3 The family as the range of a quantifier (statements "∃ B, ∀ b ∈ powTwoFamily, B ≤ b → …") [L, C]

No arithmetic of 2 is used at these places; the family is the index set of an estimate. In the odd case the index
set becomes the family 𝒪 of §2.1. `Assembly` : `PermutationEstimate`, `ExteriorEstimate`, `combined`; `Bands` :
`Mixing`, `from_three_estimates`; `BridgeInput` : `BridgeInput`; `Consequences` : `UniformCount`,
`aggregate_error`; `Exact` : `last_two_labels_expanded`; `FiniteBound` : `fixed_accuracy`;
`IntegralCharacter` : `SparseEstimate`, `FarEstimate`; `IntegralConclusion` : `coefficient_from_masks`,
`MaskEstimates`; `IntegralCover` : `dual_cover`; `IntegralProducts` : `uniform_approx`,
`coefficient_from_products`, `ManyEstimates`, `CommonEstimate`; `Joint` : `Discrepancy`, `MainEvaluation`,
`reduction`; `Levels` : `conj1_of_profiles`, `conj1_of_uniform_relative_error`; `LowComplete` :
`eventual_exterior`; `ManyLocalized` : `LocalizedStep`; `ManyRegion` : `Prior`, `Next`; `ManyRoots` :
`exceptional_roots`; `ManyWindows` : `Top`, `Transition`; `MixingTheorem` : `permutation_l1`,
`mixing_exponential`; `OneProduct` : `Remaining`; `OneRemaining` : `FixedError`; `PermActual` : `ActualMany`,
`ActualFar`; `PermInside` : `many_inside`; `Ratio` : `ratio_relative_error`, `ratio_counts_pos`, `ratio_four`,
`ratioBases`, `ratio_tendsto_four_on_family`; `Sieve` : `big_square_base`; `TokenKernel` : `TokenMixing`,
`from_tokens`.

### 1.4 Matches of the text patterns that are NOT uses of the parity of b [L, C]

- Parity of the size of a cube vertex ω (conjugation alternates along a Gowers cube): `Dual` : `vertex`,
  `split_cube`; `IntegralNet` : `oriented`; `CarryRows` : `signed`; `CarryMixed` : `paired`; `CarryTwist` :
  `cancel_phase`; `CarryWord` : `many_zero`; `ManyLayer` : `hollow_cons`. Independent of the base.
- `b / 2` as a real bound, not a label: `Strips` : `strip_outside_card`, `strip_outside_small`,
  `strip_finite_cover` (δ·b/2 positions); `Estimate` : `mainTerm_lower` (mainTerm b / 2); `GuardScales` :
  `choose_guard` (guard/2).
- `P^2 ∣ D ∨ D ∣ P^2` (the text pattern `2 ∣`): `UpperBand` : `Valid`; `UpperSlopeScale` : `obstruction`;
  `UpperSlopeTests` : `Nuisance`, `cubic_test`; `PairedSlopeOffset` : `Target.offset`, `Target.relative`
  (`A^2 ∣ U`). These are the comparability hypotheses that A13's `Dyadic` supplies (Table C, kind c2).
- The consequence layer for conjecture 1's ratio statement (`Ratio` : `scaled_sieve`, `sieve_two_mod_five`,
  `sieve_three_mod_five`, `sieve_pos_on_family`; `Levels`; `Consequences`; `Exact`): uses `Even b` as in A10 and
  A12; not needed for the lower bound at the pandigital target.

### 1.5 Table C: what the regenerated conjecture-3 layer does with `b = 2^s` [L; sorted by statements and samples]

235 declarations of the 39 regenerated modules carry a hypothesis `_ = 2^_` (`n2/uses-gen39.txt`); two modules
name `powTwoFamily`. Those named from the archive (the interface, `n2/interface.tsv`) are: `low_pair_bound`,
`rate_step` (from `LowMix`); `dyadic_split`, `units_separate`, `step_cost`, `regular_cost` (from `LowStart`);
`leading_transfer`, `root_cap`, `span_bounds`, `ready` (from `LowHeadInit`); `build_band` (from `LowComplete`);
`boundAL`, `projected_boundAL` (from `TierMass`); `denseAH`, `BaseAG` (from `MiddleDirect`); `baseAI` (from
`MiddleSelected`); `dyadic_three` (from `UpperSlopeDelta`); and, without a 2-specific hypothesis in their own
statement, the declarations of `AuxDistribution`, `AuxIteration`, `AuxLinearWords`, `AuxShiftLaws`, `AuxSlopes`,
`AuxWindowRemoval`, `AuxDense`, `AuxLegalDense`, `LowCurve`, `TariffBase`, `WeylLinear` imported by the archive.

| Kind | What `b = 2^s` (or `R = 2^k`, `W = 2^e`, `M = 2^e`) is used for | Where seen (samples read) | Odd replacement |
|---|---|---|---|
| c1 "s as a ruler" | sizes and exponent arithmetic only: s = log₂ b, `b^k = 2^(s·k)`, `Nat.lt_two_pow_self`, thresholds `8192 ≤ s`, `120000 ≤ s`, `256 ≤ b`; `Tariff.boundAL` uses only `b ≤ 2^s` (`productAL (bs : b ≤ 2^s)`) | `Tariff`, `LowBand` (`bandBlock s h := 2^(s·h/6 − s − 1)`), `LowHeadInit.large_base`, `LowComplete.exponent_cutoff` | sizes in terms of log b; §2.9 [J] |
| c2 prime-power scales | two scales that are powers of 2 are comparable by divisibility; a power of 2 dividing a product splits between the factors (`dyadic_split`, `dyadic_three`); `drop_shift` (`M = 2^e`, `R = 2^r`, R ∤ u, M ∣ a·u ⟹ M ∣ a·R); `no_smallAC`; `BaseAG.dy`, `denseAH (dw : ∃ e, W = 2^e)`; archive `UpperSlope.Dyadic` | `AuxVertical`, `AuxDistribution`, `AuxSlopes`, `AuxDense`, `AuxSelection.baseAI`, `UpperSlopePowers`, `UpperSlopeDelta` | powers of p: §2.7 [P] |
| c3 2-adic counts of roots and slopes | number of x mod 2^e with 2^e ∣ 2ux + 3vx² (`active_count`, `speed`), mode reduction (`mode_block`, `primitive_modes`, `mode_reduction`), the last term `P·(2/2^a)` of `low_pair_bound` | `LowFourier` | §2.8 [P] (p = 3 has the constant √12) |
| c4 sub-digit scales | scales 2^j with 2^j < b: q = 2^⌊s/3⌋ (`low_failures`), `bandBlock`, block lengths inside one digit | `LowStart`, `LowBand`, `LowMix.block_mix` (`X = b^u = 2^(s·u)`) | NO analogue when b = p^a with a small (b prime: no scale between 1 and b); needs a different argument: §2.6 for the initialisation; for `LowBand` see §3 |
| c5 number of divisors | τ(2^e) = e + 1 (`block_divisors`, `dyadic_divisors`) | `LowMix`, `LowFourier` | τ(p^e) = e + 1 for every prime p: unchanged |
| c6 admissibility mod 5 | 5 ∤ 2^k; the residue of 2^k mod 5 from k mod 4 | `AuxNice3`, `AuxLegalDense` | §2.1, §2.2 [P]: a fourth band for p = 5 |

