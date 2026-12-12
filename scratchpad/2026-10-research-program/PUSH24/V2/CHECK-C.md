# CHECK-C: referee C on `PUSH24/V2/PROOF.md` §7 (Lemmas 7.1–7.6) and §9, at the proof's real parameters

Referee C worked alone, 2026-12-12 10:28–10:47 UTC (times from `date -u`), with no subagents, no Lean and no network.
All code is my own, written from PROOF.md's definitions, in `P/PUSH24/V2/checkC/`: the library is `cc.py`, the
scripts are `c1`–`c5`, and their outputs are the `*.txt` files. I read CHECK-A.md and CHECK-B.md first and then
read §§0–9 of PROOF.md. I neither ran nor imported the code of A, B or the author. All arithmetic is exact
(`fractions.Fraction`, integers). Floats appear only in printed summaries and in the Monte-Carlo test c4.

## 1. Verdict

**§7 and §9 are sound. I found no ERROR and no GAP.** I re-derived every inequality and constant of Lemmas 7.3–7.6
and of §9. I then evaluated the construction **at the proof's real m** for b = 20, 24, 26, 30, 39, 49, 76 and 216.
At these parameters the system is non-singular. The solution t* lies 0.0002–0.007·ρ from t⁰, while the proof needs
less than ρ/2. ‖F − F^id‖₁ is 30–300 at b = 20 over 25 decades of m, against the bound 842. The only part that
cannot be instantiated is the lift choice for composite b − 1 at m ≈ 10⁴⁸⁺. Its mechanism was checked exactly, its
variance was checked by experiment, and the argument is a complete existence proof for each base separately.

Two SLIPs, neither affecting the result:
- S1: §9 step 2 imposes the composite-case threshold on m for every b, including b − 1 prime.
- S2: the size estimate in §10 is too small by a factor of order 10³·p². It is never used.

**What I would sign for the whole theorem, given CHECK-A and CHECK-B:** Theorem C for every b ≥ 20 with IC(b),
hence **Theorem A (conj5 with b₀ = 216) for all b ≥ 216, composite b − 1 included**, and Theorem B. The label should
say: written proof; three independent AI referees; §7/§9 evaluated exactly at the real m for 8 bases; the
composite-case lift choice is existential (second moment) and was not instantiated at scale; no human reading; not
formalised. I see no reason to restrict the claim to b − 1 prime. The composite case adds exactly one probabilistic
lemma, 7.4, and that lemma is correct as written.

## 2. What §7 and §9 define (as I reconstructed them)

- **Offsets and chamber.** The proof works in the normalised offsets t = x/V ∈ ℝ^q with q = b, around the nominal
  point t⁰ of Definition 5.1. Here t_j⁰ = 3/20 + (j − 1)σ + ε₀(4^{j−1} − 1), with σ = (3/20)/(⌊5p/4⌋ + 1/4) and
  ε₀ = σ·4^{−(q+2)}, and ρ = ε₀/12.
  - The box is 𝒦_ρ = {|t − t⁰|_∞ ≤ ρ}.
  - The chamber is 𝒬_Θ = {(V, x): multiples of P, x/V ∈ 𝒦_ρ, ε₀V ≥ 2Θ}.
  - On 𝒬_Θ the order of all sums of at most 3 offsets is frozen. That order defines the formal gaps g of a column,
    |𝒢| ≤ C(q + 3, 3).
- **True map F (Lemma 7.2).** N(n) = Vα + Σ_j x_jβ_j + E exactly on 𝒬_Θ, and F(t) := α + Σ t_jβ_j.
  - F is a sum over the 5(m + 1) columns of per-column probability vectors Γ.
  - α and β depend on the macro data only (strings, lifts, H_c). E depends on the high part.
- **Ideal map.** F^id(t) = m(2S(t) + 3u), with S from Definition 5.3, u = (2u⁽¹⁾ + u⁽²⁾)/3, and F^id(t⁰) = (5m/b)·**1**.
- **System.** 𝔅τ′ = Π((5/b)**1** − G(t⁰)), where:
  - 𝔅 = Π[β_1 … β_p] is p × p (it drops digit p and t_q);
  - G = F − F^id;
  - t*_q = z.
- **Parameters, as functions of b only.**
  - ι = (1 + 3/(A_*)_0)/ε, with ε = 1/20.
  - η = ρ/(24bι).
  - m = 2(p − 1)M₀ ≥ max(24ιp²/ρ, 3b·C(q + 3, 3)/η² + 1, 8). The first term comes from Lemma 7.5; the second from
    Lemma 7.4.
  - k does not enter §7. In §9 it fixes r (the residue from feasibility), λ ≡ kb (mod 5), j ≡ W (mod (m + 1)P) and
    V = (W − j)/(m + 1) ≥ V₀.
- **Where "m ≈ 4^b" enters.** Only through 1/ρ ≈ 100p·4^{p+3} in Lemma 7.5's crude control of the slope defect, by
  2c₂/ρ. In the composite case it enters through 1/η² ≈ 16^p.
  - The actual values are m = 3.2·10²³ (b = 20, Lemma 7.5 alone).
  - §9 as written takes 3.3·10⁴⁹ (b = 20), 7.4·10⁵⁷ (b = 26) and 5.4·10²⁹⁵ (b = 216).

## 3. Lemma by lemma

| statement | verdict | how |
|---|---|---|
| Def. 7.1 (chamber, formal gaps, |𝒢| ≤ C(q + 3, 3), λ_g ≥ ε₀/2) | correct | read; the order at t⁰ is strict in exact arithmetic for all 8 bases (c2, c5: 1,771 … 1,726,669 sums sorted, all distinct, max < 1) |
| 7.2 (exact affine formula, slopes independent of the high part, Σ F_c = 5(m + 1)) | correct | read (A and B tested it on real integers); my column bookkeeping reproduces Σ F = 5(m + 1) exactly (7 + 12 boundary columns) |
| column formulas (i), (ii) | correct | read; for prime p, (ii) collapses to Σ_l (t_{l+1} − t_l)·Σ_i ω(δ_i^{(l)}) (formal gaps of one state partition it) |
| 7.3 (‖F − F^id‖₁ ≤ 2p² + 5p + 25 + 3bηm ≤ 3p² + 3bηm on 𝒦_ρ) | correct | every term re-derived (square p(p − 2) + 3 per band, 7 boundary; cube (p − 1) + (2p + 1) + bηm per band, 12 boundary); evaluated at real m (§4) |
| 7.4 (lifts by second moment; prime p: L = 0) | correct | expectation (Lemmas 2.4 (d), (e), 3.8), independence at distance ≥ 2, Var ≤ 3m/4 < m, Chebyshev, union over ≤ 3b·C(q + 3, 3) triples: each line checked; mechanism tested exactly and by Monte Carlo (§4.4) |
| 7.5 (𝔅 invertible, \|𝔅⁻¹r\|_∞ ≤ (ι/m)‖r‖₁, t* ∈ 𝒦_{ρ/2}) | correct | constants: ‖𝔈‖ ≤ ιc₂/(mρ) ≤ 1/4 exactly when m ≥ 24ιp²/ρ and η ≤ ρ/(24bι); \|τ′\| ≤ (ι/m)(5 + c₂) ≤ ρ/6 + ρ/8 = 7ρ/24; checked at real m (§4) |
| 7.6 (rounding: \|θ_j\| ≤ P/2, \|N_c − k\| ≤ B_*) | correct | e₁ ≥ ‖r‖₁ (\|ΣE\|·p/b ≤ ‖E‖₁); \|τ\| ≤ ρ/8; ρ/2 + ρ/8 + P/(2V) ≤ ρ with V ≥ 4P/ρ; x_q handled through β_q; last coordinate from the coordinate sum |
| §9 order of choices, K(b), proof of Theorem C | correct, not circular | B_* from the macro data → J = (p + 1)(p + 2)B_* → n_s = 2pJ → T_r, Θ_r → V₀ → K(b); V ≥ V₀ + P from kb ≥ 5(m + 1)(V₀ + P) + 5T_max + 5j_max + 5; P \| V from j ≡ W mod (m + 1)P; v ∈ Λ by length and digit sum; \|a_c\| ≤ (p + 1)(p + 2)B_* ≤ J (Lemma 2.7 bound re-derived) |

**(a) Non-singularity.**
- *Condition on m:* m must be at least the threshold, with no arithmetic condition, and the proof excludes no
  particular m. It does not need to.
- *Proof of invertibility:* it is **proved**, not assumed, for every b with IC.
  - J has the explicit inverse of Lemma 5.4 (c), which needs only (A_*)_0 > 0 and ε ≠ 0.
  - 𝔅 = 2mJ(I + 𝔈) with ‖𝔈‖ ≤ 1/4.
- *Referee B's singular systems:* they occur at m = 36, 72 and 288, below the threshold, when the strings of two
  adjacent states coincide for small M₀. I reproduce all three (c3: M₀ = 1, 2, 8 singular).
- *At real M₀:* adjacent state strings differ by about 0.1·M₀ blocks (c2: "all distinct" at every base). At the
  proof's m, max|𝔅_K⁻¹|·m = 65.8 at b = 20, against the proof's ι = 1127. That is twice the inverse of J, as it
  should be.

**(b) Inside the chamber.**
- *The proof's bound:* \|t* − t⁰\| ≤ (ι/m)(5 + c₂). The worst constant is c = ι(5 + 842) ≈ 9.5·10⁵ at b = 20.
- *Measured:* c ≈ 1.2·10³ at b = 20 (c3), from \|t* − t⁰\| = 0.108ρ at m = 3.6·10²⁰. This is the "c/m with
  c ≈ 1,000–2,300" of the earlier kill test, and the proof's constant is about 800 times conservative.
- *Rigorous entry into 𝒦_{ρ/2}:* t* enters at m ≈ 3.6·10²⁰ at b = 20, about 900 times below the m of Lemma 7.5, and
  at m ≈ 1.4·10²⁴ at b = 26 in the X̄ model (§4.2).
- *Rounding:* Lemma 7.6 adds at most ρ/8 + P/(2V) ≤ ρ/4, which fits easily.

**(c) Boundedness of ‖F − F^id‖.** The bound is uniform in m: every term in Lemma 7.3 is a count error of Lemma 4.1
(< p − 2 per symbol) or a fixed number of exceptional columns. There is **no limit**. The value oscillates with the
fractional parts of M₀λ_a.
- *Referee B's 180.5 → 277.2:* this is that oscillation. My bracket at m = 144 is [171.7, 209.7] and at m = 288 is
  [261.0, 299.0], both containing B's exact values. My known-part slope defect equals B's exactly: 219.921 and
  307.401.
- *Over 25 decades of m (b = 20):* the known part stays in [29.7, 296.2] (c3). Every unknown column moves it by at
  most 22. Bound 842.

**(d) Lemma 7.4 for composite b − 1.**
- *What is averaged:* L_0, …, L_{m−1} are independent and uniform on {0, …, 4p − 1}. For each triple (β, g, c),
  X_{β,g,c} = Σ_{i∈[3,m−1], p∤δ} f_i(L_{i−1} − L_i), with f_i = [π((ξ_i(0) + 3k′p(L_{i−1} − L_i))/d²)]_c/P ∈ [0, 1].
- *First moment:* E f_i = [ω_{k′}(δ_i)]_c, by Lemma 2.4 (d), (e). It holds for **every** ξ_i(0) in the coset, so it
  is not affected by the fact that ξ(0) depends on H_c^{(r)} and z_a.
- *Second moment:* Var ≤ m/4 + 2·m/4 < m. Then Pr(\|X − X̄\| > ηm) < 1/(η²m).
- *Union bound:* there are at most 3b·C(q + 3, 3) triples, so the failure probability is < 1 when
  m > 3b·C(q + 3, 3)/η².
- *Scope:* this is an existence proof **for each base b separately**, and per residue r (§9 step 4 picks lifts per r),
  not an average over b. Correct.

**(e) §9.**
- *Rounding and lattice class:* N − k**1** = Σ_{j≤p} θ_jβ_j with \|θ_j\| ≤ P/2, hence ‖k**1** − N‖_∞ ≤ B_*. It lies in
  Λ because the length is kb and the digit sum is r² + r³ ≡ k·b(b − 1)/2.
- *Switches against room:* the switches needed are \|a_c\| ≤ (p + 1)(p + 2)B_* ≤ J, against J available per type and
  direction. No room is needed: T is fixed before V, and V ≥ 2Θ/ε₀.
- *Counts after flipping:* all b counts equal k after Σ a_c d_c (Lemma 6.6).
- *Every feasible large k:* every feasible k ≥ K(b) is reached, with no restriction to a residue class.

## 4. At-scale evaluations (exact)

### 4.1 Method and its validation

F is split into three parts:
- **F_K**, the bulk square columns by formula (i) and the bulk cube (column, state) pairs with p ∤ δ by formula (ii).
  It is exact for prime p (orbit identity, Lemma 2.4 (f)); for composite p it equals X̄.
- **U_col**, the 19 boundary columns plus the bulk cube pairs with p \| δ. It is entrywise ≥ 0 with exactly known
  mass, and its slope in t_j is at most Λ_j := Σ_g \|∂λ_g/∂t_j\| (exact, from the frozen order).
- **U_dev**, present only for composite p: the lift deviation, bounded under (Lift_η) by bηm per band in value and by
  bηmΛ_j in slope.

The Lemma 4.1 strings are block-structured, so F_K is computed in closed form from the block multiplicities n_a.
That works at M₀ ≈ 10²¹–10²⁹³. 𝔅_K is then inverted exactly, and t* is bracketed by a rigorous perturbation bound
that covers every admissible unknown part.

Validation:
- The compressed evaluation equals a column-by-column evaluation from the explicit strings, exactly in constant and
  slopes, for b = 20 (M₀ = 1, 2, 4, 5), 26 (M₀ = 1, 3) and 39 (M₀ = 1) (c1).
- ω matches the closed form (1/p)(**1** − e_{p−a}) for b = 20 and 24.
- ι = 1127.43, 1329.40, 1430.64 and 2032.62 for b = 20, 24, 26 and 39 matches A; the min marginal (p − 1)·0.5888 at
  b = 20 matches B.
- B's exact values at m = 144 and 288 lie inside my brackets, and B's rank deficiency at m = 288 is reproduced.

### 4.2 Results at the proof's m (`c2_scale_out*.txt`, `c5_*.txt`)

| b (p) | m used | Lemma 4.1 max count error (< p − 2) | ‖F − F^id‖₁ at t⁰ (non-lift part; bound 2p² + 5p + 25) | 𝔅 | \|t* − t⁰\|_∞ / ρ (rigorous upper bound; need < 1/2) |
|---|---|---|---|---|---|
| 20 (19, prime) | 3.20·10²³ (Lemma 7.5, η = 0) | 10.4 < 17 | [233.5, 277.5] ≤ 842 | invertible, e = 3.4·10⁻¹⁷ | **2.9·10⁻⁴** (margin ×1,700) |
| 20 (19) | 3.33·10⁴⁹ (§9 as written) | 11.1 | 257.5 ± 22 (+ bηm term of the proof) | invertible | 7.3·10⁻³ (all of it the proof's own bηm allowance) |
| 24 (23, prime) | 1.72·10²⁶ | 17.5 < 21 | [210.1, 254.1] ≤ 1198 | invertible | **1.9·10⁻⁴** (×2,580) |
| 30 (29, prime) | 1.76·10³⁰ | 17.4 < 27 | [59.3, 103.3] ≤ 1852 | invertible | **8.0·10⁻⁵** (×6,200) |
| 26 (25, odd composite) | 7.37·10⁵⁷ | 21.8 < 23 | X̄ part 95.2 ± 22, + lift deviation ≤ 3bηm | invertible for every admissible deviation | 6.1·10⁻³ |
| 39 (38, even composite) | 1.62·10⁷⁵ | 20.0 < 36 | 1165.3 ± 22 ≤ 3103 | invertible | 4.6·10⁻³ |
| 49 (48, even, 3 \| p, 𝔤 ∈ {3, 6}) | 1.70·10⁸⁸ | 28.6 < 46 | 1799.0 ± 22 ≤ 4873 | invertible | 3.9·10⁻³ |
| 76 (75, odd, 3 \| p, 𝔤 = 3) | 4.06·10¹²² | 58.8 < 73 | 3019.1 ± 22 ≤ 11650 | invertible | 2.9·10⁻³ |
| 216 (215 = 5·43, b₀) | 5.39·10²⁹⁵ | 135.5 < 213 | 36707 ± 22 ≤ 93550 | ‖𝔈‖ ≤ 1.1·10⁻¹³⁰ | ≤ 0.0625 (Lemma 7.5's own route with measured γ; the bηm allowance alone gives ρ/16) |

Slope defect at the proof's m, against the proof's control 2c₂/ρ:
- b = 20: max_j ‖γ_j‖₁ ≤ 1.1·10⁴ against 7.1·10¹⁹ (η = 0).
- b = 216: 4.7·10⁴ in the known part.

The proof's route is therefore valid and very conservative. For composite p the margin is set by the term
3bηιm/m = ρ/8, which the proof budgets explicitly. The actual deviation should be about √m, not ηm (§4.4).

### 4.3 Trend over decades (`c3_scan_out.txt`, b = 20 prime, b = 26 in the X̄ model)

At b = 20, \|t*_K − t⁰\|/ρ falls like c/m: 10¹⁷ at m ≈ 10², 10¹² at 10⁷, 1.3 at 3.6·10¹⁹, 0.108 at 3.6·10²⁰ (first
rigorously inside 𝒦_{ρ/2}), 1.2·10⁻⁴ at 3.6·10²³. At b = 26 the corresponding m is 1.4·10²⁴. ‖G(t⁰)‖₁ stays
bounded throughout.

### 4.4 Lift selection, composite b − 1 (`c4_*.txt`)

- *Exact check:* Lemma 2.4 (d), (e) were verified exhaustively for every coset and every element at b = 26, 39, 49
  and 76. This covers d = p, d = 2p and 𝔤 = 3, 6. In particular E over lifts equals ω for any ξ(0).
- *Monte Carlo:* the deviation was measured with the real Lemma 4.1 difference lists, an adversarial ξ(0) per column
  (the coset element that maximises [π/P]_c − ω_c) and random lifts.
  - Without lifts, the per-column deviation reaches 0.16 (b = 26) to 0.98 (b = 49).
  - With lifts, max_c \|X_c − X̄_c\|/√m = 0.054–0.12 for m from 4.8·10³ to 4.8·10⁵. The Chebyshev scale is
    √(3/4) = 0.87.
- *Extrapolation:* at the proof's m (b = 26), ηm = 4.6·10³¹ ≈ 5·10² standard deviations. The lemma needs only the
  union bound. **The proof's choice of lifts at its m was not and cannot be carried out explicitly**; only the
  mechanism and the statistics were tested.

## 5. Findings

**ERROR:** none.

**GAP:** none. Points I checked because they looked like gaps and found closed in the text:
- ξ(0) depends on H_c and z_a. Lemma 2.4 (e) holds for every coset element, so the expectation is unaffected.
- Formal gaps that share a state and a column can have different ξ. The union bound runs over all g.
- Lifts change neither the square residues, nor the signs (C_i < 3p + 4p²), nor H_c's residue.
- The last coordinate (digit p) follows from Σ F_c = 5(m + 1) in Lemma 7.5 and from the coordinate sum kb in
  Lemma 7.6.

**SLIP:**
- S1. §9 steps 1–2 take η = ρ/(24bι) and the composite threshold 3b·C(q + 3, 3)/η² for every b. For prime p,
  Lemma 7.5 allows η = 0 and m ≈ 3·10²³ (b = 20); as written, §9 uses m ≈ 3.3·10⁴⁹. This is harmless because a
  larger m is admissible. CHECK-A's phrase "m ≈ 3·10²³ at b = 20" describes Lemma 7.5, not §9 as written.
- S2. §10's estimate "m > 3b·C(p + 4, 3)/η² ≈ p⁸·16^p·10¹¹" is too small by a factor of order 10³·p²: the exact
  value at b = 26 is 7.4·10⁵⁷ against 1.9·10⁵² from the formula, a factor of 3.8·10⁵. A correct form is ≈ 1.6·10¹⁴·p¹⁰·16^p (with ι ≈ 120p). The estimate
  is unused.

## 6. What I did not check

- The full F at real m: the boundary columns and the zero-δ cube columns were treated as unknown non-negative parts
  with exact mass and rigorously bounded slopes. They were not computed. Every conclusion above holds for every
  admissible value of them.
- (Lift_η) at the proof's m for any composite base: it is existential (second moment). Only its ingredients and
  statistics were checked, at m ≤ 4.8·10⁵.
- b = 216 by Lemma 7.5's route with ι, not by exact inversion of the 215 × 215 matrix.
- B_* and the switch count at real scale: reading only. B_* is of order P·m, which is finite, and nothing more is
  needed.
- Everything outside §7/§9 (§§1–6, 8, IC): relied on CHECK-A and CHECK-B, as instructed.
- No human reading, no formalisation, no k-nice number.
