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
