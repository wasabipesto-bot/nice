# EX-B: check of the full-permutation rational-phase lemma (Lemma 2 of turn 3)

*Written 2026-12-23 04:45 UTC by checker EX-B, alone. Labels: **[V]** verified by me (how stated); **[R]** read only;
**[S]** a source's claim, unchecked; **[J]** my judgement. Source: `ADVISOR/2026-12-23-exist.astra63-3.txt` §A4 (the
outside model's Lemma 2 and proof), the paper's §5, §16, §17 and §10 "Consequences" (2e). Scripts and outputs: `EX/b/`.*

**Verdict.**
1. **Holds, with changes**: hypothesis "max_(1≤h<b) |φ_E(h/b)| ≤ ε₀(C, μ)" with M ≥ μb (o(1) is enough); the real-frequency
   step must use an L²-truncated expansion (plain ℓ¹ interpolation needs bias o(1/log b)); the bound is actually O(b⁻²).
   In the application, D′ is *not* typical deterministically (the ends remove ≈ 4 % of D). My repair, a pointwise large-sieve
   bound together with the paper's (2e), handles atypical D′ in both directions.
2. **New to me** (no literature search). It is the paper's §5 extended from t = o(b) to a full permutation, with the
   denominators dividing b − 1 excluded; the tools are standard (swaps, the large sieve, centered-digit coding).
3. **Between it and existence**: Lemma F′ (unproved, and its known enemy stands); the (log b)^(−1/3) decomposition's
   F(r) step; the sparse comparison for complex weight-b^(o(1)) factors uniformly in θ. Lemma 2 on its own says nothing
   about actual roots.

## 1. The statement, self-contained

- b prime power → ∞ (the lemma itself only needs b ≥ 3; primality is not used). e(x) = exp(2πix).
- **Alphabet.** E ⊆ {0,…,b−1}, |E| = M, M ≥ μb for a fixed μ > 0. φ_E(t) = M⁻¹ Σ_(d∈E) e(td) for real t.
  **Fourier-typical**: max_(1≤h<b) |φ_E(h/b)| ≤ ε₀, where ε₀ = ε₀(C, μ) > 0 is a sufficiently small constant (any
  bias that tends to 0 is enough).
- **Frequency set** (paper §16/§17): Q = ⌊e^(Cb)⌋ (the paper uses C = 10⁸). Θ = the reduced fractions modulo 1 with
  denominator ≤ Q and coprime to b, 0 included. Θ contains all a/(b − 1), 0 ≤ a < b − 1.
- **Block value.** σ is a uniform bijection from the positions {0,…,M−1} onto E, and S_σ = Σ_(j<M) b^j σ(j).
- **Claim.** Σ over θ ∈ Θ with (b − 1)θ ∉ ℤ of |E_σ e(θ S_σ)| = o(1), uniformly over every E as above, as b → ∞
  with C, μ fixed. The proof gives O(b⁻²) + e^(−cb + o(b)).
- **Use.** The paper's projection on the core y (M = L − 2G digits) applied to the bijection indicator is
  Π_core 1_bij(x, y, z) = 1[ends injective into D]·(M!/b^M)·Σ_(θ∈Θ) e(θy)·E_σ e(−θS_σ), with E = D′ (the labels of D left by
  the two ends and guards). The on-congruence frequencies give (b − 1)·1[y ≡ ΣD′ mod b − 1]. **[V, by hand]**: mean over
  y′ of 1_bij(y′)e(−θy′) = (#bijections/b^M)·E_σ e(−θS_σ), and b^j ≡ 1 mod (b − 1).

## 2. The proof, line by line

| step | claim | status |
|---|---|---|
| 0 | the shift θ ↦ θ + a/(b − 1) changes E_σ e(θS) by the unit e(aΣE/(b − 1)) | **[V]** b^j·a/(b − 1) ≡ a/(b − 1) mod 1. Also seen in the data: equal top values at 23/64, 55/64, 9/64 for b = 31 (differences ½ = 15/30) |
| R1 | real-frequency bounds: sup_(‖t‖≥u/b) \|φ_E(t)\| ≤ 1 − c_u, and sup_(‖t‖≥v) \|φ_E(t)\| small | **[V, repaired]**. Expand e(td) on ℤ/b: the coefficient at h is K(t − h/b), with K(x) = b⁻¹Σ_(d<b) e(xd). The h = 0 term gives \|K(t)\| ≤ sin(πu)/(πu) + o(1) = 1 − Ω(u²) (or ≤ 1/(2bv)); the terms with 0 < \|h − h₀\| ≤ H cost bias·O(log H); the tail costs (b/M)^(1/2)·O(H^(−1/2)) by Cauchy–Schwarz. So a *small constant* bias is enough. The plain ℓ¹ "interpolation" in the source loses a log b factor (Σ_h \|K\| ≍ log b) and would need bias o(1/log b); the source's second option ("fixed-length Fourier expansion") is the correct one |
| R2 | removing ≤ ξM labels keeps typicality | **[V]** deterministic: \|φ_R\| ≤ (\|φ_E\| + ξ)/(1 − ξ) |
| D1 | dense case: ≥ ηb disjoint position pairs with ‖β_j − β_j′‖ ≥ u/b. Condition on the unordered label pairs; the orders are independent fair swaps; the factor ≤ \|1 + e(γ(d − d′))\|/2 | **[V]** given all the other assignments the 2^(#pairs) orders are equally likely; E over a uniform 2-subset of R of \|1 + e(γΔ)\|/2 ≤ ((1 + \|φ_R(γ)\|²·\|R\|/(\|R\| − 1))/2)^(1/2) ≤ 1 − c by R1, R2. Successive exposure of ≤ ξM labels gives e^(−c′b) |
| D2 | two reserved blocks of length ℓ, b^ℓ > 10Q²; the large sieve gives Σ_θ \|B_i(θ)\|² ≤ (1 + o(1))b^ℓ/ℓ! | **[V]** θ ↦ b^s θ is injective on Θ (denominators coprime to b) and the images are Q⁻²-separated; the ℓ! words are distinct integers < b^ℓ with weights 1/ℓ!; large sieve (X + δ⁻¹)Σ\|a_n\|². b^ℓ/ℓ! = exp(O(C b log log b/log b)) = e^(o(b)). Given (A₁, A₂, the rest), the three orderings are independent, so \|E\| ≤ e^(−c′b)·E\|B₁\|\|B₂\| and Cauchy–Schwarz over θ. The rest alphabet loses only 2ℓ = o(b) labels |
| S1 | otherwise all but < 2ηb phases lie within u/b of one α (maximal matching) | **[V]** the unmatched positions are pairwise within u/b |
| S2 | two consecutive such phases force ‖(b − 1)α‖ ≤ (b + 1)u/b; after subtracting a/(b − 1), all those phases are within 3u/b of 0 | **[V]** β_(j+1) = bβ_j mod 1; the deviation is ≤ u/b + (b + 1)u/(b(b − 1)) < 3u/b |
| S3 | a nonzero c_j = bβ′_j − β′_(j+1) forces \|φ_E\| ≤ o(1) + 2πv at j or j + 1 | **[V]** if ‖β′_(j+1)‖ ≥ v, use R1. Otherwise β′_j is within v/b of c_j/b with 0 < \|c_j\| ≤ (b + 1)/2 < b, so a nonzero grid frequency, and the Lipschitz error is 2πv. Two good neighbours give \|c_j\| ≤ 3u + 3u/b < 1, so c_j = 0: the k nonzero codes involve bad positions only, so k ≤ 4ηb |
| S4 | private reservoirs: groups of 1 distinguished + h reservoir positions; the group factor is ≤ \|mean_G e(γd)\| + O(hu); the conditional expectation is ≤ ε + O(ξ + h^(−1/2) + hu) | **[V]** the reservoir phases are dropped at a cost of ≤ 2π·3u each; a uniform (h + 1)-subset of R has E\|mean − φ_R\| ≤ (h + 1)^(−1/2) (variance without replacement ≤ with replacement); the internal orders are independent given the group label sets. ≥ k/2 distinct distinguished positions (each is claimed by ≤ 2 codes), so \|E\| ≤ ρ^(k/2) (7). It needs h·k/2 reservoirs and t(h + 1) ≤ ξM: fine once η ≤ ξμ/(8h) |
| S5 | coding: P ≍ log b/C blocks of length ℓ′ = ℓ + O(1); for a fixed shift each block word determines θ′ and is nonzero off the congruence; Hölder gives ≤ (1 + 2bρ^(P/2))^(ℓ′) − 1 per shift | **[V]** θ′ = θ − a/(b − 1) has denominator coprime to b; distinct images are ≥ 1/(Q²(b − 1)) apart, hence +O(1) on ℓ. An all-zero block forces b^jθ′ ≡ 0, i.e. θ = a/(b − 1). k ≥ Σ_i wt_i and the map θ′ ↦ word_i is injective, so Hölder over the P blocks and extending each sum to all nonzero words is legitimate |
| S6 | ρ small in terms of C gives O(b⁻³) per shift and O(b⁻²) over the b − 1 shifts | **[V]** ρ^(P/2) = b^(−(M/b)·log(1/ρ)/(2(2C + 1))+o(1)); it needs log(1/ρ) ≳ 10(2C + 1)/μ. **Note [J]:** with the paper's C = 10⁸ this means ρ ≈ e^(−10¹⁰) and ε₀ smaller still, so the threshold in b is astronomical (ineffective, like the paper's) |
| order | ρ (from C, μ) → h → u → ξ, v → ε₀ → η → c′ (dense) → b₀ | **[V]** consistent; every choice is made before b → ∞ |

**Hypotheses on D used**: only M ≥ μb and the bias bound at the frequencies h/b. No inclusion bounds and no randomness
are used. [V]

**Necessity, seen in the data [V, exact]**: an alphabet inside one residue class mod g has S_σ constant mod g(b − 1), so
\|E\| = 1 at the off-congruence q | g(b − 1). Example: ap3 = {1, 4, 7, …}, \|E\| = 1.0000 at 1/9 (b = 31, 37, 43), 1/3
(b = 41, 47), 58/69 (b = 47). Such alphabets have φ_E(1/g) of modulus 1 and are excluded by R1.

**Does D′ from the paper satisfy it?** D (paper §8 step 5 / §9) has bias ≤ b^(−1/4) with conditional probability
1 − o(1) **[S, via our reader's map; §17 states it]**. D′ = D minus the 2G ≈ 0.04L + O(b/log b) labels of the ends and
guards. The deterministic bound gives only bias(D′) ≲ 0.04, far above ε₀, so **typicality of D′ must come from the law
of the ends** [V, arithmetic]. The source's remedy ("insert the restriction into the end test before the comparison")
would need the sparse comparison to accept the non-product test 1[D′ typical] on the guard digits. I do not think it does
as written [J]. **A simpler repair** [V, my argument, by reading]: the step needs no comparison.
- (a) The chain yields E[1_X Π_core 1_bij] with no condition on D′. Split it pointwise by typicality.
- (b) For every D′, the large sieve of D2 without the swap factor gives
  \|Π_core 1_bij\| ≤ 1[ends injective]·(M!/b^M)·1.1·b^ℓ/ℓ! = (M!/b^M)·e^(o(b)).
- (c) By (2e) of the paper **[S]** (any test 0 ≤ Ψ ≤ 1 of D and the two w-digit ends, w = G in range, absolute error
  e^(−ω(b))): Pr(X_D, ends injective, D′ atypical) = Pr(X_D)·Pr_(W*)(…) + e^(−ω(b)). Under uniform W*, D′ is a uniform
  M-subset of D, so the atypical part is ≤ (L)_(2G)/b^(2G)·2b·e^(−cε₀²b) (Hoeffding without replacement).
- (d) The atypical contribution is therefore e^(−Ω(b)) relative to the main term, in both directions, for D ∈ 𝒟.
  Atypical D (not D′) stay uncontrolled from above, as in the paper.

## 3. The experiment (exact counts)

- **Method** [V]. `EX/b/permphase.c` builds, for every q ≤ Q coprime to b, the exact int64 histogram of S_σ mod q over
  all M! bijections, by a subset DP. It then evaluates \|Σ_k N_k e(pk/q)\|/M! in double precision.
- **Checks.** Direct enumeration (`EX/b/brute.py`, all permutations) agrees at 6 frequencies on two alphabets (b = 31,
  M = 7 and 9). The on-congruence frequencies give \|E\| = 1 within 2.2·10⁻¹⁶ in all 118 runs.
- **Runs.** M4 (nice 19), 11 s CPU in all. Run 1 (`permphase.out`): b ∈ {31, 37, 41, 43, 47} × M ∈ {7, 8, 9} × 3 random
  alphabets, an interval, ap3 and D ∪ −D, plus M = 10 at b = 47. Run 2 (`permphase2.out`, `permphase3.out`): a
  fixed-density series (M/b ≈ 0.22), 4 random alphabets each, up to M = 13. Summary: `EX/b/analyse.py`.

**Fixed-density series**: mean over 4 random alphabets of Σ\|E\| over the off-congruence p/q with q ≤ Q.

| b, M | bias range | Q = 20 | Q = 60 | Q = 200 | Q = ⌊e^(0.1b)⌋ |
|---|---|---|---|---|---|
| 31, 7 | 0.50–0.76 | 3.21 | 18.9 | 167 | 3.53 (Q = 22) |
| 37, 8 | 0.54–0.70 | 1.84 | 10.8 | 78.4 | 5.24 (40) |
| 41, 9 | 0.49–0.71 | 1.55 | 7.93 | 35.6 | 7.93 (60) |
| 47, 10 | 0.56–0.60 | 0.67 | 3.11 | 19.2 | 9.20 (109) |
| 53, 12 | 0.44–0.56 | 0.55 | 1.61 | 6.98 | 6.98 (200) |
| 59, 13 | 0.40–0.51 | 0.31 | 0.69 | 3.07 | 6.13 (365) |

- **Kill criterion** (the sum does not decrease as the alphabet grows at fixed density): **not met at fixed Q**. The
  sums fall steadily, about 50× from M = 7 to 13 at Q = 200 [V].
- **With Q growing like e^(0.1b)**: the sum rises up to b = 47 and then falls. This is inconclusive, not a failure [J]:
  the lemma's regime needs bias ≤ a tiny constant and Q² ≪ e^(c·M), while alphabets of size 7–13 have bias 0.40–0.76.
- **Where the mass sits** [V]: the largest terms are always at q | b² − 1 (period-2 phases, the proof's dense case).
  Their share of the Q = 200 sum grows to ≈ 0.9 at b = 59. Their maximum falls from ≈ 0.2–0.6 (M = 7) to ≈ 0.04–0.08
  (M = 13), about geometrically in M, as D1 predicts.
- **Structured alphabets** [V]: the interval gives single terms up to 0.93 (period 2), with sums otherwise like the
  random ones. ap3 and one D ∪ −D (all labels ≡ 2 mod 3 by chance) give \|E\| = 1 off the congruence (the necessity above).
- **What the test can and cannot show** [J]: it confirms the mechanism (which frequencies are large, decay in M,
  invariance under shifts by a/(b − 1), necessity of typicality). It cannot test the asymptotic claim: its constants
  (ρ ≈ e^(−10¹⁰) at C = 10⁸) are unreachable.

## 4. The consequence, and what it does and does not give

- **Checked** [V]: for E = D′ typical, pointwise,
  Π_core 1_bij = 1[ends injective]·(M!/b^M)·((b − 1)·1[y ≡ ΣD′ mod b − 1] + O(b⁻²)).
  On roots in A_b ∩ X with injective ends the congruence holds automatically: the digit sum of n² and n³ is ≡ b(b − 1)/2
  ≡ Σ all labels, the exterior uses [b]∖D, and the ends use D∖D′. That gives (M!/b^M)((b − 1) + o(1)).
- **The factorial bookkeeping** of the source (model count (b − 1)·b!/b^b): read, consistent [R].
- **Unconditional corollary** (true, about permutations only) [V]: for typical E, every q ≤ e^(Cb) coprime to b, and
  g = gcd(q, b − 1), S_σ mod q is within o(1) in total variation of the uniform law on {s ≡ ΣE mod g}, uniformly in q.
  (TV ≤ ½ Σ over the off-congruence k mod q of \|E e(kS/q)\|.)
- **What it does not give** [J]: anything about actual roots. The step E[1_X 1_nice] ≈ E[1_X Π_core 1_bij] is the
  whole chain: the torus formula, the uniform decomposition, the sparse comparison for complex low-weight factors, and
  **Lemma F′** for the dense terms. Without it, "the projected count is at the model rate" is an identity about the
  operator Π. It is not existence in any sense that concerns nice numbers.
- **Still unproved between Lemma 2 and existence**:
  - (i) Lemma F′, whose four-window resonance is the open danger (EX-A's question);
  - (ii) the remainder bound F(r) ≤ (log b)^(−1/4) of the (log b)^(−1/3) decomposition, which the liaison only skimmed;
  - (iii) the sparse comparison (§17 (4)–(6)) for factors s_θ of weight b^(o(1)) at all core positions, uniformly in θ.
    The liaison read the localisation as fine.

Lemma 2 itself, with the changes above, is no longer an obstacle [J].

## Machine use

ivory: two brute-force checks (< 5 s each, under the wrapper, load ≤ 0.11), plus parsing. M4: `~/claude/ex/b/`, one
process, nice 19, 11 s in all. Nothing under /tmp. Nothing of mine left running on either host (checked 04:45 UTC).
