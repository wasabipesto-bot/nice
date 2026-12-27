# N10: the assembly at b = 2ℓ

> **Note added by the research coordinator, 2026-12-27 00:30 UTC.** The hypothesis of the conditional statement of §0
> and §4, `BridgeInput p (density p)` over F₂, is false (entry Z12.13 of `EXPERIMENTS.md`: `Z12/N9-SPARSE-COMPARISON.md`,
> Prop N9.1, confirmed by `Z12/N9-REFEREE.md`), so that statement is empty as written. The census (§1), the two
> pieces of §2 and the table (§3) are not affected. The corrected statement, with the weaker hypothesis that the
> proof's consumer needs (one common phased character off few positions), is in Z12.13.

Labels [P] proved here, [C] computed here (program, range), [L] read, not re-proved, [J] judgement. Files `Z12/n10/`
(`sigs.py` → `sigs.out`, `closure.out`). No source text of the outside package or of its modified copy is
reproduced: declaration names, single quoted statements, words.

## State and next step

- 23:44 UTC (date -u): brief read; file created.
- 23:47 UTC (date -u): read N6's table and §4, N7 and its referee, the port log (leg 17), `high_law`,
  `decouple_relative`, the upper scale chain; census `n10/sigs.py` (one run on ivory, nice/ionice/ulimit,
  `timeout 20`, under a second, load 1.90) → `sigs.out`, `closure.out`.
- 23:50 UTC (date -u): report written; counts corrected 23:51 UTC (date -u). **Nothing of mine runs anywhere**; the M4 and eventeo were not used.
- **Next step (a proposal only; nothing is started):** the machine check, as the referee describes it. In a copy
  of the port:
  - (a) define F₂ and re-prove `family_two_le`, `family_mod_four`, `family_mod_five` for it;
  - (b) replace `primePowFamily` by F₂ in every statement;
  - (c) delete `family_primePow` and turn its four consumers into explicit hypotheses of the final theorem, each
    exactly what its caller uses: `BridgeInput` over F₂, the conclusion of `eventual_exterior`, the conclusion of
    `Core.band` (or `canonical`), and `Many.Top (Many.upper radius)`;
  - (d) compile with no other change and check the axioms.
  If it compiles, "only the four sites use one prime" becomes a theorem; this also closes G1. Turning the three
  paper restatements into Lean is a separate, larger step.

## 0. Result in brief (limits first)

- **Nothing about the existence of nice numbers at b = 2ℓ is proved.** Nothing compiled, no Lean written. Every
  restated step is on paper. A restated consumer has been read, but it has not been compiled.
- **Answer: yes, at the level stated below.** At that level only ONE open statement remains: the sparse comparison
  `BridgeInput` over F₂. No step on the path is false without a restatement that serves its consumer. The two
  pieces nobody had examined both turn out to be **compiled and base-general in the port**:
  - `high_law`: the family hypothesis is used only through `legal_bands`, i.e. 2 ≤ b; the rest is sizes 2^s ≤ b.
  - `decouple_relative`: it uses 2 ≤ b, b mod 5 ≠ 1, and "b even or ≡ 1 mod 4".
  So `HighLaw g 1152 t` at b = 2ℓ needs neither the sparse comparison nor any restated row (§2).
- **The conditional statement the record may make** (§4): let F₂ := {b = 2ℓ : ℓ an odd prime, ℓ ≢ 3 (mod 5)}.
  IF `BridgeInput p (density p)` holds over F₂ for every p with C₀ = 100000001 and 0 < η ≤ 1/20 (or for every
  0 < η ≤ η*, some η* > 0; N6 §0 writes it out), THEN there is a B
  such that every b ∈ F₂ with b ≥ B has a nice number. This holds on paper, given the cited inputs of §4. B is
  ineffective; it is at least 2^120000.
- **Counts** (§3, 25 steps): 13 compiled and base-general; 10 restated on paper and refereed once (Z12.9 N6.3, Z12.10,
  Z12.11); 1 open (the bridge, R3); 0 false without a serving restatement. Two items are false at b = 2ℓ but are
  **off the path** after the restatements: the lemmas `low_pair_bound`/`low_grid_mixing` (bypassed by Z12.11) and the
  interface `family_primePow` (its four sites are restated).
- **Weakest links** [J]:
  - (i) "Compiled and base-general" is read off the TYPES of the compiled port: a declaration that neither opens
    `family_primePow` nor carries a one-prime hypothesis holds for every b satisfying its stated hypotheses. That
    is a sound inference about a compiled term. But the F₂ version itself is not compiled, and the census is a
    text search (§1).
  - (ii) Each restated row has one author and one referee.
  - (iii) Parts read by nobody are listed in §5.
  - (iv) G1: one declaration with a membership hypothesis in context runs `tauto`
    (`PairedLayout.Scale.locate`). Only a compile settles whether it uses the membership (§4).

## 1. The chain and the census [C, L]

- **Final theorem** [L, port log leg 17]: `every_large_base_primePow` ("∃ B, ∀ b ∈ primePowFamily, B ≤ b → ∃ n,
  Nice b n"). `primePowFamily` is "∃ P a, P prime, 1 ≤ a, b = P^a, b % 4 ≠ 3, b % 5 ≠ 1, 8 ≤ b". The port compiles
  (leg 17, all exits 0, standard axioms).
- **How membership is opened** [C, grep of the patch, `+` lines and context]. Only the interface lemmas destructure
  it: `family_primePow`, `family_two_le`, `family_mod_four`, `family_mod_five`; `pp_mem_primePow` and
  `powTwo_mem_pp` (swap targets); `family_not_three` and `family_not_five`, which have no user.
- `family_primePow` (b = P^s) is opened at exactly four places [C]: `clear_dyadic` (ClearDyadic),
  `Low.eventual_exterior` (LowComplete), `Core.band` (MiddleBand), `UpperLayout.upper_estimate` (UpperComplete). A
  file the port did not change cannot name it, because the name is new.
- For F₂, the other three interface facts hold [P]: 2 ≤ b; b even (so "even or ≡ 1 mod 4"); b mod 5 ≠ 1 ⇔ ℓ ≢ 3
  (mod 5) (2ℓ ≡ 1 mod 5 ⇔ ℓ ≡ 3). Also b % 4 = 2 ≠ 3 and 8 ≤ b for ℓ ≥ 5.
- **One-prime hypotheses in types** [C, `n10/sigs.py`]. It lists every port declaration (new side of the patch) whose
  signature has `.Prime`, b = p^…, `PScale` or a `pp_` lemma: 107 declarations.
  - 62 of them are in the audit closure (`n3/n3-direct.tsv`, all five roots).
  - 44 are new in the port (the pp_* replacement lemmas and `PScale`), so the table cannot place them. Each is
    called only from a chain below one of the four sites, or is unused (`family_not_*`).
  - Every one of the 107 lies below one of the four sites; a prime that is NOT tied to b counts as base-general.
  - Fixed-prime call sites (the referee's list, E1). The `Nat.prime_two` sites in the closure are
    `units_separate`, `affine_injective` (LowArithmetic) and `first_clean` (LowStart), whose hypotheses "q = 2^a,
    q³ ∣ b" DO concern b, and `pp_mode_block` (LowFourier). All four lie below `low_failures` (row 14) or
    `mode_energy` → `low_grid_mixing` (rows 15/25), so they are replaced or bypassed. The sites in
    AuxShear/AuxVertical and `fixedAI` are outside the closure.
- **Consumption sites in the audit closure** [L, read off N3's compiled table]: every declaration that consumes a
  2-power equation, `Even`/`Odd` or the family (not a pass-through). I matched all of them to N6's rows; none
  unmatched (§3). Two worth noting:
  - `smallAG` (AuxSlopes) consumes "W = 2^e" only to get W > 0, which is true for W = b^x [P], and passes the rest
    to `feeAG` → the `ScaleAC.box` chain (R19).
  - `choose_twoAC` and `faceAH` consume `Even` of a TERM, not of b: base-general.
- **Limits of the census.** It is a text search over the patch plus N3's compiled table of the audit tree. Uses
  hidden in sizes or `decide` were not searched (as in N6). The machine check is the Lean leg proposed above.

## 2. The two unexamined pieces

**`decouple_relative` (LowSieve) [L, port types and proof text; P for its hypotheses at b = 2ℓ].**
- Statement: |Σ_{n ∈ A_b} assignments − independent ν g g| ≤ expectedInjections/100, for 0 ≤ η ≤ 1/20, 512 ≤ b.
- Port proof: `decouple` (hypotheses 2 ≤ b and room, from `has_room (family_two_le hf)`), `guard_room` (sizes),
  `full_sieve` (512 ≤ b, `family_mod_five`, `family_mod_four`), `Exterior.mass_half` (sizes).
- None of N6's (c)/(d) rows. At b ∈ F₂ every hypothesis holds; `full_sieve` is row R8, admissible by N6.0
  (refereed). **Status: compiled, base-general.**

**`high_law` (LowComplete) [L, port types; P for its hypotheses].**
- Statement: `HighLaw g 1152 t`, for 2^s ≤ b, 120000 ≤ s, 3840 ≤ g, 2g ≤ rootLen b, 8g ≤ b, t = none ∨ Even b.
- Chain: `class_estimate` → `single_class` → `band_roots`, `same_lengths` (the family only via
  `legal_bands (family_two_le hf)`), `build_band` (LowBand, 2^s ≤ b), `head_band` (LowHeadInit). In the port every
  one of `large_base`, `bad_heads`, `head_initial`, `head_band`, `root_cap`, `ready`, `span_bounds` and
  `leading_transfer` takes "2^s ≤ B.b" in place of "B.b = 2^s" (patch hunk of LowHeadInit, read). None carries a
  one-prime hypothesis (not in `sigs.out`), and none opens `family_primePow`.
- The audit's consumptions in this chain (`band_index`, `ready`, `root_cap`, `span_bounds`, `one_drop`,
  `large_base`, `class_estimate`, `high_law`) are row R11 (sizes): the port turned them into size hypotheses.
- **Status: compiled, base-general.** At b ∈ F₂ with b ≥ 2^120000 it gives `HighLaw g 1152 t` with g the guard.
  It takes nothing from the sparse comparison, from the low transfer, or from any restated row. This discharges
  Z12.11's hypothesis.

**The exterior site as a whole** [L, port `exterior`, `independent_bound`, `exterior_bound`, `eventual_exterior`].
- The prime-power pair (P, k) from `family_primePow` goes only to two places:
  - `independent_bound` → `high_first` → `transfer` (R14, replaced by Theorem N8 of Z12.11);
  - `inventory_start` → `mean_start` → `low_failures` (R6, replaced by N6.3, used at depths 974–1152 by N8).
- `low_first`, `decouple_relative` and `high_law` are base-general. `block_mix` with `pp_block_divisors` (R12) and
  `inventory_low` (off the closure) are no longer reached.
- Thresholds: s = ⌊log₂ b⌋ ≥ 120000 and guard ≥ 3840 (`eventual_exterior`'s own); Z12.11 needs b ≥ 2^8192 and
  g ≥ 1152, both implied.
- **Status: restated on paper, closed** given Z12.11 and N6.3.

## 3. The table (every step that touches the family hypothesis)

Status: **C** compiled, base-general (types read; hypotheses true at b ∈ F₂); **S** restated on paper (entry,
checked by); **O** open; **F** false and off the path.

| # | Step (declarations) | Row | Status at b = 2ℓ | Evidence (one line) |
|---|---|---|---|---|
| 1 | interface `family_two_le`, `family_mod_four`, `family_mod_five` | R24 | C | facts true on F₂ [P, §1] |
| 2 | `legal_bands` | R7 | C | port type takes 2 ≤ b (patch, read) |
| 3 | `full_sieve`, `A_pos_pp`, `normalize`, admissibility | R8, R13 | C | hypotheses 512 ≤ b, mod 5, mod 4; N6.0 [P, refereed] |
| 4 | `dual_cover` | R9 | C | "∀ b ≥ N" (N6 referee, port) |
| 5 | `fractions`, `fraction_props`, `echo_off`, `restore`, `sample_l1`, `decode_inj` | R1, R2 | C | coprime-to-b spectrum, no family (N6 referee) |
| 6 | `rep_mem` | R4 | C | gcd(b, b−1) = 1; Even removed (N6 referee) |
| 7 | `alphabet_gap` | R5 | C | "Even b ∨ 9 ≤ b" (N6 referee, port log leg 9) |
| 8 | targets: `inventory_sum`, `hist_swap`, `inventory_weight`, `permutation_l1`, `mixing_exponential`, `coefficient_of_indicator` | R10, A12/A14 | C | t = none ∨ Even b; b even (port log) |
| 9 | sizes: `boundAL`, LowBand, LowHead, LowHeadInit | R11 | C | 2^s ≤ b only (patch hunks read) |
| 10 | `high_law` chain | — (new) | C | §2 |
| 11 | `decouple_relative`, `low_first` | — (new) | C | §2 |
| 12 | `sparse_of_bridge`, `two_bands`, `sparse_band` | — | C | consumer of `BridgeInput`; family via 2 ≤ b |
| 13 | `exponent_cutoff`, `guard_room`, `has_room` | R11 | C | Nat.log 2 b, sizes |
| 14 | `inventory_start`, `mean_start`, `low_failures`, pp_low chain | R6, R25 | S | N6.3 (Z12.9; referee re-derived + exhaustive small b) |
| 15 | `high_first` → `transfer` → `block_step` → `block_mix` (R12 `pp_block_divisors`) | R14, R12 | S | Theorem N8 (Z12.11; referee re-derived, exact tests); chain bypassed |
| 16 | `independent_bound`, `exterior`, `exterior_bound`, `eventual_exterior` | R23 site | S | (P, k) forwarded to 14, 15 only (§2, read here) |
| 17 | `dy_pow`, `ratio_powAG`, `denseAH` | R15b | S | not needed after 21, 22 (Z12.10, referee) |
| 18 | `separateAG`, `prime_splitAG`, `BaseAG.dy`, `section15AG` | R16, R20, R22 | S | N6.6, ℓ > 2^(701/29) (Z12.9/10, refereed) |
| 19 | `Retained.no_small`, `Window.retained`, `cell_*`, `Pick.*`, `plenty`, `Selection.pool`, `small_rate` | R17, R15a | S | N7.3, N7.4, C ≤ 7 (Z12.10, referee derived C); R15a [P] |
| 20 | `drop_shift` | R18 | S | subsumed by 21 (Z12.10) |
| 21 | `no_smallAC`, `BoxAC`, `ScaleAC.box`, `smallAG`, `feeAG`, `slope_testAC` … `polynomial_feeAC` | R19 | S | N7.1 with 3cJ < ℓ^(42g) carried into 3 consumers (Z12.10, referee) |
| 22 | `ratiosAH`, `possible_blockAH` | R21 | S | N7.2: bands are `bandAI` (Z12.10, referee) |
| 23 | `Core.band` → `estimate` → `selected` → `direct`, `baseAI`, `upper_estimate` | R23 sites | S | dy/PScale forwarded only to 17–22 (§3 note) |
| 24 | `clear_dyadic`, `reduced_mem`, `restore_coeff`, `bridge_at`, `bridge_input` | R3 | **O** | N6.2, N6.2′: no spectrum serves both consumers in the package's design; `BridgeInput` not shown false |
| 25 | `low_pair_bound`, `low_grid_mixing`; `family_primePow` | R14 lemmas, R23 | F, off path | false at b = 2ℓ (Z12.10); no user left after 15, 16, 23 |

Counts: C 13 (rows 1–13), S 10 (rows 14–23), O 1 (row 24), F off the path 1 group (row 25): 25 rows.

**Notes on the S rows [L, read here].**
- Row 19: `Pick.cell` builds P, Q, R as powers of b (`dy.pow`). `cell_actual` → `cell_mean` → `cell_energy` →
  `Blocks.dyadic_average` use their PScale hypotheses only to pass them on to `Window.retained`. That lemma uses
  them for three things: positivity; the divisibility P²R³⁸ ∣ Q from P²R³⁸ ≤ Q (true for powers of b, R15a [P]); and
  the field `Retained.dyadic`. Per N7's referee that field is consumed only by `Retained.no_small` (R17).
  This closes N7's referee item "`Window.retained` and `Blocks.dyadic_average`'s use of `Dyadic`" at the level [L].
- Rows 21/23: `baseAI` gives R = b^g, W = b^(L−43g), Q = b^q, U = b^(L−g−q). The `ScaleAC` on the path is built by
  `actual_scaleAC` with L = R^2002. So the caller's W and L are powers of b, which is what N7.1 assumes [L, gen39
  `baseAI`, `actual_scaleAC`, `DataAH` fields]. This closes the referee item "how `ScaleAC.box`'s caller would
  choose W" at [L].
- **Fields to change in the restatement** (recorded, not written):
  - `DataAH`: `dw` and `dl` (W, L powers of one prime) become powers of b, and `DataAH.prime` is dropped or
    re-purposed with them;
  - `BoxAC.powers` (W a power of one prime with A·p^r ∣ W) is removed by N7.1 (row 21; N7 lists it);
  - `BaseAG.dy` (R a power of one prime) becomes R = b^g;
  - `Retained.dyadic` becomes R = b^g with the ℓ^g exclusions of N7.3/N7.4;
  - the definitions `discarded` and `badD` (N7.4) change with them;
  - the port's `PPScale.prime` needs no change: it lives in the low chain, which row 14 replaces wholesale.

**Levels of N6's (a)/(b) rows** (brief item 3) [L, N6 and its referee §C–D]:
- Proved in N6 and re-derived by the referee: R6, R25 (N6.3); R12 (N6.5); R20 (N6.6); R8, R13, R24's mod-5
  fact (N6.0).
- Spot-checked in the port by the referee: R1, R2, R4, R5, R8, R9, R11, R26.
- Author's reading only: R7, R10, R15a, R24.
- Re-checked here:
  - R7: the port's `legal_bands` takes 2 ≤ b.
  - R10: `inventory_sum` takes t = none ∨ Even b.
  - R11 on the high side: the LowHeadInit hunk, all "2^s ≤ B.b".
  - R15a [P]: b^i ∣ b^j for i ≤ j.
  No one-prime use was found.
- **The (c) row R22.** Its paper argument (§15 beyond l. 1380) was neither written nor proved in N6: it is "Not
  checked" there. N7 classed it S at the Lean step only (the branch of `separateAG`, covered by N6.6), and N7's
  referee confirmed it at that level. Since the existence proof is the Lean proof, the Lean step is what the path
  needs [J]. The paper text stays read by nobody.

## 4. The conditional statement the record may make

**Statement (on paper; not compiled).** Let F₂ = {b = 2ℓ : ℓ an odd prime, ℓ ≢ 3 (mod 5)}. Assume
`BridgeInput p (density p)` over F₂ **for every p with C₀ = 100000001 and 0 < η ≤ 1/20** (what `bridge_input`
proves at prime powers); minimally, for every 0 < η ≤ η* for some η* > 0. Reason (the referee's E3): the proof's
η is η₀ from `mixing_exponential`, an existential, so "the p of the proof" is not a checkable hypothesis. `Mixing p`
holds for every η ≤ η₀, and `eventual_exterior` and `sparse_of_bridge` need only 0 < η ≤ 1/20, so the proof takes
η = min(η₀, η*). With ρ = density p the assumption reads: there is an N such that for every b ∈ F₂ with b ≥ N,
every m ∈ A_b and all masks f, g with `FewMasks` at density ρ,
  ‖Σ_{n ∈ band b (len b m²)} compareAt p b (len b m²) (len b m³) f g n‖ ≤ e^(−101b)·|A_b|,
where `compareAt` subtracts the product of the projections onto the port's `spectrum p b` (denominators coprime to
b). Then there is a B (at least 2^120000; not effective) such that every b ∈ F₂ with b ≥ B has a nice number.

**Given** (cited inputs, each at its own level):
- (i) The compiled port at leg 17 for every declaration of §3 marked C, read off its types [L]. The family is
  replaced by F₂ and the three interface facts are re-proved [P].
- (ii) Lemma N6.3 and Proposition N6.0 (Z12.9; proved, refereed once).
- (iii) Theorem N8 (Z12.11; proved, refereed once), with Proposition TV (proved, read twice).
- (iv) N7.1–N7.4 and N6.6 (Z12.10; proved, refereed once), with the hypotheses carried into their consumers as
  Z12.10 records. N6.6 needs ℓ > 2^(701/29), implied by b ≥ 2^120000.

**Qualifiers.**
- No restated consumer is compiled.
- The census that nothing else uses one prime is a text search plus N3's table of the audit tree.
- Hidden uses in sizes or `decide` were not searched by me. The referee searched them and found none.
- G1: `PairedLayout.Scale.locate` (PairedLayoutChoice) runs `tauto` after `split_ifs at *` with a membership
  hypothesis in context. `tauto` could in principle take that hypothesis apart; only a compile settles it. The
  referee judges the membership unused [J].
- Thresholds: b ≥ 2^120000 (exterior), the bridge's N, and the B of the proof's own ∃.
- **What prevents more:** the sparse comparison is open. Within the package's design (one spectrum serving `near`
  and the large sieve at position ℓ) it needs a new argument (N6.2, N6.2′); it is NOT shown false.

**Kill criterion:** not met by what was read. No step on the path is false without a restatement serving its
consumer, and no second open statement was found [J at the levels above].

## 5. What was not read, and judgement

- **Read by nobody (still):**
  - the paper §15 beyond l. 1380 (irrelevant to the Lean path [J]);
  - the bodies of `SceneAG.lower/.upper/.cross`: N7.2 proves the same `ratioAG` conclusion, so they are unchanged
    [J];
  - the bodies of `cell_*`, `moment`, `combine` beyond the hypotheses they pass on;
  - the proofs of TV and N6.3 beyond their verdicts;
  - TL.6.
- **Read here, not re-proved:** the port's types and proof lines for `high_law`, `decouple_relative`, `exterior`,
  `independent_bound`, `exterior_bound`, `eventual_exterior`, the LowHeadInit hunk, and the upper scale chain
  (`Pick.cell`, `plenty`, `cell_actual`, `Window.retained`, `Blocks.dyadic_average`); gen39 `baseAI`,
  `actual_scaleAC`, `DataAH`, `smallAG`.
- **Proved here [P]:** the interface facts on F₂; R15a; W > 0 for W = b^x in `smallAG`; the threshold implications.
- **Computed [C]:** `sigs.out` (107 declarations), `closure.out` (62 in all five closures of the audit tree, 1 in one closure only, 44 not in the table: new in the port); the
  grep census of `family_primePow` (four sites plus the declaration).
- **The referee's own census:** it did not recount my 107/62/44 (its patterns differ). By its own search and an
  upward trace of 50 declarations it reached the same conclusion: only the four `family_primePow` sites (E1 and G1
  aside).
- **Judgement [J]:** "base-general by type" for compiled declarations; R22 needs the Lean step only; the bridge is
  the hardest row.

## Slips

None known. One Python run on ivory (`sigs.py`, `timeout 20`, nice/ionice/ulimit, load 1.90 < 2.5, under a second)
and text searches. Nothing under /tmp; no Lean; no subagents; the public working copy not touched; the patch only
read; nothing sent.

## Corrections after the referee (`Z12/N10-REFEREE.md`; applied 00:06 UTC, date -u)

All six points accepted; none disputed. No new research.
- E1: §1, the fixed-prime sentence replaced by the referee's list (`units_separate`, `affine_injective`, `first_clean`,
  `pp_mode_block`, below rows 14/15). Same conclusion, for the right reason.
- E2: §3 "Fields to change": `BoxAC.powers` and `DataAH.prime` added; why `PPScale.prime` needs no change.
- E3: §0 and §4, the hypothesis now quantifies over every p with C₀ = 100000001, 0 < η ≤ 1/20 (minimally all
  η ≤ η*), with the reason that the proof's η₀ is existential.
- G1: `PairedLayout.Scale.locate` (`tauto` with a membership in context) added to the weakest links (§0) and the
  qualifiers (§4).
- §5 of the referee: the machine check under "Next step" now matches the referee's description; it is a proposal,
  nothing is started.
- §5 here: the referee did not recount 107/62/44; its own search and a 50-declaration trace reached the same conclusion.
