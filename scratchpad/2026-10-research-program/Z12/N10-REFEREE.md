Verdicts: (1) census CONFIRMED AFTER THE REPAIR GIVEN; (2) `high_law`/`decouple_relative` CONFIRMED; (3) table CONFIRMED AFTER THE REPAIR GIVEN; (4) conditional statement CONFIRMED AFTER THE REPAIR GIVEN. No missed use of the one-prime hypothesis found; three errors of statement (E1–E3), one unclosed gap (G1).

# N10 referee: the assembly at b = 2ℓ

Labels: [P] proved here, [C] computed here (program, range), [L] read, not re-proved, [J] judgement. Working files
`Z12/n10-ref/` (own programs; outputs list declaration names and file:line only). No source text of the outside package
or of the port is reproduced here. One referee, alone, no part in N6–N10.

## State and next step

- 23:53 UTC (date -u): brief, rules, N10 report read; working folder `Z12/n10-ref/` created.
- 23:54 UTC (date -u): port rebuilt IN MEMORY only (`port.py`: archive + gen39 + corollaries, leg-17 patch applied
  hunk by hunk with context checks, 498 files, 115 changed; nothing of it written to disk). A(i)/(ii) by `fam.py`.
- 23:55–00:02 UTC (date -u): closure and one-prime search (`closure2.py`), user tracing (`users.py`, `declat.py`),
  old-declaration check (`oldout.py`), tactic check (`famtac.py`); B, C, D read in the rebuilt port text.
- 00:03 UTC (date -u): report written. **Nothing of mine runs anywhere** (`ps` read 00:03); every run was one Python
  process on ivory under nice 19 / ionice -c3 / ulimit 1.5 GB / `timeout 20`, load ≤ 0.21 before each; M4 and eventeo
  not used. Patch read only; public working copy not touched.
- **Next step (for the director):** record N10 with the three corrections below. The machine check that would turn
  the census into a theorem is described in §5; it is the only way to close G1.

## 1. Errors and gaps (reported first)

- **E1 (claim 1, §1 of N10: the fixed-prime sentence is wrong; conclusion unaffected) [C, L].** N10 says the
  `Nat.prime_two` call sites are "`drop_shift Nat.prime_two` in AuxShear/AuxVertical, `fixedAI … Nat.prime_two`" and
  that they "concern scales inside the middle chain (R18/R19), not b". In the rebuilt port those named sites are
  OUTSIDE the dependency closure of `every_large_base_primePow`: AuxShear (`looseZ`, `forceZ`, `separateZ`,
  `low_shiftsZ`) has no declaration in N3's closure and no closure user; AuxVertical's `loss_dichotomy`,
  `loose_energy`, `tight_div`, `pair_spacing` and AuxSelection's `uniformAI`/`fixedAI` have no closure user. The
  `Nat.prime_two` sites that ARE in the closure are `units_separate`, `affine_injective` (LowArithmetic) and
  `first_clean` (LowStart), whose hypotheses are "q = 2^a and q³ ∣ b" (a power of 2 dividing b: they DO concern b),
  and `pp_mode_block` (LowFourier, which excludes p = 2). All four lie below `low_failures` (row 14) or `mode_energy`
  → `low_grid_mixing` (rows 15/25), i.e. below the exterior site, so they are replaced or bypassed as N10 says.
  Repair: replace the sentence by this list.
- **E2 (claim 3, §3 "Fields to change": incomplete) [C, L].** The structures in the closure that carry a one-prime
  field are `DataAH` (fields `prime`, `dw`, `dl`), `BaseAG` (`dy`), `Retained` (`dyadic`), `BoxAC` (`powers`: W a power
  of one prime with A·p^r ∣ W) and the port's `PPScale` (`prime`). N10 lists `dw`, `dl`, `BaseAG.dy`,
  `Retained.dyadic`, `discarded`, `badD`. Missing: **`BoxAC.powers`** (row 21; N7 itself lists it among the hypotheses
  it removes, N7-CONSUMERS l. 129) and **`DataAH.prime`** (dropped or re-purposed with `dw`, `dl`). `PPScale.prime` is
  in the low chain replaced wholesale by row 14, so it needs no change.
- **E3 (claim 4, §4: quantifier of the hypothesis) [L, P].** N10 says "let p be the parameters of the existence proof
  (C₀ = 100000001, 0 < η ≤ 1/20) … assume `BridgeInput p ρ`". In the port the proof's η is η₀ from
  `mixing_exponential rate` (an existential, not explicit), and `Mixing p` holds for every η ≤ η₀. So "the p of the
  proof" is not a checkable hypothesis. Repair: assume `BridgeInput p (density p)` over F₂ **for every p with
  C₀ = 100000001 and 0 < η ≤ 1/20** (what `bridge_input` proves at prime powers), or, minimally, for every
  0 < η ≤ η* for some η* > 0; the proof then takes η = min(η₀, η*) [P: `mixing_exponential` is monotone in η by its
  statement; `eventual_exterior`, `sparse_of_bridge` need only 0 < η ≤ 1/20].
- **G1 (gap in claim 1, not closable by text) [C, J].** Membership is destructured by name only in the interface
  lemmas (§2), but one declaration with a membership hypothesis in context runs `tauto` after `split_ifs at *`:
  `PairedLayout.Scale.locate` (PairedLayoutChoice). `tauto` can in principle take hypotheses apart. Its goal there
  (a strip-membership fact) follows from the other hypothesis it is given, so I judge the membership unused [J], but
  only a compile with the family replaced settles it. `decide` and `omega` in family-carrying declarations
  (`famtac.out`, 11 declarations) cannot read a set-membership hypothesis [J, Lean semantics].

## 2. Claim 1: the census (my own search) [C unless marked]

Programs: `port.py` (in-memory port), `fam.py` → `fam.out`, `famtac.py` → `famtac.out`, `closure2.py` →
`closure2.out`/`closure2-names.out`, `oldout.py` → `oldout.out`, `users.py`, `declat.py`, `grep.py` (screen only).
Range: all 498 `.lean` files of the rebuilt port; closure = N3's compiled closure (`n3-direct.tsv`, column elb) matched
by file and name, plus port-new declarations textually reachable from `every_large_base_primePow` (4124 declarations,
125 new; an over-approximation by last-name matching).

- **(i) Membership taken apart.** Every textual use of a membership hypothesis (named in a binder, or bound by
  `fun`/`intro` under "∀ b ∈ family") in every declaration that mentions `primePowFamily`/`ppFamily` was listed
  (`fam.out`, 200 uses). A direct `obtain` on a membership occurs ONLY in: `family_two_le`, `family_mod_four`,
  `family_mod_five`, `family_primePow`, `pp_mem_primePow`, `family_not_three`, `family_not_five` (and, on
  `powTwoFamily`, in `powTwo_mem_pp` and `uniform_of_projection`, both off the primePow path). Every other use passes
  the hypothesis to one of these or to a declaration that itself takes the membership (pass-through). No projection,
  `unfold`, `simp`, `rw` or `match` on the family; the family name occurs in no `simp`/`unfold` set. Remaining
  qualifier: G1. N10's list of interface lemmas is exact.
- **(ii) `family_primePow` users:** exactly four, as N10 says: `clear_dyadic`, `Low.eventual_exterior`,
  `Core.band` (MiddleBand), `UpperLayout.upper_estimate`.
- **(iii) One-prime declarations and their users.** The one-prime search over the closure (patterns: `.Prime`,
  "b = x^y", "= 2^", `Even`/`Odd` of b, `prime_two`, `IsPrimePow`/factorisation/divisors, `Nat.log 2 b`,
  `PScale`/`Dyadic`, prime-power divisibility lemmas) gives 79 declarations with a prime hypothesis. I traced upward
  (exact-name users, collisions resolved by reading) a sample of 50 across 14 files:
  - low: `actual_mixing`, `weighted_mixing`, `uniform_energy`, `mode_energy`, `reduced_low_mixing`,
    `low_grid_mixing`, `low_pair_bound`, `dyadic_transfer_bound`, `pp_active_count`, `pp_mode_block`,
    `pp_primitive_modes`, `three_mode_block`, `pp_divisors`, `pp_block_divisors`, `weighted_line`, `block_mix`,
    `block_step`, `adjacent`, `transfer` → `high_first`; `units_separate`, `affine_injective`, `first_clean`,
    `regular_cost`, `pp_low`, `pp_bound`, `dyadic_three`, `pp_split` → `low_failures` → `mean_start` →
    `inventory_start`; both → `independent_bound` → `exterior` → `eventual_exterior` (site);
  - middle: `BaseAG`, `feeAG`, `smallAG`, `totalAG`, `section15AG`, `prime_splitAG`, `separation_averageAG`,
    `BoxAC`, `no_smallAC`, `slope_seriesAC`, `DataAH`, `ratiosAH`, `possible_blockAH`, `integratedAH`, `drop_shift`
    → `rowsAH`/`weight_bridgeAH` → `denseAH` → `direct` (MiddleDirect) → `selected` → `estimate` → `canonical` →
    `Core.band` (site); `baseAI` → `selected`;
  - upper: `Window.retained`, `Blocks.dyadic_average`, `cell_energy`, `cell_mean`, `cell_actual`, `Pick.cell`,
    `Pick.plenty`, `Retained.no_small` (also user of `dyadic_three`) → `plenty` → `upper_estimate` (site).
  None escapes. Every apparent second user was a name collision, read and dismissed: `Safe.direct`/`Regular.direct`
  (not MiddleDirect's `direct`), `Pick.selected`/`ManyMoment.selected`, ManyHeight's `pack`, PermGroups' `transfer`,
  `Circle.exterior_bound`. `population`, `bandBlock_le`, `block_size` (LowBand, "B.b = 2^s") have no user in the
  port (port log leg 16 says the same). `oldout.out`: no declaration outside N3's closure with one-prime evidence is
  newly named by a closure declaration (5 candidates, all collisions or off the primePow root).
- **(iv) Fixed-prime call sites:** see E1. The conclusion "none concerns b on the path after the restatements"
  holds, for a different reason than N10 gives.
- **(v) Hidden one-prime hypotheses.** No closure declaration takes `b % 4 = 0`, `4 ∣ b`, `b % 4 = 2`, `b % 8`
  (`mod4*.out`: only the family definitions, `digit_class_of`, `full_sieve`, `family_mod_four`). `Nat.log 2 b` occurs
  only as a size (`exponent_cutoff`, `eventual_exterior`: 2^(log₂ b) ≤ b; `bridge_input`: b ≤ 2^s ≤ 2b), never as an
  exact logarithm. `IsPrimePow`, `factorization`, `minFac`: none in the closure. Divisor counts (`divisorsOf`,
  `gcd_sum`, `band_energy`, `cap_rate`, `rate_step`, …) all lie in the LowFourier chain below `block_mix`/`low_pair_bound`
  (rows 15/25). `Even b` occurs only as "t = none ∨ Even b", "Even b ∨ b % 4 = 1", "Even b ∨ 9 ≤ b" — true at b = 2ℓ
  and never combined with a 2-power. `Dyadic` (PScale 2) has no user in the closure beyond its own lemmas. Squares
  b = s² (Sieve) serve `big_square_base`/`growth`, off the existence path.
- **Thus [C, with G1]:** b = P^s reaches a proof on the path only through the four `family_primePow` sites; the
  other one-prime hypotheses are produced from those four. I did not recount N10's 107/62/44 (different patterns).

## 3. Claim 2: `high_law` and `decouple_relative` [L in the rebuilt port; C for the user lists]

- **`high_law`** (LowComplete): "HighLaw g 1152 t from b ∈ family, 2^s ≤ b, 120000 ≤ s, 3840 ≤ g, 2g ≤ rootLen b,
  8g ≤ b, t = none ∨ Even b". Chain: `large_base`, `inventory_sum`, `inventory_bound`, `D_mono`, `changed_card`,
  `unchanged`, `class_estimate` → `build_band` (LowBand), `single_class` → `band_roots` → `same_lengths`, `head_band`
  (LowHeadInit), `band_lengths`. The membership goes only to `class_estimate` → `single_class` → `band_roots` →
  `same_lengths`, where it is used only as `legal_bands (family_two_le …)` (both occurrences) [C, `fam.out`]. The
  size lemmas take "2^s ≤ b" (or "2^s ≤ B.b"); `absorb_head_size`, `root_cap` derive only b ≥ 2^18-type bounds. Their
  conclusions are statements about b itself, compiled (AUDIT-N5B: tree compiles, standard axioms, second kernel)
  [L], hence true for every b meeting the stated hypotheses [J, sound for compiled terms]. With s = ⌊log₂ b⌋ it
  applies at b ∈ F₂, b ≥ 2^120000.
- **Match with Theorem N8 and with the consumers [L].** `eventual_exterior` → `exterior_bound` calls `high_law` with
  g = `guard p b` (3840 ≤ guard from the cutoff) and passes it to `exterior`, whose hypothesis is
  `HighLaw (guard p b) 1152 t`; `independent_bound` uses it at the inventory ν (`hh`) and gives it to `low_first` at
  T = 1152. Theorem N8 assumes `HighLaw g 1152 t` for the inventory of t, 1152 ≤ g, 8g ≤ b, and applies it to
  ν − low_x (≤ ν, size b − 2j ≥ b − 2·1152): exactly the definition's quantifier (μ ≤ inventory, b ≤ size μ + 2·1152).
  Same g, same depth, same inventories. `low_first` uses nothing else: 0 < b, t = none ∨ Even b (for `inventory_sum`),
  the HighLaw hypothesis.
- **`decouple_relative`** (LowSieve): uses `decouple` (2 ≤ b, `has_room (family_two_le …)`), `guard_room` (512 ≤ b),
  `full_sieve` (512 ≤ b, `family_mod_five`, `family_mod_four`), `Exterior.mass_half` (sizes). `full_sieve`'s port type
  is "512 ≤ b, b % 5 ≠ 1, Even b ∨ b % 4 = 1": at b = 2ℓ (ℓ ≢ 3 mod 5) all hold [P]. Nothing else.
- **The exterior site [L].** In `eventual_exterior` the pair (P, k) goes only to `exterior_bound` → `exterior` →
  `independent_bound`, and there only to `inventory_start` (→ `mean_start` → `low_failures`, row 14) and `high_first`
  (→ `transfer`, row 15). `exterior` passes it nowhere else; `decouple_relative`, `low_first`, `high_law` do not take
  it. N10's §2 is right.

## 4. Claims 3 and 4: forwarding and the conditional statement

- **Row 16 [L]:** as §3 above. Complete.
- **Row 23 [L, C users]:** `Core.band` gives the prime-power fact to `canonical` → `estimate` → `selected`; `selected`
  builds from it "b^(L−43g) a power of a prime" for `direct` (→ `denseAH`, rows 17/21) and passes it to `baseAI`
  (→ `BaseAG.dy`, row 18). `canonical`, `estimate`, `selected`, `direct` have no other user in the closure (all other
  matches are collisions). `upper_estimate` gives (p₀, PScale p₀ b) only to `plenty` (row 19). Complete.
- **Row 19 [L, C]:** `Retained.dyadic` is read at exactly one place, `Retained.no_small` (UpperSlopeDelta), which is
  used by `Retained.mode` → `Retained.arc_bound` → `retained_arc`; `Window.retained` uses its PScale hypotheses for
  positivity, the divisibility P²R³⁸ ∣ Q (via `PScale.dvd`) and the field `dyadic`, as N10 says. Complete.
- **Fields to change:** E2.
- **D: the bridge [C users, L].** `sparse_comparison` = `sparse_of_bridge` ∘ `bridge_input`. `bridge_at` has one
  user (`bridge_input`); `clear_dyadic` → `small_near` → `restore_coeff` → `pack` (TierMass) → `make_rows` → `bridge_at`;
  `reduced_mem` → `clear_dyadic`; `apply_rows`, `response_saves`, `masked_average`, `mask_sizes`, WeylMasked's
  `normalization`: users only inside this chain. So the path meets the sparse bridge only through `BridgeInput`.
  Consumers: `sparse_of_bridge` uses the family as `family_two_le` and passes it to the `BridgeInput` hypothesis and
  to `Circle.two_bands` (family only via `family_two_le`); `sparse_band` takes no family. The `BridgeInput` text
  (∃ N, ∀ b ∈ family, N ≤ b, ∀ m ∈ A_b, ∀ masks with `FewMasks` at density ρ for lengths len b m², len b m³, the norm
  of the sum over `Circle.band b (len b m²)` of `compareAt` ≤ exp(−101b)·|A_b|, `compareAt` subtracting the product of
  `projectedAL (spectrum p b) …` at guard p b) matches N10 §4 word for word except for E3.
- **Thresholds [P from the stated numbers].** b ∈ F₂: b % 4 = 2 ≠ 3 and "Even b" holds; 2ℓ ≡ 1 (mod 5) ⇔ ℓ ≡ 3
  (mod 5); 8 ≤ b, 512 ≤ b for ℓ ≥ 257; b ≥ 2^120000 implies b ≥ 2^8192 (N8) and ℓ ≥ 2^119999 > 2^(701/29) (N6.6).
  `eventual_exterior`'s threshold is max(2^120000, 5K), so B ≥ 2^120000; `rate` = 100000001 in the port [L].
- **Cited inputs and levels [L, EXPERIMENTS Z12.9–Z12.11]:** N6.0, N6.3 (Z12.9, refereed once); N6.6, N7.1–N7.4
  (Z12.10, refereed once, repaired); Theorem N8 (Z12.11, refereed once, repaired) given Proposition TV (read twice) and
  N6.3. N10's levels agree with the record.

## 5. What the record may say, and the machine check

- **May say** [J]: "At b = 2ℓ (ℓ an odd prime, ℓ ≢ 3 mod 5), reading the port's text, the hypothesis that b is a power
  of one prime enters the Lean existence proof only at the four `family_primePow` sites; three of them are served on
  paper by refereed restatements (Z12.9–Z12.11), the fourth is the sparse comparison. Conditional statement (on paper,
  not compiled): IF `BridgeInput p (density p)` holds over F₂ for every p with C₀ = 100000001 and 0 < η ≤ 1/20 (or for
  all small η), THEN every sufficiently large b ∈ F₂ (B ≥ 2^120000, ineffective) has a nice number, given N6.0, N6.3,
  N6.6, N7.1–N7.4, N8 and TV at their recorded levels." Qualifiers: census by text search and N3's compiled table, two
  independent readings (author, this referee) but no compile; G1; no restated consumer compiled; nothing about
  existence at b = 2ℓ is proved.
- **Machine check that turns the census into a theorem:** in a copy of the port, (a) define F₂ as a set and re-prove
  `family_two_le`, `family_mod_four`, `family_mod_five` for it; (b) replace `primePowFamily` by F₂ in every statement;
  (c) delete `family_primePow` and turn its four consumers into explicit hypotheses of the final theorem, each stated
  as exactly what its caller uses: `BridgeInput` over F₂ (replacing `bridge_input`), the conclusion of
  `eventual_exterior` over F₂, the conclusion of `Core.band` (or of `canonical`) for b ∈ F₂, and `Many.Top
  (Many.upper radius)` over F₂; (d) compile the tree with no other change, check axioms. If it compiles, "only the
  four sites use one prime" is a theorem (this also closes G1 and E1's list). Turning the three paper restatements
  into Lean is a separate, larger step.

## 6. What I did not check

- Not recounted: N10's 107/62/44 counts. Not read: the bodies of `head_band`, `build_band`, `single_class` beyond
  their hypotheses and the membership uses; N6.3, N7.*, N8, TV beyond their recorded statements; the paper §15.
- The textual closure is an over-approximation built on N3's compiled table of the audit tree plus name matching;
  a declaration reachable only through a name my matching missed would escape it (none expected: the port's new
  declarations were all included by name). `closure2-cut*.out` (an attempt to cut the graph at the four sites) is
  uninformative because of name collisions and was not used; `up.py` likewise.

## Slips

None known. All runs as stated in "State"; nothing under /tmp or /dev/shm (the port was rebuilt in memory, never
written); no Lean, no subagents, no outside model; patch and public working copy only read; nothing sent.
