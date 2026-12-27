# N13 legs: log

## Leg A1 (R1: family parameter)

- State at 15:35, 2026-12-27 UTC (`date -u`): done. Tree compiles, `STALE.txt` empty (498 modules, 0 stale); local commit `b664036` "after leg A1"; prime-power targets unchanged (check file, output identical against the snapshot).
- New in `Joint` (pilot's `FamilyBase` content taken over, namespace `Niceness`): `BaseFamily` (carrier, `mod_four`, `mod_five`, `eight_le`), its `Membership` instance, `BaseFamily.mem_iff`, `.two_le`, `.even_or`, `.not_one`, `primePowBase`, `mem_primePowBase`. `pp_mem_primePow` now concludes `b ∈ primePowBase`.
- Interface lemmas restated over `{Φ : BaseFamily}`, one line each from the fields: `family_two_le`, `family_mod_four`, `family_mod_five`. `family_primePow` unchanged (on `primePowFamily`; its four sites pass a `primePowBase` membership by unfolding).
- Definitions with a first parameter `(Φ : BaseFamily)` and `∀ b ∈ Φ`: the 17 of the design (`Discrepancy`, `Mixing`, `MaskEstimates`, `ManyEstimates`, `CommonEstimate`, `SparseEstimate`, `FarEstimate`, `ActualMany`, `ActualFar`, `Prior`, `Next`, `Top`, `Transition`, `FixedError`, `BridgeInput`, `LocalizedStep`, `Remaining`) and `Many.Covered` (built on `Prior`).
- Hypotheses: 47 of the form "b lies in the family" now read `b ∈ Φ` (section variable `{Φ : BaseFamily}` in each module); 8 read `b ∈ primePowBase`: `clear_dyadic`, `small_near`, `restore_coeff`, `pack`, `make_rows`, `apply_rows`, `bridge_at`, `Core.band`. Explicit `(Φ : BaseFamily)` on the quantified statements `coefficient_from_masks`, `uniform_approx`, `coefficient_from_products`, `permutation_l1`, `exceptional_roots`, `many_inside`, and on `mixing_exponential`.
- Generic in Φ (implication or unconditional on the general path): `fixed_of_discrepancy`, `common_of_character`, `discrepancy_of_character`, `discrepancy_of_masks`, `discrepancy_of_products`, `far_of_actual`, `many_of_actual`, `discrepancy_of_original`, `sparse_of_bridge`, `covered_next`, `Top.covered`, `Transition.next`, `actual_of_packets`, `actual_of_middle`, `actual_of_windows`, `Many.actual_many`, `LocalizedStep.transition`, `actual_many_localized`, `PairedLayout.paired`, `StripLayout.strips`.
- On `primePowBase` (rest on a site or conclude `conj1` over powers of two): `bridge_input`, `sparse_comparison` (place 1), `Low.eventual_exterior` (place 2), `UpperLayout.upper_estimate` (place 4), `Core.actual_far`, `Core.prior`, `Corollaries.actual_many`; `uniform_of_projection`, `reduction`, `combined`, `from_tokens`, `from_three_estimates`, `all_but_coefficient`, `of_coefficient`, `of_product_estimates`, `of_original_products`, `of_many`, `of_remaining`, `of_two_windows`, `of_strips`.
- **G1 closed:** `PairedLayout.Scale.locate` compiled unchanged with the opaque hypothesis `b ∈ Φ` (its `tauto` needs nothing of the family).
- **AuditR3 and AuditR3Cor compile** against the port's sources (exit 0; axioms of `r3_same_statement`, `r3_dan_conj1`, `r3_expanded`: propext, Classical.choice, Quot.sound).
- Compile: 295 Lean runs in 7 driver calls, 1,771 s; 292 distinct modules (the whole cone of `Joint`); 2 failures, both call sites fixed: `Corollaries` (the target's proof passes a `primePowFamily` membership to `A_pos_pp`) and then `SievePos` (my first name `A_pos_of` was taken). 7 linter warnings in 5 modules, the same counts as in the port's logs.
- Axioms (check file `n13/LegA1.lean`): `paired`, `strips`, `discrepancy_of_original`: propext, Classical.choice, Quot.sound; the targets `many_nice_primePow`, `every_large_base_primePow`: the same (`n13/Targets.lean`, its output identical on the working build and on the snapshot).
- Deviations: (1) `Covered` is an 18th definition with the parameter. (2) `finite_bounds_pp` and `SievePos.A_pos_pp` keep their statements on `primePowFamily` as instances of new general forms `finite_bounds_of` and `A_pos_family`: a `primePowFamily` membership does not unify with `b ∈ ?Φ`, and the targets' proofs were not to be touched. (3) `eventual_bounds_pp` is unchanged word for word (it rests on sites; giving it the fields is A2's); only its proof passes `primePowBase` to `mixing_exponential`. (4) The pilot's `normalize_of`, `band_of`, `BandSite` were not taken over (A2's rows). No `sorry`, axiom, `native_decide` or heartbeat change added.
- Edit script: `~/projects/nice/scratchpad/2026-12-nice1-port/work/a1_edit.py` (unsynced: it quotes the package's lines); patch `fam-after-legA1.patch` there (58 files, 1,853 lines).
- For A2: `Sites` fields can be stated against the generic `paired`, `strips`, `Many.actual_many_localized`, `discrepancy_of_original`; the primePowBase-only chain to lift is the list two items above. A membership `b ∈ primePowFamily` must be passed with `(Φ := primePowBase)` to a generic lemma. `Core.band` still has its prime-power hypothesis (pilot's `band_of` on branch `pilot`).
- Slips: the patch was first written to `~/research/` outside `nice1-fam/` on eventeo and moved in at once; the first `git commit` failed for want of an identity (the tree's own `n13` identity then given per command, no configuration changed).

## Leg B2s (side leg)

- State at 15:47, 2026-12-27 UTC (`date -u`): done. `Fam.comp_low` compiles without `sorry`; axioms propext,
  Classical.choice, Quot.sound. Files: `~/research/nice1-fam/side/B2s/` (`Low.lean` contributed, unmodified, sha256
  d2559a5e…; `Fam/Low.lean` ours, 277 lines; `build/Low.olean`, `build/Fam/Low.olean`); copies of ours in `Z12/n13/B2s/`.
- `Fam.Low` imports `LowArithmetic` and the contributed `Low` only (not `LowStart`, so `LowStart` can import it). Statement:
  `comp_low {b p a} (hp : p.Prime) (hp2 : p ≠ 2) (hp3 : p ≠ 3) (ha : 1 ≤ a) (hd : p^a ∣ b) (hb : 0 < b) (F) (k) :
  p^((a+2)/3) / 4 * failures (b^k) (fun n => (lowDigits b (n^2) k ++ lowDigits b (n^3) k).Nodup ∧ ∀ d ∈ …, d ∉ F)
  ≤ 2 * (b^k * (2*k^2 + k + (2*k+3)*F.card))`. The predicate is `good F (lowWord b k n)` and the cost
  `startCost k F.card` of `LowStart` by unfolding: the check file proves that form by `:= comp_low …` (`check.out`).
- Sources: N12.2 (a = 1) and contributed NOTES §3; closed by `Lumen.Retention.start` (`comp_low_start`, factor 3,
  then ⌊q/4⌋·f ≤ (3/4)·b^k·S ≤ 2·b^k·S). Chain: `comp_low_square`, `_cube`, `_separate`, `_slopes` (each congruence
  mod b read mod p^a, then the port's `pp_square`, `pp_cube`, `pp_separate`, `pp_slopes` at b = p^a), `_cost`, `_first`,
  `_prefix`, `_step` (blocks of q = p^j via `block_bound`), `_bound` (direct induction), `_start`, `_sharp`, `_scale`.
- Hypotheses: only p^a ∣ b and b > 0. The component need not be whole and no size is needed for the bound itself;
  b mod 4, b mod 5 are not used. Size enters only through the scale: `comp_low_size : 0 < p → 2^s ≤ b →
  b ≤ (p^a)^10 → 2^(s/30) ≤ p^((a+2)/3)` (so Λ ≥ 2^(s/30)/4), `comp_low_pow` (b ≤ (p^⌈a/3⌉)^30), and
  `comp_low_le : 0 < p → p^a ∣ b → 0 < b → p^((a+2)/3)/4 ≤ b` (the Λ ≤ b that `inventory_start` uses).
- Also: `comp_low_factor` (p ∈ b.primeFactors, p ∉ {2, 3}, a = b.factorization p); `comp_low_scale` for any
  `PPScale p a j`, so p = 3 with a ≥ 2 at scale ⌊3^⌊(a+1)/3⌋/4⌋ via `ppScale_three` comes at no extra cost (not p = 2:
  `PPScale` needs p odd; the dyadic `clean_bound` of `LowStart` already takes only q = 2^c, q³ ∣ b, 4 ≤ q: G1's);
  `comp_low_sharp`: constant one, q·failures ≤ b^k·startCost, i.e. Λ = p^⌈a/3⌉ also serves (the factor 3 of
  the notes is slack of their recursion, not needed).
- Deviations from the paper: none in substance; the recursion proved is sharper (3 + 5|F|, 4k + 1 + 2|F|) than the
  notes' hypotheses of `start` (3 + 7t, 5(2k + t) + 1), which it implies.
- Compiles (wrapper `b2s.sh`, adapted from B3a's: lock, nice 10, 12 GiB, timeout 560 s, Mathlib and `base/build`
  only): 4 in all, 18 s, 0 failures: `Low` 2 s; `Fam.Low` 6 s, then 6 s again only to replace three deprecated names
  (`push_neg`, `if_neg`, `if_pos`); check file 4 s. Two lock-busy refusals before the first compile.
- For the wiring leg B2: copy `Low.lean` (contributed) and `Fam/Low.lean`; add `Low`, `Fam.Low` to `order.txt` before
  `LowStart`, and import `Fam.Low` in `LowStart`. Restate `low_failures` with Λ explicit (hypothesis
  `Λ * failures … ≤ 2 * (b^k * startCost k F.card)` or Λ as a parameter with that bound): the prime-power branch keeps
  Λ = 2^(s/3); the composite case is `comp_low` (or `comp_low_factor`) with Λ = p^⌈a/3⌉/4. In `mean_start` the
  bound becomes 6·startCost/Λ; `inventory_start` needs `1000*(2*T+10)^2 ≤ Λ` and Λ ≤ b (`comp_low_le`); with every
  whole component above b^(1/10), `comp_low_size` gives Λ ≥ 2^(s/30 − 2) (by hand), enough for T ≤ 1152 once s ≥ 1050.

## Leg A2 (R1: Sites and the two targets)

- State at 15:46, 2026-12-27 UTC (`date -u`): done. Tree compiles, `STALE.txt` empty (498 modules, 0 stale); local commit `e08a233` "after leg A2"; prime-power targets word for word (check file `n13/Targets.lean`: output identical on the working build and on the snapshot).
- New (ours): `Core.band_of` (the pilot's: `band` over `{Φ : BaseFamily}` with the conclusion of `canonical` at the base as an explicit hypothesis), `Core.BandSite` (the statement of `band` with `b ∈ Φ`), `Core.bandSite_primePowBase`; `Low.ExteriorSite` (the statement of `eventual_exterior` with `b ∈ Φ`), `Low.exteriorSite_primePowBase`; in `Corollaries`: `Sites`, `actual_many_of`, `eventual_bounds_of_sites`, the two targets, `primePow_sites`.
- `Sites` as compiled: `structure Sites (Φ : BaseFamily) : Prop` with `bridge : ∀ p : Params, p.C₀ = rate → 0 < p.η → p.η ≤ 1/20 → BridgeInput Φ p (density p)`, `exterior : Low.ExteriorSite Φ`, `band : Core.BandSite Φ`, `upper : Many.Top Φ (Many.upper UpperLayout.radius)` (design §1).
- Targets as compiled: `every_large_base_of_sites {Φ : BaseFamily} (h : Sites Φ) : ∃ B, ∀ b ∈ Φ, B ≤ b → ∃ n, Nice b n`; `many_nice_of_sites {Φ : BaseFamily} (h : Sites Φ) : ∃ B, ∀ b ∈ Φ, B ≤ b → 11 * mainTerm b ≤ 25 * ((niceList b).length : ℝ)`. Their proofs use `sparse_of_bridge`, `discrepancy_of_original`, `fixed_of_discrepancy`, `mixing_exponential Φ`, `finite_bounds_of`, `SievePos.A_pos_family`.
- Restated as instances (statements unchanged): `Core.band` (via `band_of`), `Core.actual_far` (of `actual_far_of (h : BandSite Φ) : ActualFar Φ`), `Core.prior` (of `prior_of (h : BandSite Φ) : Many.Prior Φ middle order`), `Corollaries.actual_many`, `eventual_bounds_pp`, `many_nice_primePow`, `every_large_base_primePow` (the last three from `primePow_sites`). `primePow_sites` is built from `SparseWork.bridge_input`, `Low.eventual_exterior`, `Core.band`, `UpperLayout.upper_estimate`.
- Census (check file `n13/LegA2.lean`: a closure over types and values of all constants reachable from a root): the closures of `every_large_base_of_sites` (55,449 constants) and `many_nice_of_sites` (55,443) contain none of `family_primePow`, `primePowFamily`, `primePowBase`, `ppFamily`, `powTwoFamily` or the three new instances; the closures of `primePow_sites` and the two prime-power targets contain `family_primePow`. Text search: `family_primePow` is called in `clear_dyadic`, `Low.eventual_exterior`, `Core.band`, `UpperLayout.upper_estimate` only. Stop rule (i) not met.
- Axioms: the two targets, `primePow_sites`, `every_large_base_primePow`, `many_nice_primePow`: propext, Classical.choice, Quot.sound.
- Compile: one driver call, 63 modules (the cone of `LowComplete` and `MiddleBand`, incl. `AuditR3`, `AuditR3Cor`), 334 s, 0 failures, all at the first attempt; two check files (31 s, 4 s). Warnings: 18 linter warnings in `MiddleBand` (hypotheses of `band_of` read only by `canonical`, as in the pilot), 5 elsewhere as before.
- Deviations: (1) `bridge` and `upper` are inline field statements as in design §1, with no definitions of their own. (2) The conjecture-1 side (`of_original_products`, `of_remaining`, `of_two_windows`, `of_many` and their kin) stays on `primePowBase` (allowed by the work table); `prior_of` exists for it. (3) The check of the instance at b = 2ℓ (work table) was not made: not in this leg's prompt, and decision 3 places the weaker `bridge` in leg A3. No `sorry`, axiom, `native_decide` or heartbeat change.
- For the R2 legs: a family's sites are proved against `BandSite`, `ExteriorSite`, the `bridge` field and `Many.Top Φ (Many.upper UpperLayout.radius)`; the four site theorems on `primePowBase` are the only readers of `family_primePow` and stay instances; `Sites` lives in `Corollaries` (it imports everything), so `sites_F3` and the like go in a module importing `Corollaries`. A membership `b ∈ primePowFamily` passes to `b ∈ primePowBase` by unfolding.
- Patch: `fam-after-legA2.patch` (cumulative, 58 files, 2,125 lines) in the unsynced port folder. Slip: one ssh command wrote a stray file under /dev/shm on eventeo (outside `nice1-fam/`); removed at once.

## Leg BCs (side leg)

- State at 15:47, 2026-12-27 UTC (`date -u`): done. Both modules compile without `sorry`, 0 warnings; axioms of every statement below: propext, Classical.choice, Quot.sound. Files: `~/research/nice1-fam/side/BCs/` (sources, `build/Fam/*.olean`); copies, wrapper `bcs.sh`, `bcs.log`, `check.out` in `Z12/n13/BCs/`.
- `Fam.Clear` (imports `ClearDyadic` only, for `spectrum`, `height`), namespace `Niceness.SparseWork`; source N12 §1, §2.1, Lemma N12.1 (Referee A, cross-reading B):
  `clear_comp {p b a q κ} (hb : 0 < b) (hc : ∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ κ) (hq : 0 < q)
  (hm : q ≤ height p b) (hh : height p b ^ κ ≤ b ^ a) (r : ℤ) : ∃ θ ∈ spectrum p b, ∃ z : ℤ, (r:ℝ) * b ^ a / q = θ + z`.
  The paper's condition is κ = 40 (p^(40e) ≥ b for every p^e ∥ b, with height⁴⁰ ≤ b^a, which `make_rows` holds as `hu`).
  κ is a parameter and the bound is ≤, not <: at κ = 1 the condition says exactly "b is a power of one prime", so the
  prime-power case is an instance (`pp_comp`; `clear_dyadic_of_comp` re-proves `clear_dyadic`'s statement word for
  word from `clear_comp`). F3 (q < p⁹) and F16 (b < (p^e)^10) give the condition at κ = 10, hence at 40.
  Core (Mathlib only): `clear_split`: q = g·d with g ∣ b^a, gcd(b, d) = 1, taking g = gcd(q, b^a) instead of the
  paper's prime-by-prime b-part (equal under the hypothesis). Hypothesis 0 < b added (the family gave it).
- `Fam.NoSmall` (Mathlib only), namespace `Niceness.Fam`; source N12 §2.3, Lemma N12.4 (both referees):
  `comp_no_small {b g x R W L c J} (hR : R = b ^ g) (hW : W = b ^ x) (hR36 : 36 ≤ R) (hL : R ^ 430 ≤ L)
  (hLW : L ^ 16 ≤ W) (hc0 : 0 < c) (hc : c ≤ R ^ 17) (hJ : J ≤ R ^ 5) {j : ℤ} (hj0 : j ≠ 0) (hjJ : |j| < J) (a : ℤ)
  {m : ℕ} (hm0 : 0 < m) (hm : m ≤ 4 * L ^ 4) : ¬ (W:ℤ) ∣ (3 * c * j + ((R ^ 42 : ℕ) : ℤ) * a) * m`.
  Hypotheses on b: none beyond 36 ≤ b^g (ScaleAC's `base`; it forces b ≥ 2, g ≥ 1); the paper says every b ≥ 6.
  Proof without primes: with h = gcd(3cj, A), A = R⁴² = h·u, gcd(3cj + A·a, A) = h, so u is coprime to the cofactor and
  A^k ∣ W ∣ (3cj + A·a)·m gives u^k ∣ m, k = ⌊x/42g⌋ (`no_small_dvd`, general A, W, B: B^k ≤ m when |n|·B ≤ A);
  then R^19 ≤ u and sizes (L^285 < L^210). The paper's S, D are this u. No deviation in substance.
  Field form `comp_no_small_field` (J := R⁵, quantified over c, j, a, m): the candidate for `BoxAC.powers`.
- Compiles (wrapper `bcs.sh`: lock, nice 10, 12 GiB, timeout 560 s, against Mathlib and `base/build`; never `tree/`):
  5 in all, 28 s: `Fam.NoSmall` 1 failure (an omega goal needing g ≥ 1; a rewrite shape), then 0, recompiled once after
  removing a deprecated `push_neg`; `Fam.Clear` 0 at the first attempt; check file 0. One lock-busy refusal (leg A1).
- For B1: copy `Fam/Clear.lean` in, `Fam.Clear` in `order.txt` after `ClearDyadic` (or merge it into `ClearDyadic`).
  Restate `small_near`, `restore_coeff`, `pack` with (hb, hc at κ) and `height ^ κ ≤ b ^ a`; `make_rows` passes its
  `hu` at κ = 40 (no weakening step left). Prime powers: `pp_comp` at κ = 1 with `pow_one`; for κ = 40 lift `pp_comp`
  by monotonicity in κ (not proved here; one line from b ≥ 1). 0 < b comes from `family_two_le` or `2 ≤ b` in `small_near`.
- For C1: `no_smallAC` stays (prime power); `rationalAC` reads only "¬ W ∣ a′·m for 0 < m ≤ 4L⁴" and its one caller
  `slope_testAC` builds a′ = 3cj + A·a with 0 < |j| < J, 0 < c. So replace `BoxAC.powers` by the field form over
  (W, R^42, L) and give `slope_testAC` the bounds c ≤ R^17, J ≤ R^5 (ScaleAC's `shift`, `j`) in place of 3cJ ≤ A;
  `ScaleAC.box` then needs R = b^g, W = b^x (no prime) and `comp_no_small_field`. L need not be a power of b.
- Slips: none known; one compile spent on two errors I could have seen (g ≥ 1 from 36 ≤ b^g; rewrite shape).

## Leg B3b (R2: the transfer chain's Fourier module)

- State at 16:22, 2026-12-27 UTC (`date -u`): done. Tree compiles, `STALE.txt` empty (500 modules, 0 stale); local commit `11762f6` "after leg B3b"; prime-power targets word for word (`Targets.lean` output identical on the working build and the snapshot); the statements of `every_large_base_of_sites`, `many_nice_of_sites`, `primePow_sites` identical to leg A2's check output.
- New in `LowFourier` (namespace `Niceness.C3`): the count hypothesis as a definition, `ActiveCount (B K S : ℕ) : Prop := ∀ p : ℕ × ℕ, ¬ (B ∣ p.1*K ∧ B ∣ p.2*K) → S * ((range B).filter (fun x => B ∣ speed p x)).card ≤ B*2` (the shape of `pp_active_count`), and `pp_activeCount`: `p₀.Prime → 2*a+1 ≤ k → ActiveCount (p₀^e) (p₀^k) (p₀^a)`.
- Restated, as new general forms with the suffix `_of`: `mode_energy_of`, `low_grid_mixing_of` (hypotheses 0 < B, 0 < K, `ActiveCount B K S`, f fibre-zero for (B, K)); `uniform_energy_of`, `actual_mixing_of`, `weighted_mixing_of`, `reduced_low_mixing_of`, `dyadic_transfer_bound_of`, `low_pair_bound_of` (also 0 < S; B ∣ P where the old had p₀^e ∣ P; H < P·B). Conclusions: (B:ℝ) for (p₀:ℝ)^e, 2/(S:ℝ) for 2/(p₀:ℝ)^a. The eight old statements are kept word for word, each proved from its `_of` form at B = p₀^e, K = p₀^k, S = p₀^a with `pp_activeCount` (cast by `exact_mod_cast`).
- `mixCostOf (S P B Y H R)`: `mixCost` with 2/(S:ℝ); `mixCost` itself unchanged, with `mixCost_eq : mixCost p P B Y H R a = mixCostOf (p^a) P B Y H R`. `cost_square_of`: the hypotheses of `cost_square` with 1 ≤ S and S ≤ X in place of p^a = X, conclusion `mixCostOf S P (X^16) (X^48) (X^18) R ^ 2 * (S:ℝ) ≤ 111*(P:ℝ)^2`. `rate_step_of`: S ≤ X, 0 < b and `111*20^(4*d)*b^6 ≤ S` (1 ≤ S derived from it), conclusion as `rate_step` over `mixCostOf S`. `cost_square`, `rate_step` kept word for word as instances (S = X).
- Side leg B3a's `Fam.Tau` (unmodified) and `Fam.Active` copied in, both in `order.txt` after `LowFourier`. No statement of `Fam.Active` changed shape: its conclusions are `ActiveCount` by unfolding. Added there (ours, one line each): `comp_activeCount` (the hypotheses of `comp_active_count`, conclusion `ActiveCount (b^(k+1)) (b^k) S`) and `comp_activeCount_large` (the same from `comp_active_count_large`). Copy: `Z12/n13/B3b/Fam/Active.lean`.
- No caller changed: `LowMix` … `LowComplete` compile untouched on the old statements.
- Compile: 243 modules in 5 driver calls, 1,521 s, 0 failures, all at the first attempt (`LowFourier` 46 s). Warnings 34: 18 in `MiddleBand` (as before), 1 in `Fam.Tau` (deprecated `Finset.prod_le_prod'`, copied unmodified), 15 in 10 unchanged modules (5 with the same counts at earlier compiles in this tree; `ManyHits`, `ParticleProduct`, `BucketReduction`, `ManyStripParticle`, `ManyStripRoom` first compiled here, not compared with the port's logs). Check files (`Z12/n13/B3b/`): `LegB3bOld.lean` (the ten old statements, `mixCost`, `pp_active_count`): output identical on the working build and the snapshot; `LegB3b.lean`: new statements and axioms.
- Axioms of `low_pair_bound_of`, `rate_step_of`, `low_pair_bound`, `rate_step`, `Fam.comp_activeCount`, `Fam.comp_activeCount_large`, the two site targets and `primePow_sites`: propext, Classical.choice, Quot.sound. No `sorry`, axiom, `native_decide` or heartbeat change.
- Deviations from the B0 reading: (1) general forms are new declarations (`_of`), the old names their instances; the count hypothesis is the definition `ActiveCount` with the bound written S·# ≤ B·2. (2) `mixCost` kept; the S-form is the new `mixCostOf`. (3) `mode_energy_of`, `low_grid_mixing_of` take no 0 < S (unused there); `rate_step_of` takes no 1 ≤ S (it follows from the rate condition).
- For B4: use the `_of` forms at B = b^(k+1), K = b^k; count from `Fam.comp_activeCount` or `Fam.comp_activeCount_large` (import `Fam.Active`, which imports `LowFourier`); (T1) from `Fam.comp_block_divisorsOf`; the rate through `rate_step_of` with S ≤ X; `mixCost_eq` turns an old `mixCost` into `mixCostOf`.
- Patch `fam-after-legB3b.patch` (cumulative, 61 files, 2,875 lines) in the unsynced port folder.
- Slips: the first check-file runs redirected into the outputs that `check.sh` writes itself (two outputs overwritten, one stray file); removed and rerun cleanly. One check run failed for a missing `open Niceness.Audit`. This section was written once at the end (the prompt's one write), not kept current from the first quarter hour.

## Leg B4 (R2: the rest of the transfer chain)

- State at 16:48, 2026-12-27 UTC (`date -u`): done. Tree compiles, `STALE.txt` empty (500 modules, 0 stale); local commit `1895a9f` "after leg B4"; prime-power targets word for word (`Targets.lean` output identical on the working build and the snapshot); `every_large_base_of_sites`, `many_nice_of_sites`, `primePow_sites` print as in leg A2's check.
- New definition (`LowMix`, namespace `Niceness.Audit.Low`): `TransferRate (b N : ℕ) : Prop := ∀ u k r : ℕ, 12 ≤ u → 80*u ≤ r → r+16*u ≤ 192*u → k+1 = 16*u → ∃ S, S ≤ b^u ∧ ActiveCount (b^(k+1)) (b^k) S ∧ 111*20^(4*(r+k+1))*N^2 ≤ S`: (T2) and (T3) of the B0 reading in one predicate, the per-step rate N a parameter (decision 2). (T1) is no hypothesis: τ(b^r) ≤ b^u holds at every b ≥ 1 (`Fam.comp_block_divisorsOf`, used inside `block_mix_of`).
- Instances of it: `transferRate_pp` (b = p^A, 8192 ≤ s, 2^s ≤ b: rate b³, saving b^u by `pp_activeCount`, `absorb_ge`); `transferRate_comp`: "(∀ q ∈ b.primeFactors, b ≤ (q ^ b.factorization q)^10) → 14000 ≤ s → 2^s ≤ b → TransferRate b (b^3)" (saving b^⌊(16u−3)/20⌋ by `Fam.comp_active_count_block`, `Fam.comp_saving_rate`).
- Restated as new general forms (suffix `_of`), no prime anywhere: `weighted_line_of` (0 < S and `ActiveCount (b^(k+1)) (b^k) S`; conclusion over `mixCostOf S`); `rate_step_at` (`rate_step_of` with 111·20^(4d)·N² ≤ S, bound 1/N); `block_mix_of` (2 ≤ b, 0 < N, a saving S ≤ b^u with the count and the rate condition; bound 1/N); `block_step_of`, `adjacent_of` (2 ≤ b, 0 < N, `TransferRate b N`; bound 1/N); `transfer_of` (the same; bound b/N); `high_first_of` (bound high·(b/N)); `independent_bound_of`, `exterior_of` (512 ≤ b, 0 < N, `TransferRate b N`, 1000·b ≤ N, and the low start as a hypothesis, below); `exterior_bound_of` (b ∈ Φ, 0 < N, `TransferRate b N`, 1000·b ≤ N, 120000 ≤ s, 2^s ≤ b, the start). Helpers: `cube_rate` (b/b³ = 1/b²), `cube_rate_ge` (512 ≤ b → 1000·b ≤ b³).
- Kept word for word as instances (rate N = b³, `transferRate_pp`, start from `inventory_start`): `weighted_line`, `block_mix`, `block_step`, `adjacent`, `transfer`, `high_first`, `independent_bound`, `exterior`, `exterior_bound`. Unchanged in text and proof: `absorb_ge`, `eventual_exterior`, `ExteriorSite`, `exteriorSite_primePowBase`, `inventory_low` (statements compared by script against `11762f6`; `#check` output of the old set on the working build differs from the snapshot only by leg A1's `b ∈ Φ`/`primePowBase`). Callers outside the four modules compile untouched.
- New, place 2 for a family: `exteriorSite_of`: "(∃ B₀, ∀ b ∈ Φ, B₀ ≤ b → (∃ N, 0 < N ∧ 1000*b ≤ N ∧ TransferRate b N) ∧ ∀ t : Joint.Target b, (t = none ∨ Even b) → |normalized (Joint.inventory b t) 1152 - 1| ≤ 1/100) → ExteriorSite Φ"; `exteriorSite_comp`: "(∀ b ∈ Φ, ∀ q ∈ b.primeFactors, b ≤ (q ^ b.factorization q)^10) → (∃ B₀, ∀ b ∈ Φ, B₀ ≤ b → ∀ t, (t = none ∨ Even b) → |normalized (Joint.inventory b t) 1152 - 1| ≤ 1/100) → ExteriorSite Φ".
- **For leg B2 (the start), exactly:** the hypothesis "|normalized (Joint.inventory b t) 1152 - 1| ≤ 1/100" for every target t with t = none ∨ Even b, at every large b of the family: the conclusion of `inventory_start` at T = 1152 as it stands now (its prime-power form needs 1000·(2·1152+10)² ≤ 2^(s/3)); B2's restated `inventory_start` (scale Λ, `comp_low`) must conclude it for a composite b.
- **What remains before `Low.ExteriorSite Φ`** (by `exteriorSite_comp`): (a) every whole component above b^(1/10) in the weak form b ≤ (q^e)^10, a membership fact of F3 (q < p⁹) and F16 (b < (q^e)^10) for legs E1/G3; (b) the start above. Nothing else: `high_law`, `decouple_relative`, the guard open the family only through tier-0 fields; the 2^120000 threshold is inside `exteriorSite_of`. For leg D2 (components above b^(1/40)): `exteriorSite_of` takes any rate N with 1000·b ≤ N, so D2 supplies `TransferRate b N` at N ≈ b^(11/10) and needs no change to the chain.
- Compile: 114 modules in 5 driver calls (`--one LowMix`, `LowTransfer`, the ten `Low*` modules, two `--stale`), 807 s, 0 failures, all at the first attempt (`LowMix` 37 s). Warnings: 1 new (`block_mix`'s `hA` is now unused; the statement stays word for word); the rest as in leg B3b (18 in `MiddleBand`, 7 in five other modules). Check files (`Z12/n13/B4/`): `LegB4Old.lean` (fam and base), `LegB4.lean`, `Targets.lean` rerun.
- Axioms of `block_mix_of`, `transfer_of`, `independent_bound_of`, `exterior_bound_of`, `exteriorSite_of`, `exteriorSite_comp`, `transferRate_comp`, `exterior_bound`, `eventual_exterior`, `primePow_sites` and the two site targets: propext, Classical.choice, Quot.sound. No `sorry`, axiom, `native_decide` or heartbeat change.
- Deviations from the B0 reading: (1) (T1) dropped as a hypothesis (true at every b ≥ 1). (2) (T2), (T3) are one definition with the rate N as parameter; the saving cap reads S ≤ b^u (= b^((k+1)/16) since k+1 = 16u). (3) The chain's size hypothesis 8192 ≤ s, 2^s ≤ b is replaced by 2 ≤ b (or 512 ≤ b where `guard_room`, `decouple_relative` need it) plus the rate condition; `exterior_bound_of` keeps 120000 ≤ s for `high_law`. (4) `rate_step_at` is new in `LowMix` (not `LowFourier`). (5) `exteriorSite_of`, `exteriorSite_comp` stand for the design's `eventual_exterior_of`; `LowMix` now imports `Fam.Active`.
- Patch `fam-after-legB4.patch` (cumulative, 63 files, 3,433 lines) in the unsynced port folder. Slips: three `check.sh` runs were made in one tool call (each should have been its own call).

## Leg B2 (R2: the low start)

- State at 16:49, 2026-12-27 UTC (`date -u`): started; reading done, waking eventeo.
