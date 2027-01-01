# S2L-C1: from the sparse comparison to existence at b = 2ℓ — the exact chain, what is missing, the plan

Report of `Z12/BRIEF-S2L-C1.md` (2027-01-01). Reading and design leg by the reader of S2L-R1. Two Python checks of a few
lines were run (nice 19, timeout 20). No Lean was run.

Labels: **[L]** read in the Lean text (the port's tree14 plus the cumulative family patch after leg R5-2, hunks read
in place); **[C]** compiled (leg named from `Z12/N13-LOG.md`); **[P]** proved on paper here; **[R]** read in a report
and agreed; **[J]** judgement. F₂ = {2ℓ : ℓ an odd prime, ℓ ≢ 3 mod 5, 2ℓ ≥ 8}; "the tree" = the family-parameter tree
at commit `984c6ba`. Draft Lean of every restated statement: the port folder's unsynced `s2l-c1-statements.md` (new
text, not compiled).

## Verdict

- **Neither K9 nor K10 fired.** No input at F₂ is open, and the consumer can use Theorem 20′ as proved. The consumer
  needs a restatement, which needs no new mathematics beyond one elementary counting lemma (§Q2). I found no mismatch of
  quantifiers, test class, normalisation, range of η or ρ, constant, or threshold (§Q1).
- **One input is weaker than the record says, and it is repaired on paper.** The compiled transfer predicate
  `TransferRate` cannot be supplied at b = 2ℓ [P, §Q3 row 15]. The exterior therefore needs Theorem N8 as an explicit
  hypothesis in place of it. No compiled exterior theorem covers F₂.
- **One input is stronger than the record says.** The low start at b = 2ℓ is compiled. `inventory_start_large` needs a
  single odd whole component q with b ≤ q^10, and q = ℓ qualifies. PUBLIC/OPEN item 3 still lists "transfer and low
  start" as stopping at b = 2ℓ; only the transfer does.
- **Answer to Q4, in one sentence.** The record could say, on paper and conditional on nothing open, that every
  sufficiently large b = 2ℓ (ℓ an odd prime, ℓ ≢ 3 mod 5) has a nice number, indeed at least 11/25 of the main term.
  It would rest on (a) Theorem 20′ (written, refereed as in §Q4); (b) Theorem N8 (Z12.11; refereed once; cites
  Proposition TV, read twice); (c) the consumer restatement of §Q2 (written here, not refereed, not in Lean); (d) the
  compiled family tree for everything else (a theorem in Lean, audited twice). It is a candidate. It is not a theorem of the record until (c) and the assembly are refereed.

## Q1. The interface

**Which declaration Theorem 20′ would discharge.**
- In the tree, the existence chain reads the sparse side only through `Corollaries.eventual_bounds_of_sites`
  [L, R5-2 patch]. That theorem feeds `sparse_of_bridge h0.le h1 (h.bridge p rfl h0 h1)` into
  `Circle.discrepancy_of_original hc h0.le h1 (density_pos h0) hs …`, with p = ⟨rate, η₀⟩.
- η₀ comes from `mixing_exponential Φ rate hc`, an existential, with 0 < η₀ ≤ 1/20 [L].
- The field `Sites.bridge` (`BridgeInput Φ p (density p)`) is false on F₂ (Z12.13) [R]. So Theorem 20′ discharges no
  compiled declaration as it stands.
- It discharges the restated field `common` of a new structure `SitesC` (§Q2). The field reads:
  - **CommonField(Φ):** ∀ p, p.C₀ = `rate` → 0 < p.η → p.η ≤ 1/20 → ∃ ρ c₁, 0 < ρ ≤ 1 ∧ (ρ/2)·log(2/ρ) + ρ < c₁
    ∧ ∃ N, ∀ b ∈ Φ, N ≤ b → ∀ f (every f i bounded by 1), ∀ χ with `Phased χ`, ∀ T with |T| ≤ ρb,
    (∀ i ∉ T, f i = χ) → ‖`functional p b` (`wordProduct f`)‖ ≤ e^(−c₁b).
- **Who chooses what.** p (hence η) is chosen by the proof, through the existential η₀. ρ and c₁ are chosen by the
  supplier, depending on p. N is chosen by the supplier, depending on (p, ρ, c₁). The test is chosen by the consumer
  after N. The threshold is uniform in the test.

**Theorem 20′ ⇒ CommonField(F₂)** [P, given Theorem 20′ and the identification of D, R]. Fix p with C₀ = `rate` =
100000001 and 0 < η ≤ 1/20.
1. *Constant and η.* C₀ ≥ 10⁸ and η ∈ (0, 1/20], so Theorem 20′ applies at this η. Every η the proof may pick is
   covered: this matters because η₀ is existential [L `mixing_exponential`; R Theorem 20′].
2. *Parameters.* Take κ = 1/8, so κ′ = 9/64 and ε = 1/64. Let r(ρ) := (0.6κη − ρ/2)·ln 2 and t(ρ) := (ρ/2)log(2/ρ) + ρ.
   As ρ → 0⁺, t(ρ) → 0 while r(ρ) → 0.075η·ln 2 > 0. So some ρ ∈ (0, min(2·10⁻⁶η, η/512, 1)] has t(ρ) < r(ρ). In fact
   ρ = min(2·10⁻⁶η, η/512) already works: t/r = 3.6·10⁻⁴ at η = 1/20 and 8.4·10⁻⁴ at η = 10⁻¹² [P; checked numerically].
   Put c₁ := (t(ρ) + r(ρ))/2, so t < c₁ < r < 1.
3. *Threshold.* Theorem 20′ gives b₀(C₀, η, κ, ρ). It is the point from which (b1)–(b12) hold, and each condition holds
   for good once it holds (referee A, [R]). b₀ does not depend on F, T or χ. For b ∈ F₂ with b ≥ b₀ and every
   F ∈ 𝒞*(ρ): |D(F)| ≤ 2^(|T|/2)·2^(−κG) + e^(−100b).
4. *Rate.* G = `Joint.guard p b` = ⌊3η·⌊(b+3)/5⌋⌋ ≥ 0.6η(b−1) − 1 [L `Joint.guard`, `rootLen`]. With |T| ≤ ρb the
   first term is ≤ 2^(κ(1+0.6η))·e^(−r·b). That is ≤ ½e^(−c₁b) once b ≥ ln(2^(1+κ(1+0.6η)))/(r − c₁). Also
   e^(−100b) ≤ ½e^(−c₁b) for b ≥ 1. Take N := max(b₀, that bound).
5. *Class.* A Lean test in the field has every f i bounded by 1 and f i = χ off T. `Phased χ` says
   χ(d) = ξ·exp(iβd) with |ξ| = 1 and β real, which is the theorem's ξ·e(β′d) with β′ = β/2π.
   - Such a test is in 𝒞(ρ) ⊂ 𝒞*(ρ). The masks on T are arbitrary and bounded by 1 on both sides.
   - Positions are Fin b, both words together: `sample b (word b 2 3 n)`, with len n² + len n³ = b on A_b [L `functional`].
6. *Functional and normalisation.* `functional p b f` = (Σ_(n∈A b) f(sample(word n)) −
   Σ_n Σ_(z∈strings) weight·f(sample(rewritten n z)))/|A b| [L, IntegralJoint].
   - A1 Part 1 identifies this with D(F), the 1/|A_b|-normalised actual-minus-P_Θ⊗P_Θ comparison, via the symmetry of
     Θ mod 1. This was checked by the A1 referee against the Lean definitions, and numerically by referee B to 1.6·10⁻¹⁶
     [R].
   - `functional` is not among the 18 definitions that leg A1 gave the family parameter [R log]. `guard` and `height`
     are unchanged [L].
7. *Sets.* The field's |T| ≤ ρb is the theorem's |T| ≤ ρb. The near branches use T ∪ S with |T ∪ S| ≤ ρb (§Q2). ∎

**Sceptical checks passed** [J unless marked]: quantifier order (η existential in the proof, so the field says ∀ p;
ρ, c₁, N after p); threshold uniform in the test; η range (0, 1/20] is the chain's [L `eventual_bounds_of_sites`];
C₀ = `rate` ≥ 10⁸ [L `GuardScales.rate`]; ρ ≤ 2·10⁻⁶η allowed, since the supplier picks ρ and only 0 < ρ is used
downstream [L `discrepancy_of_original`, `common_of_character`, `CommonEstimate`]; the entropy condition is met with a
margin of about 10³.

**Residual risks [J]:**
- D = `functional` rests on two readings, not on Lean. A Lean statement of Theorem 20′'s conclusion in the form of
  CommonField (§Q5) removes this: whoever formalises or audits then reads the hypothesis against the paper once.
- Theorem 20′'s "(b1)–(b12) hold for all large b" is exact arithmetic on a grid plus monotonicity beyond each root
  (A2 §2.4; referee A [V]).

## Q2. The restatement

The new declarations are (draft Lean in `s2l-c1-statements.md`). They go into new leaf modules only, and no existing
module changes:
- `Fam.Common`: `CommonComparison`, `sparseWeight`, `near_bound_budget`, `sparseWeight_le`, `common_of_split_budget`,
  `CommonEstimateAt`, `common_of_character_budget`, `discrepancy_of_original_budget`, `commonAt_of_sparse`;
- `Fam.TwoEll`: `SitesC`, `sitesC_of_sites`, the `*_of_sitesC` targets, `F2` and its targets.

| compiled declaration | restated form | proof |
|---|---|---|
| `Contour.SparseComparison` (per position, e^(−100b)) | `CommonComparison D Character ρ c₁`: one χ off T, e^(−c₁b) | definition |
| `Contour.near_bound` (→ e^(−98b)) | `near_bound_budget`: hypotheses `CommonComparison … ρ c₁`, `ManySmall … (ρ/2) A`; conclusion ‖D‖ ≤ W(b, ρ/2)·e^(−c₁b) + 3^b e^(−Ab), W(b, σ) := Σ_(|S| ≤ σb) 2^|S| | **mechanical**: body lines 354–395 of near_bound unchanged (W, G, heq, the three-case hterm, with hsparse applied to χ and T ∪ S); the final calc (lines 399–409) is replaced by the filter split of `normalized_bound` (lines 185–186) [L] |
| — | `sparseWeight_le`: W(b, σ) ≤ e^((σ log(1/σ) + 2σ)·b) for 0 < σ ≤ 1 | **new, elementary** [P]: for t = σ, each |S| ≤ σb has t^(\|S\|−σb) ≥ 1, so W ≤ t^(−σb)(1+2t)^b ≤ e^(σ log(1/σ)b + 2σb). The pattern of `subset_cost`, about 30 lines |
| `Contour.common_of_split` | `common_of_split_budget`: the near hypothesis is the budget bound at b, with c ≤ 1 | **mechanical**: same case split (lines 423–431) |
| `Circle.common_of_character` | `common_of_character_budget` (0 < ρ ≤ 1, t(ρ) < c₁, `CommonEstimateAt Φ p ρ c₁`, `FarEstimate Φ p`, `ManyEstimates Φ p`) → `CommonEstimate Φ p` | **new arithmetic, no new idea** [P], below |
| `Circle.discrepancy_of_original`, `…_of_character` | `discrepancy_of_original_budget` | **mechanical**: one-line bodies with the new lemma |
| `Corollaries.Sites`, `eventual_bounds_of_sites`, `many_nice_of_sites`, `every_large_base_of_sites` | `SitesC` (`common` for `bridge`) and three copies | **mechanical**: one line changes, `hs` → `discrepancy_of_original_budget …` |
| regression | `sitesC_of_sites`, via `commonAt_of_sparse` (a constant χ off T is `Phased` at each position; c₁ = 100 > t(density p)) | mechanical |

**`common_of_character_budget`, the new argument** [P]. Let δ := c₁ − t(ρ) > 0, with σ = ρ/2, so
t(ρ) = σ log(1/σ) + 2σ.
1. `ManyEstimates` at (ρ/2, c₁ + 2) gives t, d, M.
2. `FarEstimate` at ζ = 2·cutoff t d gives ρ′, c_far, F.
3. Set c := min(c_far, 1, δ/2), ρ₁ := min(ρ′, ρ/2) and N := the max of the sparse threshold, M, F and ⌈2 ln 2/δ⌉.
4. *Near case.* `near_decomposition` as compiled, then `near_bound_budget` and `sparseWeight_le`, give
   ‖D‖ ≤ e^(−δb) + 3^b e^(−(c₁+2)b) ≤ e^(−δb) + e^(−c₁b) ≤ 2e^(−δb) ≤ e^(−(δ/2)b) (using 3 < e² and b ≥ 2 ln 2/δ).
5. *Far case.* As compiled.
6. c ≤ 1, as `CommonEstimate` requires.
Estimated 60 lines.

**Where the entropy condition enters.** Only in step 4 above, as t(ρ) < c₁. In Lean it is stated as
(ρ/2)·log(2/ρ) + ρ < c₁, the tilt form. It is slightly stronger than H(ρ/2) + (ρ/2)·ln 2 < c₁ but needs no entropy
estimate in Lean, and Theorem 20′ meets it (§Q1 step 2).
- `near_bound_budget` stays exact.
- Nothing downstream reads c₁: every later use needs only 0 < c ≤ 1 [L, as in `Z12/S2L-R1-CONSUMER.md` Q2].

**The many-small side over F₂: compiled and general** [C A1, A2]. `ManyEstimates Φ p` (∀ λ, rate > 0) comes from
`many_of_actual` ← `ActualMany Φ` ← `actual_many_of (h.upper)`, and `upper` holds for every family by
`UpperLayout.upperSite_any` [C C3]. Likewise `FarEstimate Φ p` ← `far_of_actual` ← `Core.actual_far_of (h.band)`, with
`band` = `Core.bandSite_any` for every family [C C2]. Nothing here is on paper.

## Q3. The rest of the chain at F₂: the 25 rows of N10 §3, today

Status key: **CG** = compiled and general in the family parameter (hypotheses true on F₂); **CG-off** = compiled but
off the path; **P1** = on paper, refereed once; **NW** = not written; **F** = false and off the path.

| # | step (N10 §3) | 2026-12-27 | today | evidence |
|---|---|---|---|---|
| 1 | interface `family_two_le`, `_mod_four`, `_mod_five` | C | CG | one line each from the `BaseFamily` fields [C A1]. F₂'s three fields (2ℓ mod 4 = 2; mod 5 ≠ 1 ⇔ ℓ ≢ 3; 8 ≤ b) [P], not compiled |
| 2–11, 13 | `legal_bands`, `full_sieve` …, `dual_cover`, spectrum, `rep_mem`, `alphabet_gap`, targets, sizes, `high_law`, `decouple_relative`/`low_first`, cutoffs | C | CG | the A2 closure census: the closures of the `_of_sites` targets hold 55,449 and 55,443 constants and none assumes a prime power [C A2; audited twice, Z12.19] |
| 12 | `sparse_of_bridge`, `two_bands`, `sparse_band` | C | CG-off | the input `BridgeInput` is false on F₂ (Z12.13); the restated chain does not use them |
| 14 | low start (`inventory_start` …) | S (N6.3) | **CG** | `inventory_start_large` at q = ℓ (e = 1, 2ℓ ≤ ℓ^10, q ≠ 2), any depth T with 8(1000(2T+10)²+1) ≤ 2^(s/30), hence 974…1152 [L R5-2 patch, C B2]. N6.3 is no longer needed |
| 15 | transfer (`high_first` → `transfer` → `block_step` …) | S (N8) | **P1**, and its Lean predicate is NOT available | see below |
| 16 | exterior site (`independent_bound` … `eventual_exterior`) | S | **NW** (Lean), mechanical | `independent_bound_of` reads `TransferRate` only in its line h₁ [L]; an `_h1` copy takes N8's conclusion there (about 80 lines with `exterior_h1`, `exterior_bound_h1`, `exteriorSite_h1`) |
| 17–23 | middle band (Z12.10's N7.1–N7.4, N6.6) and the upper window | S (Z12.10) | **CG** | `Core.bandSite_any Φ`, `UpperLayout.upperSite_any Φ` for every family, no condition on b [C C2, C3; audited twice]. The paper restatements are superseded |
| 24 | bridge (`clear_dyadic` … `bridge_input`) | O | replaced | Theorem 20′ [paper, §Q4] + §Q2 (paper here; Lean NW) |
| 25 | `low_pair_bound`, `low_grid_mixing`; `family_primePow` | F, off path | F, off path | unchanged (Z12.10). `family_primePow` is read only by the prime-power sites [C A2] |

**Row 15, exactly** [P on the Lean statements of the R5-2 patch].
- `exterior_bound_of` consumes `TransferRate b N` (1000b ≤ N). That predicate asks for
  `ActiveCount (b^(k+1)) (b^k) S` with 111·20^(4(r+k+1))·N² ≤ S.
- The only supply for a composite b is `Fam.comp_active_count`, which needs S ≤ q^(⌊(v_q(b)·k − 1)/2⌋) for EVERY prime
  q | b. At q = 2 this gives S ≤ 2^((k−1)/2) < 20^(4(k+1)).
- So `transferRate_comp` and `transferRateAt_const` cannot serve F₂. This matches Z12.10's false `low_pair_bound` and
  `low_grid_mixing`.
- Theorem N8 replaces the whole step: it gives h₁ directly, 10⁻¹⁰·|A_b| against the 2|A_b|/1000 the compiled proof
  needs [R N8 §0; L `independent_bound_of`]. Its inputs at b = 2ℓ ≥ 2^8192 are:
  - `HighLaw g 1152 t` (compiled, row 10);
  - the start at depths 974–1152 (compiled, row 14);
  - Proposition TV (read twice).
- In Lean N8 becomes the explicit hypothesis `LowTransferBound Φ` (draft in the statements file).

**Counts, today.** CG on the path 20 (rows 1–11, 13, 14, 17–23); CG off the path 1 (row 12); P1 1 (row 15, N8);
replaced by paper plus a restatement 1 (row 24); NW the Lean wiring of row 16 (mechanical); F off the path 1 (row 25).
**Open: 0.** (2026-12-27: 13 C, 10 S, 1 O, 1 F.)

**What the compile of the tree changed.** N10's weakest links:
- (i) "Base-general by type, census by text search" is now machine-checked: a dependency closure over 55k constants
  found 0 flagged, in two independent audits [C A2; R Z12.19].
- (iv) G1 is closed: `PairedLayout.Scale.locate` compiles with an opaque membership [C A1].
- (ii) The once-refereed restated rows 14 and 17–23 are now compiled, by proofs that no person has read but that the
  kernel checked.
- At F₂ only two paper inputs remain: N8 and Theorem 20′.

## Q4. The statement, and what a sceptic must check

**Statement (on paper; not compiled; a candidate).** Every sufficiently large b = 2ℓ, with ℓ an odd prime and
ℓ ≢ 3 mod 5, has a nice number, and #nice(b) ≥ (11/25)·mainTerm(b). B is ineffective and at least 2^120000; Theorem
20′'s own threshold is about e^(9·10¹⁵) at η = 1/20.

Hypotheses and their status:

| input | status | size | readings |
|---|---|---|---|
| Theorem 20′ | on paper | A1 406 lines, A2 351 | A1's Theorem 3 and Cor. 3A: one full referee, plus referee B at the interfaces; A2: two referees; repairs to both reports being applied (statement unchanged) |
| Theorem A of `DAN12/C10U/PROOF.md` (d = 2, 3) | on paper | 1,071 lines (the file) | four readings of the file; referee B re-read its §1 with the constants |
| Theorem N8 (Z12.11) | on paper | 243 lines | one referee (`Z12/N8-REFEREE.md`, every lemma re-derived) |
| Proposition TV | on paper | `W3/TL-2Q-PE-REFEREE.md` §3; second reading 264 lines | read twice |
| consumer restatement (§Q2) and Theorem 20′ ⇒ CommonField (§Q1) | on paper here + `Z12/S2L-R1-CONSUMER.md` | about 60 lines of argument | **not refereed** |
| exterior wiring with N8 in place of `TransferRate` | mechanical, §Q3 row 16 | about 80 Lean lines | NW |
| everything else | compiled, family tree `984c6ba` | 522 modules | two audits (Z12.19/20); proofs read by nobody |

**What a sceptic must check:** D = `functional` (§Q1 step 6); Lemma W and the balance (b11) in A2; Case B of A1
(Theorem 3; one full referee); N8's weighted step with TV; §Q2 step 4; that the compiled general path reads the sparse
side only through `discrepancy_of_original` (§Q1) [L].

**Is anything OPEN?** No. Everything on the path is written. What is missing is refereeing, not mathematics: §Q2 has
not been refereed, N8 has only one referee, and A1's Case B has only one full referee. Formalisation of the two paper
theorems is also missing.

## Q5. The plan

**(i) A written, refereed proof.** Four legs, about 3 hours of agent time. No person or machine is needed beyond the
coordinator's go.
1. **Author leg (30–40 min):** `Z12/S2L-E1-EXISTENCE.md`, at most 250 lines, fresh text. It contains:
   - the statement;
   - §Q1's implication;
   - §Q2's restated lemmas with proofs (`sparseWeight_le`, `common_of_character_budget`);
   - the exterior through N8;
   - the compiled remainder by declaration and commit.
   It must wait until the pending A1/A2 repairs are in.
2. **Referee of (1), fresh (30–40 min).** Kill criterion: a mismatch at the interface, or a false step in
   `common_of_character_budget`.
3. **Second referee of N8 (40–60 min).** It takes TV as cited (read twice) and re-derives §4 of N8.
4. **Second full referee of A1 Theorem 3 and Corollary 3A (60 min).** The brief allows skipping this; I recommend it
   [J], because Case B is the heart of Theorem 20′.

**(ii) A Lean theorem with explicit named hypotheses.** The target is:

    every_large_base_F2 (hC : CommonField F2) (hL : Low.LowTransferBound F2) : ∃ B, ∀ b ∈ F2, B ≤ b → ∃ n, Nice b n

The count form `many_nice_F2` goes alongside it.
- The two hypotheses are Props stated in the tree's own vocabulary (statements file §3–§4). They stay on paper:
  Theorem 20′ ⇒ hC (§Q1), and N8 ⇒ hL.
- `band`, `upper`, the start and everything else are compiled.

Files:
- new `Fam/Common.lean` (about 200–250 lines);
- new `Fam/TwoEll.lean` (about 250–350 lines);
- two lines of `order.txt`.
No existing module changes, so only the two leaves compile, about 40 s each (leg R5's pattern).

| leg | content | lines | time [J, from the measured 300–900 lines in 10–40 min] |
|---|---|---|---|
| L1 | `Fam.Common` (§Q2 table, first six rows) | 200–250 | 20–40 min |
| L2 | `Fam.TwoEll`: `LowTransferBound`, the `_h1` exterior copies, `exteriorSite_h1` (start from `inventory_start_large` at q = ℓ), `SitesC` and targets, regression `sitesC_of_sites`, `F2` with its three fields, the two F₂ targets; check files (axioms; `#print` of the two hypotheses; closure census of `every_large_base_F2`: no `family_primePow`) | 250–350 | 30–40 min |
| L3 | audit by an agent that took no part: a full build from empty (about 3,400 s measured), axioms, statements against this report, census | — | 1.5–2 h |

- Order: L1, then L2, then L3. Legs (i) and (ii) can run side by side; L3 should follow the referee of (i)2, so that
  the hypotheses it audits are the refereed ones.
- Dependencies:
  - the compile machine: woken by its script; shared lock with other lines; no Lean on this machine;
  - the coordinator's go for each leg;
  - no person is needed to run anything;
  - publication and the record's wording are the coordinator's and the maintainer's decisions.
- Formalising Theorem 20′ itself, or N8, is a separate and much larger effort and is not planned here.

## What was not read

- **Lean:** the bodies of `mixing_exponential`, `many_of_actual`, `actual_far_of`, `bandSite_any`, `upperSite_any`,
  `inventory_start_large` (statements and compile status from the patch hunks and `Z12/N13-LOG.md`); of the family
  patch, only the hunks named above.
- **Reports:** `Z12/N13-B0-READING.md`; N6, N7, N11 (rows superseded or off the path); the proofs of A1 Parts 2–3 and
  of A2 Part 1 (statements only); the referees beyond their verdicts; N8 beyond §0–§1; TV and C10U beyond their
  recorded status; of EXPERIMENTS Z12.9–Z12.20 only the headings and the Z12.19 entry. PUBLIC/OPEN item 3 was read.
