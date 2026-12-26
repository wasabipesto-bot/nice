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

## Leg 11 (LowBand): in progress

- State (13:09 UTC, `date -u`): leg started 13:04; eventeo woken 13:05, hold file `~/research/keep-up.n5leg11`, tree clean
  at `15a558c`, `STALE.txt` empty. Editing LowBand (band block through the real sixth root of b^h, not 2^(s·h/6)).
