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
- 2026-12-24 05:26 UTC (`date -u`): §2.1 to §2.5 written (family, bands, sieve, denominators, alphabet).
- 2026-12-24 05:29 UTC (`date -u`): §2.6 to §2.10 written (low initialisation, p-scales, roots, sizes, net).
- 2026-12-24 05:47 UTC (`date -u`): §3 (Table D, the reach and import scans `n2/reach.py`, `n2/imports.py`), §4 (the
  result), §0 and the checks by exhaustion (`n2/check.py`, end of §2.8) are written; the four consumers of
  `legal_bands` left unread before are read (§2.2). The report is complete. Next step: none of mine; the hand-back.
- Nothing of mine runs anywhere. No PID recorded. The M4 and eventeo were not used.

## 0. Result in brief

- **The statement aimed at is not proved.** Result of the third deliverable: the exact list of what is missing
  (§4.2), not a derivation.
- **Table of kinds (§1).** The archive opens the family at 18 places and nowhere else [C]. Kinds: denominators
  coprime to b (A1 to A4); the even split of the alphabet (A5); 2-adic root counts in the low initialisation (A6 to
  A8); and "anything else": the three-band lemma (A9), the size of the sieve (A10), the block size of the net of
  dual functions (A11), swap labels (A12, not needed for the pandigital target), `b = 2^s` handed to the
  regenerated conjecture-3 layer (A13), trivial derivations (A14). Inside the regenerated layer `b = 2^s` is used
  in eight ways (Table C).
- **Odd replacements (§2), all [P], unrefereed.** Admissible odd prime powers: p = 3 only with a ≡ 2 (mod 4);
  p = 5 with every a, and then b ≡ 0 (mod 5), a FOURTH band (len n² = 2L, len n³ = 3L) that the package's
  three-band lemma does not have; primes ≡ 9, 13, 17 (mod 20) are bases themselves, so no scale strictly between 1
  and b exists and the package's low initialisation (a scale q with q³ ∣ b) has no analogue: Lemma 2.7 replaces it
  by a count by valuations. The alphabet sum (Lemma 2.6) and the net (Lemma 2.10) need no condition on b at all.
- **The regenerated layer (§3).** 17 of its statements with `b = 2^s` are named from the archive (rows D1 to D6);
  D1, D2 are replaced by lemmas here; for D3 and D5 the paper's text was read line by line by `Z3/READING-PAPER.md`;
  for D4 (paper §2, rest of §4) and the bulk of D6 (paper §§10–15) nobody here has checked the text, and for odd p
  there is no Lean. Which further statements are needed (D7 to D10) cannot be decided by reading text.
- **Missing (§4.2):** M1 odd versions of D1 to D6 with checkable proofs; M2 the dependency closure; M3 all sizes
  expressed through s = log₂ b; M4 the archive's 41 pass-through declarations re-read with p; M5 the constant;
  M6 a referee for §2.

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
- Completeness check for the family [C, `grep`]: membership in `powTwoFamily` is an existential with three
  conjuncts, so it can only be opened by a four-component pattern. `grep` for `⟨_,_,_,_⟩ := hf | hb | hfam | id hf`
  over the archive finds exactly 18 places: `Bands:48` (`legal_bands`), `ClearDyadic:25` (`clear_dyadic`),
  `SeparationPair:24` (`fraction_props`), `LowSieve:115` (`full_sieve`), `IntegralCover:28` (`dual_cover`),
  `LowComplete:184` (`eventual_exterior`), `SparseAll:68` (`bridge_input`), `MiddleBand:28` (`band`),
  `UpperComplete:31` (`upper_estimate`), and, only to derive `Even b` and `2 ≤ b`: `FiniteBound:67`,
  `IntegralConclusion:20`, `Joint:245`, `MixingTheorem:27`, `:55`, `TokenKernel:126`, `Consequences:32`,
  `Levels:197`, `Ratio:219`. These are the leaves A2, A3, A9, A10, A11, A13, A14 of Table A.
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
| A13 | other: the hypothesis `b = 2^s` handed to the regenerated layer | obtained in `LowComplete.lean` : `Low.eventual_exterior`; `MiddleBand.lean` : `band` (`dy : ∃ u, b = 2^u`); `UpperComplete.lean` : `upper_estimate` (`Dyadic b`); `SparseAll.lean` : `bridge_input` | see Table C (§1.5) for what the regenerated layer does with it | yes |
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
| c1a exponent identities | `b^k = 2^(s·k)` rewritten to instantiate a lemma stated for a modulus or scale `2^e` | `LowMix.block_mix`, `AuxUntwisted.base_scaleAA`, `AuxIntercept`, `AuxSquare` | exact for b = p^a: b^k = p^(a·k); nothing to do once the lemma is stated for p^e |
| c1b sizes | s = log₂ b as a size: `s < b`, thresholds `8192 ≤ s`, `120000 ≤ s`, `24·d ≤ s·(L − d − 2)` (`leading_transfer`), `priceAL s = 30(s + 1)`, `energyLimitZ s = 2^(−s/18)`; integers near a fractional power of b: `2^(s/3)` in `block_size`, `bandBlock s h = 2^(s·h/6 − s − 1)` (an index block with roots ≈ b^(h/6), `LowBand`); `Tariff.boundAL` uses only `b ≤ 2^s` | `Tariff`, `LowBand`, `LowHead`, `LowHeadInit.large_base`, `LowComplete.exponent_cutoff` | sizes in terms of log₂ b and real powers of b; §2.9 [J] |
| c2 prime-power scales | two scales that are powers of 2 are comparable by divisibility; a power of 2 dividing a product splits between the factors (`dyadic_split`, `dyadic_three`); `drop_shift` (`M = 2^e`, `R = 2^r`, R ∤ u, M ∣ a·u ⟹ M ∣ a·R); `no_smallAC`; `BaseAG.dy`, `denseAH (dw : ∃ e, W = 2^e)`; archive `UpperSlope.Dyadic` | `AuxVertical`, `AuxDistribution`, `AuxSlopes`, `AuxDense`, `AuxSelection.baseAI`, `UpperSlopePowers`, `UpperSlopeDelta` | powers of p: §2.7 [P] |
| c3 2-adic counts of roots and slopes | number of x mod 2^e with 2^e ∣ 2ux + 3vx² (`active_count`, `speed`), mode reduction (`mode_block`, `primitive_modes`, `mode_reduction`), the last term `P·(2/2^a)` of `low_pair_bound` | `LowFourier` | §2.8 [P] (p = 3 has the constant √12) |
| c4 sub-digit scales used for divisibility | a scale q = 2^j with 1 < q < b and q³ ∣ b (`low_failures`, q = 2^⌊s/3⌋) or q⁶ ∣ b (`AuxInclusion.budgetZ`, q = 2^(s/9 − 2)) | `LowStart`, `LowArithmetic`, `AuxInclusion` | NO analogue when b = p^a with a small (b prime: no scale strictly between 1 and b); a different argument is needed: §2.6 [P] for the archive's initialisation; `AuxInclusion`'s copy not analysed |
| c5 number of divisors | τ(2^e) = e + 1 (`block_divisors`, `dyadic_divisors`) | `LowMix`, `LowFourier` | τ(p^e) = e + 1 for every prime p: unchanged |
| c6 admissibility | `mod_five` (4 ∤ k ⟹ 2^k mod 5 ≠ 1), `2 ∣ b` for a non-empty digit-sum class (`AuxParameters.allowed_nonempty`) | `AuxParameters`, `AuxEntropy`, `AuxInclusion` (the conjecture-3 statement itself) | §2.1 to §2.3 [P]; the regenerated band object `LegalBand`/`build_band` already admits all four bands |
| c7 denominators | the 2-part of a denominator is cancelled by a scale T = 2^k, leaving a denominator coprime to b (`cancel_two`) | `AuxSquare` | §2.7 (g) [P] |


## 2. The odd-p replacements, each as a lemma with a proof

Notation. e(t) = exp(2πit). For an integer b ≥ 2: len(m) is the number of base-b digits of m; L = ⌊(b + 3)/5⌋
(`rootLen b`); I_b = {n : len(n²) + len(n³) = b}; A_b = {n ∈ I_b : n² + n³ ≡ b(b − 1)/2 (mod b − 1)} (`A b`);
M(b) = |A_b|·(b − 1)·b!/b^b (`mainTerm b`). v_p is the p-adic valuation. All lemmas of this section are **[P]**:
proved here in full, elementary, for a referee; none depends on the package. What each one replaces is [L].

### 2.1 The family 𝒪 (which odd prime powers are admissible; p = 3 and p = 5)

`Admissible b` is: b mod 5 ≠ 1 and b mod 4 ≠ 3 (`NicenessConjectures/Basic.lean` [L]).

**Lemma 2.1 [P].** Let p be an odd prime, a ≥ 1, b = p^a.
(i) b mod 4 ≠ 3 if and only if p ≡ 1 (mod 4) or a is even. In that case b ≡ 1 (mod 4).
(ii) b mod 5 ≠ 1 if and only if p = 5, or p ≡ 4 (mod 5) and a is odd, or p ≡ 2, 3 (mod 5) and 4 ∤ a.
     (For p ≡ 1 (mod 5) no power is admissible.)
(iii) Hence the admissible odd prime powers are exactly:

| p mod 20 | admissible exponents a | b mod 5 |
|---|---|---|
| p = 5 | every a ≥ 1 | 0 |
| 1, 11, 19 | none | — |
| 9 | a odd | 4 |
| 13, 17 | 4 ∤ a | 2 or 3 (a odd), 4 (a ≡ 2 mod 4) |
| 3, 7 | a ≡ 2 (mod 4) | 4 |

In particular: **p = 3**: exactly the bases 3^a with a ≡ 2 (mod 4) (9, 729, 59049, …), all ≡ 4 (mod 5).
**p = 5**: every power of 5; these are the only admissible prime powers with b ≡ 0 (mod 5).
Every prime p ≡ 9, 13, 17 (mod 20) is itself an admissible base (a = 1).

*Proof.* (i) b is odd, so b mod 4 ∈ {1, 3}; p^a ≡ 3 (mod 4) exactly when p ≡ 3 (mod 4) and a is odd.
(ii) If p = 5 then b ≡ 0. Otherwise p is a unit mod 5 and p^a ≡ 1 (mod 5) exactly when the order of p mod 5
divides a; the order is 1 for p ≡ 1, 2 for p ≡ 4, 4 for p ≡ 2, 3 (mod 5).
(iii) Combine (i) and (ii) by the residue of p mod 20 (p ≠ 5 is coprime to 20): p ≡ 1, 11 (mod 20) have p ≡ 1
(mod 5): none. p ≡ 19: p ≡ 3 (mod 4) needs a even, p ≡ 4 (mod 5) needs a odd: none. p ≡ 9: p ≡ 1 (mod 4),
p ≡ 4 (mod 5): a odd, and then b ≡ 4. p ≡ 13, 17: p ≡ 1 (mod 4), p ≡ ±2 (mod 5): 4 ∤ a; b ≡ ±2 for a odd and
b ≡ 4 for a ≡ 2 (mod 4). p ≡ 3, 7: p ≡ 3 (mod 4) needs a even, p ≡ ±2 (mod 5) needs 4 ∤ a: a ≡ 2 (mod 4),
b ≡ (p²)^(odd) ≡ 4. ∎

**Definition.** 𝒪 = {b = p^a : p an odd prime, a ≥ 1, b ≡ 1 (mod 4), b ≢ 1 (mod 5)}: the admissible odd prime
powers. The statement aimed at is: there are c > 0 and B with #nice(b) ≥ c·M(b) for all b ∈ 𝒪, b ≥ B.

### 2.2 The bands (replaces `Joint.legal_bands`, leaf A9): a fourth band for p = 5

**Lemma 2.2 [P].** Let b ≥ 2 and n ≥ 1 with len(n²) + len(n³) = b, and ℓ = len(n). Then ℓ = L and exactly one of

| case | b mod 5 | 5L = | len(n²) | len(n³) | n lies in |
|---|---|---|---|---|---|
| 1 | 2 | b + 3 | 2L − 1 | 3L − 2 | [b^(L−1), b^(L−2/3)) |
| 2 | 3 | b + 2 | 2L − 1 | 3L − 1 | [b^(L−2/3), b^(L−1/2)) |
| 3 | 4 | b + 1 | 2L | 3L − 1 | [b^(L−1/2), b^(L−1/3)) |
| 4 | 0 | b | 2L | 3L | [b^(L−1/3), b^L) |

holds; conversely every integer n in the interval of the case belonging to b mod 5 has len(n²) + len(n³) = b.
For b ≡ 1 (mod 5) there is no such n. So I_b is the set of integers of one interval [α, β) with α ≥ b^(L−1) and
β/α ∈ {b^(1/3), b^(1/6), b^(1/6), b^(1/3)}, and both lengths are the same for all n ∈ I_b.

*Proof.* b^(ℓ−1) ≤ n < b^ℓ gives len(n²) ∈ {2ℓ − 1, 2ℓ} and len(n³) ∈ {3ℓ − 2, 3ℓ − 1, 3ℓ}. If len(n²) = 2ℓ − 1
then n² < b^(2ℓ−1), so n⁶ < b^(6ℓ−3), so n³ < b^(3ℓ−1) (otherwise n⁶ ≥ b^(6ℓ−2)): len(n³) ≤ 3ℓ − 1. If
len(n²) = 2ℓ then n² ≥ b^(2ℓ−1), so n⁶ ≥ b^(6ℓ−3) ≥ b^(6ℓ−4), so n³ ≥ b^(3ℓ−2): len(n³) ≥ 3ℓ − 1. Hence
(len n², len n³) is one of (2ℓ−1, 3ℓ−2), (2ℓ−1, 3ℓ−1), (2ℓ, 3ℓ−1), (2ℓ, 3ℓ), with sums 5ℓ − 3, 5ℓ − 2, 5ℓ − 1,
5ℓ. So b = 5ℓ − 3 + r with r ∈ {0, 1, 2, 3}, whence ⌊(b + 3)/5⌋ = ℓ and b mod 5 ∈ {2, 3, 4, 0} decides r. The
interval in each case is the conjunction of the two length conditions (b^(t−1) ≤ n² < b^t and
b^(u−1) ≤ n³ < b^u) with b^(L−1) ≤ n < b^L; e.g. in case 4: n³ ≥ b^(3L−1) and n < b^L (then n² ≥ b^(2L−2/3) ≥
b^(2L−1) holds by itself). The converse is the same computation read backwards. ∎

**What changes in the package [L].** `Joint.legal_bands` states the disjunction of cases 3, 2, 1 only, deriving
`b ≠ 5 * rootLen b` from 5 ∤ 2^k. For b ∈ 𝒪 with p ≠ 5 the same three cases hold (5 ∤ b). For p = 5 case 4 holds
and the statement must be the four-way disjunction. Its consumers (Table B, row A9) each end in `omega` on the
disjunction. I read the following consumers and checked by hand that the inequality proved also holds in case 4
(len n² = 2L, len n³ = 3L, b = 5L), where there is MORE room than in case 3:

| consumer | what it proves | in case 4 |
|---|---|---|
| `Bands.has_room` | `Room`: 2·guard fits inside both lengths (from 2·guard ≤ L) | lengths larger: holds |
| `PermBands.two_bands` | A_b splits by len(n²) ∈ {2L − 1, 2L} | len(n²) = 2L for all n: holds |
| `PermBands.long_cores` | b ≤ 4·width₂, b ≤ 4·width₃, b ≤ 2·(number of core positions), from 20·guard ≤ 3L | 5L ≤ 4(2L − 2g) and 5L ≤ 4(3L − 2g) hold for 8g ≤ 3L; 5L ≤ 2(5L − 4g): holds |
| `MixConstants.mix_room` | b ≤ 10·width₂, b ≤ 10·width₃ | holds as above |
| `ManyAddresses.place_lt` | position inside the square < 2L, inside the cube < 3L | positions ≤ 2L − 1 and ≤ 3L − 1: holds |
| `MiddlePositions.quarter` | len(n²) + L + i < b for L/4 ≤ i < L/2 | 2L + L + i < 5L: holds |
| `StripPieces.Scale.limits` | L + gap ≤ len(n²) and len(n²) + 2L + gap ≤ b | 2L + 2L + gap ≤ 5L iff gap ≤ L; in case 3 the same line needs gap ≤ L − 1: holds |
| `PairedLayoutF.Scale.factor_eq` | len(n²) + 2L + step ≤ b | as the line above: holds |
| `WeylMasked.mask_sizes` | 2L ≤ len(n²) + 2, 3L ≤ len(n³) + 2, len(n²) ≤ 2L, len(n³) ≤ 3L | equalities: holds |
| `SparseAll.all_lengths`, `LowComplete.same_lengths` | both lengths are the same for all n ∈ A_b | Lemma 2.2: holds |
| `MixConstants.exterior_small` | b ≤ 10·width₂, b ≤ 10·width₃ from 1000·(4·guard + …) ≤ b | 5L ≤ 10(2L − 2g) iff 4g ≤ 3L: holds |
| `SparseAll.bridge_at` | 2·guard ≤ both lengths, 2ℓ ≤ length − 2·guard (lower bounds on the lengths), and the trivial `a + m + a ≤ b` for `AssembleCut.apply_rows` | lengths larger: holds |
| `LowComplete.class_estimate` | the six hypotheses of the regenerated `build_band`: `t ≤ 2L`, `2L ≤ t + 1`, `u ≤ 3L`, `3L ≤ u + 2`, `3(t − 1) < 2u`, `2(u − 1) < 3t` | t = 2L, u = 3L: 6L − 3 < 6L and 6L − 2 < 6L: holds |
| `PairedLayoutChoice.Scale.locate` | uses the bands only through `place_lt` | holds |

These are all 16 places where `legal_bands` is called (10 files; the grep has 18 lines, the other two are its
declaration and a `#print axioms` line) [C, grep `legal_bands`]. So for p = 5 the change is:
state `legal_bands` as the four-way disjunction of Lemma 2.2 and rerun each of these `omega` steps; the table says
each goal is true in the new case [P for the inequalities as I read them; the reading of the Lean goals is mine].
The regenerated layer's own band object (`LegalBand`, fields `s₂ ≤ 2L`, `2L ≤ s₂ + 1`, `s₃ ≤ 3L`, `3L ≤ s₃ + 2`)
already admits case 4 [L].

### 2.3 The digit-sum class for odd b and the size of the sieve (replaces `Low.full_sieve`, leaf A10)

**Lemma 2.3 [P] (digit-sum class).** Let b ≡ 1 (mod 4), m = b − 1, r = m/2 − 1 = (b − 3)/2. Then
r² + r³ ≡ b(b − 1)/2 (mod b − 1). Hence every n ≡ r (mod b − 1) satisfies the digit-sum condition.
(For b ≡ 3 (mod 4) no n does: b(b − 1)/2 ≡ m/2 is odd and m is even, while n²(n + 1) is always even.)

*Proof.* b(b − 1)/2 = b·(m/2) ≡ m/2 (mod m) because b ≡ 1 (mod m). Write m = 4w. Then
r²(r + 1) = (2w − 1)²·2w = 8w³ − 8w² + 2w = 4w·(2w² − 2w) + 2w ≡ 2w = m/2 (mod 4w). ∎

**Lemma 2.4 [P] (size of the sieve).** Let b ≡ 1 (mod 4), b ≢ 1 (mod 5), b ≥ 64. Then |A_b| ≥ b^(L−2).

*Proof.* By Lemma 2.2, I_b is the set of integers of [α, β) with α ≥ b^(L−1) and β ≥ b^(1/6)·α ≥ 2α (b ≥ 64).
The number N of integers in [α, β) is at least β − α − 1 ≥ α − 1 ≥ b^(L−1) − 1. Among them at least ⌊N/(b − 1)⌋
are ≡ r (mod b − 1), and ⌊N/(b − 1)⌋ > N/(b − 1) − 1 ≥ (b^(L−1) − 1)/(b − 1) − 1 ≥ b^(L−2) − 1, the last step
because b^(L−1) − 1 ≥ b^(L−1) − b^(L−2) = (b − 1)·b^(L−2) (L ≥ 2 as b ≥ 7). An integer greater than b^(L−2) − 1 is
at least b^(L−2). By Lemma 2.3 all these n lie in A_b. ∎

This is the statement of `Low.full_sieve` (there: `512 ≤ b`, b in the family) [L], so its consumers
(`decouple_relative`, `ManyTail.tail_cost`, `MiddleRate.normalize`, `UpperNormalize.normalize`,
`WeylMasked.mask_sizes`, `normalization`) are unchanged. The package's exterior estimate treats the residue
classes n ≡ a (mod b − 1) one at a time (`LowComplete.roots b a`, `class_estimate`, sum over a < b − 1) [L], so
WHICH classes pass the digit-sum condition does not enter it; for the regenerated layer's `allowed_nonempty`
(`AuxParameters`, uses `2 ∣ b`) Lemma 2.3 supplies a non-empty class.

### 2.4 Denominators coprime to p (replaces leaves A1 to A4)

**Definition.** For b = p^a replace the package's frequency set by
F_p(b) = {(u₁, u₂) : u₁ < u₂ ≤ H, gcd(u₁, u₂) = 1, p ∤ u₂}, H = ⌊e^(C₀b)⌋ (the package's `height`), i.e. replace
the condition `u.2 % 2 = 1` of `Joint.fractions` by `¬ p ∣ u.2`. For p = 2 this is the package's set.

**Lemma 2.5 [P].** Let b = p^a, p prime.
(a) (replaces `fraction_props`) For (u₁, u₂) ∈ F_p(b): u₁ < u₂, gcd(u₁, u₂) = 1, u₂ ≤ H, gcd(b, u₂) = 1,
    0 ≤ u₁/u₂ < 1.
(b) (replaces `reduced_mem`) If p ∤ d, i < d ≤ H, then the reduced form of i/d lies in F_p(b).
(c) (replaces `rep_mem`) If b − 1 ≤ H and i < b − 1, then the reduced form of i/(b − 1) lies in F_p(b).
(d) (replaces `clear_dyadic`) If 0 < q ≤ H ≤ b^k and r ∈ ℤ, then r·b^k/q = θ + z with z ∈ ℤ and θ = u₁/u₂ for some
    (u₁, u₂) ∈ F_p(b).

*Proof.* (a) gcd(p^a, u₂) = 1 because p ∤ u₂; the rest is the definition. (b) The reduced denominator
d/gcd(i, d) divides d, so it is ≤ H and not divisible by p; the reduced numerator is smaller than it. (c) is (b)
with d = b − 1 ≡ −1 (mod p). (d) Write q = p^i·d with p ∤ d, d ≥ 1. Then p^i ≤ q ≤ H ≤ b^k = p^(ak), so i ≤ ak and
p^i ∣ b^k; put w = b^k/p^i ∈ ℕ. Then r·b^k/q = r·w/d. Let j = (r·w) mod d ∈ [0, d) and z = (r·w − j)/d ∈ ℤ; then
r·b^k/q = j/d + z, and j/d in lowest terms lies in F_p(b) by (b) (d ≤ q ≤ H). ∎

**What changes in the package [L].** (i) Every statement that names the spectrum (`fractions p b`, `spectrum`)
is now about F_p(b). I found no place other than A1 to A4 where the oddness of a denominator is consumed (§1.1,
§1.2: everything reaches `fraction_props`, `clear_dyadic` or `rep_mem`); what the consumers take from
`fraction_props` are exactly the six facts of (a). (ii) The number of frequencies only decreases (F_p(b) is a
subset of all reduced fractions of height H, as before), so every counting bound of the form |fractions| ≤ (H+1)²
is unchanged. (iii) The projection kernel of `Joint.projected` is the cosine kernel over the frequency set; the
statements about it that I read (`Diagonal.exact_kernel`, `token_formula`) use membership of the b − 1 diagonal
frequencies (c) and the separation of two distinct frequencies (`spaced_sub`: |u₁/u₂ − v₁/v₂| ≥ 1/(u₂v₂) and the
action of multiplication by b on reduced fractions with denominator coprime to b, i.e. (a)). [J] No further
property of "odd" is used; this rests on the text census, not on a re-check of every proof.

### 2.5 The alphabet sum (replaces `Perm.alphabet_gap`, leaf A5): no parity is needed

**Lemma 2.6 [P].** Let b ≥ 2 be an integer, x real with |x| ≤ 1/2 and |x|·b ≥ 1/10, and S = Σ_{d=0}^{b−1} e(xd).
Then |S| ≤ cos(π/20)·b < (199/200)·b.

*Proof.* x ∉ ℤ, and S = (e(bx) − 1)/(e(x) − 1), |e(t) − 1| = 2|sin πt|, so |S| = |sin(πbx)|/sin(π|x|).
If |x|b ≥ 1: sin(π|x|) ≥ 2|x| on [0, 1/2] (concavity), so |S| ≤ 1/(2|x|) ≤ b/2.
If y := |x|b < 1: put g(t) = sin(t)/t, which is positive and decreasing on (0, π] (g′(t) = (t cos t − sin t)/t²
and h(t) = t cos t − sin t has h(0) = 0, h′(t) = −t sin t ≤ 0 on [0, π]). Then
|S|/b = g(πy)/g(πy/b) ≤ g(πy)/g(πy/2) = sin(πy)/(2 sin(πy/2)) = cos(πy/2) ≤ cos(π/20),
using πy/b ≤ πy/2 (b ≥ 2) for the first inequality and y ≥ 1/10 for the last. Finally
cos(π/20) ≤ 1 − t²/2 + t⁴/24 with t = π/20 ∈ (0.157, 0.1571): ≤ 1 − 0.012324 + 0.000026 < 0.9878 < 0.995. ∎

This is the statement of `Perm.alphabet_gap` without `Even b` [L]; for even b = 2a it reduces to the package's
computation |1 + e(xa)| = 2 cos(πxa). Its consumers (Table B, row A5) are unchanged.

### 2.6 The low initialisation (replaces leaves A6 to A8: `unit_square`, `unit_cube`, `low_failures`)

The package's proof needs a scale q with q³ ∣ b and q ≥ 4 (q = 2^⌊s/3⌋) and counts inside blocks of q consecutive
roots [L]. For b = p or b = p² no such q exists (both occur in 𝒪: every prime p ≡ 9, 13, 17 (mod 20)). The
following count by valuations needs no such scale and gives the same shape of bound.

Notation: d_i(m) = ⌊m/b^i⌋ mod b (digit i of m). For k ≥ 1, W_k(n) is the list of the 2k digits d_i(n²), d_i(n³),
0 ≤ i < k (the package's `lowWord b k n` up to order). For F ⊆ {0, …, b − 1}, W_k(n) is *good* if its 2k entries
are pairwise distinct and none lies in F (the package's `good F`).

**Lemma 2.7 [P].** Let p be an odd prime, a ≥ 1, b = p^a, j = ⌈a/3⌉, q = p^j (so q ≥ b^(1/3)). For every k ≥ 1 and
every F ⊆ {0, …, b − 1} with m = |F|:

  q · #{n < b^k : W_k(n) is not good} ≤ b^k · C(k, m),  C(k, m) = 4k² − 3k + 2 + (4k + 1)·m.

*Proof.* Three elementary facts.
(F1) For integers c, μ, d the number of z ∈ [0, b) with c + μz ≡ d (mod b) is 0 or gcd(μ, b).
(F2) For p odd, e ≥ 1 and a unit w mod p^e, the congruence y² ≡ w (mod p^e) has at most 2 solutions and
y³ ≡ w (mod p^e) at most 3: the unit group mod p^e is cyclic, and in a cyclic group of order N the equation
y^r = w has 0 or gcd(r, N) solutions.
(F3) From j − 1 < a/3: 3(j − 1) ≤ a − 1, hence 2(j − 1) ≤ a − 1 and p^(j−1) ≤ p^(2j−2) ≤ p^(a−j) = b/q.

Call x₀ ∈ [0, b) *regular* if p^j ∤ x₀, p^j ∤ x₀ − 1, p^j ∤ 3x₀ − 2. Each of the three conditions excludes at
most one residue class mod p^j (the third: exactly one for p ≠ 3, none for p = 3 because 3x₀ − 2 ≡ 1 (mod 3)),
i.e. at most p^(a−j) = b/q values. So at most 3b/q values of x₀ are irregular. A regular x₀ has x₀ ∉ {0, 1} and
v_p(x₀), v_p(x₀ − 1), v_p(3x₀ − 2) ≤ j − 1.

*First digit (k = 1).* Here n = x₀ and W_1 = (x₀² mod b, x₀³ mod b). Let x₀ be regular.
(i) x₀² ≢ x₀³ (mod b): at most one of v_p(x₀), v_p(x₀ − 1) is positive, so v_p(x₀²(x₀ − 1)) ≤ 2(j − 1) < a.
(ii) For d ∈ [0, b) the number of regular x₀ with x₀² ≡ d (mod b) is at most 2p^(j−1): put e = v_p(x₀) ≤ j − 1;
as 2e < a the congruence forces v_p(d) = 2e, so e is determined by d; write x₀ = p^e·y, d = p^(2e)·d′ with
p ∤ y, p ∤ d′; then y² ≡ d′ (mod p^(a−2e)), so y takes at most 2 values mod p^(a−2e) (F2), and y < p^(a−e)
leaves at most 2p^e ≤ 2p^(j−1) values of y, hence of x₀.
(iii) For d ∈ [0, b) the number of regular x₀ with x₀³ ≡ d (mod b) is at most 3p^(2j−2): the same with 3e < a,
v_p(d) = 3e, y³ ≡ d′ (mod p^(a−3e)), at most 3 values mod p^(a−3e), at most 3p^(2e) values of y < p^(a−e).
Hence, by (F3), the number of x₀ ∈ [0, b) that are irregular or have W_1(x₀) not good is at most
3b/q + m·(2p^(j−1) + 3p^(2j−2)) ≤ (b/q)·(3 + 5m).

*One more digit.* Let k ≥ 1, x < b^k with x₀ := x mod b regular and W_k(x) good, and n = x + b^k·z with
z ∈ [0, b). Then n² ≡ x² and n³ ≡ x³ (mod b^k), so the digits below k are those of x; and
⌊n²/b^k⌋ = ⌊x²/b^k⌋ + 2xz + b^k z², ⌊n³/b^k⌋ = ⌊x³/b^k⌋ + 3x²z + 3x b^k z² + b^(2k) z³, so
d_k(n²) ≡ c₂ + 2x₀z and d_k(n³) ≡ c₃ + 3x₀²z (mod b), with c₂, c₃ depending on x only.
Let D be the set of entries of W_k(x) together with F: |D| ≤ 2k + m. W_(k+1)(n) fails to be good exactly when
d_k(n²) ∈ D, or d_k(n³) ∈ D, or d_k(n²) = d_k(n³). By (F1) the numbers of such z are at most
|D|·gcd(2x₀, b) ≤ |D|·p^(j−1); |D|·gcd(3x₀², b) ≤ |D|·3p^(2j−2) (the factor 3 only for p = 3); and
gcd(x₀(2 − 3x₀), b) ≤ p^(j−1) (v_p(x₀) and v_p(3x₀ − 2) are not both positive, since p ∤ 2). By (F3) the total
is at most (b/q)·(4|D| + 1) ≤ (b/q)·(8k + 1 + 4m).

*Induction.* Let f_k be the number of n < b^k with n mod b irregular or W_k(n) not good. Then
f_1 ≤ (b/q)(3 + 5m) and f_(k+1) ≤ b·f_k + b^k·(b/q)(8k + 1 + 4m) (each n < b^(k+1) is x + b^k z in one way; if x
is counted by f_k all b values of z are allowed for; otherwise the last paragraph applies). Hence
q·f_k ≤ b^k·[3 + 5m + Σ_{i=1}^{k−1} (8i + 1 + 4m)] = b^k·C(k, m). ∎

**Relation to the package's statement [L].** `low_failures` is: 2^⌊s/3⌋·failures ≤ b^k·startCost(k, m) with
startCost(k, m) = 2k² + k + (2k + 3)m. With s := ⌊log₂ b⌋ one has 2^⌊s/3⌋ ≤ b^(1/3) ≤ q and
C(k, m) ≤ 2·startCost(k, m) (the difference is 5k − 2 + 5m ≥ 0), so for b ∈ 𝒪:
2^⌊s/3⌋·failures ≤ 2·b^k·startCost(k, m). The consumers `LowInit.mean_start` (bound 3·startCost/2^⌊s/3⌋, now with
6) and `inventory_start` (hypothesis 1000·(2T + 10)² ≤ 2^⌊s/3⌋, now with 2000) change by this factor 2 only [J:
read, not re-derived line by line]. p = 3 enters Lemma 2.7 at two places only (marked). The regenerated layer
has a second copy of the block argument with a reserved set Z and a scale q with q⁶ ∣ b (`AuxInclusion` :
`unitsZ`, `baseZ`, `prefixZ`, `stepZ`, `lowZ`, `budgetZ`); I did not analyse whether the archive reaches it (§3).

### 2.7 Scales that are powers of p (replaces kind c2: `Dyadic`, `dyadic_split`, `dyadic_three`, `drop_shift`, …)

**Lemma 2.8 [P].** Let p be a prime (any prime, 3 included). Call a positive integer a *p-scale* if it is a
power of p.
(a) Products and powers of p-scales are p-scales; if P ≤ Q are p-scales then P ∣ Q; any two p-scales are
    comparable by divisibility; a divisor of a p-scale is a p-scale. (`Dyadic.mul`, `.pow`, `.pos`, `.dvd`,
    `.comparable`; `Nat.dvd_prime_pow` in `ratiosAH`, `loss_dichotomy`.)
(b) If p^(α+γ) ∣ xy (x, y integers) then p^α ∣ x or p^γ ∣ y. (`dyadic_split`)
(c) If q is a p-scale, q ∤ x, q ∤ y, q³ ∣ B and B ∣ xyz, then q ∣ z. (`dyadic_three`)
(d) If M, R are p-scales, R ∤ u and M ∣ a·u, then M ∣ a·R. (`drop_shift`)
(e) If M, R are p-scales and A ≥ 1, then R·gcd(M, A) ≤ M or M ∣ A·R. (`loss_dichotomy`)
(f) If W, T are p-scales, A·T ∣ W, A ∤ a, 0 < m < T, then W ∤ a·m. (`no_smallAC`)
(g) If T is a p-scale, 0 < q ≤ R < T and a ≥ 0, then the reduced denominator r of T·a/q is coprime to p (hence
    to every power of p). (`AuxSquare.cancel_two`: the fraction T·a/q is a frequency with denominator coprime to b)
(h) If R = p^e ≥ 4 is a p-scale, R ∤ m, R ∤ d, R^15 ∣ G, 0 < j ≤ R², 0 < q ≤ R², then G ∤ q·3j·m·d.
    (`Retained.no_small`)

*Proof.* Write v = v_p. (a) is clear. (b) If v(x) < α and v(y) < γ then v(xy) ≤ α + γ − 2 < α + γ (and x, y ≠ 0).
(c) With q = p^i: v(x), v(y) ≤ i − 1 and v(xyz) ≥ 3i give v(z) ≥ i + 2 (if z = 0 the claim is trivial).
(d) u ≠ 0 and v(u) ≤ v(R) − 1; v(a) + v(u) ≥ v(M) gives v(a) + v(R) ≥ v(M) + 1 (a = 0 trivial).
(e) g = gcd(M, A) and M/g are p-scales by (a); if R ≤ M/g then R·g ≤ M; otherwise M/g ∣ R by (a) and
M = g·(M/g) ∣ A·R. (f) A divides W, so A is a p-scale and v(A) + v(T) ≤ v(W); v(a) ≤ v(A) − 1 and
v(m) ≤ v(T) − 1 (0 < m < T) give v(am) ≤ v(W) − 2. (g) Let g = gcd(T·a, q), so the reduced fraction is
(T·a/g)/(q/g). g ≤ q < T gives v(g) < v(T) (a p-scale T ∣ g would force g ≥ T), so p ∣ T·a/g, and the reduced
denominator q/g is coprime to the reduced numerator, hence p ∤ q/g. (h) By (c) with scale R⁵ (R⁵ ∤ m, R⁵ ∤ d,
(R⁵)³ ∣ G): G ∣ m·d·(3qj) would give R⁵ ∣ 3qj, so R⁵ ≤ 3qj ≤ 3R⁴, contradicting R ≥ 4. ∎

All the scales the package feeds into the regenerated dense layer are powers of b (`AuxSelection.baseAI` builds
`BaseAG (b^g) (b^(L − 43g)) (b^q) (b^(L − g − q))`) [L], hence p-scales for b = p^a.

### 2.8 Roots of 2ux + 3vx² modulo p^t (replaces kind c3 in the low transfer: `mode_block`, `primitive_modes`, `mode_reduction`, `active_count`)

**Lemma 2.9 [P].** Let p be an odd prime, t ≥ 1, and u, v integers not both divisible by p. Let N be the number
of x mod p^t with 2ux + 3vx² ≡ 0 (mod p^t). Then N ≤ 2p^⌊t/2⌋ if p ≥ 5, and N ≤ 6·3^⌊(t−1)/2⌋ if p = 3.
In both cases N/p^t ≤ √12 · p^(−t/2).

*Proof.* The polynomial is x·(2u + 3vx).
p ≥ 5, p ∣ v: then p ∤ u and 2u + 3vx is a unit for every x, so the roots are x ≡ 0: N = 1.
p ≥ 5, p ∤ v: 3v is a unit; with c ≡ −2u·(3v)^(−1) the congruence is x(x − c) ≡ 0 (mod p^t), i.e.
min(t, v_p(x)) + min(t, v_p(x − c)) ≥ t for representatives, so p^⌈t/2⌉ divides x or x − c: at most
2·p^(t−⌈t/2⌉) = 2p^⌊t/2⌋ residues.
p = 3, 3 ∤ u: 2u + 3vx is a unit: N = 1.
p = 3, 3 ∣ u: then 3 ∤ v; with u = 3u′ the polynomial is 3x(2u′ + vx), and the condition is
x(2u′ + vx) ≡ 0 (mod 3^(t−1)), which depends on x mod 3^(t−1) only. By the previous case with modulus 3^(t−1)
(v a unit) it has at most 2·3^⌊(t−1)/2⌋ solutions mod 3^(t−1) if t ≥ 2, and 1 solution mod 1 if t = 1; each lifts
to 3 residues mod 3^t: N ≤ 6·3^⌊(t−1)/2⌋.
Finally 2p^⌊t/2⌋ ≤ 2p^(t/2) and 6·3^((t−1)/2) = √12·3^(t/2). ∎

**Corollary 2.9′ [P] (the form of `active_count`).** Let p be an odd prime, B = p^e, K = p^κ, and X ≥ 1 real
with X² ≤ K. If u, v are integers with NOT (B ∣ uK and B ∣ vK), then
X · #{x ∈ [0, B) : B ∣ 2ux + 3vx²} ≤ 2B.

*Proof.* Let w = min(v_p(u), v_p(v)); the hypothesis says w + κ < e. Put u = p^w r, v = p^w s (r, s not both
divisible by p) and t = e − w ≥ κ + 1. Then B ∣ 2ux + 3vx² iff p^t ∣ 2rx + 3sx², a condition on x mod p^t, so the
count is p^(e−t)·N ≤ B·√12·p^(−t/2) ≤ B·√12·p^(−1/2)·K^(−1/2) ≤ 2B/X, because √12/√p ≤ 2 for p ≥ 3. ∎

The package's `active_count` is: `2a + 1 ≤ k` and NOT (2^e ∣ u·2^k and 2^e ∣ v·2^k) imply
2^a·#{x < 2^e : 2^e ∣ 2ux + 3vx²} ≤ 2·2^e [L], i.e. the same with X = 2^a, K = 2^k and the hypothesis 2X² ≤ K. In
`LowMix.block_mix` it is used with X = b^u, K a power of b [L]; for b = p^a these are p-scales and X² ≤ K is
implied by the package's exponent condition. The consumers of `active_count` inside `LowFourier`
(`mode_energy`, `low_grid_mixing`, `uniform_energy`, `actual_mixing`, `weighted_mixing`, `reduced_low_mixing`,
`dyadic_transfer_bound`, `low_pair_bound`) are stated with moduli `2^e`, `2^k`; the rest of that module (Parseval
on (ℤ/B)², the line projection, the quadratic and linear exponential sums, the gcd sums, the Fejér majorants) is
stated for general moduli B, P [L, by the statements; proofs not read]. The outside paper states the bound in
this form (proportion of roots ≤ √(12/q); `Z3/READING-PAPER.md` §3 checked it exhaustively for q = p^t ≤ 128,
p ≤ 7: largest N/√(12q) = 0.577; my own check below finds the same number).

**Checks of §2 by exhaustion [C]** (`n2/check.py`, output `n2/check.out`; a few seconds, exact integers except
the alphabet sum). Lemma 2.3: the class r = (b − 3)/2 for all 4,999 bases b ≡ 1 (mod 4), 5 ≤ b ≤ 19,997: no
failure; for b ≡ 3 (mod 4), b ≤ 399, no class exists. Lemma 2.6: |S|/(cos(π/20)·b) on a grid of 4,001 values of
x ∈ [1/(10b), 1/2] for 64 bases (2 ≤ b ≤ 59 and 61, 97, 125, 243, 343, 1001): maximum 1.000000, attained at b = 2,
x = 1/20, where the lemma is an equality. Lemma 2.7: 344 cases (16 bases b = p^a ≤ 729 with p ∈ {3, 5, 7, 11, 13,
17, 29, 37}, depths k up to 6 for b = 3 and down to 1 for the largest, 8 forbidden sets each): largest
q·failures/(b^k·C(k, m)) = 0.667, no violation; the three first-digit counts on 18 bases (among them 3⁶, 5⁴, 7³,
11², 13², 17², 101): no regular x₀ with x₀² ≡ x₀³, the square fibre reaches 2p^(j−1) and the cube fibre reaches
3p^(2j−2) (both bounds are attained). Lemma 2.9: all 40,040 pairs (u, v) not both divisible by p modulo 3, 9, 27,
81, 5, 25, 125, 7, 49, 11, 121, 13, 17, 19: no violation; largest N found against the stated bound: 3/6, 6/6,
9/18, 18/18, 2/2, 5/10, 10/10, 2/2, 7/14, 2/2, 11/22 (the bound is attained for even t at p = 3 and odd t at
p ≥ 5 and is not sharp otherwise); largest N/√(12·p^t) = 0.577. These checks cover small cases only; the proofs
above are what is claimed.

### 2.9 Sizes: `s` as a ruler (kind c1) [J]

For b = p^a the pair (2, s) of the package splits into two roles.
(c1a) As an exact identity, b = 2^s becomes b = p^a: every rewriting `b^k = 2^(s·k)` that instantiates a lemma
about a modulus or scale 2^e becomes b^k = p^(a·k) and instantiates the same lemma about p^e. Nothing is lost.
(c1b) As a size, s = log₂ b must be replaced by log₂ b itself (a may be 1): thresholds `K ≤ s` become b ≥ 2^K;
`s < b` becomes log₂ b < b; `priceAL s`, `energyLimitZ s`, `24·d ≤ s·(L − d − 2)` become the same expressions in
⌈log₂ b⌉ or ⌊log₂ b⌋ (`Tariff.boundAL` already needs only `b ≤ 2^s` [L]); and the integers `2^(s/3)`,
`2^(s·h/6)` that the package uses as stand-ins for b^(1/3), b^(h/6) (exact up to a factor 2 for b = 2^s) must
be replaced by ⌊b^(1/3)⌋, ⌊b^(h/6)⌋, because p^⌊a/3⌋ and p^⌊a·h/6⌋ can be smaller than b^(1/3), b^(h/6) by a
factor up to p (unbounded). Where such a stand-in is used only as a size (`LowBand`: the population of a band,
`block_size`, `root_cap`, `span_bounds`) this costs constants; where its divisibility is used (kind c4) a new
argument is needed (§2.6). The number of divisors of p^e is e + 1 for every p (kind c5), and
τ(b^r) = a·r + 1 ≤ r·log₂ b + 1.
[J] I see no place of kind c1b or c5 where more than a size is needed, but I have NOT re-derived the estimates
that use them: this is the largest unverified part of the odd case (§4, item M2).

### 2.10 The net of dual functions (replaces `Circle.dual_cover`, leaf A11): no condition on b at all

The package partitions ℤ/b into blocks of one fixed size D = 2^k dividing b [L]. For b = p^a no fixed D > 1
divides all large b. The construction below uses blocks of sizes between D and 2D − 1 and works for every b.

Notation. G = ℤ/b. For j ≥ 0, h ∈ G^j and ω ⊆ {1, …, j}: x_ω = x + Σ_{i∈ω} h_i. For f : G → ℂ let f^ω = f if |ω|
is even and its complex conjugate if |ω| is odd, and
𝒟_j f(x) = 𝔼_{h∈G^j} ∏_{∅≠ω⊆{1..j}} f^ω(x_ω) (the package's `Dual.dual j f`).

**Lemma 2.10 [P].** For every t ∈ ℕ, δ > 0, ε > 0 there is N such that for every integer b ≥ N there is a finite
set 𝒜 of functions ℤ/b → ℂ with: 0 ∈ 𝒜; |u(x)| ≤ 1 for all u ∈ 𝒜, x; log |𝒜| ≤ εb; and for every j ≤ t and every
f : ℤ/b → ℂ with |f| ≤ 1 there is u ∈ 𝒜 with Σ_x |𝒟_j f(x) − u(x)| ≤ δb.
(This is `Cover 𝒜 t δ ∧ log 𝒜.card ≤ ε·b` of the package, for all large b.)

*Proof.* Fix η = δ/(2·2^t) and a finite η-net Q of the closed unit disc with Q inside the disc. Fix an integer
D ≥ 1 with 2^t·log(2D·|Q|) ≤ (ε/2)·D, and let N be so large that N ≥ D, log(t + 2) ≤ (ε/2)·N and
(2·(2D)^(2^t))² ≤ N·η². Let b ≥ N. Cut {0, …, b − 1} into ⌊b/D⌋ intervals ("blocks"), all of length D except
the last, of length D + (b mod D); every block has size ≤ S := 2D − 1, and there are at most b/D blocks.

A *code* c assigns to every block β a point a(β) ∈ β and a value q(β) ∈ Q; its function is
c(y) = |β|·q(β) if y = a(β) (β the block of y), and 0 otherwise. So |c(y)| ≤ S, and there are at most
(S·|Q|)^(b/D) codes.

Step 1 (one column as a matrix). Let s be a set of non-empty subsets of {1..j}, ω₀ ∈ s, and g_ω : G → ℂ (ω ∈ s)
with |g_ω| ≤ K for ω ≠ ω₀, K ≥ 1. Put Φ(g)(x) = 𝔼_h ∏_{ω∈s} g_ω(x_ω). Then Φ(g)(x) = Σ_y M(x, y)·g_{ω₀}(y) with
M(x, y) = b^(−j)·Σ_{h : x_{ω₀} = y} ∏_{ω∈s, ω≠ω₀} g_ω(x_ω), which does not depend on g_{ω₀}, and
|M(x, y)| ≤ K^(|s|−1)/b, because for non-empty ω₀ exactly b^(j−1) of the h ∈ G^j have x + Σ_{i∈ω₀} h_i = y.

Step 2 (rounding one column). Let M : G × G → ℂ with |M(x, y)| ≤ C/b and g : G → Q. Then there is a code c with
q(β) = g(a(β)) and Σ_x |Σ_y M(x, y)g(y) − Σ_y M(x, y)c(y)| ≤ 2SC·√b.
Indeed, for a block β and a ∈ β let E_β(a) ∈ ℂ^G be the vector x ↦ Σ_{y∈β} M(x, y)g(y) − |β|·M(x, a)g(a). Then
Σ_{a∈β} E_β(a) = 0, and ‖E_β(a)‖₂ ≤ 2|β|·√b·(C/b) ≤ 2SC/√b (each of the 2|β| terms has sup norm ≤ C/b). Go
through the blocks in order with a running sum T (initially 0): since the E_β(a), a ∈ β, sum to zero, some a
has Re⟨T, E_β(a)⟩ ≤ 0; choose it; then ‖T + E_β(a)‖₂² ≤ ‖T‖₂² + ‖E_β(a)‖₂². After all (at most b) blocks
‖T‖₂² ≤ b·(2SC)²/b = (2SC)², and T(x) is exactly the difference in the claim, so by Cauchy–Schwarz
Σ_x |T(x)| ≤ √b·‖T‖₂ ≤ 2SC·√b.

Step 3 (all columns). Let j ≤ t, |f| ≤ 1, and s the set of the m ≤ 2^t − 1 non-empty subsets of {1..j}. For every
ω ∈ s choose g_ω : G → Q with |g_ω(y) − f^ω(y)| ≤ η. Replacing the factors one at a time (all of modulus ≤ 1)
gives Σ_x |𝒟_j f(x) − Φ(g)(x)| ≤ m·η·b. Now replace the columns g_ω by code functions c_ω one at a time: when
column ω₀ is replaced, the other columns are bounded by K = S (the replaced ones) or 1, so by Steps 1 and 2 with
C = S^(m−1) the function Φ changes in ℓ¹ by at most 2S^m·√b ≤ η·b, the last because (2S^m)² ≤ (2(2D)^(2^t))² ≤
bη². After m replacements: Σ_x |𝒟_j f(x) − Φ(c)(x)| ≤ 2mηb ≤ δb. Finally let u(x) be Φ(c)(x) moved radially into
the closed unit disc; since |𝒟_j f(x)| ≤ 1 this does not increase the distance. (For j = 0, 𝒟_0 f = 1 = Φ of the
empty product.)

Step 4 (the net). Let 𝒜 consist of 0 and of all such u, for j ≤ t and all families of codes (c_ω)_{ω∈s}. Then
|𝒜| ≤ 1 + (t + 1)·(S|Q|)^((b/D)·2^t) ≤ (t + 2)·(2D|Q|)^((b/D)·2^t), so
log |𝒜| ≤ log(t + 2) + (b/D)·2^t·log(2D|Q|) ≤ (ε/2)b + (ε/2)b. ∎

Compared with the package (`IntegralSparse.sparse_matrix`, `IntegralMatrix.entry_bound`, `cube_col`,
`IntegralCompress.compress_cube`, `IntegralNet.net_covers`, `IntegralEntropy.allNet_cover`, `allNet_entropy`)
[L]: the same four steps; the only change is that a block's survivor is weighted by the block's own size (the
package: by the common size |J|) and that the bound |J| is replaced by S = 2D − 1. The modules after the net
(`IntegralProducts`, `IntegralFunctional`, `Contour`, `Dual`, `Energy`) take the cover as a hypothesis and name
neither the family nor evenness (§1.3, §1.4) [L].

## 3. The regenerated conjecture-3 layer: which statements need an odd analogue, and what the paper supplies

The paper is `2026-11-external/zeolite-nice3-1223/paper/Conjecture_3.md` (1,615 lines; its Theorem 1 is stated for
every admissible prime power) [L]. Our reading of it is `Z3/READING-PAPER.md`; the column "our reading" below
quotes the verdict table of its §3 and adds nothing to it.

### 3.1 What a text reading can decide about "needs", and what it cannot [C]

- **Imports decide nothing.** `n2/imports.py` (output `n2/imports.out`): 15 of the 39 modules are imported directly
  by archive files (`AuxDense` ← `UpperPair`, `UpperWindow`; `AuxDistribution` ← `Particle`, `UpperScale`;
  `AuxIteration` ← `ManyLinear`, `ProgressionOuter`; `AuxLegalDense` ← `MiddleDirect`; `AuxLinearWords` ←
  `BucketExact`, `BucketFreeze`, `BucketKernel`, `UpperSlopeSelect`; `AuxSelection` ← `UpperLayoutScale`;
  `AuxShiftLaws` ← `ManyPicks`, `ProgressionLaw`, `ProgressionLocal`; `AuxSlopes` ← `ProgressionMode`,
  `UpperSlopeAux`; `AuxWindowRemoval` ← `ParticleEdge`; `LowBand` ← `LowHeadInit`; `LowCurve` ← `LowBag`;
  `LowFourier` ← `LowMix`; `Tariff` ← `ClearDyadic`; `TariffBase` ← `WeylMasks`; `WeylLinear` ← `WeylRecurrence`,
  `WeylShift`). The 31 `Aux*` modules form ONE linear import chain: `AuxNice3` → `AuxParameters` →
  `AuxGuardPhases` → `AuxEntropy` → `AuxSquare` → `AuxIntercept` → `AuxCube` → `AuxWeyl` → `AuxVertical` →
  `AuxComparison` → `AuxAvoidance` → `AuxReserved` → `AuxSpectrum` → `AuxInclusion` → `AuxCarries` → `AuxWindows` →
  `AuxMiddle` → `AuxFourCorners` → `AuxSpatial` → `AuxShear` → `AuxUntwisted` → `AuxLinearWords` →
  `AuxDistribution` → `AuxWindowRemoval` → `AuxIteration` → `AuxShiftLaws` → `AuxSlopes` → `AuxDense` →
  `AuxCentered` → `AuxSelection` → `AuxLegalDense`; the other eight form `LowArithmetic` → `LowFourier` →
  `LowCurve` → {`TariffBase` → `Tariff`, `WeylLinear`} and `LowHead` → `LowBand`. So all 39 modules are in the
  import closure of the archive.
- **Names.** The archive opens the layer's namespaces (`open … AuxNiceness.C3 AuxNiceness.C3.Cost …`) and uses
  short names. `n2/interface.py`: 847 declarations of the layer have a short name that occurs as a word in an
  archive file; for 360 of them the archive declares the same short name itself (ambiguous). Names of the lower
  modules that the archive really uses (checked by reading the lines): `triangleY`, `jumpsY`, `extendY`, `countY`
  (`AuxSpatial`), `blurX`, `capX`, `weight_series` (`AuxFourCorners`), `wordW` (`AuxWindows`), `low_quadratic`
  (`AuxWeyl`), `remove_weight`, `complex_blocks` (`AuxSquare`): general tools, none with a hypothesis on b.
- **Text reach** (`n2/reach.py`, output `n2/reach.tsv`): from the 487 declarations of the layer whose short name
  (four letters or more) occurs in the archive and is not declared there, following every short-name occurrence
  inside the layer that the import order allows: 2,528 of 4,042 declarations are reached. This is an
  OVER-estimate where names are generic words (`kept`, `tested`, `positive`, `carry`, `support`, `entropy`, `mask`,
  `tail` are seeds in `AuxGuardPhases` and `AuxEntropy`), and it has blind spots in the other direction: a lemma
  used only through a `simp` set, an instance, or a notation is not seen. With these limits: NOT reached at all are
  the modules `AuxAvoidance`, `AuxComparison`, `AuxReserved`, `AuxUntwisted`; reached in 1 to 10 declarations only
  (definitions, no 2-specific statement except `drop_shift`) are `AuxVertical` (1: `drop_shift`), `AuxWindows` (1:
  `wordW`), `AuxInclusion` (3: `energyLimitZ`, `biasZ`, `familyZ`), `AuxShear` (10), `AuxSpectrum` (10), `AuxCube`
  (9), `AuxSpatial` (6). Of the 2-specific statements of the lower modules the scan does NOT reach `cancel_two`,
  the block copy of `AuxInclusion` (`unitsZ`, `baseZ`, `prefixZ`, `stepZ`, `lowZ`, `budgetZ`), `divisor_rate`,
  `loss_dichotomy`, `legalAI`, `exponentialAI`; it DOES reach (possibly only through generic words)
  `AuxParameters` : `mod_five`, `parameter_room`, `power_classes`, `allowed_nonempty`, `canonical_estimates`;
  `AuxGuardPhases` : `guard_bounds`, `power_phase`, `phase_decay`; `AuxEntropy` : `combined`; `AuxSquare` :
  `separated`. None of these ten names occurs in an archive file [C, grep].
- **What would decide it.** The list of constants of the layer in the dependency closure of the archive's final
  theorem, read off the compiled environment (our audit compiled the archive on eventeo). I did not run it (no
  Lean for this assignment). Until then the rows D7 to D10 below are "undetermined", not "needed".

### 3.2 Table D: the statements that need an odd analogue [L for the statements; kinds as in Table C]

The assignment of modules to sections of the paper is by the names in the modules (`section13AF`, `section14AF`,
`sectionTenAA`, the suffix letters) and by content of the statements read: [J].

| # | Statements of the layer (module) | Named from the archive in | Kind | Odd analogue | Paper | Our reading |
|---|---|---|---|---|---|---|
| D1 | `dyadic_split`, `units_separate`, `step_cost`, `regular_cost` (`LowArithmetic`) | `LowStart` | c2, c3, c4 | the whole chain up to `low_failures` is replaced by Lemma 2.7 [P] (no scale q with q³ ∣ b exists for b = p, p²) | §3 "Collisions at fixed depth", for b = p^e: failure O_T(b^(−1/2)) | proved (by hand; the coincidence rule exhaustively) |
| D2 | `dyadic_three` (`LowArithmetic`; used there at lines 66 and 75, in the regular-root lemmas of D1) | `UpperSlopeDelta` : `Retained.no_small` | c2 | Lemma 2.8 (c) [P]; the archive's own use is Lemma 2.8 (h) [P] | inside the layer: §3 "Collisions at fixed depth", as D1; the archive's use in `Retained.no_small` belongs to the package's own upper estimate, for which I identified no counterpart in the paper | as D1 |
| D3 | `low_pair_bound`, `rate_step` (`LowFourier`), resting on `mode_block`, `primitive_modes`, `mode_reduction`, `active_count`, `dyadic_divisors` | `LowMix` | c3, c5, c1a | `active_count`: Corollary 2.9′ [P]; τ(p^e) = e + 1; the eight statements from `mode_energy` to `low_pair_bound` (`mode_energy`, `low_grid_mixing`, `uniform_energy`, `actual_mixing`, `weighted_mixing`, `reduced_low_mixing`, `dyadic_transfer_bound`, `low_pair_bound`, each with the hypothesis `2a + 1 ≤ k`) are stated with moduli 2^e, 2^k and must be restated with p^e, p^κ (X² ≤ K in place of 2a + 1 ≤ k); their proofs were not read, so "the same proof" is NOT claimed | §3 "Offset comparison", "From offsets to surviving lists"; §4 estimate (4): states the prime-power case, "includes the primes 2 and 3" | proved, read line by line; root lemma and (4) also exhaustively for q ≤ 128 |
| D4 | `leading_transfer` (`LowHead`); `root_cap`, `span_bounds`, `ready`, `build_band` (`LowBand`) | `LowHeadInit`, `LowComplete` | c1b (`8192 ≤ s`, `120000 ≤ s`, `18 ≤ s`, `24d ≤ s(L − d − 2)`, `bandBlock`), c1a | no arithmetic of the prime 2: `LowHead`, `LowCurve` contain no `prime_two`, `Even`, `Odd`, `% 2`, `2 ∣`, `Coprime` [C, grep]; the statements must be restated with a size parameter (§2.9); `build_band` already takes all four bands (§2.2). Not restated here | §2 ("requires no prime or prime-power hypothesis"), §4 | §2 and the rest of §4: not checked line by line |
| D5 | `boundAL`, `projected_boundAL` (`Tariff`) | `TierMass` | c1b: only `b ≤ 2^s` is used (`he.le` at line 439 of `Tariff.lean`, the one place where `he` is opened; `tone_boundAL`, `projected_boundAL` pass it on); `priceAL s = 30(s + 1)` | take s = ⌈log₂ b⌉: then b ≤ 2^s < 2b and the hypothesis `priceAL s^(4k) ≤ b` is the same condition up to the value of s; `TariffBase`, `Tariff`, `WeylLinear` contain no arithmetic of 2 [C, grep] | §16, §17 | proved, read line by line |
| D6 | `denseAH` (`AuxDense`) with `BaseAG` (`AuxSlopes`), `baseAI` (`AuxSelection`), `final_savingAH` (`AuxCentered`) | `MiddleDirect`, `MiddleSelected` | c2 (`dw : ∃ e, W = 2^e`, `BaseAG.dy : ∃ k, R = 2^k`), c1b (`36 ≤ R`, `256 ≤ b`) | the arithmetic of the scales is Lemma 2.8 [P]; the statements in which `dy`, `dw` are opened (text reach: `ratiosAH`, `integratedAH`, `possible_blockAH`, `DataAH` in `AuxDense`; `no_smallAC`, `BoxAC`, `ScaleAC.box`, `slope_seriesAC` in `AuxDistribution`; `BaseAG` and 11 lemmas in `AuxSlopes`; `drop_shift` in `AuxVertical`) were read only in the samples named in the State section; not restated one by one | §§10–15 (stated for prime powers; valuations at §12 §3 and §15 §2) | the two p-specific steps proved by hand; the rest NOT checked |
| D7 | `allowed_nonempty`, `mod_five`, `power_classes`, `parameter_room`, `canonical_estimates` (`AuxParameters`) | not named; text reach only | c6, c1b | Lemmas 2.1 to 2.3 [P] (witness (b − 3)/2; the classes of b mod 5 with the fourth band) | §1 | proved (band table exhaustively for b ≤ 200) |
| D8 | `guard_bounds`, `power_phase`, `phase_decay` (`AuxGuardPhases`), `combined` (`AuxEntropy`) | not named; text reach only | c1b, c7 (`Coprime`) | sizes; denominators coprime to p (Lemma 2.5); not analysed | §5 | not checked line by line |
| D9 | `separated`, `cancel_two` (`AuxSquare`) | not named; `cancel_two` not reached | c7 | Lemma 2.8 (g) [P] | §6 §1 "Removing small denominators" | not checked line by line |
| D10 | `unitsZ`, `baseZ`, `prefixZ`, `stepZ`, `lowZ`, `budgetZ` (`AuxInclusion`); `divisor_rate`; `loss_dichotomy`; modules `AuxAvoidance`, `AuxComparison`, `AuxReserved`, `AuxUntwisted` | not named; not reached | c4 (q⁶ ∣ b), c5, c2 | if needed after all: the method of Lemma 2.7 (valuations instead of a scale) is the candidate for the block copy [J]; Lemma 2.8 (e); τ(p^e) = e + 1 | §8 §4; §6, §8; §7 §5, §10 §4 | §7 §5 proved by hand for general p; the others not checked |

Reading of the table. For odd p the Lean layer proves nothing (it is b = 2^s only); what stands behind each row
is the paper's text. The paper invokes the prime-power hypothesis explicitly at its lines 166, 182 (§3), 218
(§4), 1380 (§15 §2), 1569 (§17) and says of §2 that it needs none [L]. Of the rows that are certainly needed (D1
to D6), the paper's text was verified line by line by our reading for D1, D2, D3, D5 and for the two p-specific
steps of D6; it was NOT verified for D4 (the paper's §2 and the transfers of §4) and for the bulk of D6 (§§10–15).
"For odd prime powers they rest on the written text alone" (`Z3/READING-PAPER.md` §3, last paragraph) [J of that
reading, which I share].

## 4. The result: no complete derivation; the exact list of what is missing

**The statement aimed at** (there are c > 0 and B with #nice(b) ≥ c·M(b) for every admissible b = p^a, p odd,
b ≥ B) **is NOT proved here.** What follows is (4.1) how far "the package's proof + the lemmas of §2" goes, (4.2)
the exact list of what is missing, (4.3) what is proved here, (4.4) the weakest steps, (4.5) what was not covered.

### 4.1 How far the replacement goes [J, resting on §1 [L, C] and §2 [P]]

Let 𝒪 be the family of Lemma 2.1 (all admissible odd prime powers). In the archive the family is opened at 18
places and nowhere else (§1.0 [C]); every other declaration passes `hf : b ∈ powTwoFamily`, `Even b`, `Dyadic` or
`he : b = 2^s` on (Tables A, B). Leaf by leaf:

| Leaf (Table A) | With 𝒪 in place of the family | Status |
|---|---|---|
| A1 to A4 denominators coprime to b | Lemma 2.5: "odd" becomes "coprime to p" in `fractions`, `reduced_mem`, `rep_mem`, `clear_dyadic` | [P] replacement written |
| A5 the alphabet sum | Lemma 2.6: true for every b ≥ 2 with the package's own constant; no parity | [P] |
| A6 to A8 low initialisation | Lemma 2.7: the count by valuations; the constant of `low_failures` doubles | [P]; two consumers change by the factor 2 ([J], §2.6) |
| A9 bands | Lemma 2.2: three bands for p ≠ 5 as in the package; a fourth for p = 5; all 16 call sites of `legal_bands` checked for the fourth | [P] for the lemma; the 16 goals as I read them |
| A10 size of the sieve | Lemmas 2.3, 2.4: the class of (b − 3)/2; |A_b| ≥ b^(L−2) | [P] |
| A11 block size of the net | Lemma 2.10: a net for every integer b | [P] |
| A12 swap labels | not needed: the pandigital target is `none`, whose cases in `extract`, `inventory_sum`, `inventory_weight` do not use `Even b` [L, read] | — |
| A14 `Even b`, `2 ≤ b` derived from the family | `2 ≤ b` is trivial; `Even b` is consumed only at A5 (replaced) and at A12 (not needed) | — |
| A13 `b = 2^s` handed to the regenerated layer | Table D | **missing: 4.2** |

So every use of the family or of evenness that the archive itself makes has a written odd replacement, and the
whole remaining dependence on the prime 2 is the regenerated conjecture-3 layer (Table D) and the size
bookkeeping around it.

### 4.2 The exact list of what is missing

- **M1. An odd-p version of the statements D1 to D6 of the regenerated layer, with proofs a referee can check.**
  The Lean layer has b = 2^s only. The paper states every admissible prime power. Per row: D1, D2 are replaced
  outright by Lemma 2.7 and Lemma 2.8 (c). D3: the arithmetic leaf is Corollary 2.9′; the eight statements
  `mode_energy` … `low_pair_bound` must be restated with p^e, p^κ and their proofs read (I read their statements
  only); the paper's §3 and §4 (4) cover this and were read line by line by our reading. D5: only `b ≤ 2^s` is
  used. **D4 (the paper's §2 and the transfers of §4) and the bulk of D6 (§§10–15, the dense estimate) have not
  been checked line by line by anyone here for any p**; for b = 2^s they are covered by the Lean layer (if our
  audit passes), for odd p by the paper's text alone.
- **M2. Which further statements of the layer are needed (D7 to D10).** Undetermined by text (§3.1). Needs the
  dependency closure of the archive's final theorem in the compiled environment. If D10 (`AuxInclusion`'s block
  argument with a scale q, q⁶ ∣ b) is in the closure, it needs a new argument for b = p, p² … p⁵, as A6 did; none
  is written.
- **M3. Sizes (kind c1b).** Every threshold and scale expressed through s (`18 ≤ s`, `8192 ≤ s`, `120000 ≤ s`,
  `24d ≤ s(L − d − 2)`, `priceAL s`, `energyLimitZ s`, `2^(s/3)`, `bandBlock s h`, `1000(2T + 10)² ≤ 2^⌊s/3⌋`,
  `36 ≤ R` for R = 2^k, the final threshold `max (2^120000) (5K)`) must be re-derived with ⌊log₂ b⌋ or ⌈log₂ b⌉ and
  real powers of b. I judged these to be sizes only (§2.9 [J]) from statements and samples; I did not re-derive
  one of them. A place where such a quantity is used as an exact divisor or an exact power of b would be a new
  leaf of kind c4; I found two (A6 to A8 and `AuxInclusion`) and cannot exclude a third inside proofs I did not
  read.
- **M4. The archive's own pass-through of `Dyadic` and `b = 2^s` (Table B, row A13: 41 declarations in
  `Middle*`, `Upper*`, `Low*`, `AssembleCut`, `TierMass`).** I read the leaves and samples; I did not re-read every
  body with p in place of 2. Lemma 2.8 gives the facts used at the places I read (`Dyadic.mul`, `.pow`, `.pos`,
  `.dvd`, `.comparable`, `Retained.no_small`).
- **M5. The constant.** With M1 to M4 closed the package's last step (`finite_bounds`: 11·M ≤ 25·observed) would
  give c = 0.44 again, because the changed constants (the factor 2 of Lemma 2.7, √12 at p = 3) sit in error terms
  and thresholds [J]. Not re-derived.
- **M6. Refereeing.** Lemmas 2.1 to 2.10 are written for a referee and have not been read by one. The package
  itself is [L] until `Z12/AUDIT-LEAN.md` has a verdict.

What would close the list, in order of leverage [J]: (1) the dependency closure (settles M2, shrinks M1); (2) the
same generalisation done in Lean, where `b = 2^s` becomes `b = p^a` with `p.Prime`, the leaves A1 to A11 are
re-proved from the lemmas of §2, and the compiler finds every remaining c1b and c4 place (settles M1, M3, M4 at
once; the paper's text then no longer carries anything); or, without Lean, (2′) a line-by-line reading of the
paper's §2, §4 and §§10–15, which settles M1 only as far as a reading can.

### 4.3 What is proved here [P]

Lemmas 2.1 to 2.10 and Corollary 2.9′ of §2, each with its proof there: the admissible odd prime powers (2.1); the
four bands (2.2); the digit-sum class (b − 3)/2 and |A_b| ≥ b^(L−2) (2.3, 2.4); denominators coprime to p (2.5);
the alphabet sum for every b ≥ 2 (2.6); the low initialisation without a sub-digit scale (2.7); the arithmetic of
p-scales (2.8); the roots of 2ux + 3vx² modulo p^t and the form of `active_count` (2.9, 2.9′); the net of dual
functions for every b (2.10). Small-case checks [C] of 2.3, 2.6, 2.7, 2.9 are at the end of §2.8. No statement
about the existence or the number of nice numbers is proved here.

### 4.4 The weakest steps

1. Table D rests on a text reading: which statements the archive needs below the 17 named ones is not known (M2).
2. The judgement "sizes only" for kind c1b (M3) is from statements and samples, not from the proofs.
3. "The package's argument carries over" is claimed for NO declaration here; where a row says "replaced by Lemma
   2.x" the lemma is a statement of the same shape with its own proof, and the two consumers of `low_failures`
   and the 16 consumers of `legal_bands` were checked by reading their Lean text, not by compiling.
4. Among my own proofs the longest is Lemma 2.10; I re-read it once after writing (no error found), but its match
   with the package's `Cover` is by my reading of `IntegralCover.lean`.

### 4.5 Not covered

- The proofs inside the regenerated layer (60,746 lines) were not read beyond the samples named in the State
  section; the 235 hypotheses `_ = 2^_` there were sorted by statement, not by use.
- Of the archive (452 files) I read the files named in the State section and the 18 leaves; `Middle*`, `Upper*`,
  `Paired*`, `Strip*`, `Many*`, `Carry*`, `Bucket*`, `Progression*` were read only where a census line pointed.
- The text censuses see named hypotheses and the listed patterns; a use of 2 through a numeral inside `decide`,
  `norm_num` or `omega` (for instance `24 ≤ 2^5` in `Mid.dyadic`) is not listed unless a pattern caught it.
- The swap targets (`swaps b`, the only targets for which the package needs `Even b`), the upper bound 41·M, and
  the constant c were not studied.
- p = 2 with 4 ∣ k (inadmissible) and composite odd bases are outside the assignment; nothing here applies to a
  base that is not a prime power except Lemmas 2.2, 2.3, 2.4, 2.6, 2.10, which do not use the prime-power
  hypothesis.
