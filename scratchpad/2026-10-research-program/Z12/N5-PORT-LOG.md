# N5: log of the Lean port to odd admissible prime powers (one section per leg, newest last)

Design: `Z12/N5-PORT-DESIGN.md`. Brief of the legs: `Z12/BRIEF-N5-LEG.md`. The fork is on eventeo under
`~/research/nice1-port/`; modified sources are not in this directory (the outside package states no licence).
Nothing here is a result: no statement about an odd base is proved until leg 14 compiles and is audited.

## Leg 1 (the pilot; done in the design leg, 2026-12-26 07:30 UTC recorded by the director from `Z12/N5-PORT-DESIGN.md` §4)

- `Joint.fractions`: the denominator condition is "coprime to b" in place of "odd" (the same set for b = 2^k).
- Interface lemma added: `Joint.family_primePow : b ∈ powTwoFamily → ∃ P s, P.Prime ∧ b = P ^ s`.
- `Joint.fraction_props`: the family hypothesis removed (14 call sites in 6 modules edited).
  `SparseWork.reduced_mem`: "coprime to b" in place of "odd". `SparseWork.clear_dyadic`: proved for a prime power
  through `family_primePow`. `Joint.rep_mem`: `Even b` removed (2 call sites edited).
- Compiled: 289 modules downstream, 1,719 s, one failed process (the first `ClearDyadic`), ending with `Audit` and
  `Corollaries`; `STALE.txt` empty. Patch: `n5-pilot.patch` (in the unsynced folder). The tree was not yet a git
  repository.
- For later legs: now-unused hypotheses `he`/`hf` (warnings) in `Diagonal.diagonal_subset`, `SeparationPair`,
  `BlockPairs`, `BridgeWeights` are removed in leg 14.

## Leg 2 (AuxVertical, AuxDistribution, AuxSlopes): done, commit `4aa7cd4` "after leg 2"

- State (08:06 UTC, `date -u`): the tree compiles, `STALE.txt` empty, `Audit` and `Corollaries` compiled 08:06 after
  the last edit; local commit `4aa7cd4`; patch `port-after-leg2.patch` (15 files) in the unsynced folder; hold
  file removed, eventeo powered off. First attempt stopped at 07:34 under rule (iii); redone after the director's
  amendment of that rule (07:34). The tree became a local git repository in this leg (`51ca3c9` "after leg 1").
- Definition changes (pure generalisations, amended rule (iii)):
  `Mid.BoxAC.powers`: old `∃ e r : ℕ, W=2^e ∧ 4*L^4 < 2^r ∧ A*2^r ∣ W`,
  new `∃ p e r : ℕ, p.Prime ∧ W=p^e ∧ 4*L^4 < p^r ∧ A*p^r ∣ W`; builder `ScaleAC.box`, reader `rationalAC` (general p).
  `Mid.BaseAG.dy`: old `∃ k : ℕ, R = 2^k`, new `∃ p k : ℕ, p.Prime ∧ R = p^k`; builders `AuxSelection.baseAI`
  (supplies p = 2) and `sep_baseAH` (copies the field); reader `separateAG` (general p). The four other readers
  in AuxDense no longer read `dy` (see interface lemma).
- Restated (2 → a prime p): `Cost.drop_shift` (`{p} (hpp : p.Prime)`, M, R powers of p; Lemma 2.8 (d));
  `Mid.no_smallAC` (`hp : p.Prime`, W, T powers of p; 2.8 (f)); `Mid.ScaleAC.box` (`hp : p.Prime`, R, W, L powers
  of p); `Mid.ratio_powAG` (`hp : 0<p`, R, U, V powers of p; 2.8 (a)); `Mid.rationalAC`, `Mid.separateAG` (proofs
  only). `Mid.smallAG`: W > 0 now from `ScaleAC` (size), its `we` is only passed on. `section15AG`: nothing
  2-specific of its own, unchanged (pass-through of `ru we lj`).
- New lemmas: `Mid.prime_splitAG`: "(hp : p.Prime) (a c : ℕ) (x y : ℤ) (h : (p:ℤ)^(a+c) ∣ x*y) :
  (p:ℤ)^a ∣ x ∨ (p:ℤ)^c ∣ y" (Lemma 2.8 (b); in AuxSlopes, since `padicValInt` and `Nat.prime_iff_prime_int`
  are not imported there). Interface lemma `Mid.BaseAG.dy_two`: "(s : BaseAG R W Q U) (dw : ∃ e, W=2^e) :
  ∃ u, R=2^u" (from R ∣ W, which `den` and `eq` give; no use of `dy`).
- Call sites (p = 2 via `Nat.prime_two` or `by decide`): `drop_shift` in AuxShear (4) and AuxVertical (3);
  `s.box` in `slope_seriesAC`; in leg 3's modules: `AuxSelection.baseAI` (field), `AuxDense.ratiosAH`
  (`s.dy_two ⟨k,we⟩`, `ratio_powAG (by decide)`), AuxDense lines with `s.base.dy` (2) and `base.dy` in `denseAH`
  (now `dy_two s.dw` / `dy_two dw`).
- Deviations: none from the design beyond the two field changes and the two new lemmas; no heartbeats raised.
- Compiled: 254 Lean processes 07:38–08:06, 1,517 s, 251 modules exit 0, three failed attempts of AuxSlopes
  (two unknown Mathlib names, one missing `rw [pow_succ']`). Warnings only in modules the leg did not edit.
- Next legs: the chain `slope_seriesAC`, `feeAG`, `totalAG`, `smallAG`, `exceptionalAG`, `section15AG`,
  `total_boundAG`, `arc_boundAG`, `pair_averageAG`, `pair_gridAG`, `separation_averageAG`, `polynomial_feeAC`
  still takes `ru we lj` as powers of 2 (pass-through to `s.box Nat.prime_two`); generalising it means
  `{p} (hp : p.Prime)` and ~20 call sites (AuxSlopes, AuxDistribution, AuxDense). Leg 3 must replace
  `dy_two` uses by general-p arguments once `DataAH.dw`, `DataAH.dl`, `denseAH (dw)` and `baseAI (dy)` are
  generalised. `loss_dichotomy` (AuxVertical) still has `Nat.prime_two`.

## Leg 3 (AuxDense, AuxSelection, Sieve, Joint): done, commit `148c1c0` "after leg 3"

- State (08:46 UTC, `date -u`): the tree compiles, `STALE.txt` empty, `Audit` and `Corollaries` compiled 08:45 after
  the last edit; local commit `148c1c0`; patch `port-after-leg3.patch` (22 files) in the unsynced folder; hold file
  removed, eventeo powered off.
- Definition changes: none (no field generalised; see deviations).
- Restated: `Mid.ratiosAH` and `Mid.possible_blockAH` (`{p₀} (hp₀ : p₀.Prime)`, W a power of p₀; Lemma 2.8 (a)
  through `Nat.dvd_prime_pow hp₀` and `ratio_powAG hp₀.pos`); `AuxSelection.baseAI`: hypothesis `dy` now
  "∃ p e, p.Prime ∧ b = p^e" (was "∃ e, b = 2^e"); it supplies `BaseAG.dy` with that p.
  `sieve_lower`: hypothesis `Even b` removed (b = s² is all it needs). `Joint.extract`, `actual_extract`,
  `projected_extract`, `discrepancy_eq`: `Even b` weakened to "t = none ∨ Even b" (A12, split by target:
  the swap targets keep evenness, the target `none` needs none); `extract` now takes `t` before `he`.
  `hist_swap` unchanged (its labels d/2 are the swap targets' definition).
- New lemmas: `Mid.BaseAG.dy_pow` (AuxDense): "(hp₀ : p₀.Prime) (s : BaseAG R W Q U) (dw : ∃ e, W=p₀^e) :
  ∃ u, R=p₀^u" (2.8 (a)); it replaces every use of leg 2's `dy_two` (rowsAH, progressionAH, denseAH, now
  `dy_pow Nat.prime_two`); `dy_two` (AuxSlopes) is now unused. `digit_class` (Sieve): "(hs : 9 ≤ s)
  (hb : b = s^2) : ∃ ρ, ρ < b-1 ∧ ρ^2 + ρ^3 ≡ b*(b-1)/2 [MOD b-1]" (Lemma 2.3: ρ = 0 for s even, (b−3)/2 for
  s odd); `sieve_lower` uses the class ρ + (b−1)·(…) in place of the multiples of b − 1.
- Call sites: `MiddleSelected` and `fixedAI` (baseAI, p = 2), `Words` (extract), `IntegralJoint`, `FiniteBound`
  (discrepancy_eq, proof only; `finite_bounds` statement unchanged), `Ratio`, `LowSieve` (sieve_lower), `big_square_base`.
- Deviations: `DataAH.dw`/`dl`, `denseAH (dw)`, `integratedAH`, `fixedAI (dy)` stay powers of 2: their readers
  (`rowsAH`, `progressionAH`) feed the `ru we lj` chain, which lies in AuxSlopes and AuxDistribution, not in
  this leg's modules, so a general-p field could not be re-proved this leg. No heartbeats raised.
- Compiled: 305 Lean processes 08:13–08:45, 1,798 s, 304 modules exit 0; one failure (`MiddleSelected`, the
  baseAI call site) and one refusal (`AuxSelection` asked before its import `AuxCentered` was rebuilt).
  Warnings only in the modules leg 1 named and the audit's own.
- Next legs: generalise the chain `slope_seriesAC`, `polynomial_feeAC` (AuxDistribution), `feeAG`, `totalAG`, `smallAG`, `exceptionalAG`, `section15AG`, `total_boundAG`,
  `arc_boundAG`, `pair_averageAG`, `pair_gridAG`, `separation_averageAG` (AuxSlopes), then in AuxDense
  `integratedAH`, `DataAH.dw`/`dl` (to `∃ p e, p.Prime ∧ …` with one shared p), `rowsAH`, `progressionAH`,
  `denseAH (dw)`, and in AuxSelection `fixedAI (dy)`, `MiddleSelected`'s `dy`: one mechanical leg, the only
  consumption is `s.box Nat.prime_two` in `slope_seriesAC`. Delete `dy_two` then. `hist_swap`/`qty` stay even-only.

## Leg 3b (the chain `ru we lj`, `DataAH`, `denseAH`, `fixedAI`; deferred by legs 2 and 3): done, commit `61946d9` "after leg 3b"

- State (09:13 UTC, `date -u`): the tree compiles, `STALE.txt` empty, `Audit` and `Corollaries` compiled 09:12 after
  the last edit; local commit `61946d9`; patch `port-after-leg3b.patch` (24 files) in the unsynced folder; hold
  file removed, eventeo powered off.
- Restated (2 → a prime `p₀`, new binder `{p₀} (hp₀ : p₀.Prime)` before `ru`; R, W, L powers of p₀; proofs
  unchanged except `s.box hp₀`): `slope_seriesAC`, `polynomial_feeAC` (AuxDistribution); `feeAG`, `totalAG`,
  `smallAG`, `exceptionalAG`, `section15AG`, `total_boundAG`, `arc_boundAG`, `pair_averageAG`, `pair_gridAG`,
  `separation_averageAG` (AuxSlopes); `integratedAH` (AuxDense). `rowsAH`, `progressionAH`, `weight_bridgeAH`:
  new implicit `{p₀}` (the DataAH parameter), `s.prime` in place of `Nat.prime_two`.
  `denseAH`, `AuxCentered.centered_denseAH`, `AuxCentered.dense_productAH`, `Core.direct` (MiddleDirect):
  hypothesis `dw` is "W is a power of some prime" (was "a power of 2"; pass-through, read only in `denseAH`).
  `AuxSelection.fixedAI`: hypothesis `dy` is "∃ p e, p.Prime ∧ b = p^e" (was "∃ e, b = 2^e"); passed to `baseAI`.
- Definition changed (pure generalisation, amended rule (iii)): `Mid.DataAH`: old parameters
  `(R W L J c P Q U S K T : ℕ) (τ : ℝ)` with fields `dw : ∃ e, W=2^e`, `dl : ∃ j, L=2^j`; new a leading
  parameter `p₀` and fields `prime : p₀.Prime`, `dw : ∃ e, W=p₀^e`, `dl : ∃ j, L=p₀^j` (a parameter, not two
  existentials, because W and L must be powers of ONE prime for `ScaleAC.box`, and `ScaleAC` gives no L ∣ W).
  Only builder: `denseAH` (supplies the prime of its `dw`); readers `rowsAH`, `progressionAH` re-proved for any p₀.
- New lemmas: none needed (`dy_pow` of leg 3 and `ScaleAC.box` of leg 2 carry the arithmetic, Lemma 2.8 (a)).
  Deleted: `BaseAG.dy_two` (AuxSlopes; no user left).
- Call sites supplying p = 2: `AuxSelection.uniformAI` (`fixedAI ⟨2,s,Nat.prime_two,bs⟩`), `Core.selected`
  (MiddleSelected: its `dw` built with p = 2 from its own `dy : ∃ u, b=2^u`).
- Deviations: none from the design; no heartbeats raised; no field other than DataAH's changed.
- Compiled: 221 Lean processes 08:50–09:12, 1,208 s, all exit 0, first attempt for every edited module; two
  refusals (AuxSlopes, AuxSelection asked before their imports were rebuilt). No warnings in edited modules.
- For leg 7: `Core.selected` still states `dy : ∃ u, b=2^u` (now used only to build `dw` and `baseAI`'s `dy`
  with p = 2); restating it as a prime power is two lines. Still with powers of 2 in the modules of legs 2 and 3:
  `AuxSelection.uniformAI`, `dense_uniformAI`, `section15AI`, `exponentialAI` (`b=2^s`, s also the size in
  `familyZ b s`: pass-through, leg 14); AuxVertical `loss_dichotomy`, `loose_energy`, `tight_div`,
  `pair_spacing` and the `paramV`/`cut_actual` chain (`B=2^e`, `drop_shift Nat.prime_two`; not in this
  leg's chain, left to the leg that owns AuxVertical's vertical method); `levelsAC`/`dir_majorAC` (dyadic Fejér levels: size only);
  `2^l.length`, `4*2^s` (moment exponents, not the base). Leg 4 needs nothing from this leg.

## Leg 4 (TokenKernel, Bands, IntegralConclusion, Compatibility; IntegralCover deferred): done, commit `abf193d` "after leg 4"

- State (09:50 UTC, `date -u`): the tree compiles, `STALE.txt` empty, `Audit` and `Corollaries` compiled 09:49 after
  the last edit; local commit `abf193d`; patch `port-after-leg4.patch` (43 files) in the unsynced folder; hold file
  removed, eventeo powered off. `IntegralCover` (`dual_cover`, Lemma 2.10) NOT ported: see deviations.
- Restated: `Joint.legal_bands`: hypotheses "2 ≤ b" and "5 does not divide b" in place of the family (Lemma 2.2,
  three bands). `Joint.has_room`: the same two hypotheses (it reads the family only through `legal_bands`).
  `Joint.inventory_sum` (TokenKernel) and `Joint.inventory_weight` (Compatibility): `Even b` weakened to
  "t = none ∨ Even b" (A12, split by target, as leg 3's `extract`); both now take `t` before `he`.
  `Circle.coefficient_of_indicator`: the family replaced by `Even b` and "5 does not divide b" (the facts its
  proof uses: `Even b` for `functional_eq`, A12; the other for `has_room`).
- Interface lemmas added (Bands): `Joint.family_two_le : b ∈ powTwoFamily → 2 ≤ b`,
  `Joint.family_not_five : b ∈ powTwoFamily → ¬ 5 ∣ b`, `Joint.family_even : b ∈ powTwoFamily → Even b`.
  `family_even` holds for the family of powers of 2 ONLY; its one user is `coefficient_from_masks` (statement over
  all targets t); leg 14 must split that statement by target (t = none needs no evenness) before the switch.
- Definition changes: none. New lemmas of N2: none needed (Lemma 2.2 is the old proof with the two facts as
  hypotheses).
- Call sites (callers still hold the family): `legal_bands` 16 (LowComplete 3, WeylMasked, PairedLayoutF,
  StripPieces, ManyAddresses, MiddlePositions, PermBands 2, MixConstants 2, SparseAll 3), `has_room` 9 (Bands,
  PermFar, BridgeConclusion, PermMany, FiniteBound 2, LowSieve, MixingTheorem 2, IntegralConclusion),
  `inventory_sum` 7 (TokenKernel, LowComplete, LowInit 2, LowExterior 3), `inventory_weight` 1.
- Deviation: `IntegralCover.dual_cover` deferred to a leg 4b. Reason: Lemma 2.10 needs blocks of UNEQUAL sizes,
  but the package's whole net (`IntegralRound.round_blocks`, `IntegralSparse.compress`/`sparse_matrix`,
  `IntegralCompress`, `IntegralNet.net`/`net_size`/`net_covers`, `IntegralEntropy.allNet*`) is built on one
  equivalence `E : I × J ≃ G` (equal blocks, so |J| divides b); blocks of size P^k do not help (b = P has none).
  Plan for 4b (pure generalisation, every builder still supplies a product): replace `I × J` by `Σ i, J i` with
  `∀ i, Nonempty (J i)`, weight `card (J i)` in `compress`, bounds `card (J i) ≤ S`, `D ≤ card (J i)` in the
  entropy; `round_zero`/`round_blocks` with dependent choices; then `dual_cover` for every b ≥ N (no family
  hypothesis) with blocks D,…,D, D + b mod D, D from `block_size`. Recompile cone of `IntegralRound`: 217
  modules (5 outside TokenKernel's cone), ≈ 1,300 s; est. 150–250 changed lines, more than 4's 80.
- Compiled: 285 Lean processes 09:18–09:49, 1,700 s, all exit 0, first attempt for every edited module; one refusal
  (IntegralConclusion asked before FiniteBound and IntegralJoint were rebuilt). Warnings only in the modules leg 1
  named and the audit's own; none in edited modules. No heartbeats raised.
- For later legs: `has_room` and `legal_bands` call sites pass `family_two_le hf`/`family_not_five hf` (p = 5 legs:
  the fourth band goes into `legal_bands` and these sites); `size_facts`, `local_as_sum`, `local_tokens`,
  `pointwise_of_tokens` (TokenKernel) still take `Even b` (pass-through, leg 14).

## Leg 4b (the net with blocks of unequal size; `IntegralCover.dual_cover` for every b ≥ N): done, commit `84ae81f` "after leg 4b"

- State (10:22 UTC, `date -u`): the tree compiles, `STALE.txt` empty, `Audit` and `Corollaries` compiled 10:22 after
  the last edit; local commit `84ae81f`; patch `port-after-leg4b.patch` (50 files) in the unsynced folder; hold file
  removed, eventeo powered off. Leg started 09:51 on the director's order.
- Definitions changed (pure generalisations, amended rule (iii); a product `I × J` is the constant family):
  `Circle.compress`: old `(E : I × J ≃ G) (a : I → J × Q)`, weight `card J`; new `{J : I → Type*}
  (E : (Σ i, J i) ≃ G) (a : (i : I) → J i × Q)`, weight `card (J i)` of the block's own size (N2 Lemma 2.10).
  `Circle.mix`, `Circle.net`, `Circle.allNet`: the same change of `E` and of the codes `d : Vertex j → (i : I) → J i × Q`.
- Readers re-proved (each now takes `{S} (hS : ∀ i, card (J i) ≤ S)`, and `1 ≤ S` where a bound ≥ 1 is used,
  in place of `card J`): `round_zero`, `round_blocks` (dependent choices `a : (i : I) → J i`), `compress_norm`,
  `sum_compress`, `sparse_matrix`, `compress_subset`, `compress_cube`, `net_size` (bound `((S·|Q|)^card I)^(2^j)`),
  `net_bound`, `net_covers`, `allNet_size`, `allNet_cover`; `allNet_entropy` also takes `D ≤ card (J i)` and
  `log (S·|Q|) ≤ (δ/2/2^t)·D` (it uses `card I · D ≤ card G`). Constants as in Lemma 2.10: rounding error 2·S·C·√b
  per column with C = S^(m−1), entropy (S|Q|)^((b/D)·2^t).
- `IntegralCover.dual_cover` restated: "for every t, δ > 0, ε > 0 there is N such that for EVERY b ≥ N (no family
  hypothesis) there is a finite set A with `Cover A t δ` and log |A| ≤ ε·b". Blocks: b/D − 1 of size D and one of size
  D + b mod D, D = 2^k from `block_size` applied to 2·|Q|, S = 2D (Lemma 2.10 has S = 2D − 1; 2D is the bound used,
  `block_size` gives log(2D·|Q|) ≤ (ε/2/2^t)·D exactly as the lemma asks). Caller `IntegralProducts` (pass-through)
  no longer passes the family.
- Compiled: 231 Lean processes 09:57–10:22, 1,328 s; two failures (IntegralSparse: a docstring before `open … in`
  and a `simp` that could not rewrite `E.symm (E ⟨i,x⟩)` under the dependent `if`; IntegralNet: a wrong
  `prod_le_prod` signature), two refusals (IntegralCompress before IntegralMatrix was rebuilt). One linter warning
  left in an edited module: `allNet_entropy` has an unused `∀ i, Nonempty (J i)` (an `omit` line; not fixed, as it
  would have cost a second recompile of the cone). No heartbeats raised.
- For later legs: the net needs no condition on b; leg 14 has nothing to do in IntegralCover. The pass-through
  `IntegralProducts` statement still quantifies over the family (leg 14).

## Leg 5 (LowArithmetic): done, commit `12f162f` "after leg 5"

- State (11:02 UTC, `date -u`): the tree compiles, `STALE.txt` empty, `Audit` and `Corollaries` compiled 11:01 after
  the last edit; local commit `12f162f`; patch `port-after-leg5.patch` (53 files) in the unsynced folder; hold file
  removed, eventeo powered off. Leg started 10:23.
- Restated (2 -> a prime p): `C3.dyadic_three` (`{p} (hp : p.Prime) (hq : q = p^a)`; Lemma 2.8 (c)), `C3.regular_cost`
  (`(hp : p.Prime) (hq : q = p^a)`; p = 3: the class 3x - 2 is empty). The other 2-adic lemmas of the module
  (`dyadic_split`, `units_separate`, `affine_injective`, `block_slopes`, `step_cost`, `first_cost`, ..., `family_low`)
  stay as the P = 2 case, unchanged. Definition changes: none.
- New lemmas (all in LowArithmetic, namespace `Niceness.C3`): `pp_split_tight`: "(hp : p.Prime) (c e : ℕ)
  (hx : ¬(p:ℤ)^(c+1) ∣ x) (h : (p:ℤ)^(c+e) ∣ x*y) : (p:ℤ)^e ∣ y" (2.8 (b), sharp); `pp_split` (2.8 (b) as stated);
  structure `PPScale p a j` (p prime, p ≠ 2, 1 ≤ j, 3j ≤ a+2, and 3j ≤ a+1 if p = 3) with `ppScale_of` (j = (a+2)/3
  for p ∉ {2, 3}, a ≥ 1) and `ppScale_three` (j = (a+1)/3, a ≥ 2); `pp_scale_le`: "2^(Nat.log 2 (p^a) / 3) ≤
  p^((a+2)/3)"; `pp_square`, `pp_cube` (on a block of q = p^j consecutive x at most 2 resp. 3 with a given square
  resp. cube mod b, no regularity), `pp_separate`, `pp_slopes`, `pp_step_cost` (the valuation forms of
  `units_separate`, `block_slopes`, `step_cost`); `ppClean` (definitionally `Audit.Low.clean`); `pp_first`, `pp_prefix`,
  `pp_step`, `pp_bound`; and the result `pp_low`: "(hs : PPScale p a j) (hb : b = p^a) (hq : q = p^j) (F) (k) :
  q * failures (b^k) (fun n => (lowDigits b (n^2) k ++ lowDigits b (n^3) k).Nodup ∧ ∀ d ∈ …, d ∉ F) ≤
  b^k * (2*k^2 + k + (2*k+3)*F.card)" (Lemma 2.7).
- Deviation (constant): `pp_low` has the package's `startCost`, not Lemma 2.7's C(k,m) ≤ 2·startCost. Lemma 2.7's
  valuations are applied per block of q consecutive integers (injectivity of z -> μz mod b when p^(c+1) ∤ μ and
  c + j ≤ a, from `pp_split_tight`) in place of its gcd count over all of [0, b), which loses p^(j-1) ≤ b/q (F3); the
  square and cube fibres need no unit-group fact (F2): pairwise differences in a block have valuation < j, and
  3j ≤ a+2 suffices. Checked by the compiler, not on paper; it implies Lemma 2.7's bound. For p = 3 the factor 2
  returns through the scale (j = (a+1)/3, so 2^⌊s/3⌋ ≤ 2·3^j; that comparison is not proved here).
- Call sites: `LowStart.first_clean` (`regular_cost Nat.prime_two hq t`), `UpperSlopeDelta.Retained.no_small`
  (`dyadic_three … Nat.prime_two e5 …`); internal `units_separate`, `affine_injective`, `first_cost`.
- Compiled: 240 Lean processes 10:35-11:01, 1,510 s; one failure (LowArithmetic: `omega` before the implicit `a` of
  `pp_affine` was fixed; `(a:=a)` added). No warnings in edited modules; no heartbeats raised.
- For leg 8: `LowStart.low_failures` for b = P^a, P ∉ {2, 3}, a ≥ 1, s = Nat.log 2 b: take q = P^((a+2)/3), `pp_low
  (ppScale_of …) rfl rfl F k` (its predicate is `good F (lowWord b k n)` unfolded through `lowWord`, `paired`), then
  `pp_scale_le` and `Nat.mul_le_mul_right`; the constant `startCost` and `mean_start` (3), `inventory_start` (1000)
  stay as they are for P ≠ 3. `clean_bound`'s chain can stay for P = 2. For P = 3 (later leg): `ppScale_three` and a
  factor 2 (6 and 2000, as N2 says). `unit_square`, `unit_cube` (LowStart) are replaced by `pp_square`, `pp_cube`.

## Leg 6 (LowFourier, UpperSlopeDelta, UpperSlopePowers): done, commit `31d2686` "after leg 6"

- State (11:39 UTC, `date -u`): the tree compiles, `STALE.txt` empty, `Audit` and `Corollaries` compiled 11:38 after
  the last edit; local commit `31d2686`; patch `port-after-leg6.patch` (58 files) in the unsynced folder; hold file
  removed, eventeo powered off. Leg started 11:03.
- Restated in place (2 -> a prime `p₀`, binders `{p₀} (hp₀ : p₀.Prime) (h3 : p₀ ≠ 3)` before `ha`; moduli `p₀^e`,
  `p₀^k`, real factors `(p₀:ℝ)^e`, `(p₀:ℝ)^a`; hypothesis `2*a+1 ≤ k` kept): `mode_energy`, `low_grid_mixing`,
  `uniform_energy`, `actual_mixing`, `weighted_mixing`, `reduced_low_mixing`, `dyadic_transfer_bound`,
  `low_pair_bound` (Table D row D3). `cost_square`, `rate_step`: `ha : p^a = X` (was `2^a = X`), no hypothesis on p.
  `Retained.no_small`: any prime (via `dyadic_three hp₀`; 2.8 (c, h)). `Window.retained`: `{p₀} (hp₀ : p₀.Prime)`,
  P, Q, R in `PScale p₀`. The old `mode_block`, `primitive_modes`, `mode_reduction`, `active_count` stay (p = 2 case).
- New lemmas (LowFourier, `Niceness.C3`): `pp_mode_block`: "(hp : p.Prime) (h2 : p ≠ 2) (h3 : p ≠ 3) (c u v t : ℕ)
  (h : ¬p ∣ u ∨ ¬p ∣ v) : ((range (p^c)).filter (fun i => p^c*p^c ∣ 2*u*(t+i)+3*v*(t+i)^2)).card ≤ 2" (2.9, block
  form, through `pp_split`); `pp_primitive_modes` (p ∉ {2, 3}, p^(2c) ∣ Q ∣ B: p^c·#roots ≤ 2B); `pp_mode_reduction`
  (any prime); `pp_active_count`: "(hp₀ : p₀.Prime) (h3 : p₀ ≠ 3) (ha : 2*a+1 ≤ k) (p : ℕ × ℕ) (h : ¬ (p₀^e ∣
  p.1*p₀^k ∧ p₀^e ∣ p.2*p₀^k)) : p₀^a * ((range (p₀^e)).filter (fun x => p₀^e ∣ speed p x)).card ≤ p₀^e*2"
  (Corollary 2.9′ with X = p₀^a; p₀ = 2 by the old `active_count`); `pp_divisors` (τ(p^e) = e + 1, any prime;
  `dyadic_divisors` is now its instance); `tau_linear12`, `pp_block_divisors`: "(hp : p.Prime) (hA : 1 ≤ A)
  (hu : 12 ≤ u) (hr : r ≤ 192*u) : (divisorsOf ((p^A)^r)).card ≤ (p^A)^u" (for leg 7; any b = p^A, A ≥ 1).
  `PScale p n` (UpperSlopePowers) with `.mul`, `.pow`, `.pos` (0 < p), `.dvd`, `.comparable` (1 < p) (2.8 (a)).
- Definitions changed (pure generalisations, amended rule (iii)): `C3.mixCost`: old `(P B Y H R a)` with
  `P*(2/(2:ℝ)^a)`, new a leading parameter `p` with `P*(2/(p:ℝ)^a)` (uses: `cost_square`, `rate_step`, LowMix
  `weighted_line` as `mixCost 2`). `UpperSlope.Dyadic`: old `∃ j, n=2^j`, new `PScale 2 n` (definitionally the
  same; the five `Dyadic.*` lemmas are instances of `PScale.*`). `UpperSlope.Retained.dyadic`: old `∃ e, R = 2^e`,
  new `∃ p e, p.Prime ∧ R = p^e`; builder `Window.retained` (supplies its p₀), reader `no_small` (general p).
- Call sites (p = 2): LowMix `weighted_line` (`low_pair_bound Nat.prime_two (by decide)`, `he'` with `((2:ℕ):ℝ)^e`);
  `Window.retained … Nat.prime_two` in UpperFinal and UpperSlopeComplete.
- Deviations: P = 3 excluded (`h3 : p₀ ≠ 3`, also in `pp_mode_block`/`pp_primitive_modes`, which need 3 ∤ 3v):
  N2's p = 3 branch (√12) is not ported. The root count is proved per block of p^c consecutive x (the package's
  route: at most 2 roots mod p^(2c) per block), giving N ≤ 2p^⌈t/2⌉, weaker than Lemma 2.9's 2p^⌊t/2⌋ but enough
  for Corollary 2.9′ with X = p^a, since t ≥ k+1 ≥ 2a+2. For odd p the proof needs only 2a ≤ k+1; `2*a+1 ≤ k` was
  kept for every p (one statement; LowMix's 2u+1 ≤ k gives it for any b = p^A). No heartbeats raised.
- Compiled: 239 Lean processes 11:11-11:38, 1,511 s; one failure (LowFourier: a `positivity` for 0 < ((p₀:ℝ)^e)^3
  replaced by `pow_pos`), one refusal (UpperSlopeDelta before its Weyl imports were rebuilt). No warnings in
  edited modules.
- Next legs: leg 7 (LowMix): `low_pair_bound hp₀ h3 ha …` with b = p₀^A, e, k exponents of p₀; `rate_step` with
  `ha : p₀^(A*u) = X`; `pp_block_divisors` in place of `block_divisors`; `absorb_signs` (8192 ≤ s, `(2^s)^6`) is a
  size still in powers of 2. `Dyadic` readers outside these modules (UpperSlopeEnergy, UpperSlopeMean,
  UpperSlopeComplete, UpperFinal, UpperLayout*, UpperComplete) still take powers of 2 (pass-through; leg 13/14:
  switch to `PScale p₀` and pass `hp₀`). P = 3 leg: add the p = 3 case to `pp_active_count` only.

## Leg 7 (MiddleSelected, PermAlphabet, MixingTheorem, LowMix): done, commit `be1a27e` "after leg 7"

- State (12:09 UTC, `date -u`): the tree compiles, `STALE.txt` empty, `Audit` and `Corollaries` compiled 12:09 after
  the last edit; local commit `be1a27e`; patch `port-after-leg7.patch` (62 files) in the unsynced folder; hold file
  removed, eventeo powered off. Leg started 11:40.
- Restated: `Perm.alphabet_gap`: `Even b` weakened to "Even b ∨ 9 ≤ b" (Lemma 2.6; see deviations).
  `Core.selected` (MiddleSelected): `dy` is "∃ p u, p.Prime ∧ b = p^u" (was "∃ u, b = 2^u"); it builds `dw` with
  that p and is passed to `baseAI` unchanged. `Low.weighted_line`: `{p₀} (hp₀ : p₀.Prime) (h3 : p₀ ≠ 3)`, `he : b^(k+1)
  = p₀^e`, `hj : b^k = p₀^j`, result `mixCost p₀ …` (was 2). `Low.block_mix`: `(hpp : p.Prime) (h3 : p ≠ 3)
  (hA : 1 ≤ A) (he : b = p^A) (hs : 8192 ≤ s) (hsb : 2^s ≤ b)` in place of `hs`, `he : b = 2^s` (s is now only a
  size); uses `pp_block_divisors hpp hA`, `low_pair_bound hp₀ h3` via `weighted_line`, `rate_step` with `p^(A*u) = X`.
  `MixingTheorem.permutation_l1`, `mixing_exponential`: statements unchanged; `Even b` now from `family_even hf`
  (no proof opens the family).
- New lemmas: `Perm.chord_lower'`: "(h : |x| ≤ 3/10) : 24/5*|x| ≤ ‖wave x - 1‖" (from Mathlib's `sin_gt_sub_cube`);
  `Perm.alphabet_double` (the package's even block identity, factored out); `Low.absorb_ge`: "(hs : 8192 ≤ s)
  (hsb : 2^s ≤ b) (hu : 12 ≤ u) (hd : d ≤ 192*u) : 111*20^(4*d)*b^6 ≤ b^u" (size; from `absorb_signs`).
- Definitions changed: none.
- Call sites (p = 2): `PermTokens.good_pair` (`alphabet_gap (Or.inl he)`), `MiddleEstimate.estimate` (builds the
  prime-power `dy` from its own `∃ u, b=2^u`), `LowTransfer.block_step` (`block_mix Nat.prime_two (by decide) _ he
  hs he.ge`).
- Deviations: Lemma 2.6 is proved for even b (the package's proof) and for odd b ≥ 9 (b = 2a+1 split as
  (1 + e(xa))·S_a + e(2ax) with the sharper chord bound; the threshold of the geometric case moved from |x|b ≥ 1 to
  |x|b ≥ 51/100), not by N2's sin t/t argument; odd b ∈ {3, 5, 7} are not covered (this split fails there). No
  heartbeats raised. `absorb_signs` (LowFourier) stays in powers of 2; `absorb_ge` reads it as a size.
- Compiled: 193 Lean processes 11:47–12:09, 1,226 s; one failure (PermAlphabet: `|x|*a` does not parse, written
  `|x| * a`), no refusals. No warnings in edited modules.
- For later legs: leg 8 (`LowTransfer.block_step`, `adjacent`, `transfer`): pass `b = p^A`, `2^s ≤ b` with
  s = Nat.log 2 b to `block_mix` and drop `he : b = 2^s` there; P = 3 needs `low_pair_bound` without `h3`.
  `MiddleEstimate.estimate` (and `MiddleBand.band` above it) still take `dy : ∃ u, b=2^u` (leg 13). `two_ranges`,
  `order_card`, `token_formula`, `good_pair` still take `Even b` (A12/A4 pass-through, leg 14): there
  `alphabet_gap` takes `Or.inr` of a size `9 ≤ b`.

## Leg 8 (LowTransfer, LowStart, LowInit): done, commit `efc6c34` "after leg 8"

- State (12:29 UTC, `date -u`): the tree compiles, `STALE.txt` empty, `Audit` and `Corollaries` compiled 12:28 after
  the last edit; local commit `efc6c34`; patch `port-after-leg8.patch` (62 files) in the unsynced folder; hold file
  removed, eventeo powered off at 12:29 by `off_if_idle.sh`. Leg started 12:10.
- Restated (the exact `he : b = 2^s` replaced by `{p A} (hpp : p.Prime) (h3 : p ≠ 3) (he : b = p^A)` and the size
  `hsb : 2^s ≤ b`; s is only a size; `1 ≤ A` derived inside from `2^s ≤ b`, s ≥ 6): `Low.block_step`, `Low.adjacent`,
  `Low.transfer` (LowTransfer; `block_mix hpp h3 hA he hs hsb`); `Low.low_failures` (LowStart; P ≠ 2: `pp_low
  (ppScale_of …) he rfl` with q = p^((A+2)/3) and `pp_scale_le` via s ≤ Nat.log 2 b (Lemma 2.7, package constant
  `startCost`); P = 2: the old proof as a case, needing only s ≤ A); `Low.mean_start` (constant 3 kept),
  `Low.inventory_start` (constant 1000 kept; also `Even b` weakened to "t = none ∨ Even b", A12, taken after `t`),
  `Low.inventory_low` (the same, pass-through; no user outside LowInit).
- New lemmas: none (pp_low, ppScale_of, pp_scale_le of leg 5 suffice). `split_diff`, `unit_square`, `unit_cube`,
  `clean_bound` stay as the P = 2 case. Definitions changed: none. No heartbeats raised.
- Call sites (p = 2, `Nat.prime_two (by decide) he … he.ge`): LowExterior `high_first` (transfer) and
  `independent_bound` (inventory_start, `Or.inr heven`).
- Deviations: none from the design; P = 3 excluded by `h3` (low_failures would need `ppScale_three` and a factor 2).
- Compiled: 112 Lean processes 12:14–12:28, 800 s, all exit 0, no failure; one refusal (LowExterior before LowShift,
  LowSieve were rebuilt). One warning (deprecated `push_neg`) in LowStart, removed; none left in edited modules.
- For later legs: LowExterior `high_first`, `independent_bound` (leg 9) still hold `he : b = 2^s` and `Even b`;
  pass their own p, A and `2^s ≤ b` (s = Nat.log 2 b) to `transfer`/`inventory_start`, and t = none where b is
  odd. For P = 3: `low_failures` needs the `ppScale_three` branch (constants 6 and 2000 downstream) and
  `block_mix` without `h3`.

## Leg 9 (LowSieve, LowExterior): done, commit `853e486` "after leg 9"

- State (12:54 UTC, `date -u`): the tree compiles, `STALE.txt` empty, `Audit` and `Corollaries` compiled 12:53 after
  the last edit; local commit `853e486`; patch `port-after-leg9.patch` (65 files) in the unsynced folder. Leg started
  12:32; leg 10 follows in this session (own section below).
- Restated: `Low.full_sieve`: hypotheses "512 ≤ b", "5 does not divide b", "b mod 5 ≠ 1", "b even or b ≡ 1 (mod 4)"
  in place of the family (N2 Lemmas 2.3, 2.4; three bands only, as `legal_bands`; P = 5 later). Private
  `band_count`: the residue class ρ of Lemma 2.3 in place of `Even b` (progression (b−1)·(a·b^l+x) + ρ, as leg 3's
  `sieve_lower`); `band_two` the same; the old `band_three` (b = 2c²) is replaced by `band_three'` and the old
  k ≡ 2 (mod 4) branch (`sieve_lower`, b = c²) by `band_four`, both for every b ≥ 512 (integer endpoints from
  `Nat.sqrt (b^3)`: [hi − 2b, hi) for b ≡ 3, [m+1, m+1+2b) for b ≡ 4 (mod 5)). `Low.high_first`,
  `Low.independent_bound`: `{p k s} (hpp : p.Prime) (h3 : p ≠ 3) (he : b = p^k) (hs : 8192 ≤ s) (hsb : 2^s ≤ b)` in
  place of `{s} (hs) (he : b = 2^s)`; `independent_bound` and `Low.low_first` take "t = none ∨ Even b" (after `t`)
  in place of `Even b`. `Low.exterior`: the same `{P k s} (hpp) (h3) (he : b = P^k) (hs) (hsb)` and "t = none ∨
  Even b"; it keeps `hf` only for `decouple_relative` (pass-through, leg 14).
- New lemmas (LowSieve): `Low.digit_class_of`: "(hb : 5 ≤ b) (h4 : Even b ∨ b % 4 = 1) : ∃ ρ, ρ < b-1 ∧ ρ^2 + ρ^3
  ≡ b*(b-1)/2 [MOD b-1]" (Lemma 2.3, any b; ρ = 0 or (b−3)/2); private `band_fit`, `cube_ge`, `quart_ge`,
  `band_three'`, `band_four` (sizes, Lemma 2.4). Interface lemmas: `Joint.family_mod_four : b ∈ powTwoFamily →
  Even b ∨ b % 4 = 1`, `Joint.family_mod_five : b ∈ powTwoFamily → b % 5 ≠ 1` (in LowSieve, namespace Joint).
  None needs a hypothesis on P. Definitions changed: none. No heartbeats raised.
- Call sites: `full_sieve` in `decouple_relative`, WeylMasked (2), ManyTail, MiddleRate, UpperNormalize (the three
  interface lemmas); `exterior` in LowComplete `exterior_bound` (`Nat.prime_two (by decide) he … he.ge`,
  `Or.inr (family_even hf)`).
- Deviations: none from the design. The exponent is named `k`, not `A` (`A b` is the sieve).
- Compiled: 108 Lean processes 12:39–12:53, 783 s; two failures (LowSieve: a dropped closing `simpa` line;
  LowExterior: the exponent name `A` clashed with the sieve `A b`); no refusals. No warnings in edited modules.
- For later legs: `decouple_relative` (and its callers) still take the family (pass-through, leg 14: it needs
  `has_room` facts plus the four `full_sieve` hypotheses). LowComplete `exterior_bound` passes P = 2 and `Or.inr`
  of evenness (leg 12: its own P, k, `2^s ≤ b`, and t = none for odd b). `sieve_lower` (Sieve) is no longer used
  by LowSieve; `big_square_base` still uses it.

## Leg 10 (LowHead): done, commit `15a558c` "after leg 10"

- State (13:03 UTC, `date -u`): the tree compiles, `STALE.txt` empty, `Audit` and `Corollaries` compiled 13:02 after
  the last edit; local commit `15a558c`; patch `port-after-leg10.patch` (67 files) in the unsynced folder; hold
  file removed, eventeo powered off 13:02 by `off_if_idle.sh`. Leg started 12:54, directly after leg 9 (same session, compiles of leg 9 took 783 s).
- Restated: `LegalBand.one_drop`, `LegalBand.bounded_drop`, `LegalBand.leading_transfer`: the size
  `hsb : 2^s ≤ B.b` in place of `he : B.b = 2^s` (the proofs used `he` only as a size; no hypothesis on P at all).
- New lemma (LowHead, `Niceness.C3`): `absorb_head_size`: "(hsb : 2^s ≤ b) (hs : 12+10*d+s*(A+7) ≤ s*u) :
  20^(2*d)*(3272*b^6)*b^(A+1) ≤ b^u" (size, N2 §2.9 kind c1). The old `absorb_head` (b = 2^s) stays, now unused in
  LowHead. Definitions changed: none. No heartbeats raised.
- Call site: LowHeadInit `head_band` (`leading_transfer … he.ge`).
- Deviations: none from the design.
- Compiled: 65 Lean processes 12:55–13:02, 397 s, no failure; one refusal (LowHeadInit asked before LowBand was
  rebuilt). No warnings in edited modules.
- For later legs: `head_band`, `head_initial`, `large_base` (LowHeadInit, leg 12) still hold `he : B.b = 2^s`; pass
  `2^s ≤ B.b` to `leading_transfer`.

## Leg 11 (LowBand): done, commit `0c22b44` "after leg 11"

- State (13:19 UTC, `date -u`; eventeo powered off 13:19 by `off_if_idle.sh`, hold file removed): the tree compiles, `STALE.txt` empty, `Audit` and `Corollaries` compiled 13:18 after
  the last edit; local commit `0c22b44`; patch `port-after-leg11.patch` (68 files) in the unsynced folder. Leg
  started 13:04; eventeo woken 13:05, hold file `~/research/keep-up.n5leg11`.
- Why the design's replacement was not used: `bandBlock s h = 2^(s·h/6−s−1)` with s = Nat.log 2 b is off from
  b^(h/6)/(2b) by (b/2^s)^(h/6), unbounded since h ≈ 6·L grows with b; the window [β, 2β) then misses the band
  (b^(h−1) ≤ r^6 fails). N2 §2.9 (c1b) says the stand-in must become ⌊b^(h/6)⌋-like; done so, as a size.
- New definition (not a change of an old one): `C3.rootBlock b h := Nat.findGreatest (fun i => (2*b*i)^6 ≤ b^h)
  (b^h)` (greatest i with (2bi)^6 ≤ b^h). `bandBlock`, `block_size` stay unchanged (P = 2 case).
- New lemmas (LowBand, `Niceness.C3`; sizes, N2 §2.9; no hypothesis on P): `rootBlock_props`: "(hb : 46656 ≤ b)
  (hh : 7 ≤ h) : (2*b*rootBlock b h)^6 ≤ b^h ∧ b^h < (2*b*(rootBlock b h+1))^6 ∧ b^(h-1) ≤ ((b-1)*rootBlock b h)^6
  ∧ 1 ≤ rootBlock b h" (the third from the second by (2b(β+1))^6 ≤ 6^6·max((b−1)β, b)^6 ≤ b^h); `bandBlock_le`:
  "(he : b=2^s) (hs : 3 ≤ s) (hh : 8 ≤ h) : bandBlock s h ≤ rootBlock b h"; `LegalBand.root_span`: "(hb : 2 ≤ b)
  (h1 : 1 ≤ β) : 2*b*(β+1) ≤ (b-1)*(8*β)".
- Restated (no hypothesis on P anywhere): `band_index`: "(hb : 46656 ≤ b) (hh : 7 ≤ h)" and the window
  `Ico (rootBlock b h) (2*rootBlock b h)` in place of `he : b=2^s`, `hs`, `hl`, `6*(L-1)+2 ≤ h` and bandBlock.
  `LegalBand.block_card`: `hsb : 2^s ≤ B.b` in place of `he`, conclusion `rootBlock B.b (min …) ≤ card`.
  `LegalBand.root_cap`, `span_bounds`, `ready`, `build_band`: `hsb : 2^s ≤ b` in `he`'s place (s only a size,
  thresholds 18 and 120000 kept), conclusions word for word. `span_bounds` now gets its slack from the top of the
  window, B.b^h < spanRoots^6, and (2K)^3 ≤ b. `population`: statement unchanged (`he : B.b=2^s`, P = 2 only; it
  has no user in the tree), proof through `bandBlock_le` and the new `block_card`.
- Definitions or fields changed: none. Heartbeats: none raised; `set_option exponentiation.threshold 512 in` on
  `span_bounds` only (the literal 2^400 otherwise gives a warning).
- Call sites (P = 2, `he.ge`): LowHeadInit `bad_heads` (`root_cap`, `ready`) and `head_band` (`span_bounds`;
  its own statement untouched, leg 12); LowComplete `class_estimate` (`build_band`).
- Deviations: from the design (§2 row "LowBand") as above: a new block through the sixth root, not
  `b·bandBlock ≤ 2^(s·h/6) < 4·b·bandBlock` (that inequality pair does not give the band for b ≠ 2^s).
- Compiled: 65 Lean processes 13:11–13:18, 381 s; one failure (LowBand: `norm_num` does not evaluate 2^400, replaced
  by `decide`); no refusals. No warnings in edited modules.
- For later legs: leg 12 passes its own `2^s ≤ b` (s = Nat.log 2 b) to `root_cap`, `ready`, `span_bounds`,
  `build_band`; nothing in LowBand needs b = P^a. `population`, `block_size`, `bandBlock` are the P = 2 case only
  (unused); the AuxNiceness copies in AuxNice3/AuxInclusion are another namespace, outside this cone.

## Leg 12 (LowHeadInit, LowComplete): done, commit `81c4cb5` "after leg 12"

- State (13:31 UTC, `date -u`): the tree compiles, `STALE.txt` empty, `Audit` and `Corollaries` compiled 13:30 after
  the last edit; local commit `81c4cb5`; patch `port-after-leg12.patch` (68 files) in the unsynced folder; hold file
  removed, eventeo powered off 13:30 by `off_if_idle.sh`. Leg started 13:21; eventeo woken 13:21, hold file
  `~/research/keep-up.n5leg12`.
- Restated (size `hsb : 2^s ≤ b` in place of `he : b = 2^s`; s only a size, thresholds 120000 kept; no hypothesis
  on P): `Low.large_base` ("(hsb : 2^s ≤ b) (hs : 120000 ≤ s) : 2^130 ≤ b"), private `bad_heads`, `head_initial`,
  `Low.head_band` (LowHeadInit; `hsb` passed to `root_cap`, `ready`, `span_bounds`, `leading_transfer`); private
  `single_class`, `Low.class_estimate` (`build_band hsb`), `Low.high_law` (LowComplete). `high_law` also takes
  "t = none ∨ Even b" after `t` in place of the evenness it derived from `b = 2^s` (A12, as `inventory_sum`).
  `Low.exterior_bound`: `{P k} (hpp : P.Prime) (h3 : P ≠ 3) (he : b = P^k) (hs : 120000 ≤ s) (hsb : 2^s ≤ b)` and
  "t = none ∨ Even b" after `t`; passes its own P, k, `hsb` and that disjunction to `exterior` and `high_law`.
  Private `exponent_cutoff`: "(h : 2^n ≤ b) : n ≤ Nat.log 2 b" (was `n ≤ s` from `b = 2^s`).
  `Low.eventual_exterior`: statement unchanged; the proof no longer opens the family: P, k from `family_primePow`,
  s = Nat.log 2 b (`Nat.pow_log_le_self`), P ≠ 3 from `family_not_three`, evenness `Or.inr (family_even hf)`.
- Interface lemma added (LowComplete, namespace Joint): `Joint.family_not_three : b ∈ powTwoFamily → ¬ 3 ∣ b`
  (true for `ppFamily` too). New N2 lemmas: none needed. Definitions or fields changed: none.
- Deviations: none from the design. `hf` stays in `class_estimate`, `high_law`, `exterior_bound` and the private
  `same_lengths`, `band_roots`, `single_class`, read only through `family_two_le`/`family_not_five` (for
  `legal_bands`) and passed to `exterior` (for `decouple_relative`): pass-through, leg 14.
- Compiled: 62 Lean processes 13:24–13:30, 312 s, all exit 0, first attempt for both edited modules, no refusals.
  No warnings in edited modules (the one warning is `ManyStripEdges`', as in earlier legs). No heartbeats or
  `set_option` added.
- For later legs: leg 14 must replace `Or.inr (family_even hf)` in `eventual_exterior` (its statement is over all
  targets t, like `coefficient_from_masks`): split by target, t = none needs no evenness; re-prove
  `family_not_three` for the new family. Nothing in LowHeadInit or LowComplete still needs b = 2^s.

## Leg 13 (Tariff, SparseAll, MiddleBand, UpperComplete; MiddleEstimate, the upper `Dyadic` readers): done, commit `ea26db6` "after leg 13"

- State (13:49 UTC, `date -u`): the tree compiles, `STALE.txt` empty, `Audit` and `Corollaries` compiled 13:49 after
  the last edit; local commit `ea26db6`; patch `port-after-leg13.patch` (77 files) in the unsynced folder. Leg started
  13:31; eventeo woken 13:32, hold file `~/research/keep-up.n5leg13`, removed; eventeo powered off 13:50 by `off_if_idle.sh`.
- Restated (size `bs : b ≤ 2^s` in place of `he : b = 2^s`; s only a size; no hypothesis on P): `SparseWork.boundAL`,
  `tone_boundAL`, `projected_boundAL` (Tariff; the proofs used only `he.le`), `TierMass.pack`, `AssembleCut.make_rows`
  (call sites on the chain, pass-through of `bs`), `SparseWork.bridge_at` (SparseAll). `SparseWork.bridge_input`:
  statement unchanged; the proof no longer opens the family: s = Nat.log 2 b + 1 (b < 2^s ≤ 2b), threshold
  `M ≤ Nat.log 2 b` from `2^M ≤ b`.
  `Core.estimate`, `Core.canonical` (MiddleEstimate): `dy` is "∃ p u, p.Prime ∧ b = p^u" (was "∃ u, b = 2^u"), passed
  to `selected` unchanged. `Core.band` (MiddleBand): statement unchanged; `dy` from `Joint.family_primePow hfam`.
  The `Dyadic` readers, now `{p₀} (hp₀ : p₀.Prime)` and `PScale p₀` in place of `Dyadic` (2.8 (a)):
  `UpperSlope.Blocks.dyadic_average` (passes `hp₀` to `Window.retained` in place of `Nat.prime_two`), `cell_energy`,
  `cell_mean`, `Upper.cell_actual`, `UpperLayout.Pick.cell`, `Pick.plenty`, `plenty` (b in `PScale p₀`).
  `UpperLayout.upper_estimate` (UpperComplete): statement unchanged; p₀ and `PScale p₀ b` from `family_primePow hf`.
- New lemma (Tariff, size, N2 §2.9 c1b): `SparseWork.cheap_halfAL`: "(k : ℕ) : ∃ N, ∀ s≥N, 2*priceAL s^(4*k) ≤
  (2:ℝ)^s" (from `cheapAL (k+1)` and priceAL s ≥ 30). Interface lemmas: none added. Definitions or fields changed:
  none (`UpperSlope.Dyadic` stays, as `PScale 2`; its only reader left is the unused `Nuisance.of_cube`).
- Deviations: (1) `estimate`/`canonical` take only "b is a prime power", not the prompt's "prime p ≠ 3, b = p^A,
  2^s ≤ b": their proof needs nothing more (`selected` takes that existential since leg 7). (2) `boundAL` takes
  `b ≤ 2^s` with s = Nat.log 2 b + 1 as the design says, but `cheap` then needs the factor-2 lemma above. (3) The
  chain `pack`, `make_rows` (TierMass, AssembleCut, not this leg's modules) was restated too, as call sites.
  No heartbeats raised, no `set_option` added.
- Compiled: 115 Lean processes 13:36–13:49, 724 s, all exit 0, first attempt for every edited module; one refusal
  (TierMass asked before its imports were rebuilt). No warnings in edited modules (warnings only in BridgeWeights,
  WindowChoices, Particle*, ManyStripEdges, as in earlier legs).
- For leg 14 (pass-through of the family; each needs the new family's `family_two_le`, `family_not_five`,
  `family_primePow` or the facts the named callee needs): `SparseWork.all_lengths`, `bridge_at` (hf for
  `legal_bands`, `make_rows`, `apply_rows`), `make_rows`/`pack` (hf for `restore_coeff`, `sample_l1`),
  `BridgeInput` (quantifies over the family); `Core.band` (hfam for MiddleRate `normalize`);
  `UpperLayout.upper_estimate` (`Many.Top` and UpperNormalize `normalize hf`). Nothing in Tariff or MiddleEstimate
  still needs b = 2^s; no `Dyadic` reader is left in the upper range.

## Leg 14 (the family switch, SievePos, Corollaries, target theorems): done, commit `46f45a7` "after leg 14"

- State (14:54 UTC, `date -u`): compiles, `STALE.txt` empty, `Corollaries` 14:52; commits `0e57f71` (step 1), `cde6a85`
  (step 2), `46f45a7` "after leg 14" (empty); patches `port-after-leg14{-step1,-step2,}.patch`; eventeo off 14:54.
- Checklist (13 log lines naming leg 14, and the design's rows), all [x]: L5 compile + axioms (below); L18 unused
  `he`/`hf` removed (`diagonal_subset`, `diag_of_coincidence`, `spaced_sub`, `factor_weight`); L115 AuxSelection
  `uniformAI` chain, AuxVertical: none in the targets' closure (query), left as the 2^k case; L134, L423 split by
  target; L155, L290 A12 lemmas weakened; L183, L331, L343, L419, L454 switched; design §1, §3 row 14, §3.1 below.
- Definition added: `Niceness.ppFamily` (Joint), design §1.4. Changed (split by target; same on 2^k): `Discrepancy`,
  `Mixing`, `FixedError`: "∀ t, (t = none ∨ Even b) → …" in place of "∀ t".
- Interface lemmas re-proved for `ppFamily` (no hypothesis on P): `family_primePow`, `family_two_le`, `family_not_five`,
  `family_not_three`, `family_mod_four`, `family_mod_five`; `family_even` stays (2^k). New `Joint.powTwo_mem_pp`.
- Switched to `ppFamily` (112 lines, 63 modules): every statement in the closure of `many_nice` that named the family
  (110 found by a query of the elaborated environment). Kept on `powTwoFamily` (they state or feed only conj1, which
  uses the swap targets): `MainEvaluation`, `reduction`, `uniform_of_projection`, `from_three_estimates`, TokenKernel
  `TokenMixing`/`pointwise_of_tokens`/`from_tokens`, Assembly, `finite_conclusion`, `fixed_accuracy`, Levels, Ratio,
  Sieve, Consequences, Exact (deviation from "153"): they reach the switched ones via `powTwo_mem_pp`, `family_even`.
- Split by target ("t = none ∨ Even b" in place of `Even b`, t moved before it where it was explicit): Words
  (3), IntegralJoint (4), Compatibility (4), Diagonal (3), FrequencySum, TokenKernel (3), PermTokens (4, `good_pair`:
  `alphabet_gap (Or.inr _)` from its `1000·(…) ≤ b`), PermSparse (3), PermCode, PermDense (2), PermReserve, PermMass,
  MixBoth, MixingRange (2), SparseSeries, `coefficient_of_indicator`, `coefficient_from_masks`,
  `coefficient_from_products`, `permutation_l1`, `eventual_exterior`. `Even b` removed where unused: `exact_kernel`,
  `block_series`, `sum_at_ref`, `sparse_size`, `spaced_choice`, `block_witness` (also its family).
- Step 2 (linter): the family hypothesis, unused since leg 1, removed from the chain it named (28 theorems: `decode`,
  `decode_inj`, `block_series`, `sum_at_ref`, `sparse_bound`, `separated_reduced`, `large_sieve(_pair)`, `sample_l1/2`,
  `echo_off`, `restore`, PermMasks (4), `segment_energy`, `dense_bound`, `two_ranges`, PermExterior (2), PermProjection
  (3), `inside_bound`, `shifted_formula`, `compare_formula`, `shifted_band`, `sparse_band`). Not done:
  `allNet_entropy`'s unused section instance (leg 4b; a recompile from position 48).
- New: `finite_bounds_pp` (`(hf : b ∈ ppFamily) (hb) {t} (he : t = none ∨ Even b) (h : Bounds p b t)`);
  `SievePos.A_pos_pp` (`b ∈ ppFamily → 512 ≤ b → 0 < |A b|`, from `Low.full_sieve`, N2 2.3/2.4; old `A_pos`,
  `digitSum_of_dvd` kept, P = 2); Corollaries `eventual_bounds_pp`, `many_nice_pp`, `every_large_base_pp`.
  `finite_bounds`, `eventual_bounds`, `many_nice`, `every_large_base` are now corollaries, their `#check` output
  identical to the audit's build (diffed); pinned files and `conjecture_one` untouched.
- Targets (exact): `theorem many_nice_pp : ∃ B : ℕ, ∀ b ∈ ppFamily, B ≤ b → 11 * mainTerm b ≤ 25 *
  ((niceList b).length : ℝ)`; `theorem every_large_base_pp : ∃ B : ℕ, ∀ b ∈ ppFamily, B ≤ b → ∃ n, Nice b n`.
  `#print axioms` (own check file `~/research/nice1-port/check14/Axioms.lean`): both, the two old ones and
  `Niceness.conjecture_one`: `[propext, Classical.choice, Quot.sound]`. Closure of `every_large_base_pp`: 0
  declarations with `powTwoFamily` in their type, 64 with `ppFamily`.
- Compiled: 450 Lean processes 13:57–14:52, 2,629 s (step 1: 290, 1,699 s; step 2: 160, 930 s), all exit 0, first
  attempt, no refusals. Warnings left: the audit's own and leg 4b's. No `set_option`, heartbeats or axioms added.

## Leg 15 (P = 5, first leg: `legal_bands` with four bands, its call sites, `full_sieve`): done, commit `647bc47` "after leg 15"

- State (17:48 UTC, `date -u`): the tree compiles, `STALE.txt` empty, `Audit` and `Corollaries` compiled 17:47 after
  the last edit; local commits `b08ab0d` "leg 15 step 1", `647bc47` "after leg 15" (empty); patch
  `port-after-leg15.patch` (115 files) in the unsynced folder. Leg started 17:11; eventeo woken 17:12, hold file
  `~/research/keep-up.n5leg15`, removed at the end.
- Restated: `Joint.legal_bands`: hypothesis "5 does not divide b" removed (only `2 ≤ b`); conclusion the four-way
  disjunction of Lemma 2.2, the fourth alternative "5·L = b ∧ len(n²) = 2L ∧ len(n³) = 3L" (it implies 5 ∣ b).
  The proof is the old `omega` without the line excluding b = 5L. `Joint.has_room`: the same hypothesis removed
  (Room holds in band 4). `Circle.coefficient_of_indicator`: "5 does not divide b" removed (it was only passed to
  `has_room`). `Low.full_sieve`: "5 does not divide b" removed (hypotheses now 512 ≤ b, b mod 5 ≠ 1, b even or
  b ≡ 1 (mod 4)); case b mod 5 = 0 added.
- New lemma (LowSieve, private, N2 Lemma 2.4 for the fourth band, size): `band_zero`: "(hb : 512 ≤ b) {ρ} (hρ : ρ <
  b-1) (hcl : ρ^2 + ρ^3 ≡ b*(b-1)/2 [MOD b-1]) (hm : b%5 = 0) : b^(rootLen b - 2) ≤ (A b).card" (roots in
  [b²−2b, b²)·b^(L−2) in the class ρ, through leg 9's `band_count` with u = 3, v = 5). Interface lemmas: none
  added. Definitions or fields changed: none. No heartbeats or `set_option` added.
- Call sites (all 16 places of Table B row A9 plus the others): `legal_bands` 15 (LowComplete 3, WeylMasked,
  PairedLayoutF, StripPieces, ManyAddresses, MiddlePositions, PermBands 2, MixConstants 2, SparseAll 3) and the one
  in `has_room`: no fourth branch needed in any proof (each ends in `omega`, which closes band 4 as N2's table says),
  but where no lower bound on b was in context (PermBands `two_bands` and `long_cores`, SparseAll `all_lengths`,
  StripPieces `Scale.limits`, ManyAddresses `place_lt`, PairedLayoutF `Scale.factor_eq`) a line `have :=
  family_two_le …` was added: with 5L = b, b = 0 would give L = 0. `has_room` 8 (PermFar, BridgeConclusion, PermMany,
  FiniteBound 2, LowSieve, MixingTheorem 2) and `from_three_estimates` (Bands), `coefficient_of_indicator` 1
  (IntegralConclusion), `full_sieve` 7 (WeylMasked 2, ManyTail, MiddleRate, UpperNormalize, LowSieve, SievePos):
  the argument `family_not_five hf` dropped. No consumer was left with a 5 ∤ b hypothesis.
- Deviations: none from the design. Item 3 (`full_sieve`, fourth band) done in the same recompile.
- Compiled: 280 Lean processes 17:17–17:47, 1,672 s, one recompile from `Bands`; one failure (PermBands: `omega`
  without `2 ≤ b` in band 4, fixed as above), no refusals. No warnings in edited modules (warnings only in
  WindowChoices, Particle*, ManyStripEdges, as in earlier legs).
- For leg 16: no declaration in the tree still excludes 5 except (1) the definition `Niceness.ppFamily` (`P ≠ 5`;
  kept word for word, as the leg's brief says) and (2) the interface lemma `Joint.family_not_five`, which now has
  NO user. The other interface lemmas (`family_primePow`, `family_two_le`, `family_not_three`, `family_mod_four`,
  `family_mod_five`) are true for b = 5^a too. So for P = 5 what remains is the new family with P = 5 admitted,
  these five lemmas re-proved for it, and the new target theorems (the final leg's work); the old `Ratio`,
  `AuxParameters`, `SievePos.A_pos` mod-5 arguments are the 2^k case only.

## Leg 16 (P = 3: the Fourier side, then the start side): done, commit `f90998d` "after leg 16"

- State (18:39 UTC, `date -u`): the tree compiles, `STALE.txt` empty, `Audit` and `Corollaries` compiled 18:38 after
  the last edit; local commits `02e7abe` "leg 16 step 1" (18:24), `f90998d` "after leg 16"; patches
  `port-after-leg16-step1.patch`, `port-after-leg16.patch` (115 files) in the unsynced folder. Leg started 17:51;
  eventeo woken 17:52, hold file `~/research/keep-up.n5leg16` removed, eventeo powered off 18:38 by `off_if_idle.sh`.
- Step 1 (Fourier side). New lemmas (LowFourier, `Niceness.C3`; N2 Lemma 2.9, branch p = 3, block form):
  `three_mode_block`: "(c u v t : ℕ) (h : ¬3 ∣ u ∨ ¬3 ∣ v) : ((range (3^c)).filter (fun i => 3^c*3^c*3 ∣
  2*u*(t+i)+3*v*(t+i)^2)).card ≤ 2" (3 ∤ u: the root is a multiple of 3^c; 3 ∣ u: divide by 3, then `pp_split`
  as for p ≥ 5 with v a unit); `three_primitive_modes`: "(hv : ¬3 ∣ u ∨ ¬3 ∣ v) (hq : 3^(2*c+1) ∣ Q) (hb : Q ∣ B) :
  3^c * ((range B).filter (fun x => Q ∣ 2*u*x+3*v*x^2)).card ≤ B*2". Like leg 6's form (N ≤ 2p^⌈t/2⌉) it is weaker
  than Lemma 2.9 but closes Corollary 2.9′ at X = 3^a: c = a needs 2a + 1 ≤ t, and t ≥ k + 1 ≥ 2a + 2.
  Restated (hypothesis `p₀ ≠ 3` removed; constants unchanged): `pp_active_count` (case p₀ = 3 added), `mode_energy`,
  `low_grid_mixing`, `uniform_energy`, `actual_mixing`, `weighted_mixing`, `reduced_low_mixing`,
  `dyadic_transfer_bound`, `low_pair_bound` (LowFourier); `Low.weighted_line`, `Low.block_mix` (LowMix);
  `Low.block_step`, `Low.adjacent`, `Low.transfer` (LowTransfer). Call sites: `inventory_low`, `high_first`.
- Step 2 (start side). `Low.low_failures`: `p ≠ 3` removed, conclusion "≤ 2 * (b^k * startCost k F.card)" for every p
  (was without the 2; a weaker bound for all p, as the brief allows); p = 3 case: `pp_low (ppScale_three …)` and
  2^(s/3) ≤ 2·3^⌊(A+1)/3⌋ (cubes: 2^s ≤ 3^A ≤ 3·3^(3j) ≤ (2·3^j)^3). `Low.mean_start`: `p ≠ 3` removed, constant 3 → 6.
  `Low.inventory_start`: `p ≠ 3` removed, statement otherwise word for word (hypothesis 1000·(2T+10)² ≤ 2^(s/3) kept):
  the factor 2 is absorbed by its own slack, (2T+10)² ≥ 2·startCost(T, 4); N2's 2000 is not needed.
  `inventory_low`, `high_first`, `independent_bound`, `exterior` (LowInit, LowExterior), `exterior_bound`
  (LowComplete): `p ≠ 3` removed. `eventual_exterior`: statement unchanged; its `P ≠ 3` step (the one use of
  `Joint.family_not_three`) deleted.
- Definitions or fields changed: none (`ppFamily` untouched). Interface lemmas added: none. No `set_option`,
  heartbeats or axioms; `#print axioms` in `Audit` unchanged ([propext, Classical.choice, Quot.sound]).
- Deviations: none from the brief; the doubled constant stops at `inventory_start` (inside its proof).
- Compiled: step 1 239 Lean processes 17:56–18:23, 1,519 s; step 2 110 processes 18:24–18:38, 760 s; all exit 0,
  first attempt, no refusals. No warnings in edited modules after step 2 (step 1 left an unused `h3` in
  `high_first`, removed in step 2); other warnings the audit's own (WindowChoices, Particle*, Many*, BucketReduction).
- For leg 17: `Joint.family_not_three` has NO user. Still excluding 3 in the tree: (1) the definition
  `Niceness.ppFamily` (`P ≠ 3`, `P ≠ 5`; kept word for word); (2) `Joint.family_not_three` (true, unused);
  (3) case lemmas used only in their p ∉ {2, 3} branch: `C3.pp_mode_block`, `C3.pp_primitive_modes` (LowFourier),
  `C3.ppScale_of` (LowArithmetic). No consumer in the proof chain takes `p ≠ 3`. What remains for P ∈ {3, 5}: the
  new family, its interface lemmas re-proved (`family_primePow`, `family_two_le`, `family_mod_four`,
  `family_mod_five`), and the target theorems.

## Leg 17 (the family of all admissible prime powers, `primePowFamily`; the new targets): done, commit `4b7358e` "after leg 17"

- State (19:18 UTC, `date -u`): the tree compiles, `STALE.txt` empty, `Audit` 19:15 and `Corollaries` 19:15 compiled after
  the last edit; local commit `4b7358e` "after leg 17" (from `f90998d`); patch `port-after-leg17.patch` (115 files) in
  the unsynced folder. Leg started 18:40; eventeo woken 18:41, hold file `~/research/keep-up.n5leg17` removed, eventeo off 19:18.
- Definition added (Joint, beside `ppFamily`): `def primePowFamily : Set ℕ := {b | ∃ P a, P.Prime ∧ 1 ≤ a ∧ b = P ^ a ∧
  b % 4 ≠ 3 ∧ b % 5 ≠ 1 ∧ 8 ≤ b}` (as `_root_.Niceness.primePowFamily`). New lemma `Joint.pp_mem_primePow : b ∈ ppFamily →
  b ∈ primePowFamily` (drops the two exclusions). No other definition added.
- Targets (Corollaries, exact): `theorem many_nice_primePow : ∃ B : ℕ, ∀ b ∈ primePowFamily, B ≤ b → 11 * mainTerm b ≤
  25 * ((niceList b).length : ℝ)`; `theorem every_large_base_primePow : ∃ B : ℕ, ∀ b ∈ primePowFamily, B ≤ b → ∃ n,
  Nice b n` (leg 14's proofs on the new family); `many_nice_pp`, `every_large_base_pp` are corollaries by
  `pp_mem_primePow`, statements unchanged, and `many_nice`, `every_large_base` still go through them.
- Switched: 77 statement lines in 45 modules by one script (every line in the tree naming `ppFamily` outside the
  kept ones below), plus `eventual_bounds_pp` in Corollaries: 78 lines, 46 modules. Kept on `ppFamily`: the definition,
  `powTwo_mem_pp`, `family_not_three` (LowComplete) and `family_not_five` (Bands), both true and without user, and the
  two `_pp` targets. Six call sites now pass `pp_mem_primePow (powTwo_mem_pp hf)` (Bands 2, FiniteBound, OneRemaining,
  Joint, Corollaries). Restated in place on the new family, no twins: `finite_bounds_pp`, `eventual_bounds_pp`, `A_pos_pp`.
- Family name replaced, nothing else: the 16 definitions of the audit's section D and the three split by target
  (`Joint.Discrepancy`, `Mixing`, `FixedError`). Interface lemmas re-proved for the new family (pattern only):
  `family_primePow`, `family_two_le`, `family_mod_four`, `family_mod_five`. No consumer needed more (no edit at
  `ppScale_three`). Stop rules: none fired.
- Checks (`~/research/nice1-port/check17/`, run by `check17/run.sh` = the driver's wrapper: toolchain, LEAN_PATH, lock,
  nice 10, 12 GiB, 560 s; logged in `port.log`): `#check`/`#print` of the five audited statements, the `_pp` pair,
  `ppFamily`, `powTwoFamily`, `mainTerm`, `conj1`, `Nice`, `niceList` on the build of `f90998d` (18:44) and after: `diff`
  identical. `#print axioms` of the two new, the two `_pp`, `every_large_base`, `many_nice`, `conjecture_one`: all
  `[propext, Classical.choice, Quot.sound]`. The brief's statements and membership ↔ its text (`Iff.rfl`) as `example`s.
  Membership, no `native_decide`: 9, 25, 125, 729, 8, 13 ∈ (`norm_num`); 27, 81, 7, 16 ∉ (`omega`); 12 ∉
  (`interval_cases`; second attempt). Closure of `every_large_base_primePow`: 62 constants with `primePowFamily` in
  the type, 0 with `ppFamily` or `powTwoFamily`. `Audit` does not import `Corollaries` (no lines there); two
  `#print axioms` lines added at the end of `Corollaries`.
- Compiled: 290 Lean processes 18:45–19:15, 1,704 s, five driver calls, all exit 0, first attempt, no refusals;
  warnings only the audit's own. Check files: 5 runs, 1 failure (the 12 example).
- For the audit (differences from `46f45a7`, besides those of legs 15 and 16, by name): definition added
  `Niceness.primePowFamily`; lemma added `Joint.pp_mem_primePow`; definitions with the family replaced by
  `primePowFamily` (the 19 above, earlier on `ppFamily`); statements now on `primePowFamily`: the 78 lines above,
  including `finite_bounds_pp`, `eventual_bounds_pp`, `A_pos_pp` and the four interface lemmas; new theorems
  `many_nice_primePow`, `every_large_base_primePow`; `many_nice_pp`, `every_large_base_pp` re-proved as corollaries,
  statements word for word; Corollaries gains two `#print axioms` lines; no `set_option`, heartbeats, axiom,
  `native_decide` or `sorry` added in this leg (diff scanned).
