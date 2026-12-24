# N4: the exterior estimate at every accuracy (the rate 1 − o(1) behind conjecture 1's predicted constant)

Report of assignment N4 of `Z12/BRIEF-N.md`. Working files: `Z12/n4/`. Written by one agent of this program, alone.
Labels: **[P]** proved here, **[C]** computed, **[J]** judgement, **[L]** a lead from elsewhere (here: a statement of
the outside Lean package `Niceness-1-Lean-494`, read by me as text, not compiled by me; until `Z12/AUDIT-LEAN.md` has a
verdict every statement about the package is [L]). "[P, given I1–I16]" means: a complete written derivation from the
package statements listed in §3.1, which are [L]. Unrefereed.

## State and next step

- **The Lean build of Theorem N4 has its own state block in §8** (second part of the assignment; read that first).
  Where §§0–7 say "not compiled by me", that describes the first part: since then my own modules were compiled
  against the auditor's build of the package (§8.1).
- 2026-12-24 05:24 UTC (`date -u`): **the report is complete in a first version** (§§0–7) and handed back. Unrefereed.
- Result: the reduction is verified from the Lean statements (§1); Theorem N4 (§3) proves `ExteriorEstimate p` for
  every 0 < p.η ≤ 1/20 from sixteen package statements (I1–I16, all [L]: the audit's verdict is pending) at FIXED
  depths, with relative error ≤ 2.1·10^11·b^(−1/9); the depths need not grow (§3.10).
- Computed: one run of `n4/consts.py` on ivory (arithmetic of the constants, milliseconds; output `n4/consts.out`).
  I started no background process on any machine and recorded no PID; the M4 and eventeo were not used; the process
  list of ivory read at the end shows nothing started by this assignment.
- Next step, if resumed: (1) a referee for §3, Lemma R with I14 first (§7); (2) compare §1 and I1–I16 with the
  verdict of `Z12/AUDIT-LEAN.md` and with `Z12/READING-MATH.md`; (3) the Lean modules of §6.

## 0. Result in short

1. **The reduction holds as `Z12/CONSEQUENCES.md` N4 says [L, read in the Lean statements; §1].** For
   p = ⟨rate, η₀⟩ (rate = 100000001, η₀ the constant produced by `mixing_exponential rate`), the package proves
   `Discrepancy p` and `Mixing p`; `Bands.from_three_estimates` then needs exactly `Assembly.ExteriorEstimate p`, and
   nothing else, to give conjecture 1 and the limit 4 of the normalized ratio; the same three inputs give
   `Consequences.UniformCount` through `uniform_of_projection` and `main_of_parts`.
2. **Theorem N4 [P, given I1–I16 of §3.1].** Let 0 < η ≤ 1/20, g = ⌊3ηL⌋, L = ⌊(b+3)/5⌋. For every b = 2^s in the
   family with s ≥ 120000 and g ≥ 3840, and for every target t (the pandigital inventory and each of the m(m−1)
   one-swap inventories):

       | Σ_(n∈A_b) Z_t(n) − |A_b|·(b)_(4g)/b^(4g) |  ≤  ε(b)·|A_b|·(b)_(4g)/b^(4g),   ε(b) ≤ 2.1·10^11·b^(−1/9),

   and 4g ≤ b. Hence `ExteriorEstimate p` for every p with 0 < p.η ≤ 1/20 (any p.C₀), with
   B(δ) = max(2^120000, 5K, ⌈(2.1·10^11/δ)^9⌉), K any integer > 1280/η.
3. **The depths need not grow [P].** The package's two transfers already go from the growing depth g down to FIXED
   depths (1152 low; between 3456 and 3840 high) with errors b^(−2) relative. Every fixed tolerance of its exterior
   proof (1/100, 1/300, 1/50, 1/20, 1/10, 1/5) is a numeral put on a bound that tends to 0 at those fixed depths. One
   declaration has to be re-proved with a parameter, `LegalBand.ready` (η = 10^(−13) fixed there): Lemma R of §3.2
   gives it with η_b = 2^(1/3)·b^(−1/9). At the package's own threshold b = 2^120000 the bound is ε(b) < 2^(−13295).
4. **Consequence [P, given I1–I16 and the package's `Discrepancy`, `Mixing`; §4].** `UniformCount`: #nice(b) and
   4·P_ij are (1 + o(1))·M uniformly in i ≠ j, so Q₁/Q₀ ~ m(m − 1)/4 on the family (the predicted constant).
5. **For a Lean builder (§6):** no new mathematics; about 700 to 900 new lines in five modules (parametrized copies
   of `ready`, `bad_heads`, `head_initial`, `head_band`, `class_estimate`, `high_law`, `inventory_start`,
   `decouple_relative`, `low_first`, `independent_bound`, `exterior`, and one limit argument).

## 1. The reduction, read in the Lean statements [L]

All of this section is [L]: Lean text read in `Z12/src-df752ab/conjectures/submissions/1-perfperfperf/Niceness-1-Lean-494/`
(files named), nothing compiled.

**1.1 The statements.** `Params` has two real fields C₀, η (`Joint.lean`). With quantifiers as in the source:

- `Joint.Discrepancy p` (`Joint.lean`): ∃ B, ∀ b ∈ `powTwoFamily`, B ≤ b → ∀ t : `Target b`,
  |factor t · (actual b − projected p b).coeff (index b t)| ≤ |A_b|·e^(−b).
- `Joint.Mixing p` (`Bands.lean`): ∀ δ > 0, ∃ B, ∀ b ∈ family, B ≤ b → ∀ n ∈ A_b, ∀ t, 0 < assignments p b n t →
  |tokenSum p b n t − mainPerInjection b (4g)| ≤ δ·mainPerInjection b (4g).
- `Joint.ExteriorEstimate p` (`Assembly.lean`): ∀ δ > 0, ∃ B, ∀ b ∈ family, B ≤ b →
  exteriorSize p b ≤ b ∧ ∀ t, |Σ_(n∈A_b) assignments p b n t − expectedInjections b (exteriorSize p b)|
  ≤ δ·expectedInjections b (exteriorSize p b). The threshold B depends on δ only: it is chosen before b and before
  t, so the estimate is uniform over the 1 + m(m − 1) targets of each base.
- `Joint.from_three_estimates (p) (h0 : 0 ≤ p.η) (h1 : p.η ≤ 1/20) (hd : Discrepancy p) (hm : Mixing p)
  (he : ExteriorEstimate p) : Niceness.conj1 ∧ Tendsto observedRatio (atTop ⊓ 𝓟 powTwoFamily) (𝓝 4)` (`Bands.lean`).
  Its proof is `from_tokens p hd ?_ he` (`TokenKernel.lean`), where the middle argument `TokenMixing p` is built from
  `hm` and `has_room h0 h1`; `from_tokens` is `combined p hd (pointwise_of_tokens p ht) he`; `combined` is
  `reduction p hd (main_of_parts p hp he)` (`Assembly.lean`); `reduction` (`Joint.lean`) first forms
  `uniform_of_projection p hd hm : UniformCount` and then applies `consequences` and `ratio_tendsto_four_on_family`.
- `Consequences.UniformCount` (`Consequences.lean`): ∀ ε > 0, ∃ B, ∀ b ∈ family, B ≤ b →
  |#niceList b − mainTerm b| ≤ ε·mainTerm b ∧ ∀ (i, j) ∈ swaps b, |4·profileCount b i j − mainTerm b| ≤ ε·mainTerm b.
  `from_three_estimates` does not state it; it is the intermediate `uniform_of_projection p hd (main_of_parts p
  (pointwise_of_tokens p ht) he)` of its own proof, with the same three hypotheses.

**1.2 Which inputs are proved, and for which p.**

- `Joint.mixing_exponential (C) (hc : 1 ≤ C) : ∃ η₀, 0 < η₀ ∧ η₀ ≤ 1/20 ∧ ∀ p, p.C₀ = C → 0 ≤ p.η → p.η ≤ η₀ →
  Mixing p` (`MixingTheorem.lean`). So `Mixing p` at every accuracy δ, for every p with C₀ = C and η ≤ η₀(C).
- `Discrepancy p` for p = ⟨rate, η⟩, rate = 100000001 (`GuardScales.lean`), any 0 < η ≤ 1/20:
  `Circle.discrepancy_of_original hc h0.le h1 (density_pos h0) (SparseWork.sparse_comparison rfl h0 h1) hf hm`
  with `hf : Circle.ActualFar` (`Core.actual_far`) and `hm : Circle.ActualMany` (built in `of_strips`; written out by
  the conjectures' author as `Corollaries.actual_many`). This is the term the package's `of_original_products`
  (`TwoProducts.lean`) passes to `fixed_of_discrepancy`, and the one in the author's `Corollaries.eventual_bounds`.
- `ExteriorEstimate p`: **no proof term in the package.** `Low.eventual_exterior` (`LowComplete.lean`) proves, for
  0 < η ≤ 1/20, only: ∃ B, ∀ b ∈ family, B ≤ b → ∀ t, 5·|Σ assignments − expectedInjections| ≤ expectedInjections
  (B = max(2^120000, 5K), K > 3840/(3η)). `Audit.lean` prints `Joint.ExteriorEstimate` and the axioms of
  `from_three_estimates`, and nothing applies `from_three_estimates` (grep: its only occurrences are its definition
  and `Audit.lean` lines 43, 44).

**1.3 Verdict on the reduction [L for the statements; P for the composition].** Take C = rate, η₀ from
`mixing_exponential rate`, p = ⟨rate, η₀⟩. Then 0 < p.η ≤ 1/20, `Mixing p` and `Discrepancy p` hold, and
`from_three_estimates p _ _ hd hm he` has exactly one open hypothesis, `he : ExteriorEstimate p`. So **yes:
`ExteriorEstimate ⟨rate, η₀⟩` is the only missing input** for conj1 ∧ (ratio → 4) and for `UniformCount`. The
statement does not involve C₀ (the guard depends on η only), and η₀ is an unknown positive number ≤ 1/20; so what
has to be proved is `ExteriorEstimate p` for every p with 0 < p.η ≤ 1/20, or at least for all small η.

## 2. `ExteriorEstimate` in ordinary mathematics

Definitions read in `Basic.lean`, `Joint.lean`, `Assembly.lean`, `Completion.lean`, `LowShift.lean` [L].

- b = 2^k, k ≥ 3, 4 ∤ k; L = ⌊(b + 3)/5⌋ (`rootLen`); A_b = {n : len(n²) + len(n³) = b and
  n² + n³ ≡ b(b − 1)/2 (mod b − 1)} (`sieveRoots`, `mem_sieveRoots`); len = number of base-b digits.
- **Guard.** g = g(b) = ⌊3ηL⌋ (`guard`). For 0 ≤ η ≤ 1/20 and n ∈ A_b: 2g ≤ len(n²) and 2g ≤ len(n³) (`has_room`).
- **Exterior of n.** The 4g digits E(n): the g lowest and the g highest base-b digits of n², and the same for n³
  (`shell` = `take g ++ drop (g + width)`, width = len − 2g; `shell_split` in `LowShift.lean`). `exteriorSize` = 4g.
  h_n(d) = number of occurrences of the label d in E(n) (`exteriorCount`).
- **Targets and inventories.** t = none: ν_t(d) = 1 for all d < b. t = (i, j), i ≠ j, i, j < b/2:
  ν_t(2i) = 2, ν_t(2i + 1) = 0, ν_t(2j + 1) = 2, ν_t(2j) = 0, ν_t(d) = 1 otherwise (`inventory`, `qty`). Σ_d ν_t(d) = b.
- **Assignments.** Z_t(n) = ∏_(d<b) (ν_t(d))_(h_n(d)), falling factorials (`assignments` = `Completion.Z`): the number
  of injections of the 4g exterior positions into a set of b tokens, ν_t(d) of them labelled d, that send every
  position to a token carrying its digit (`card_injections`). For t = none, Z = 1 if the 4g exterior digits are
  distinct and 0 otherwise. For t = (i, j): Z = 0 if the exterior contains 2i + 1 or 2j, or repeats a label other than
  2i, 2j + 1, or contains 2i or 2j + 1 three times; otherwise Z = 2^c, c = the number of the two labels 2i, 2j + 1
  that occur in the exterior (once or twice). 0 ≤ Z ≤ 4.
- **Expected injections.** `expectedInjections b (4g)` = |A_b|·(b)_(4g)/b^(4g). For 4g independent uniform digits the
  mean of ∏_d(ν(d))_(h(d)) is (b)_(4g)/b^(4g) for every inventory of total b (`Completion.sum_Z`). It is at most
  e^(−4g(4g−1)/(2b)) (from 1 − x ≤ e^(−x)) [P]: for fixed η > 0 exponentially small in b.

**Statement (`ExteriorEstimate ⟨C₀, η⟩`).** For every δ > 0 there is B such that for every b ≥ B of the family:
4g ≤ b, and for every target t

    | Σ_(n∈A_b) Z_t(n) − |A_b|·(b)_(4g)/b^(4g) |  ≤  δ·|A_b|·(b)_(4g)/b^(4g).

In words: the number of pairs (root of the sieve, labelled injection of its 4·⌊3ηL⌋ guard digits into the tokens of
the target inventory) is the uniform-digit value up to a relative error tending to 0, uniformly over the pandigital
target and all one-swap targets. It is a relative statement about a quantity that is exponentially small against |A_b|.

## 3. Theorem N4 and its proof

**Notation.** b = 2^s. An *inventory* is ν : {0, …, b − 1} → ℕ; |ν| = Σ_d ν(d) (`Low.size`); Π(ν) = ∏_d ν(d)!
(`Completion.D`). For a word u (a finite list of labels < b), c(u) is its vector of label counts (`Low.counts`) and

    w_ν(u) = ∏_d (ν(d))_(c_d(u))        (`Low.weight`),        m(S, k) = (S)_k / b^k        (`Exterior.mass S b k`).

For n ≥ 1 with len(n²), len(n³) ≥ g: H_g(n) = the g highest digits of n² followed by the g highest digits of n³
(`Low.heads b g n`). For x ≥ 0: ℓ_d(x) = the digits of x² at places 0, …, d − 1 followed by those of x³
(`C3.lowWord b d x`). With a = |A_b|:

    hi_g(ν)       = Σ_(n∈A_b) w_ν(H_g(n)) / m(|ν|, 2g)                               (`Low.high ν g`)
    lo_d(ν)       = b^(−d)·Σ_(x<b^d) w_ν(ℓ_d(x)) / m(|ν|, 2d)                        (`Low.normalized ν d`)
    ind(ν; g, d)  = Σ_(n∈A_b) b^(−d)·Σ_(x<b^d) w_ν(H_g(n) ++ ℓ_d(x))                 (`Low.independent ν g d`)
    mix(ν; g, d)  = ind(ν; g, d) / m(|ν|, 2g + 2d)                                   (`Low.mixed ν g d`)

Fixed numbers: T₀ = 1152 (the low cut), D₀ = 3840 (the cap of the high depth), η_b = 2^(1/3)·b^(−1/9).

**Theorem N4 [P, given I1–I16].** Let 0 < η ≤ 1/20 and g = ⌊3ηL⌋. Let b = 2^s belong to the family, with
s ≥ 120000 and g ≥ 3840. Then 4g ≤ b and for every target t

    | Σ_(n∈A_b) Z_t(n) − a·m(b, 4g) |  ≤  ε(b)·a·m(b, 4g),      ε(b) = ε_I + 4/b³,

where, with β = 360·7680·9988·η_b, c₁ = 7680·9984, σ = 2·1152² + 1152 + 2307·4 = 2664588,

    ε_H = 32/(b − 1) + (3β + c₁/b)/(1 − c₁/b),
    ε_L = (3σ/2^⌊s/3⌋ + 2304²/b)/(1 − 2304²/b),
    ε_I = (1 + ε_H)/b² + (1 + ε_L)·ε_H + ε_L.

Moreover ε(b) ≤ 2.1·10^11·b^(−1/9) (< 2^(−13295)). Consequently `ExteriorEstimate p` holds for every p with
0 < p.η ≤ 1/20: given δ > 0 take B = max(2^120000, 5K, ⌈(2.1·10^11/δ)^9⌉) with an integer K > 1280/η (then
L ≥ K, so 3ηL ≥ 3840 and g ≥ 3840; and b ≥ 2^120000 in the family forces s ≥ 120000).

### 3.1 Inputs from the package [L]

Each item: the declaration, its file, and its statement in the notation above. I read each statement in the source;
for I12 to I16 in our audit's regenerated copies `Z12/audit-lean/gen39/LowBand.lean`, `LowHead.lean`,
`LowCurve.lean` (the package generates these files from the conjecture-3 proof; the audit reports their sha256 equal
to the package's list).

- **I1** `Joint.legal_bands`, `Joint.has_room` (`Bands.lean`); `mem_sieveRoots`. For b in the family and n ∈ A_b,
  (len n², len n³) is (2L, 3L − 1) if 5L = b + 1, (2L − 1, 3L − 1) if 5L = b + 2, (2L − 1, 3L − 2) if 5L = b + 3, and
  one of the three cases holds; so the pair of lengths is the same for all n ∈ A_b. If 0 ≤ η ≤ 1/20 then
  2g ≤ len n² and 2g ≤ len n³. Membership: n ∈ A_b ⟺ len n² + len n³ = b and n² + n³ ≡ b(b − 1)/2 (mod b − 1).
- **I2** `Low.assignments_eq` (`LowShift.lean`). If b ≥ 2 and 2g ≤ len n², len n³: Z_t(n) = w_(ν_t)(H_g(n) ++ ℓ_g(n)).
- **I3** `Low.decouple` (`LowShift.lean`). If b ≥ 2 and 2g ≤ len n², len n³ for all n ∈ A_b, then for every t:
  |Σ_(n∈A_b) Z_t(n) − ind(ν_t; g, g)| ≤ 4·b·b^(3g).
- **I4** `Low.full_sieve` (`LowSieve.lean`). b in the family, b ≥ 512 ⟹ a ≥ b^(L−2).
- **I5** `Low.guard_room` (`LowSieve.lean`). 0 ≤ η ≤ 1/20, b ≥ 512 ⟹ 8g ≤ b and 4g + 4 ≤ L − 2.
- **I6** `Exterior.mass_add`, `mass_pos`, `mass_half` (`Exterior.lean`); `Low.mass_one` (`LowInit.lean`).
  m(S, k + t) = m(S, k)·m(S − k, t); m(S, k) > 0 for k ≤ S; if b + 2k ≤ 2S then 2^k·m(S, k) ≥ 1; for k ≤ b:
  m(b, k) ≤ 1 and b·(1 − m(b, k)) ≤ k².
- **I7** `Low.inventory_bound`, `changed_card`, `unchanged` (`LowInit.lean`); `Joint.inventory_sum`
  (`TokenKernel.lean`). Π(ν_t) ≤ 4; |ν_t| = b for even b; ν_t(d) = 1 for every d outside a set `changed t` of at
  most 4 labels.
- **I8** `Low.weight_bounds`, `weight_append`, `weight_perm`, `fits`, `size_sub`, `D_mono` (`LowTokens.lean`);
  `Low.weight_good` (`LowInit.lean`). If Π(ν) ≤ 4 then 0 ≤ w_ν(u) ≤ 4. w_ν(u ++ v) = w_ν(u)·w_(ν−c(u))(v); w_ν is
  invariant under permutations of the word. If w_ν(u) ≠ 0 then c(u) ≤ ν and |ν − c(u)| = |ν| − |u|. If μ ≤ ν then
  Π(μ) ≤ Π(ν). If ν(d) = 1 for all d ∉ F and the word u has distinct entries, none in F, then w_ν(u) = 1.
- **I9** `Low.high_first` (`LowExterior.lean`); it is the low transfer `Low.transfer` (`LowTransfer.lean`) summed over
  the high words. If Π(ν) ≤ 4, |ν| = b, b = 2^s, s ≥ 8192, 1152 ≤ T ≤ g and 8g ≤ b, then
  |mix(ν; g, g) − mix(ν; g, T)| ≤ hi_g(ν)/b².
- **I10** `Low.expose_low` (`LowExterior.lean`), an identity. For b > 0:
  mix(ν; g, d) = b^(−d)·Σ_(x<b^d) [w_ν(ℓ_d(x))/m(|ν|, 2d)]·hi_g(ν − c(ℓ_d(x))).
- **I11** `Low.mean_start` (`LowInit.lean`). If Π(ν) ≤ 4, ν(d) = 1 for d ∉ F, b = 2^s, s ≥ 6, then for every k ≥ 0:
  |b^(−k)·Σ_(x<b^k) w_ν(ℓ_k(x)) − 1| ≤ 3·(2k² + k + (2k + 3)·|F|)/2^⌊s/3⌋.
- **I12** `C3.LegalBand` (`LowHead.lean`), `LegalBand.CompleteBand`, `C3.build_band` (`LowBand.lean`). A *legal band*
  is data (b, L, s₂, s₃, step, off, l, n) with b ≥ 2, 0 < step ≤ b, off < step, l ≤ n, s₂ ≤ 2L ≤ s₂ + 1,
  s₃ ≤ 3L ≤ s₃ + 2, b^(s₂−1) ≤ root(l)², root(n)² < b^(s₂), where root(i) = off + step·i; its *indices* are l, …, n,
  N_c their number. It is *complete* if for every i ≥ 0: l ≤ i ≤ n ⟺ b^(s₂−1) ≤ root(i)² < b^(s₂) and
  b^(s₃−1) ≤ root(i)³ < b^(s₃). `build_band`: if b = 2^s, s ≥ 18, L ≥ 2, a < b − 1, t ≤ 2L ≤ t + 1, u ≤ 3L ≤ u + 2,
  3(t − 1) < 2u, 2(u − 1) < 3t, there is a complete legal band with (b, L, s₂, s₃, step, off) = (b, L, t, u, b − 1, a).
- **I13** `LegalBand.block_card`, `LegalBand.root_cap`, `LegalBand.span_bounds` (third and fourth parts)
  (`LowBand.lean`). For a complete legal band with b = 2^s, step = b − 1, L ≥ 2; M = 8·N_c (`spanUnits`),
  N = (b − 1)·M (`spanRoots`), h = min(3s₂, 2s₃): (a) if s ≥ 18: N_c ≥ 2^(⌊sh/6⌋ −̇ s −̇ 1) (truncated subtraction);
  (b) if s ≥ 18: root(i) ≤ N for every index i; (c) if s ≥ 120000: N ≤ b^(L+2) and b^(L−2) ≤ M.
- **I14** `C3.Progression.head_start` (`LowBand.lean`), with `headScale`, `headOK`, `Position` (`LowCurve.lean`).
  A *position* is (cube?, place); read(p, b, x) = the base-b digit of x² (or x³ if cube) at that place;
  U(p) = N²/b^(place+1) for a square position and 0 for a cube position; V(p) = N³/b^(place+1) for a cube position
  and 0 for a square position. HS(b, M, η, u, v) :⟺ with μ = max(|u|, |v|): μ > 0, 1/b ≤ μ·η³, (1 + μ)/M ≤ η.
  Statement: let B be a legal band, b > 0, N > 0, M > 0, N = step·M, 0 < η ≤ 1, 1/b ≤ η³; S a finite set of indices
  with root(j) ≤ N for j ∈ S; I, D finite sets, p_i (i ∈ I) positions with HS(b, M, η, U(p_i), V(p_i)) for i ∈ I and
  HS(b, M, η, U(p_i) − U(p_j), V(p_i) − V(p_j)) for i ≠ j in I. Then the number of j ∈ S for which NOT
  (read(p_i, b, root(j)) ∉ D for all i ∈ I, and i ↦ read(p_i, b, root(j)) is injective on I) is at most
  |I|·(|D| + |I|)·45·η·M.
- **I15** `LegalBand.slot_layout` (`LowBand.lean`); the definitions `LegalBand.law`, `prefixRatio`, `rootPrefix`
  (`LowHead.lean`), `pass`, `Bag` (`LowBag.lean`), `fill` (`LowCurve.lean`). For a legal band, d ≥ 0 and an index
  j, let H^B_d(j) = the digits of root(j)² at the places s₂ − d, …, s₂ − 1 followed by the digits of root(j)³ at the
  places s₃ − d, …, s₃ − 1 (`B.heads d 0 0 j`). Then H^B_d(j) = (read(q_i, b, root(j)))_(i<2d) with
  q_i = (square, s₂ − d + i) for i < d and q_i = (cube, s₃ − 2d + i) for d ≤ i < 2d (`B.slots d`). For an inventory μ
  with Π(μ) ≤ 4 and |μ| ≤ b (a `Bag`): law(μ; d) = (Σ_(j=l..n) w_μ(H^B_d(j))/4) / m(|μ|, 2d).
- **I16** `LegalBand.leading_transfer` (`LowHead.lean`), the high transfer. Let B be a legal band with b = 2^s,
  s ≥ 8192; A, T, d with 320(A + 10) ≤ T ≤ d, d + 2(A + 10) + 2 ≤ L, 24d ≤ s·(L − d − 2); μ with Π(μ) ≤ 4, |μ| ≤ b
  and b ≤ 2(|μ| − 2d). Then there is i with 9T ≤ 10i, i ≤ T and |law(μ; d) − law(μ; i)| ≤ (b^L/step)/b^A.

Remarks [P]. (i) In I15 with step = b − 1 and a complete band, len(root(j)²) = s₂ and len(root(j)³) = s₃ for every
index j, so H^B_g(j) = H_g(root(j)): both are, by their definitions (`headPair`, `heads`, `paired`; `LegalBand.pair`,
`heads`, `partialPair`), the base-b digits of ⌊root(j)²/b^(s₂−g)⌋ at places 0..g−1 followed by those of
⌊root(j)³/b^(s₃−g)⌋. (ii) The package's fixed-accuracy chain uses the same inputs with numerals: `decouple_relative`
(I3–I6), `inventory_start` (I11, I6), `LegalBand.ready` + `bad_heads` (I13, I14), `head_initial`, `head_band`
(I15, I16), `class_estimate`, `high_law` (I12), `low_first`, `independent_bound`, `exterior` (I9, I10).

### 3.2 Lemma R: the head scales with a parameter that tends to 0 [P, given I13]

This replaces `LegalBand.ready` (`LowBand.lean`), which proves the same two families of conditions with the fixed
η = 10^(−13), through `span_bounds` (first and second parts, with the fixed K = 10^39), `coeff_bounds`, `coeff_gap`
and `scale_box`.

**Lemma R.** Let B be a complete legal band with b = 2^s, s ≥ 120000, step = b − 1, L ≥ 2; M = 8N_c, N = (b − 1)M.
Let d ≥ 0 with d + 13 ≤ L and let q_i (i < 2d) be the positions of I15. Then
(a) HS(b, M, η_b, U(q_i), V(q_i)) for every i < 2d;
(b) HS(b, M, η_b, U(q_i) − U(q_j), V(q_i) − V(q_j)) for all i ≠ j < 2d;
(c) 0 < η_b ≤ 1 and 1/b ≤ η_b³.

*Proof.* Put h = min(3s₂, 2s₃) and K = b^(1/3)/2, so that η_b³ = 2·b^(−1/3) = 1/K.

Step 1: h ≥ 3(s₂ − 1) + 1, h ≥ 2(s₃ − 1) + 1 and h ≥ 8. Let r = root(l); l is an index, so by completeness
b^(s₂−1) ≤ r² < b^(s₂) and b^(s₃−1) ≤ r³ < b^(s₃). Hence r⁶ < b^(3s₂) and r⁶ < b^(2s₃), that is r⁶ < b^h; and
r⁶ ≥ b^(3(s₂−1)), r⁶ ≥ b^(2(s₃−1)). So b^(3(s₂−1)) < b^h and b^(2(s₃−1)) < b^h, which gives the first two claims for
the integers involved. From s₂ ≥ 2L − 1 ≥ 3 and s₃ ≥ 3L − 2 ≥ 4: h ≥ 8.

Step 2: N > b^(h/6). Since h ≥ 8, ⌊sh/6⌋ ≥ ⌊4s/3⌋ ≥ s + 1, so the exponent in I13 (a) is the true difference and
N_c ≥ 2^(⌊sh/6⌋)/(2b). Then N = 8(b − 1)N_c ≥ 4(1 − 1/b)·2^(⌊sh/6⌋) ≥ 2·2^(⌊sh/6⌋) > 2^(sh/6) = b^(h/6).

Step 3: N² ≥ 2K·b^(s₂−1) and N³ ≥ 2K·b^(s₃−1). By steps 1, 2: N² > b^(h/3) ≥ b^(s₂−1+1/3) = 2K·b^(s₂−1), and
N³ > b^(h/2) ≥ b^(s₃−1+1/2) ≥ b^(s₃−1+1/3) = 2K·b^(s₃−1).

Step 4: N ≤ b^(L+2) and M ≥ b^(L−2) ≥ b^(d+11) (I13 (c), and d + 13 ≤ L).

Step 5: every nonzero slot value lies in [2K/b, b^(d+10)]. A square slot i < d has U = N²/b^e, V = 0 with
e = s₂ − d + i + 1, so s₂ − d + 1 ≤ e ≤ s₂ (here d ≤ L ≤ s₂). Then U ≥ N²/b^(s₂) ≥ 2K/b by step 3, and
U ≤ N²/b^(s₂−d+1) ≤ b^(2L+4)/b^(2L−d) = b^(d+4) by step 4 and s₂ ≥ 2L − 1. A cube slot d ≤ i < 2d has U = 0,
V = N³/b^e with e = s₃ − 2d + i + 1, so s₃ − d + 1 ≤ e ≤ s₃. Then V ≥ N³/b^(s₃) ≥ 2K/b and
V ≤ b^(3L+6)/b^(3L−1−d) = b^(d+7), using s₃ ≥ 3L − 2.

Step 6: for i ≠ j, μ_ij := max(|U(q_i) − U(q_j)|, |V(q_i) − V(q_j)|) lies in [K/b, b^(d+10)]. If both are square
slots, their values are N²/b^e and N²/b^(e′) with e ≠ e′, say e < e′; the difference of the U's is
(N²/b^e)(1 − b^(e−e′)) ≥ (N²/b^e)/2 ≥ K/b (as b ≥ 2), and it is at most b^(d+4); the V's are 0. Two cube slots: the
same with N³. One square and one cube slot: the two differences are, in absolute value, the two slot values, each in
[2K/b, b^(d+10)].

Step 7: if μ ∈ [K/b, b^(d+10)] is the maximum in HS, then μ > 0; μ·η_b³ ≥ (K/b)·(1/K) = 1/b; and
(1 + μ)/M ≤ (1 + b^(d+10))/b^(d+11) ≤ 2/b ≤ η_b. With steps 5, 6 this is (a) and (b).

(c): η_b ≤ 1 ⟺ b ≥ 8; η_b³ = 2b^(−1/3) ≥ 1/b. ∎

### 3.3 Lemma B: bad heads at a fixed depth [P, given I13, I14, I15]

**Lemma B.** Let B, M, N be as in Lemma R, d + 13 ≤ L, and F a finite set of labels. The number of indices j for
which the word H^B_d(j) has two equal entries or an entry in F is at most 360·2d·(|F| + 2d)·η_b·N_c.

*Proof.* By I15 the word is (read(q_i, b, root(j)))_(i<2d). If its entries avoid F and i ↦ read(q_i, b, root(j)) is
injective on {0, …, 2d − 1}, the word has distinct entries, none in F. So the indices in question are among those
counted by I14 with S = the set of all indices, I = {0, …, 2d − 1}, D = F, p = q, η = η_b, and the M, N above. The
hypotheses of I14: b > 0, M > 0, N = step·M > 0; 0 < η_b ≤ 1 and 1/b ≤ η_b³ (Lemma R (c)); root(j) ≤ N for all
indices (I13 (b)); the two families of HS conditions (Lemma R (a), (b)). The bound of I14 is
2d·(|F| + 2d)·45·η_b·8N_c. ∎

### 3.4 Lemma C: one residue class [P, given I6, I8, I13, I15, I16]

**Lemma C.** Let B be a complete legal band with b = 2^s, s ≥ 120000, step = b − 1. Let g ≥ 3840 with 2g ≤ L and
8g ≤ b. Let μ be an inventory with Π(μ) ≤ 4 and b − 2T₀ ≤ |μ| ≤ b, and F a set of at most 2T₀ + 4 = 2308 labels with
μ(d) = 1 for d ∉ F. Then

    | Σ_(j=l..n) w_μ(H^B_g(j)) / m(|μ|, 2g)  −  N_c |  ≤  ε_H·N_c.

*Proof.* (1) High transfer. Apply I16 with A = 2, T = 3840, d = g. Its hypotheses: 320·12 = 3840 ≤ g;
g + 26 ≤ L, since L ≥ 2g and g ≥ 26; 24g ≤ s(L − g − 2), since L − g − 2 ≥ g − 2 ≥ g/2 and s ≥ 48;
b ≤ 2(|μ| − 2g), since |μ| ≥ b − 2304, 4g ≤ b/2 and 4608 ≤ b/2. So there is i with 3456 ≤ i ≤ 3840 and
|law(μ; g) − law(μ; i)| ≤ b^(L−2)/(b − 1).
(2) By I13 (c), b^(L−2) ≤ 8N_c, so 4·|law(μ; g) − law(μ; i)| ≤ 32N_c/(b − 1).
(3) The start at depth i. Here i + 13 ≤ L. Put S = Σ_j w_μ(H^B_i(j)). By I8, w_μ(H^B_i(j)) = 1 when the word has
distinct entries outside F, and it lies in [0, 4] always; so |w_μ(H^B_i(j)) − 1| ≤ 3 times the indicator that the word
has a repeated entry or an entry in F. By Lemma B with d = i (2i ≤ 7680, |F| + 2i ≤ 9988):
|S − N_c| ≤ 3·360·7680·9988·η_b·N_c = 3β·N_c.
(4) The normalization at depth i. m_i := m(|μ|, 2i) = ∏_(k<2i) (|μ| − k)/b. Every factor lies in (0, 1]
(2i ≤ |μ| ≤ b), so m_i ≤ 1 and, by ∏(1 − x_k) ≥ 1 − Σx_k for x_k ∈ [0, 1],
m_i ≥ 1 − Σ_(k<2i) (b − |μ| + k)/b ≥ 1 − 2i(2T₀ + 2i)/b ≥ 1 − c₁/b, which is positive.
(5) By I15, 4·law(μ; i) = S/m_i, so |4·law(μ; i) − N_c| = |(S − N_c) + (1 − m_i)N_c|/m_i ≤ (3β + c₁/b)·N_c/(1 − c₁/b).
(6) By I15 the quantity of the lemma is 4·law(μ; g); add (2) and (5). ∎

### 3.5 Lemma HL: the high law at accuracy ε_H [P, given I1, I7, I8, I12 and Lemma C]

**Lemma HL.** Let b = 2^s be in the family, s ≥ 120000, g ≥ 3840, 2g ≤ L, 8g ≤ b, and t a target. For every
inventory μ ≤ ν_t with |μ| ≥ b − 2T₀: |hi_g(μ) − a| ≤ ε_H·a.

*Proof.* Π(μ) ≤ Π(ν_t) ≤ 4 and |μ| ≤ |ν_t| = b (I7, I8). Let F = `changed t` ∪ {d : μ(d) ≠ ν_t(d)}. For d in the
second set μ(d) ≤ ν_t(d) − 1, and Σ_d(ν_t(d) − μ(d)) = b − |μ| ≤ 2T₀, so that set has at most 2T₀ elements and
|F| ≤ 2T₀ + 4. Outside F, μ(d) = ν_t(d) = 1.

Split A_b into the classes R_c = {n ∈ A_b : n ≡ c mod b − 1}, 0 ≤ c ≤ b − 2. It suffices to show, for every c with
R_c ≠ ∅, |Σ_(n∈R_c) w_μ(H_g(n))/m(|μ|, 2g) − |R_c|| ≤ ε_H·|R_c|, and to add over c.

Fix such c and x ∈ R_c, and put (s₂, s₃) = (len x², len x³). By I1 this is one of (2L, 3L − 1), (2L − 1, 3L − 1),
(2L − 1, 3L − 2), and each of the three satisfies the hypotheses of `build_band` for (t, u) = (s₂, s₃): t ≤ 2L ≤ t + 1,
u ≤ 3L ≤ u + 2, and 3(t − 1) < 2u, 2(u − 1) < 3t (in the three cases 6L − 3 < 6L − 2 and 6L − 4 < 6L; 6L − 6 < 6L − 2
and 6L − 4 < 6L − 3; 6L − 6 < 6L − 4 and 6L − 6 < 6L − 3). So I12 gives a complete legal band B with
(b, L, s₂, s₃, step, off) = (b, L, s₂, s₃, b − 1, c).

Claim: j ↦ root(j) is a bijection from the indices of B onto R_c. It is injective. For an integer y ≥ 1 and τ ≥ 1,
len y = τ ⟺ b^(τ−1) ≤ y < b^τ; so by completeness j is an index iff len(root(j)²) = s₂ and len(root(j)³) = s₃. If j
is an index, then len(root(j)²) + len(root(j)³) = s₂ + s₃ = b (as x ∈ A_b) and root(j) ≡ c ≡ x (mod b − 1), so
root(j)² + root(j)³ ≡ x² + x³ ≡ b(b − 1)/2 (mod b − 1); by the membership criterion of I1, root(j) ∈ R_c. Conversely
n ∈ R_c is root(j) for j = (n − c)/(b − 1), and (len n², len n³) = (s₂, s₃) by I1, so j is an index. (In the package:
the private lemma `band_roots` of `LowComplete.lean`.)

By the claim and Remark (i) of §3.1, Σ_(n∈R_c) w_μ(H_g(n)) = Σ_j w_μ(H^B_g(j)) and |R_c| = N_c; Lemma C applies. ∎

### 3.6 Lemma LS: the low start [P, given I6, I7, I11]

**Lemma LS.** Let b = 2^s, s ≥ 6, b > 2304², b even, t a target. Then |lo_(T₀)(ν_t) − 1| ≤ ε_L.

*Proof.* I11 with ν = ν_t, F = `changed t` (|F| ≤ 4, I7), k = T₀: |mean − 1| ≤ 3σ/2^⌊s/3⌋, where
mean = b^(−T₀)Σ_x w_(ν_t)(ℓ_(T₀)(x)) (the bound of I11 increases with |F|, and its value at |F| = 4 is 3σ/2^⌊s/3⌋). By I7
and I6, lo_(T₀)(ν_t) = mean/m with m = m(b, 2T₀) ∈ [1 − 2304²/b, 1]. Then
|mean/m − 1| = |(mean − 1) + (1 − m)|/m ≤ ε_L. ∎

### 3.7 Lemma IND: the independent model [P, given I6–I10, HL, LS]

**Lemma IND.** Let b = 2^s be in the family, s ≥ 120000, g ≥ 3840, 2g ≤ L, 8g ≤ b, t a target, ν = ν_t. Then
|mix(ν; g, g) − a| ≤ ε_I·a and |ind(ν; g, g) − a·m(b, 4g)| ≤ ε_I·a·m(b, 4g).

*Proof.* Π(ν) ≤ 4 and |ν| = b (I7).
(1) By I9 with T = T₀ (1152 ≤ g): |mix(ν; g, g) − mix(ν; g, T₀)| ≤ hi_g(ν)/b² ≤ (1 + ε_H)·a/b², the last step by
Lemma HL with μ = ν.
(2) By I10 with d = T₀: mix(ν; g, T₀) = b^(−T₀)·Σ_x u(x)·hi_g(μ_x), where u(x) = w_ν(ℓ_(T₀)(x))/m(b, 2T₀) ≥ 0 and
μ_x = ν − c(ℓ_(T₀)(x)); and lo_(T₀)(ν) = b^(−T₀)·Σ_x u(x). If u(x) ≠ 0 then μ_x ≤ ν and |μ_x| = b − 2T₀ (I8), so
|hi_g(μ_x) − a| ≤ ε_H·a by Lemma HL. Hence
|mix(ν; g, T₀) − lo_(T₀)(ν)·a| ≤ b^(−T₀)·Σ_x u(x)·ε_H·a = lo_(T₀)(ν)·ε_H·a ≤ (1 + ε_L)·ε_H·a (Lemma LS).
(3) |lo_(T₀)(ν)·a − a| ≤ ε_L·a (Lemma LS).
Adding (1), (2), (3) gives the first claim. Since |ν| = b and m(b, 4g) > 0 (4g ≤ b, I6),
ind(ν; g, g) = mix(ν; g, g)·m(b, 4g), which gives the second. ∎

### 3.8 Lemma DEC: decoupling at vanishing relative cost [P, given I1, I3–I6]

**Lemma DEC.** Let 0 ≤ η ≤ 1/20, b in the family, b ≥ 512, t a target. Then
|Σ_(n∈A_b) Z_t(n) − ind(ν_t; g, g)| ≤ (4/b³)·a·m(b, 4g).

*Proof.* By I1 the hypothesis of I3 holds, so the left side is at most 4b^(3g+1). By I4 and I5,
a ≥ b^(L−2) ≥ b^(4g+4). By I5, b + 8g ≤ 2b, so m(b, 4g) ≥ 2^(−4g) (I6). Therefore
a·m(b, 4g) ≥ b^(4g+4)·2^(−4g) = b^(3g+4)·(b/16)^g ≥ b^(3g+4), and 4b^(3g+1) = (4/b³)·b^(3g+4). ∎

### 3.9 Proof of Theorem N4 and the size of ε(b)

Let b, s, g, η be as in the theorem. b ≥ 512; by I5, 8g ≤ b (so 4g ≤ b) and 4g + 6 ≤ L (so 2g ≤ L); b is even and
b > 2304². Lemmas DEC and IND give, for every target t,
|Σ_n Z_t(n) − a·m(b, 4g)| ≤ (4/b³ + ε_I)·a·m(b, 4g), which is the inequality of the theorem;
a·m(b, 4g) = `expectedInjections b (4g)` and Σ_n Z_t(n) = Σ_n `assignments p b n t` by the definitions of §2.

*The size [P; arithmetic in `n4/consts.py`, `n4/consts.out`, C].* Put x = b^(−1/9) ≤ 2^(−13333), so that
b^(−1/3) = x³ and 1/b = x⁹.
- β = 360·7680·9988·2^(1/3)·x = 27614822400·2^(1/3)·x < 3.48·10^10·x.
- c₁/b = 76677120·x⁹ < 1/2 and b ≥ 3, so 1/(1 − c₁/b) ≤ 2 and 32/(b − 1) ≤ 48/b:
  ε_H ≤ 6β + (2c₁ + 48)·x⁹ ≤ 2.0876·10^11·x + x (as (2c₁ + 48)·x⁸ < 1).
- 2^⌊s/3⌋ ≥ 2^((s−2)/3) = b^(1/3)/2^(2/3) and 2304²/b < 1/2:
  ε_L ≤ 2·(3σ·2^(2/3)·x³ + 2304²·x⁹) ≤ 3.7·10^7·x³ ≤ x.
- ε_H ≤ 1, so (1 + ε_H)/b² ≤ 2x^18 ≤ x and ε_L·ε_H ≤ ε_L ≤ x; and 4/b³ ≤ x.
So ε(b) ≤ ε_H + 4x ≤ (2.0876·10^11 + 5)·x ≤ 2.1·10^11·b^(−1/9). At s = 120000 this is below 2^(37.7−13333.3) < 2^(−13295).

*`ExteriorEstimate p`.* Given δ > 0 and B as in the theorem: for b ≥ B in the family, s ≥ 120000, g ≥ 3840 and
ε(b) ≤ 2.1·10^11·b^(−1/9) ≤ δ. Both conjuncts of the Lean statement hold. ∎

### 3.10 Where each fixed tolerance of the package came from [L for the left columns, P for the right]

| package declaration (file) | its numeral | the bound it is an instance of | here |
|---|---|---|---|
| `decouple_relative` (`LowSieve`) | 1/100 of the prediction | 4b^(3g+1) against a·m(b, 4g) ≥ b^(4g+4)·2^(−4g) | Lemma DEC: 4/b³ |
| `inventory_start` (`LowInit`) | 1/100 at depth 1152 | 3·startCost/2^⌊s/3⌋ and (2T)²/b | Lemma LS: O(b^(−1/3)) |
| `LegalBand.K`, `span_bounds` parts 1, 2, `scale_box`, `ready` (`LowBand`) | K = 10^39, η = 10^(−13) | N² ≥ 2K·b^(s₂−1), N³ ≥ 2K·b^(s₃−1) hold with K = b^(1/3)/2; HS needs η³K ≥ 1 and 2/b ≤ η | Lemma R: η_b = 2^(1/3)·b^(−1/9) |
| `bad_heads` (`LowHeadInit`) | 1/300 | 2d(\|F\| + 2d)·45·η·8N_c | Lemma B |
| `short_mass`, `head_initial` (`LowHeadInit`) | 999/1000; 1/50 | 1 − m ≤ 2d(2304 + 2d)/b; 3·bad | Lemma C (3)–(5) |
| `head_band`, step `hv` (`LowHeadInit`) | 1/100 | 4·(b^L/step)/b² ≤ 32N_c/(b − 1) | Lemma C (2) |
| `class_estimate`, `high_law`, `HighLaw` (`LowComplete`, `LowExterior`) | 1/20 | ε_H | Lemma HL |
| `low_first`, `independent_bound` (`LowExterior`) | 1/20; 1/10 | ε_I | Lemma IND |
| `exterior`, `exterior_bound`, `eventual_exterior` | 1/5 | ε(b) | Theorem N4 |

The two transfers are not in the table: `Low.transfer` (error b^(−2) between the depths d and T for every T ≥ 1152)
and `LegalBand.leading_transfer` (error b^(L−A)/step, reaching a depth in [0.9T, T] for every T ≥ 320(A + 10)) are
already statements at vanishing relative accuracy, uniform in the inventory (Π ≤ 4, at least half of the base
free). The brief asked for the depths of the two transfers to grow with b. **That is not needed, and it would not
help [P]:** the depth that grows is the starting depth g = ⌊3ηL⌋ of each transfer; their target depths can stay
fixed, and the start errors at the target depths (Lemmas LS and B) grow with those depths (like T²·b^(−1/3) and
d²·b^(−1/9)), so fixed target depths are the right choice.

## 4. Consequences

**4.1 `UniformCount` [P, given I1–I16 and the package's `Discrepancy`, `Mixing`, all [L]].** With p = ⟨rate, η₀⟩ as in
§1.3, Theorem N4 supplies `he : ExteriorEstimate p`; then `from_three_estimates` gives conj1 and the limit 4 of
`observedRatio` on the family, and `uniform_of_projection p hd (main_of_parts p (pointwise_of_tokens p ht) he)` gives
`UniformCount`: for every ε > 0 and every large b of the family, |#nice(b) − M| ≤ εM and |4·P_ij − M| ≤ εM for all
i ≠ j, M = |A_b|·(b − 1)·b!/b^b. Hence Q₀ = (1 + o(1))·M, Q₁ = (1 + o(1))·m(m − 1)·M/4 and Q₁/Q₀ → m(m − 1)/4 in
ratio: the constant conjecture 1 predicts (the package's `Ratio.ratio_tendsto_four_on_family`).

**4.2 A rate [P, given the same and two readings of proof bodies; weaker evidence than 4.1].** The three errors:
- coefficient: |Y_t − V_t| ≤ |A_b|·e^(−b) ≤ M/(b − 1) (`Discrepancy`, `error_scale`), for b ≥ B_D (not explicit);
- permutation: the proof body of `mixing_exponential` bounds |tokenSum − mainPerInjection| by
  (b − 4g)!/b^(b−4g) = mainPerInjection/(b − 1) for every b ≥ B_P + 2 (B_P from `permutation_l1`, not explicit, not
  depending on δ; the δ of `Mixing` is only used through 1 ≤ δ(b − 1)) [L, read in the proof body, not a stated
  theorem]; so |V_t − S_t| ≤ S_t/(b − 1);
- exterior: |S_t − M| ≤ ε(b)·M (Theorem N4 and `product_formula`).
Together: for every b of the family beyond max(B_D, B_P + 2, 2^120000, 5K) and every target,
|Y_t − M| ≤ (ε(b) + (2 + ε(b))/(b − 1))·M ≤ 2.2·10^11·b^(−1/9)·M. So on the family
#nice(b) = M·(1 + O(b^(−1/9))), 4P_ij = M·(1 + O(b^(−1/9))) uniformly in i ≠ j, and
m(m − 1)·Q₀/Q₁ = 4 + O(b^(−1/9)). The threshold stays non-explicit (N5 of `Z12/CONSEQUENCES.md`); the exponent 1/9
is what Lemma R gives and is not claimed to be sharp ([J]: the true size of the start error is about b^(−1/6), the
largest probability of a prescribed leading digit of n² in the band (2L, 3L − 1)).

**4.3 What it does not give.** Nothing at any base below the package's threshold; no explicit threshold; the levels
j ≥ 2 (N7 of `Z12/CONSEQUENCES.md`: `Joint.Target` has two kinds of inventory, and Π(ν) ≤ 4 is used in I8, I9, I11,
I16); nothing for odd prime powers (N2: I9, I11, I13, I16 are stated for b = 2^s).

## 5. Our own record on the same ground: what carries over, what need not be redone

Read for this section: `EX/H3-SECTION8.md` (verdict, §1 and the "Depth" items), `EX/P15-EXTERIOR.md` (outcome and §1),
`EX/P16-EXT.md` (first paragraph, §1, the table of §3 and the "Inputs for θ" paragraph), `EX/CONDITIONAL.md` (the lines
citing §8 (1)). Not read in full: the proofs of P15 and P16.

1. **The exteriors are different objects.** Our texts (H3's §8 (1); EXT′ and EXT-a⁺ of P15, P16) expose the FULL
   exterior: b − L digits (all of n², and n³ outside its middle L digits). The package exposes 4g = 4·⌊3ηL⌋ ≤ 0.12·b
   guard digits and treats the b − 4g others by `Discrepancy` and `Mixing`. Theorem N4 is about the guard and
   neither implies nor needs our statements about the full exterior. In particular it does not prove EXT-a⁺ or
   §8 (1) of the outside paper on conjecture 3 [P, by the definitions].
2. **The architecture is the same as the paper's §4.2, and so is the rate [J, from our readings].** H3's reading
   records for the paper: independence of leading words and low root at cost b^(c+i₀−L+O(1)) (here I3, Lemma DEC),
   the low ratio at accuracy O(b^(−2)) (here I9), the continuous transfer on the leading side (here I16), an
   interchange (here I10 and Lemma IND), and a start ratio 1 + O(b^(−1/9)) (paper line 254), whose b^(−1/9) is the
   high start: "M ≥ b^(−2/3)/2, δ = b^(−2/9), √δ = b^(−1/9)" (`EX/H3-SECTION8.md`). Lemma R's K = b^(1/3)/2 and
   η_b = K^(−1/3) are the same numbers: N²/b^(s₂) ≥ b^(−2/3). So the package's Lean follows the paper's §4 with the
   start parameter frozen at 10^(−13), and Theorem N4 restores the paper's rate for the package's weights.
3. **What carries over from P16.** P16's repair R4 states that for a bounded list of prescribed labels the start ratio
   at fixed depths is 1 + O_(T,H)(b^(−1/9)): high start from the paper's lines 71–75, low start from its Lemma Θ (a
   prescribed units digit of n³ can have probability ≍ b^(−1/3)). These are Lemmas B and LS here (2^⌊s/3⌋ in I11 is
   Lemma Θ's rate). P16 derives them from the paper's text, conditional on its list H3^int′; here they are derived
   from the package's Lean declarations. P16's device for the doubled labels (a finite state space, Proposition S,
   Lemma T) is replaced in the package by the token weights w_ν and the sign identity (`Low.sign_identity`,
   `Exterior.ratio_step`): the doubled labels are inside the test functions of both transfers (I9, I16 hold for
   every inventory with Π ≤ 4).
4. **What must be redone: nothing of ours.** No statement of P15, P16 or H3 is used in §3. What had to be redone is
   inside the package: one lemma (`ready`) with a parameter, and the bookkeeping of the constants.
5. **What our record adds beyond the package [J].** P16 carries prescribed labels through the full exterior
   (conditional on the paper's statements); if the paper's §§5–8 are ever needed for a larger exposed set (for
   instance for the levels j growing with b, N7), that text and not Theorem N4 is the starting point.

## 6. What a Lean builder needs on top of the package

Same toolchain as the package (Lean 4.36.0; by `Z12/AUDIT-LEAN.md` [L] the package's nine dependency revisions equal
those of this program's packages). Nothing below was compiled or type-checked; the signatures are sketches. In Lean
the real exponents of Lemma R are replaced by integer ones: K_s = 2^(⌊s/3⌋−3) and η_s = (1/2)^(⌊s/9⌋−1) satisfy
K_s·η_s³ ≥ 1, 2K_s·b^(s₂−1) ≤ N² and 2K_s·b^(s₃−1) ≤ N³ (from 2⌊sh/6⌋ ≥ s(s₂ − 1) + ⌊s/3⌋ − 2 and
3⌊sh/6⌋ ≥ s(s₃ − 1) + ⌊s/3⌋ − 2, which follow from 3(s₂ − 1) < h, 2(s₃ − 1) < h as in Lemma R, steps 1–3 [P]).
Since η_s ≤ 2^(17/9)·b^(−1/9) against η_b = 2^(1/3)·b^(−1/9), the Lean constant is larger than that of Theorem N4 by
a factor at most 2^(14/9) < 3 (so ε ≤ 6.2·10^11·b^(−1/9) there); the exponent 1/9 and the statement
`ExteriorEstimate p` are unchanged.

1. `LowReadyRate` (imports `LowBand`; replaces lines 384–597 of the generated `LowBand.lean`, about 215 lines):
   `span_bounds_rate : 2*K_s*b^(s₂-1) ≤ spanRoots^2 ∧ 2*K_s*b^(s₃-1) ≤ spanRoots^3`; `coeff_bounds`, `coeff_gap` with
   K a variable; `scale_box_rate (hK : 1 ≤ K*η^3) (hη : 2/b ≤ η) (hm : b^(d+11) ≤ M) (hl : K/b ≤ max |u| |v|) … :
   headScale b M η u v`; `ready_rate … (hl : d+13 ≤ B.L) : B.phaseReady d η_s`.
2. `LowHeadRate` (parametrized copy of `LowHeadInit.lean`, 172 lines; its `short_mass`, `bad_heads`, `head_initial`
   are `private` and must be restated): `bad_heads_rate : #bad ≤ 2d·(|F| + 2d)·360·η_s·#indices`;
   `head_initial_rate`; `head_band_rate : |Σ weight μ (B.heads g 0 0 i)/mass (size μ) b (2g) − #indices| ≤ ε_H(s)·#indices`.
3. `LowCompleteRate` (copy of `LowComplete.lean`, 198 lines; `len_range`, `same_lengths`, `band_lengths`,
   `band_roots`, `single_class` are `private`): `class_estimate_rate`, `high_law_rate : HighLawRate g 1152 t (ε_H s)`.
4. `LowExteriorRate` (uses `expose_low`, `high_first`, `mean_start`, `mass_one`, `decouple`, `full_sieve`,
   `guard_room`, `mass_half` as they are): `HighLawRate g T t ε` (the definition `HighLaw` with ε in place of 1/20);
   `low_first_rate`; `inventory_start_rate : |normalized ν_t 1152 − 1| ≤ ε_L(s)`; `independent_bound_rate`;
   `decouple_relative_rate : |Σ assignments − independent| ≤ (4/b^3)·expectedInjections`; `exterior_rate`.
5. `ExteriorLimit`: `exterior_estimate (h₀ : 0 < p.η) (h₁ : p.η ≤ 1/20) : Joint.ExteriorEstimate p` (one
   Archimedean step: ε(s) ≤ δ for large s); `uniform_count : UniformCount`; the instance of `from_three_estimates`.

**Size [J, from the package's module sizes].** The five modules whose numerals change have 139 (`LowInit`), 178
(`LowSieve`), 170 (`LowExterior`), 172 (`LowHeadInit`), 198 (`LowComplete`) lines, and the `ready` block 215; the
twelve hand-written `Low*` modules have 2094 lines, the five generated ones 7549. I estimate **700 to 900 new lines**
(about 200 + 180 + 200 + 180 + 80), no new mathematics, every proof a variant of an existing one. At the program's
measured rate for proving legs (300 to 900 lines in 10 to 40 minutes once the dependencies are built) that is 3 to 5
legs, **2 to 4 hours of agent work**; it depends on a finished build of the package's 494 modules on the build
machine (the audit's build; about 90 minutes of compile time by the audit's own estimate) and on that machine's Lean
lock. Risk: `omega` on the exponent inequalities of `span_bounds_rate` with s a variable inside the bound (the
original has the constant 140 there); if it fails, the two inequalities are short by hand.

## 7. Not checked, weak points, files

- **Everything in §3 rests on I1–I16 as read.** I read these statements as Lean text; I compiled nothing and ran
  nothing of the package. For I9, I11, I13, I14, I16 I read the statements and, in part, the proof scripts; I did not
  re-derive their mathematics (the low transfer, the leading-curve transfer and the leading-digit count are the
  analytic content, and they are the package's). If the audit finds that the package does not compile to these
  statements, §3 falls with them.
- **The generated modules** (`LowBand`, `LowHead`, `LowCurve`) were read in `Z12/audit-lean/gen39/` (our auditor's
  regeneration; equality with the package's hash list is the auditor's statement [L]).
- **The weakest step [J]: Lemma R with I14.** It is the only new mathematics, and it applies `head_start` with a
  parameter η_b far smaller than the 10^(−13) the package ever uses it with. I checked every hypothesis of the Lean
  statement of `head_start` against Lemma R, and the sizes against the three legal bands by hand (the smallest head
  coefficient is N²/b^(s₂) ≈ 64·b^(−2/3) in the band (2L, 3L − 1), against the required b^(−2/3)); the statement of
  `head_start` has no hidden lower bound on η beyond 1/b ≤ η³. A referee should re-read `headScale`, `head_start`,
  `block_card` and steps 1–3 of Lemma R first.
- **Second: the bookkeeping of Lemma C** (hypotheses of `leading_transfer` at d = g, A = 2, T = 3840) and of Lemma HL
  (the three (s₂, s₃) cases against `build_band`).
- **Not checked numerically at any base:** the theorem starts at b = 2^120000. `n4/consts.py` checks arithmetic only.
- **§4.2** uses proof bodies (`mixing_exponential`), not statements.
- **Not read:** the proofs of `Low.transfer`/`block_mix`, `leading_transfer`/`one_drop`, `head_event`/`leading_count`,
  `decouple` beyond one pass; `LowMix.lean`, `LowCoeff.lean`, `LowArithmetic`, `LowFourier` (statements used: none
  directly); the package's `scripts/low.py`.
- **Files of this assignment:** `Z12/N4-EXTERIOR.md` (this report); `Z12/n4/consts.py`, `Z12/n4/consts.out`. Nothing
  else was written; no file of another agent was edited.

## 8. Lean

### State and next step (Lean)

- 2026-12-24 06:13 UTC (`date -u` on the build machine). **Compiled, exit 0, axioms `propext`, `Classical.choice`,
  `Quot.sound` only (§8.1):** Theorem N4 (`exterior_rate`), `ExteriorEstimate p` for every 0 < p.η ≤ 1/20
  (`exterior_estimate`), and, **with the package's strip estimate as the only hypothesis**,
  `conj1 ∧ Tendsto observedRatio … (𝓝 4)`, `UniformCount`, and the two counts with the rate
  (4·10^12 + 12)·b^(−1/9) (module `N4.OfStrips`).
- **Not compiled: `N4/Final.lean` (47 lines) and `N4/Check.lean` (93 lines).** `Final` applies the four theorems of
  `N4.OfStrips` to the package's `Niceness.Audit.StripLayout.strips`, which is proved in the package's module
  `Joined`; `Check` imports `Final`. `Joined` was not built by the auditor's rebuild (474 of 498 modules at 06:13
  UTC; `Joined` is number 489 of its order). It is the ONLY package module still needed. I compiled no package
  module. Both files are written, reviewed, and copied to `~/research/n4-lean/src/N4/`.
- Nothing of mine runs or is queued on any machine. The hold file `~/research/keep-up.n4-lean` still exists, because
  two compiles of mine are still to come.
- Next, when `~/research/nice1-audit/done/Joined.ok` exists (two commands on the build machine, each waits for the
  shared lock, each 5 to 8 s of Lean):
  `cd ~/research/n4-lean && bash compile.sh N4/Final && bash compile.sh N4/Check`; then read
  `logs/N4/Final.status`, `logs/N4/Check.status` (EXIT 0 expected) and the axiom lines of `logs/N4/Check.log`
  (twenty-one lines, each `[propext, Classical.choice, Quot.sound]`); remove the hold file; correct this block and
  the table. If `Final` fails, the first thing to look at is the name `Niceness.Audit.StripLayout.strips` and its
  type against the hypothesis of `N4.actual_many_of_strips` (the package's `of_two_windows` accepts the same
  hypothesis: checked by an `example` in `N4.OfStrips`).

### 8.1 What is compiled

Build machine, Lean 4.36.0, one module per call of my wrapper `Z12/n4-lean/compile.sh` under the lock
`~/research/pr-lean.lock`; the package's modules are read from the auditor's `~/research/nice1-audit/build` through
`LEAN_PATH` and nothing is written there. Sources: `Z12/n4-lean/N4/` (copies in `~/research/n4-lean/src/N4/`, my
oleans in `~/research/n4-lean/build/N4/`, status and log of each compile in `~/research/n4-lean/logs/N4/`).

| module | lines | imports of the package | exit | wall, peak | results, all with the standard three axioms |
|---|---|---|---|---|---|
| `N4.ReadyRate` | 284 | `LowBand` | 0 | 7.4 s, 6636 MB | `ready_rate`, `bad_heads_rate` |
| `N4.HighRate` | 333 | `LowComplete` | 0 | 7.8 s, 6640 MB | `head_band_rate`, `high_law_rate` |
| `N4.ExteriorRate` | 234 | (through `N4.HighRate`) | 0 at the second compile | 6.2 s, 6608 MB | `exterior_rate` |
| `N4.ExteriorLimit` | 116 | `Bands` | 0 (twice; see §8.4) | 5.5 s, 6580 MB | `exterior_estimate`, `etaR_pow_nine`, `exterior_rate_base` |
| `N4.Main` | 72 | `Bands`, `TwoProducts`, `Ratio` | 0 (twice) | 4.5 s, 6587 MB | `three_estimates`, `main_of_products`, `uniform_of_products` |
| `N4.Rate` | 202 | (through `N4.Main`) | 0 at the first compile | 6.8 s, 6627 MB | `token_scale`, `count_rate_of_products` |
| `N4.OfStrips` | 100 | `PairedChoice`, `TwoWindows` | 0 at the first compile | 4.5 s, 6750 MB | `actual_many_of_strips`, `conj1_and_ratio_of_strips`, `uniform_count_of_strips`, `count_rate_of_strips` |
| `N4.Final` | 47 | `Joined` | NOT compiled (`Joined` not built) | | |
| `N4.Check` | 93 | (through `N4.Final`) | NOT compiled | | |

"The standard three" is the line `depends on axioms: [propext, Classical.choice, Quot.sound]`, printed by
`#print axioms` at the end of each module for each result named in the last column; every compiled module's log
has these lines and no other axiom. A text search of the nine sources for `sorry`, `native_decide`, `axiom`,
`unsafe`, `implemented_by`, `set_option`, `opaque`, `macro`, `elab`, `syntax`, `#eval` finds nothing. The modules
define three constants of their own (`N4.Kr`, `N4.etaR`, `N4.HighLawR`); none occurs in a final statement. Private
lemmas of the package are restated and proved again in my modules with the package's proofs (`same_lengths`,
`band_lengths`, `band_roots`, `exponent_cutoff`, with `short_mass` and `len_range`).

Package modules my compiled modules depend on, directly: `LowBand`, `LowComplete`, `Bands`, `TwoProducts`, `Ratio`,
`PairedChoice`, `TwoWindows` (all had their `.ok` marker when I compiled against them); `Final` adds `Joined`.

### 8.2 The statements

Copied from the sources. Where the source writes a full name, `Joint.`, `Circle.`, `Many.` below stand for
`Niceness.Audit.Joint.`, `Niceness.Audit.Circle.`, `Niceness.Audit.Many.`; nothing else is shortened.

`N4.ReadyRate` (Lemma R and Lemma B; `etaR s = 1/2^(s/9-1)` with natural division and subtraction):

    theorem ready_rate (B : LegalBand) {s d : ℕ} (he : B.b=2^s) (hs : 120000 ≤ s)
        (hc : B.step=B.b-1) (hf : B.CompleteBand) (hl : d+13 ≤ B.L) : B.phaseReady d (etaR s)
    theorem bad_heads_rate (B : LegalBand) {s d : ℕ} (he : B.b=2^s) (hs : 120000 ≤ s)
        (hc : B.step=B.b-1) (hf : B.CompleteBand) (hl : d+13 ≤ B.L) (hd : d ≤ 3840)
        {F : Finset ℕ} (hF : F.card ≤ 2308) :
        (((B.indices.filter fun i => ¬headOK B.b (range (2*d)) F (B.slots d) (B.root i)).card):ℝ)
          ≤ 27614822400 * etaR s * B.indices.card

`N4.HighRate` (Lemmas C and HL):

    def HighLawR {b : ℕ} (g T : ℕ) (t : Joint.Target b) (ε : ℝ) : Prop :=
      ∀ μ : Fin b → ℕ, μ ≤ Joint.inventory b t → b ≤ size μ + 2*T →
        |high μ g - (A b).card| ≤ ε * (A b).card
    theorem high_law_rate {b s g : ℕ} (hf : b ∈ powTwoFamily) (he : b=2^s) (hs : 120000 ≤ s)
        (hg : 3840 ≤ g) (hL : 2*g ≤ rootLen b) (hroom : 8*g ≤ b) (t : Joint.Target b) :
        HighLawR g 1152 t (200000000000 * etaR s)

`N4.ExteriorRate` (Theorem N4) and `N4.ExteriorLimit` (the rate without `etaR`, and the package's statement):

    theorem exterior_rate {b : ℕ} {p : Joint.Params} (h₀ : 0 ≤ p.η) (h₁ : p.η ≤ 1/20)
        (hf : b ∈ powTwoFamily) {s : ℕ} (hs : 120000 ≤ s) (he : b = 2^s)
        (hcut : 3840 ≤ Joint.guard p b) (t : Joint.Target b) :
        |(∑ n ∈ A b, Joint.assignments p b n t) -
          Joint.expectedInjections b (Joint.exteriorSize p b)| ≤
          1000000000000 * etaR s * Joint.expectedInjections b (Joint.exteriorSize p b)
    theorem etaR_pow_nine {b s : ℕ} (he : b = 2^s) : etaR s ^ 9 * (b:ℝ) ≤ 262144
    theorem exterior_rate_base {b : ℕ} {p : Joint.Params} (h₀ : 0 ≤ p.η) (h₁ : p.η ≤ 1/20)
        (hf : b ∈ powTwoFamily) (hb : 2^120000 ≤ b) (hcut : 3840 ≤ Joint.guard p b)
        (t : Joint.Target b) :
        ∃ ε : ℝ, 0 < ε ∧ ε^9 * (b:ℝ) ≤ 262144 ∧
          |(∑ n ∈ A b, Joint.assignments p b n t) -
            Joint.expectedInjections b (Joint.exteriorSize p b)| ≤
            1000000000000 * ε * Joint.expectedInjections b (Joint.exteriorSize p b)
    theorem exterior_estimate {p : Joint.Params} (h₀ : 0 < p.η) (h₁ : p.η ≤ 1/20) :
        Joint.ExteriorEstimate p

`N4.Main` and `N4.Rate` (hypotheses: the package's two product statements):

    theorem three_estimates (hf : Circle.ActualFar) (hm : Circle.ActualMany) :
        ∃ p : Joint.Params, 0 < p.η ∧ p.η ≤ 1/20 ∧
          Joint.Discrepancy p ∧ Joint.Mixing p ∧ Joint.ExteriorEstimate p
    theorem main_of_products (hf : Circle.ActualFar) (hm : Circle.ActualMany) :
        Niceness.conj1 ∧ Tendsto observedRatio (atTop ⊓ 𝓟 powTwoFamily) (𝓝 4)
    theorem uniform_of_products (hf : Circle.ActualFar) (hm : Circle.ActualMany) : UniformCount
    theorem count_rate_of_products (hf : Circle.ActualFar) (hm : Circle.ActualMany) :
        ∃ B : ℕ, ∀ b ∈ powTwoFamily, B ≤ b → ∃ ε : ℝ, 0 < ε ∧ ε^9 * (b:ℝ) ≤ 262144 ∧
          |((niceList b).length : ℝ) - mainTerm b| ≤ 1000000000003 * ε * mainTerm b ∧
          ∀ p ∈ swaps b, |4 * (profileCount b p.1 p.2 : ℝ) - mainTerm b| ≤
            1000000000003 * ε * mainTerm b

`N4.OfStrips` (compiled; one hypothesis, the strip estimate, in the form of the package's `of_strips`):

    variable (strips : ∀ x, 0 < x → x < 1 → ∀ r,
      Many.LocalizedStep (Many.middle x) (Many.middle (Niceness.Audit.stripNext x)) r)
    theorem actual_many_of_strips : Circle.ActualMany
    theorem conj1_and_ratio_of_strips :
        Niceness.conj1 ∧ Tendsto observedRatio (atTop ⊓ 𝓟 powTwoFamily) (𝓝 4)
    theorem uniform_count_of_strips : UniformCount
    theorem count_rate_of_strips : (the statement of `count_rate_of_products` above, from `∃ B` on)

`actual_many_of_strips` is the package's `Many.actual_many_localized` applied to its
`UpperLayout.upper_estimate`, `PairedLayout.paired` and the strip estimate at `a = PairedLayout.radius`: the
ingredients of its own chain `of_strips`, `of_two_windows`, `of_many`. The far statement is its `Core.actual_far`.
The package states neither `ActualMany` nor `Discrepancy p` as a theorem without hypotheses, so both are assembled
here from its theorems. `N4.OfStrips` ends with `example`s, every constant by its full name, which compiled:

    example : Niceness.Audit.UniformCount := N4.uniform_count_of_strips strips
    example : Niceness.conj1 ∧
        Tendsto Niceness.Audit.observedRatio (atTop ⊓ 𝓟 Niceness.powTwoFamily) (𝓝 4) :=
      N4.conj1_and_ratio_of_strips strips
    example (p …) (h0 …) (h1 …) (hd …) (hm …) (he …) :
        Niceness.Audit.Joint.from_three_estimates p h0 h1 hd hm he = N4.conj1_and_ratio_of_strips strips := rfl
    example : Niceness.Audit.of_two_windows (a := Niceness.Audit.PairedLayout.radius) (by …) (by …)
        Niceness.Audit.PairedLayout.paired strips = (N4.conj1_and_ratio_of_strips strips).1 := rfl

(an equation between two proofs type-checks only if their types agree: the third line says that the type of my
theorem is the conclusion type of the package's `from_three_estimates`; the fourth that the package's own reduction
takes the same hypothesis).

`N4.Final` (NOT compiled; no hypotheses; each is the theorem of `N4.OfStrips` applied to
`Niceness.Audit.StripLayout.strips`):

    theorem actual_many : Niceness.Audit.Circle.ActualMany
    theorem conj1_and_ratio :
        Niceness.conj1 ∧ Tendsto observedRatio (atTop ⊓ 𝓟 powTwoFamily) (𝓝 4)
    theorem uniform_count : UniformCount
    theorem count_rate :
        ∃ B : ℕ, ∀ b ∈ powTwoFamily, B ≤ b → ∃ ε : ℝ, 0 < ε ∧ ε^9 * (b:ℝ) ≤ 262144 ∧
          |((niceList b).length : ℝ) - mainTerm b| ≤ 1000000000003 * ε * mainTerm b ∧
          ∀ p ∈ swaps b, |4 * (profileCount b p.1 p.2 : ℝ) - mainTerm b| ≤
            1000000000003 * ε * mainTerm b

`N4.Check` (NOT compiled) prints the axioms of twenty-one results and the package's definitions, and has:

    example (p : Niceness.Audit.Joint.Params) (h₀ : 0 < p.η) (h₁ : p.η ≤ 1/20) :
        Niceness.Audit.Joint.ExteriorEstimate p := N4.exterior_estimate h₀ h₁
    example : Niceness.Audit.UniformCount := N4.uniform_count
    example : Niceness.conj1 ∧
        Tendsto Niceness.Audit.observedRatio (atTop ⊓ 𝓟 Niceness.powTwoFamily) (𝓝 4) := N4.conj1_and_ratio
    example (p …) (h0 …) (h1 …) (hd …) (hm …) (he …) :
        Niceness.Audit.Joint.from_three_estimates p h0 h1 hd hm he = N4.conj1_and_ratio := rfl
    example : Niceness.conj1 := N4.conj1_and_ratio.1
    example : Niceness.conjecture_one = N4.conj1_and_ratio.1 := rfl

### 8.3 The written theorem and the Lean theorem

- **No step of Theorem N4 failed in Lean.** Lemma R with `head_start` at the small parameter was compiled first and
  went through at the first compile; so did the head, class and high-law layer. One compile failed: the first
  version of `N4.ExteriorRate` ("maximum recursion depth" at two places of `inventory_start_rate`). The cause was
  the numeral depth 1152 inside `mass b b (2*1152)`; the lemma now has the depth as a variable `T ≤ 1152`, as the
  package's `inventory_start` has it. The statement of `exterior_rate` did not change.
- **The Lean statement is Theorem N4 with larger constants and a rounded parameter, not another statement.**
  Written: ε(b) ≤ 2.1·10^11·b^(−1/9) with η_b = 2^(1/3)·b^(−1/9). Lean: 10^12·`etaR s` with
  `etaR s` = 2^(−(⌊s/9⌋ − 1)) ≤ 4·b^(−1/9) (`etaR_pow_nine`), that is ε(b) ≤ 4·10^12·b^(−1/9). The thresholds
  (s ≥ 120000, guard ≥ 3840) and the depths (1152 low, 3456 to 3840 high) are the written ones.
- **The rate came out as a stated theorem.** For the exterior count: `exterior_rate`, `exterior_rate_base`. For the
  two counts of `UniformCount`: `count_rate_of_strips` (compiled; `count_rate` in `N4.Final`): relative error at most
  (4·10^12 + 12)·b^(−1/9) for all large b of the family. `N4.Rate` runs the bodies of the package's
  `mixing_exponential`, `pointwise_of_tokens`, `main_of_parts` and `uniform_of_projection` at one base with the
  accuracies as variables: the mixing step and the discrepancy step each cost 1/(b − 1) relative, the exterior step
  10^12·`etaR s`. This replaces the "from proof bodies" caveat of §4.2 by a compiled statement. The threshold `B` of
  `count_rate` is not explicit (it contains the thresholds of the package's `permutation_l1` and `Discrepancy`).

### 8.4 Record of this part

- Compiles of mine on the build machine (wrapper PIDs, queue times UTC): 35910 at 05:34:31 `ReadyRate` (exit 0);
  38861 at 05:42:53 `HighRate` (exit 0); 40647 at 05:46:18 `ExteriorRate` (exit 1); 41815 at 05:48:55 `ExteriorRate`
  (exit 0); launcher 44721 at 05:57:12 with 44724 `ExteriorLimit` (exit 0) and 45168 `Main` (exit 0); launcher 47935
  at 06:05:35 with 47939 `ExteriorLimit` (exit 0; an unneeded hypothesis of `etaR_pow_nine` removed and
  `exterior_rate_base` added), 48391 `Main` (exit 0) and 49032 `Rate` (exit 0); 50228 at 06:11:20 `OfStrips` (exit
  0, in the foreground). Eleven Lean runs, each under the lock, 4.5 to 7.8 s. I killed nothing and started nothing
  else there. One call blocked on my own launcher 47935 with `tail --pid` (no loop, no sleep).
- On ivory: two runs of `Z12/n4/names.py` (text scan of the package for name clashes between the namespaces my
  modules open; output `Z12/n4/names.out`; none among the names used); one text splice of this section.
- Slips against the rules: (1) the load of ivory was read in the same command as the run, not before it, for
  `n4/consts.py` (first part) and for the two `n4/names.py` runs; (2) one `sleep 1` inside an ssh call at my first
  compile, to read the queue file; not repeated; (3) between 05:57 and 06:08 I read the status files of queued
  compiles about ten times in short calls instead of blocking once.
- Changed that I did not create: nothing. The package folder, `Z12/audit-lean/` and `~/research/nice1-audit/` were
  read only.
- Files of this part: `Z12/n4-lean/compile.sh`, `Z12/n4-lean/N4/{ReadyRate,HighRate,ExteriorRate,ExteriorLimit,
  Main,Rate,OfStrips,Final,Check}.lean`, `Z12/n4/names.py`, `Z12/n4/names.out`; on the build machine
  `~/research/n4-lean/` and the hold file `~/research/keep-up.n4-lean`.
