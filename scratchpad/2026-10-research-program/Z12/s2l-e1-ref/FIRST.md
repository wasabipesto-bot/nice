# FIRST: own derivations from the Lean text, before reading the report's proofs

Written after reading the report's statements (Theorem E, the field CF, Lemmas 3.1–3.4, Propositions 4.1–4.2, the
table of Part 5) and, inadvertently, the first lines of the proof of Proposition 2.1 ((a), (b): the choice ρ = 10⁻⁶η²),
which sit between the statements. Everything below is read from the compiled text (tree plus the family patch).

## (i) How the compiled chain reads the sparse side; the weakest hypothesis

- `eventual_bounds_of_sites` fixes p := ⟨rate, η₀⟩, rate = 100000001, where (η₀, 0 < η₀ ≤ 1/20, Mixing Φ p) comes out
  of the existential `mixing_exponential Φ rate` (it calls `permutation_l1 Φ C`, so η₀ may depend on Φ and is not
  known). The SAME p is then used in: `h.bridge p` → `sparse_of_bridge` → `SparseEstimate Φ p (density p)`;
  `discrepancy_of_original` → `discrepancy_of_character` → `common_of_character` (sparse, `far_of_actual`,
  `many_of_actual`, all at this p) → `discrepancy_of_products` → `Joint.Discrepancy Φ p` → `fixed_of_discrepancy`;
  `hM p rfl h0.le le_rfl (1/5)` (mixing at the same p); `h.exterior h0 h1` (exterior at the same p).
- Reader of the sparse estimate: only `common_of_character`, which passes `SparseComparison (functional p b) Phased ρ`
  (ρ = density p = η/(32·depth)) to `Contour.common_of_split` and from there to `near_bound`. `near_bound` applies it
  only to the branches `branch W G S` with |S| ≤ (ρ/2)b, and every such branch equals ONE mask χ off T ∪ S (W = χ off
  T, G's values only on S), bounded masks on T ∪ S, |T ∪ S| ≤ ρb. It wants e^(−100b) per branch and pays
  Σ_S 2^|S| ≤ 3^b over ALL S, so it ends at e^(−98b).
- Weakest hypothesis that still gives the discrepancy bound (with `near_bound` restated): for some ρ > 0 and c₁ with
  c₁ > (the log-rate of Σ_(|S| ≤ ρb/2) 2^|S|)/b, for all large b ∈ Φ (threshold uniform in the test), for every f
  bounded by 1 with f_i = χ off a set of size ≤ ρb for ONE phased χ: ‖functional p b (wordProduct f)‖ ≤ e^(−c₁b).
  Mask-by-mask characters (the compiled `SparseComparison`) are not needed; a single χ suffices. Any c₁ above the
  subset cost works, because the large-|S| branches are paid by `ManyEstimates` at a rate chosen afterwards (rate c₁ + 2
  or more), and everything downstream of `CommonEstimate` sees only an existential (c, ρ) with 0 < c ≤ 1.
- Nothing about p beyond 1 ≤ C₀ and 0 ≤ η ≤ 1/20 is used by `far_of_actual`, `many_of_actual`,
  `discrepancy_of_products` (whose `coefficient_from_products` quantifies over every p with 0 ≤ η ≤ 1/20 inside its
  threshold). So the field must be available at C₀ = rate and at the unknown η₀ ∈ (0, 1/20]: in effect at every η in
  that interval.

## (ii) The comparison functional, from its definition

`functional p b` (a ℂ-linear map on functions of words Fin b → Fin b):
  F ↦ |A_b|⁻¹·[ Σ_(n∈A_b) F(sample b (word b 2 3 n)) − Σ_(n∈A_b) Σ_(z∈strings p b n) weight p b n z · F(sample b (rewritten p b n z)) ].
`word b 2 3 n` = digits(n²) ++ digits(n³), least significant digit first, length b on A_b (so position i < L₂ is
digit i of n², position L₂ + j is digit j of n³); `sample` reads the list into Fin b → Fin b. On a product test
F = wordProduct f = Π_i f_i(x_i): actual average minus the guard-projected model average (weights `weight` =
kernel on the two cores, strings z = the rewritten cores; `guard p b` = ⌊3η·⌊(b+3)/5⌋⌋).

## (iii) Subset cost and the near case at a budget

Own bound: for 0 < σ ≤ 1, Σ_(|S| ≤ σb) 2^|S| ≤ Σ_S 2^|S|·σ^(|S|−σb) = σ^(−σb)(1 + 2σ)^b ≤ exp((σ ln(1/σ) + 2σ)b).
(At σ = ρ/2 the exponent is (ρ/2)ln(2/ρ) + ρ.) The sharper entropy bound exp((H(σ) + σ ln 2)b) also holds but needs a
binomial estimate. Plan for the near case: keep `near_bound`'s decomposition f = W + 2G (W = f on T, χ off T;
G = 0 on T, w off T), expand with `expansion_bound`, split S by |S| ≤ (ρ/2)b: (a) small S: branch = χ off T ∪ S with
|T ∪ S| ≤ ρb, use the budget field: total ≤ e^((t(ρ) − c₁)b); (b) large S meeting T: product 0; (c) large S missing T:
every position of S carries w (`Uniform t d`), use `ManyEstimates` at density ρ/2 and rate A = c₁ + 2: total
≤ 3^b e^(−Ab) ≤ e^(−c₁b). Then CommonMask at ρ₁ = min(ρ′, ρ/2) and c = min(c_f, 1, δ/2), δ = c₁ − t(ρ), for
b ≥ 2 ln 2/δ; far case by `FarEstimate` at ζ = 2·cutoff(t, d) (from `far_of_actual`), near case by
`near_decomposition` (needs `¬ Far u ζ`, [NeZero b]).

## (iv) Can the transfer predicate hold at b = 2ℓ?

`TransferRate b N`: for all (u, k, r) with 12 ≤ u, 80u ≤ r, r + 16u ≤ 192u, k + 1 = 16u there is S ≤ b^u with
`ActiveCount (b^(k+1)) (b^k) S` and 111·20^(4(r+k+1))·N² ≤ S. `ActiveCount B K S`: for every pair p with
¬(B | p₁K ∧ B | p₂K), S·#{x < B : B | 2p₁x + 3p₂x²} ≤ 2B (`speed`). At b = 2ℓ, ℓ odd, take p = (ℓ^(k+1), 0):
B ∤ p₁K since b ∤ ℓ^(k+1); the count is #{x < b^(k+1) : 2^k | x} = 2ℓ^(k+1), so S ≤ 2^(k+1). At (u, k, r) =
(12, 191, 960) (admissible: 960 ≥ 960, 1152 ≤ 2304, 192 = 16·12) this forces 111·20^4608·N² ≤ 2^192, false for N ≥ 1.
At N = 0, S = 0 works. So the predicate is false at every N ≥ 1, in particular at the N ≥ 1000b that
`independent_bound_of` requires.

## (v) The exterior's independent bound; what h₁ asserts; who reads the predicate

`independent_bound_of` (b ≥ 512, 0 < N, `TransferRate b N`, 1000b ≤ N, 1152 ≤ g, 8g ≤ b, t = none ∨ Even b, the start
at depth 1152, `HighLaw g 1152 t`) concludes |mixed ν g g − a| ≤ a/10, a = |A_b|, ν = inventory. Steps: hh (HighLaw at
μ = ν) gives high ν g ≤ 2a; h₁: |mixed ν g g − mixed ν g 1152| ≤ 2a·(1/1000), from `high_first_of` (bound high·b/N,
the ONLY use of `TransferRate` and of N) and b/N ≤ 1/1000; h₂ (`low_first`, HighLaw): ≤ (11/10)(a/20); h₃ (start):
≤ a/100. Final linarith: h₁ + 0.055a + 0.01a ≤ a/10, so any h₁ ≤ 0.035a closes it. `exterior_of` adds
`decouple_relative` (b ∈ Φ, b ≥ 512: ≤ expected/100) and `guard_room`; `exterior_bound_of` adds `high_law` (b ∈ Φ,
2^s ≤ b, s ≥ 120000, 3840 ≤ g, 2g ≤ rootLen b, 8g ≤ b); `exteriorSite_of` chooses B = max(B₀, 2^120000, 5K) with
K > 3840/(3η). Nothing else on that path reads the predicate. The compiled `exteriorSite_const` is the same body with
h₁ from `high_first_const` (components ≥ 2^1024), which is the template for replacing h₁ by another bound.
The start lemma usable at b = 2ℓ is `inventory_start_large` at q = ℓ (ℓ ≠ 2, b = 2ℓ ≤ ℓ^10): it needs
30 ≤ s, 2^s ≤ b and 8(1000(2T+10)² + 1) ≤ 2^⌊s/30⌋; at T = 1152 the left side is 42 836 768 008 < 2^36, so
s ≥ 1080 suffices for every T ≤ 1152 (the left side increases with T).
