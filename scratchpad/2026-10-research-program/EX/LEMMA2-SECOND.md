# EX-E: second reading of the full-permutation rational-phase lemma (Lemma 2 of turn 3)

*Written 2026-12-23 05:59 UTC by the second reader EX-E, alone. Labels: **[V]** verified by me (how stated); **[R]** read
only; **[S]** a source's claim, unchecked; **[J]** my judgement. Source: `ADVISOR/2026-12-23-exist.astra63-3.txt` §A4
(the outside model's Lemma 2, lines 141–270; a claim). Order kept: the source proof was read and judged step by step
(§2, first column) before `EX/LEMMA2-CHECK.md` was opened; the comparison is in §3. Sanity script: `EX/e/sanity.py`.*

**Verdict.**
1. **Holds with changes** (I agree with the first checker): bias hypothesis ≤ ε₀(C, μ) at the grid frequencies h/b with
   M ≥ μb; the real-frequency bounds need a truncated (fixed-length or L²-tail) expansion, not ℓ¹ interpolation; the
   dense swaps use only the first ≈ ξM pairs; the result is O(b⁻²) + e^(−cb+o(b)). No step fails.
2. The first checker's repair for atypical D′ (pointwise large sieve |Ξ| ≤ 1.1·b^ℓ/ℓ! = e^(o(b)) plus the paper's §10 (2e))
   is correct [V, by hand; (2e) itself R]. Its "+O(1) on ℓ" in S5 is unneeded but harmless. New to me.
3. `EX/CONDITIONAL.md` uses exactly the signed form below (H2 with μ = 1/6, step 5): covered. Between it and existence:
   Lemma F′, and the rest of the chain. This lemma says nothing about roots by itself.

## 1. The statement I would sign

Let b ≥ 3, e(x) = exp(2πix). Fix C > 0 and μ ∈ (0, 1]. For E ⊆ {0,…,b−1} with |E| = M ≥ μb put
φ_E(t) = M⁻¹Σ_(d∈E) e(td) (t real). Let Q = ⌊e^(Cb)⌋ and Θ = the reduced fractions modulo 1 with denominator ≤ Q and
coprime to b (0 included; Θ = −Θ; bΘ = Θ; every a/(b − 1) is in Θ). Let σ be a uniform bijection {0,…,M−1} → E and
S_σ = Σ_(j<M) b^j σ(j).

**Lemma.** There are ε₀ = ε₀(C, μ) > 0, c = c(C, μ) > 0 and b₀ = b₀(C, μ) such that for b ≥ b₀ and every such E with
max_(1≤h<b) |φ_E(h/b)| ≤ ε₀:

    Σ_(θ∈Θ, (b−1)θ∉ℤ) |E_σ e(θS_σ)| ≤ O(b⁻²) + e^(−cb + o(b)).

**Companion bound (no hypothesis on E).** For every E with M ≥ 2ℓ, ℓ = min{ℓ : b^ℓ ≥ 10Q²}:
Σ_(θ∈Θ) |E_σ e(θS_σ)| ≤ 1.1·b^ℓ/ℓ! = e^(O(Cb log log b/log b)).

Constants: ρ is fixed from (C, μ) by log(1/ρ) ≥ 12(2C + 1)/μ, then h, u, v, ξ, then the sparse threshold η, then ε₀,
then c (dense case), then b₀; all before b → ∞. Ineffective and astronomical at the paper's C = 10⁸ [J].

## 2. The proof, step by step (my verdict formed before reading the first checker)

Notation: β_j = b^j θ mod 1 (centered in (−½, ½]); the first checker's labels in brackets.

| step | source lines | my verdict |
|---|---|---|
| Shift [0] | 216–218 | **[V]** b^j ≡ 1 mod (b − 1), so θ ↦ θ − a/(b − 1) multiplies E e(θS) by the unit e(−aΣE/(b − 1)). Checked in exact arithmetic for the codes (sanity 1) |
| Real-frequency bounds [R1] | 192–194, 227 | **[V], repaired.** φ_E(t) = Σ_(h mod b) K(t − h/b)φ_E(h/b), K(x) = b⁻¹Σ_(d<b) e(xd) (identity checked numerically, sanity 2, error 6·10⁻¹⁵). The nearest grid term has \|K\| ≤ max(sin(πu)/(πu), ½), i.e. ≤ 1 − c_u when ‖t‖ ≥ u/b (h₀ = 0), and is multiplied by a bias ≤ ε₀ when h₀ ≠ 0; the other terms with \|h − h₀\| ≤ H cost ε₀·O(log H); the tail costs (b/M)^(1/2)·O(H^(−1/2)) by Cauchy–Schwarz and Σ_h\|φ_E(h/b)\|² = b/M. So sup_(‖t‖≥u/b)\|φ_E\| ≤ 1 − c_u/2 and sup_(‖t‖≥v)\|φ_E\| ≤ ε₀O(log H) + O((bH⁻¹/M)^(1/2)) + 1/(2bv): small for a small constant ε₀. A full ℓ¹ interpolation over all h costs log b and would need bias o(1/log b); the source's "fixed-length expansion" is the right reading |
| Removal [R2] | 194 | **[V]** \|φ_(E∖R)\| ≤ (\|φ_E\| + \|R\|/M)/(1 − \|R\|/M) |
| Dense swaps [D1] | 188–194 | **[V], small repair.** Given the unordered label pairs, the orders of disjoint pairs are independent fair coins; the pair factor has modulus \|cos(πγ(d − d′))\| with γ = β_p − β_p′, and E over a uniform 2-subset of the remaining labels is ≤ ((1 + \|φ\|²(1 + O(1/M)))/2)^(1/2) ≤ 1 − c by R1, R2 (concavity of √). Repair: use only the first ⌊ξM/2⌋ separated pairs so that R2 applies throughout; still e^(−c′b) |
| Two blocks, large sieve [D2] | 196–210 | **[V]** Given the label sets A₁, A₂ of two reserved blocks of ℓ positions, the three orderings are independent, so \|E e(θS)\| ≤ e^(−c′b)·E\|B₁(θ)\|\|B₂(θ)\|. B_i is a normalized sum over ℓ! distinct integers < b^ℓ at the frequency b^(s_i)θ; θ ↦ b^(s_i)θ is a bijection of Θ, which is Q⁻²-separated; large sieve: Σ_θ\|B_i\|² ≤ (b^ℓ + Q²)/ℓ! ≤ 1.1 b^ℓ/ℓ!; Cauchy–Schwarz over θ. Removing 2ℓ = o(b) positions destroys o(b) pairs. Sanity 3 (b = 11, M = 6, ℓ = 3, three alphabets) satisfies the bound, as it must (weak check) |
| Maximal matching [S1] | 214 | **[V]** fewer than ηb separated disjoint pairs ⇒ the unmatched positions (≥ M − 2ηb) are pairwise within u/b |
| Congruence of α [S2] | 214–218 | **[V]** two consecutive unmatched positions (they exist once 4ηb < M) give (b − 1)α ≡ δ′ − bδ, so ‖(b − 1)α‖ ≤ (b + 1)u/b; after the shift all unmatched phases are within 3u/b of 0 |
| Codes [S3] | 220–230 | **[V]** c_j = bβ′_j − β′_(j+1) ∈ ℤ, \|c_j\| ≤ (b + 1)/2. If c_j ≠ 0 then \|φ_E\| is small at j + 1 (if ‖β′_(j+1)‖ ≥ v, R1) or at j (β′_j within v/b of the nonzero grid point c_j/b: ≤ ε₀ + 2πv). Two unmatched neighbours force \|c_j\| ≤ 3u + 3u/b < 1, so k ≤ 4ηb. Each position is claimed by ≤ 2 codes, so ≥ k/2 distinct distinguished positions |
| Private reservoirs [S4] | 160–184 | **[V]** Group product = e(γσ(i))·∏(1 + O(u)) after removing the common phase 0; given its label set G (uniform (h + 1)-subset of the remaining labels, by symmetry, exposed successively), the internal order is uniform and independent of the rest, so the factor is ≤ \|mean_G e(γd)\| + O(hu), and E ≤ \|φ_remaining(γ)\| + (h + 1)^(−1/2) ≤ ε₀ + 2πv + O(ξ + h^(−1/2) + hu) =: ρ. Tower property over the groups; the rest has modulus ≤ 1. Needs (h + 1)k/2 ≤ ξM and hk/2 reservoirs among the unmatched: η ≤ ξμ/(8h). Gives (7): \|E e(θ′S)\| ≤ ρ^(k/2) |
| Coding and Hölder [S5] | 239–245 | **[V]** β′_(j₀) = Σ_(i<ℓ) c_(j₀+i) b^(−i−1) + β′_(j₀+ℓ) b^(−ℓ) (exact identity, sanity 1, 300 random θ′ at b = 13), so a block word fixes β′_(j₀) to within ½b^(−ℓ). For a fixed shift a the points b^(j₀)θ′ = b^(j₀)θ − a/(b − 1) are translates of distinct points of Θ, hence Q⁻²-separated: the word determines θ. An all-zero word gives ‖b^(j₀)θ′‖ ≤ ½b^(−ℓ) < 1/(Q(b − 1)), so b^(j₀)θ′ = 0 and (b − 1)θ ∈ ℤ, excluded (sanity 1: no violation). k ≥ Σ_p wt_p; Hölder over the P blocks and extending each sum to all nonzero words (≤ 2b values per letter) gives (1 + 2bρ^(P/2))^ℓ − 1 per shift |
| Final count [S6] | 245–247 | **[V], arithmetic** ℓ ≈ 2Cb/log b, P ≈ μ log b/(2C + o(1)), ρ^(P/2) = b^(−μ log(1/ρ)/(4C)+o(1)); with log(1/ρ) ≥ 12(2C + 1)/μ the per-shift sum is O(ℓ b ρ^(P/2)) = O(b⁻³), O(b⁻²) over the b − 1 shifts. The dense part is e^(−c′b + o(b)) |

**Hypotheses on E used** [V]: M ≥ μb and the bias at the grid frequencies h/b only. No randomness of E, no primality of b.

## 3. Comparison with the first checker (`EX/LEMMA2-CHECK.md`)

- **Agreement:** every step verified or repaired by both, with the same repairs: the bias hypothesis is a small
  constant ε₀(C, μ) (o(1) suffices); R1 by truncated expansion with an L² tail (the checker's form and mine are the same
  argument); only ≤ ξM labels are exposed in D1; bound O(b⁻²).
- **Difference 1 (minor):** in S5 the checker separates the shifted points by 1/(Q²(b − 1)) and lengthens ℓ by O(1).
  For a *fixed* shift the points are translates of Θ, so Q⁻² separation holds unchanged. The non-zero-word step needs
  only b^ℓ > 2Q(b − 1), which b^ℓ ≥ 10Q² already gives once Q ≥ b. The extra O(1) is harmless.
- **Difference 2 (bookkeeping):** the checker's exponent ρ^(P/2) = b^(−(M/b)log(1/ρ)/(2(2C + 1))) and mine agree up to
  the choice ℓ ≈ (2C + 1)b/log b vs 2Cb/log b. Same conclusion: log(1/ρ) ≍ C/μ.
- **Atypical D′ repair** [V, by hand]: (b) is the large sieve of D2 without the swap factor, valid for every alphabet and
  including the on-congruence θ, so |Π_core 1_bij| ≤ 1[ends inj.]·(M!/b^M)·1.1 b^ℓ/ℓ!. (c) uses the paper's §10 (2e)
  (`paper/Conjecture_3.md` line 1011: any test 0 ≤ Ψ ≤ 1 of D and the two w-digit ends, absolute error e^(−ω(b))) [R].
  1[ends injective into D]·1[D′ atypical] is such a test. Under W\*, given injectivity, D′ is a uniform M-subset of D.
  Hoeffding without replacement on the real and imaginary parts, from bias(D) ≤ b^(−1/4), and a union over h < b give
  ≤ 4b·exp(−M(ε₀ − b^(−1/4))²/4) = e^(−Ω(b)). That beats the e^(o(b)) of (b) [V]. The source's own remedy (putting the
  restriction into the end test before the comparison) is not needed; I agree with the checker [J] that it would
  burden the sparse comparison.
- **Necessity** (the checker's exact examples: alphabets in one residue class mod g give |E| = 1 off the congruence):
  consistent with my reading. Such E have |φ_E(1/g)| = 1 at a grid-near frequency and are excluded by the hypothesis [V,
  by reading their table; I did not rerun their C code].

## 4. The form used in `EX/CONDITIONAL.md` (its §2 H2 and §4 step 5–6 only)

- H2 is stated as in §1 above, with δ(b) → 0, C = 10⁸, μ = 1/6. m = L − 2G ≈ 0.96L ≈ 0.19b ≥ b/6 [V, arithmetic from
  the brief's L ≈ b/5].
- (5.1) Π_y 1_bij = 1[e inj.]·(m!/b^m)·Ξ, with Ξ = Σ_θ e(θy) E_σ e(−θS_σ) [V]: the y′ with 1_bij = 1 are exactly the m!
  values S_σ, and Π averages over all y′ < b^m.
- The on-congruence terms are (b − 1)·1[y ≡ ΣD′ mod b − 1], and the congruence holds on every root of A_b ∩ X_D with ends
  injective into D [V]. The use of −θ (Θ = −Θ) is fine [V].
- Atypical D′: |Ξ| ≤ Λ = 1.1 b^ℓ/ℓ! is the companion bound [V]. The Hoeffding constant 4b·exp(−m(ε₀ − b^(−1/4))²/4),
  c₁ = ε₀²/100, and the identity (m!/b^m)(L)_(2G)/b^(2G) = L!/b^L are correct [V].
- **Covered:** yes. CONDITIONAL needs only δ(b) = o(b), and the lemma gives O(b⁻²).

## 5. What this lemma does not give

It is a statement about uniform permutations of a fixed alphabet. A corollary that holds unconditionally: for typical E,
S_σ mod q is o(1)-close in total variation to uniform on its forced class mod gcd(q, b − 1), uniformly in q ≤ e^(Cb).
It says nothing about actual roots without the comparison E[1_X 1_nice] ≈ E[1_X Π_core 1_bij]. That comparison needs
Lemma F′ (open), the uniform decomposition, and the sparse comparison for low-weight complex factors (CONDITIONAL's
steps 2–4, not read by me) [J].

## Machine use

ivory only: one run of `EX/e/sanity.py` (exact fractions and double precision, under the rules' wrapper, about 2 s,
load 0.07). Nothing under /tmp, nothing on the M4, nothing of mine left running (checked 05:59 UTC).
