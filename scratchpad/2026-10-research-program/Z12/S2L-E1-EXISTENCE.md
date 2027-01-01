# S2L-E1: nice numbers at every large base b = 2ℓ, from three inputs (on paper, a candidate until refereed)

Author leg, 2027-01-01. Labels: **[P]** proved here; **[L]** read in the Lean text (declaration named); **[C]** compiled
(entry named); **[R]** read in a report and agreed; **[J]** judgement. Check script and output: `Z12/s2l-e1/checks.py`,
`checks.out` (arithmetic only, seconds, nice 19). No Lean was run. F₂ = {b = 2ℓ : ℓ an odd prime, ℓ ≢ 3 mod 5, b ≥ 8}.

**Note added by the research coordinator on 2027-01-01, 09:42 UTC (what changed after this text was written and refereed;
the text below is left as written).** (1) Parts 3 and 4 and the assembly of Part 5 are now compiled as two Lean modules on
the family tree and audited (`Z12/AUDIT-E2L.md`): the Lean theorem takes two named hypotheses, the field CF of Part 2 at
F₂ and the conclusion of Theorem N8 at F₂, and gives Theorem E. So where the text below says "not in Lean" of Parts 3–4,
read "in Lean since, as an implication from those two hypotheses". (2) Part 2 (Theorem 20′ gives CF) and the two
hypotheses themselves stay on paper. (3) Both inputs were refereed once more the same day: the major arcs under (H1)
(`Z12/S2L-A1-REFEREE-2.md`) and Theorem N8 (`Z12/N8-REFEREE-2.md`); no statement changed. So where the table below says
"one full referee" for A1 and "one referee" for N8, read "two". (4) Nothing else changes: no effective threshold; no
person has read any of it; the record is entry Z12.22 of `EXPERIMENTS.md`.

**Limits first.**
- **The proof closes on paper**, given (H1) Theorem 20′, (H2) Theorem N8 and (H3) the compiled family tree. I found no
  step that fails. Two points differ from the lead this leg was given:
  - The explicit choice ρ = min(2·10⁻⁶η, η/512) does not meet the entropy condition for every η: it fails for
    η below about 10^(−22 570) (`checks.out`; referee's bracket). The proof chooses η existentially, so this matters. Part 2 uses ρ = 10⁻⁶η², which works for
    every η ∈ (0, 1/20].
  - The compiled transfer predicate is not merely unsupplied at b = 2ℓ. It is **false** there, at every rate N ≥ 1
    (Proposition 4.1); the exterior sites need N ≥ 1000b.
- **Not claimed.** No effective threshold (B ≥ 2^120000, ineffective). No Lean proof of (H1), of (H2), of the restated
  consumer (Part 3) or of the exterior wiring with N8 (Part 4): those four pieces are on paper only. No person has read
  any of it. Of the inputs, (H1) and (H2) were refereed by AI referees only. This text was refereed once (`Z12/S2L-E1-REFEREE.md`), by an AI referee.

## Part 0. The statement

**Theorem E (on paper; a candidate).** There is B such that every b ∈ F₂ with b ≥ B has a nice number. Moreover
#nice(b) := |niceList b| ≥ (11/25)·mainTerm(b), where mainTerm(b) = |A_b|·(b−1)·b!/b^b [L `mainTerm`].

| input | content used | status |
|---|---|---|
| (H1) Theorem 20′ (`Z12/S2L-A2-MINOR.md` §2.1, on `Z12/S2L-A1-MAJOR.md`) | \|D(F)\| ≤ 2^(\|T\|/2)·2^(−κG) + e^(−100b) on 𝒞*(ρ), b ∈ F₂, b ≥ b₀ | on paper. A1's Theorem 3 and Cor. 3A: one full referee. A2: two referees, both repaired. It cites Theorem A (d = 2, 3) of `DAN12/C10U/PROOF.md`, read four times |
| (H2) Theorem N8 (`Z12/N8-LOW-TRANSFER.md` §4, entry Z12.11) | weighted drift ≤ 10⁻¹⁰·\|A_b\| at b = 2ℓ ≥ 2^8192 | on paper, one referee (`Z12/N8-REFEREE.md`). It cites Proposition TV, read twice |
| (H3) the family tree, commit `984c6ba` (entries Z12.19, Z12.20) | every declaration of Parts 1, 3–5 marked [L]/[C] | compiled; audited twice, the second audit at this commit; proofs read by nobody |
| Parts 2–4 here | interface, consumer at a budget, exterior through N8 | on paper here, refereed once (`Z12/S2L-E1-REFEREE.md`), **not in Lean** |

## Part 1. F₂ is a base family [P]

The family parameter is a structure `BaseFamily` with a carrier and three fields: b % 4 ≠ 3, b % 5 ≠ 1, 8 ≤ b
[L `BaseFamily`]. For b = 2ℓ with ℓ odd: b ≡ 2 (mod 4), so b % 4 ≠ 3. Since 2·3 ≡ 1 (mod 5), we have 2ℓ ≡ 1 (mod 5) iff ℓ ≡ 3 (mod 5),
which F₂ excludes. 8 ≤ b holds by definition. Each later field (`bandSite_any`, `upperSite_any`, `A_pos_family`,
`decouple_relative`, `high_law`, …) asks only b ∈ Φ for an arbitrary family Φ [L], so it holds at F₂.

## Part 2. The interface with (H1)

**The field CF(Φ)** (it replaces `Sites.bridge`; `BridgeInput` is false on F₂, entry Z12.13). The quantifiers come in this order:

  ∀ p (C₀ = `rate` = 100000001, 0 < η ≤ 1/20) ∃ ρ, c₁ (0 < ρ ≤ 1, t(ρ) := (ρ/2)·ln(2/ρ) + ρ < c₁) ∃ N
  ∀ b ∈ Φ (b ≥ N) ∀ f : Fin b → Fin b → ℂ (‖f_i(d)‖ ≤ 1) ∀ χ (`Phased`) ∀ T ⊆ Fin b (|T| ≤ ρb), f_i = χ (i ∉ T):
  |`functional p b` (`wordProduct f`)| ≤ e^(−c₁b).

Who chooses what: the proof chooses p, with η obtained from `mixing_exponential Φ rate` as an existential,
0 < η ≤ 1/20 [L]. So CF must hold for every such η. The supplier chooses ρ and c₁ after p, and then N. The consumer chooses
the test after N. So N is uniform in the test.

**Proposition 2.1 [P, given (H1) and the identification (f) below].** CF(F₂) holds.
*Proof.* Fix p with C₀ = 100000001 and 0 < η ≤ 1/20.
(a) *Constants.* C₀ ≥ 10⁸, so Theorem 20′ applies at this η. It applies at every η ∈ (0, 1/20], as the existential η requires.
Take κ = 1/8. Then κ′ = (κ + 5/32)/2 = 9/64 and ε = min(5/32 − κ′, 1/10) = 1/64, so the admissible range is
0 < ρ ≤ min(2·10⁻⁶η, εη/8) = 2·10⁻⁶η.
(b) *ρ and c₁.* Put ρ := 10⁻⁶η². Since η ≤ 2, ρ ≤ 2·10⁻⁶η, and 0 < ρ ≤ 1. For 0 < u ≤ 1 we have u·ln(1/u) ≤ √u: write u = s²,
so √u − u ln(1/u) = s(1 + 2s ln s) ≥ s(1 − 2/e) > 0. Apply it with u = ρ/2:
t(ρ) ≤ √(ρ/2) + ρ ≤ (7.072·10⁻⁴ + 5·10⁻⁸)·η < 7.08·10⁻⁴·η.
Let r := (0.6κη − ρ/2)·ln 2 ≥ (0.075 − 2.5·10⁻⁸)·η·ln 2 > 0.0519·η. So t(ρ) < r, with t/r ≤ 0.014 at every η by this bound;
the exact ratio is at most 1.1·10⁻⁵ (`checks.out`: η from 1/20 down to 10^(−10⁶)). Put c₁ := (t(ρ) + r)/2, so t(ρ) < c₁ < r.
(c) *Rate.* Here G = `guard p b` = ⌊3η·⌊(b+3)/5⌋⌋ [L `guard`, `rootLen`]. Since ⌊(b+3)/5⌋ ≥ (b−1)/5, G ≥ 0.6η(b−1) − 1. For |T| ≤ ρb:
2^(|T|/2)·2^(−κG) ≤ 2^(κ(1+0.6η))·e^(−rb).
(d) *Threshold.* **Claim [P]:** at C₀ = 100000001, κ = 1/8, ρ = 10⁻⁶η² and every fixed η ∈ (0, 1/20], the conditions
(b1)–(b12) of A2 §2.3 hold for all b ∈ F₂ beyond some b₀(η), and b₀ does not depend on F, T or χ. *Proof.* Use
ln H ≤ C₀b, ln B = (G/1000)ln b, ln τ = (G/(2·10⁵))ln b, w ≈ G/8, v ≈ G/2, L ≈ b/5, and 0.59ηb ≤ G ≤ 0.15L (large b).
In logarithms, after the corners of the floors, each condition reads α·b ln b − β·b − O(ln b) ≥ 0 (or is weaker), with
α > 0 fixed by η (α ∝ η where G carries the b ln b term, e.g. (b2), (b7), (b9), (b11)) and β fixed by C₀, η. Hence each
holds beyond some b_i(η), and b₀ := max_i b_i. ρ enters only (b8), as +(ρb/2)ln 2 against −(C₀/40 − 100)b, and (b11),
as +ρb ln b ≤ 5·10⁻⁸η·b ln b against the right side ≥ 2.95·10⁻⁶η·b ln b; in both a smaller ρ helps (as in Theorem 3's
ρ ≤ εη/8). The conditions involve only b, η, C₀, κ, ρ and the constant C of Theorem 3, never the test, so b₀ is uniform
in the test. Condition by condition: `Z12/S2L-E1-REFEREE.md` §3, checked here against A2 §2.3. Let N := max(b₀, ⌈ln(2^(1+κ(1+0.6η)))/(r − c₁)⌉, 1). For b ≥ N:
2^(κ(1+0.6η))e^(−rb) ≤ ½e^(−c₁b), and e^(−100b) ≤ ½e^(−c₁b), since c₁ < 1 and b ≥ 1. Hence |D(F)| ≤ e^(−c₁b).
(e) *Class.* A test of CF has every f_i bounded by 1 and f_i = χ off T. Here `Phased χ` means χ(d) = ξ·exp(iβd) with |ξ| = 1 and β real
[L `Phased`], i.e. χ(d) = ξ·e(β′d) with β′ = β/2π. So the test lies in 𝒞(ρ) ⊂ 𝒞*(ρ) of A1 Part 1. On T the masks are
arbitrary and bounded by 1, as Theorem 20′ allows. Positions are Fin b for both words together: `wordProduct f` is evaluated at
`sample b (word b 2 3 n)`, where `word` is the base-b digits of n² (least significant first) followed by those of n³ [L `word`,
`sample`]. This is A1's F = ∏_(p<b) f_p(w_p). The sets A_b agree [L `A` = `sieveRoots`]: length b and
n² + n³ ≡ b(b−1)/2 (mod b − 1).
(f) *Functional.* `functional p b F` = |A_b|⁻¹(Σ_(n∈A_b) F(word n) − Σ_n Σ_(z∈strings) weight(n,z)·F(rewritten n z)) [L].
- `rewritten` keeps the G low digits and the digits above G + W_j of n^j, and writes the W_j digits of z_j in between,
  where W_j = `width` = len(n^j) − 2G.
- The weight is b^(−W₂−W₃)·Σ_(θ,θ′∈Θ) cos 2π(θ(y₂−z₂) + θ′(y₃−z₃)), with y_j = `core` and Θ = `fractions` =
  {u/q : 0 ≤ u < q ≤ H, gcd(u,q) = gcd(q,b) = 1} and H = `height` = ⌊e^(C₀b)⌋ [L `kernel`, `weight`, `fractions`, `height`].
- Θ is invariant under θ ↦ −θ mod 1. So the sine part of the pair sum vanishes, and the cosine sum equals Σ e(·).
- Summing over z then gives O_F(n)·(P_ΘM₂)(y₂)(P_ΘM₃)(y₃). So `functional` is A1's D(F) with its 1/|A_b| normalisation
  [P, from the definitions read]. The A1 referee derived the same [R], and A2's referee B checked it numerically to 1.6·10⁻¹⁶ [R].
(g) *Guard.* A1 and A2 use G = ⌊3ηL⌋ with L = ⌊(b+3)/5⌋, and H as above. These are the Lean `guard` and `height`, which the
family patch leaves unchanged [L]. ∎

## Part 3. The consumer at a budget

The compiled consumer needs `SparseComparison` at e^(−100b) with a `Phased` mask at each position [L `near_bound`]. It is
replaced by four statements, each proved in full here. W(b, σ) := Σ_(S⊆Fin b, |S|≤σb) 2^|S|.

**Lemma 3.1 [P].** For 0 < σ ≤ 1 and every b: W(b, σ) ≤ e^((σ ln(1/σ) + 2σ)·b). At σ = ρ/2 the exponent is t(ρ)·b.
*Proof.* If |S| ≤ σb then σ^(|S|−σb) ≥ 1, because σ ≤ 1 and the exponent is ≤ 0. Hence
W ≤ σ^(−σb)·Σ_(all S)(2σ)^|S| = σ^(−σb)(1+2σ)^b ≤ e^(σ ln(1/σ)·b)·e^(2σb). ∎ (The compiled `subset_cost` uses the same tilt.)

**Lemma 3.2 (near bound with a budget) [P].** Let D be a linear functional on functions of words. Assume:
- (i) for every f bounded by 1 with f_i = χ′ off a set of size ≤ ρb, χ′ `Phased`: |D(∏f_i)| ≤ e^(−c₁b);
- (ii) for every f bounded by 1 with ≥ (ρ/2)b designated positions carrying `Small` masks: |D(∏f_i)| ≤ e^(−Ab).

Let f be bounded by 1 and |T| ≤ (ρ/2)b, and suppose f_i = χ + 2w off T, with χ bounded and `Phased` and w bounded and `Small`.
Then |D(∏f_i)| ≤ W(b, ρ/2)·e^(−c₁b) + 3^b·e^(−Ab).
*Proof* (the body of the compiled `near_bound`, with its final sum split). Put W_i = f_i on T and χ off T, and G_i = 0 on T
and w off T. Then f = W + 2G, and `expansion_bound` gives |D(∏f)| ≤ Σ_(S⊆Fin b) 2^|S|·|D(∏ branch_S)|, where branch_S
takes G on S and W off S [L `expansion_bound`, `branch`]. Every branch is bounded by 1 [L `branch_bounded`].
- If |S| ≤ (ρ/2)b: the branch equals χ off T ∪ S, and |T ∪ S| ≤ ρb. By (i) its term is ≤ e^(−c₁b), and these terms sum to ≤ W(b, ρ/2)·e^(−c₁b).
- If |S| > (ρ/2)b and S ∩ T ≠ ∅: the product contains a factor 0, so the term is 0.
- If |S| > (ρ/2)b and S ∩ T = ∅: every position of S carries w. By (ii) the term is ≤ e^(−Ab).
These last terms sum to ≤ Σ_S 2^|S|·e^(−Ab) = 3^b e^(−Ab) [L `subset_sum`]. ∎

**Lemma 3.3 (the common estimate) [P].** Let 0 < ρ ≤ 1 and t(ρ) < c₁. Suppose (i) of Lemma 3.2 holds for D = `functional p b`
at every b ∈ Φ beyond some N_s ("CommonEstimateAt"), and suppose `FarEstimate Φ p` and `ManyEstimates Φ p` hold. Then
`CommonEstimate Φ p` holds: ∃ c ρ₁, 0 < c ≤ 1, 0 < ρ₁, ∃ N, ∀ b ∈ Φ, b ≥ N: `CommonMask (functional p b) ρ₁ c` [L `CommonEstimate`].
*Proof.* Let δ := c₁ − t(ρ) > 0. Note δ ≤ c₁, since t(ρ) > 0.
1. `ManyEstimates` at density ρ/2 and rate A := c₁ + 2 > 0 gives t, d > 0 and M such that (ii) holds with `Small` = `Uniform t d`,
   for b ∈ Φ, b ≥ M [L `ManyEstimates`].
2. `FarEstimate` at ζ := 2·cutoff(t, d) > 0 gives ρ′ > 0, c_f > 0 and F [L `FarEstimate`].
3. Put c := min(c_f, 1, δ/2), ρ₁ := min(ρ′, ρ/2) and N := max(N_s, M, F, ⌈2 ln 2/δ⌉, 1).
Let b ∈ Φ with b ≥ N, let u be bounded by 1, and let |T| ≤ ρ₁b with f = u off T.
- *Far case* (u `Far` at ζ): |T| ≤ ρ′b, so the far estimate gives ≤ e^(−c_f b) ≤ e^(−cb).
- *Near case:* `near_decomposition` gives u = χ + 2w, with χ bounded and `Phased` and w bounded and `Uniform t d` [L]. Since |T| ≤ (ρ/2)b,
  Lemmas 3.2 and 3.1 give ≤ e^(t(ρ)b−c₁b) + 3^b e^(−(c₁+2)b) ≤ e^(−δb) + e^(−c₁b) ≤ 2e^(−δb), using 3 ≤ e². Finally
  2e^(−δb) ≤ e^(−(δ/2)b) ≤ e^(−cb), because b ≥ 2 ln 2/δ. ∎
**Where the entropy condition enters:** only in the near case, as W(b, ρ/2)·e^(−c₁b) ≤ e^(−δb). It is stated in tilt form:
t(ρ) − H(ρ/2) − (ρ/2)ln 2 = (1 − ln 2)ρ/2 + O(ρ²) > 0, so the tilt form is slightly stronger than the entropy form, but it needs
no binomial estimate.

**Lemma 3.4 (nothing downstream reads the rate) [L].** `discrepancy_of_products` takes `CommonEstimate Φ p` and
`ManyEstimates Φ p` [L]. `CommonEstimate` is an existential over (c, ρ) with 0 < c ≤ 1 and 0 < ρ, so no later step can see c₁.
Every later use needs only 0 < c ≤ 1 (`coefficient_from_products`, `contour`, `coefficient_rate`) [L; R `Z12/S2L-R1-CONSUMER.md` Q2].

**Replacements and the compiled facts used unchanged.**
- Lemma 3.2 replaces `near_bound`. Lemma 3.3 replaces `common_of_split` and `common_of_character`.
- `Joint.Discrepancy F₂ p` = `discrepancy_of_products` applied to Lemma 3.3 and to `many_of_actual`. This replaces
  `discrepancy_of_original`, which needed `SparseEstimate`.
- Used unchanged [L]: `expansion_bound`, `branch_bounded`, `subset_sum`, `near_decomposition`, `phased_norm`.
- Also used unchanged:
  - `ManyEstimates F₂ p` ⇐ `many_of_actual` (hypotheses 1 ≤ C₀, 0 ≤ η ≤ 1/20, `ActualMany F₂`) ⇐ `actual_many_of`
    (`Many.Top F₂ (upper radius)`) ⇐ `upperSite_any F₂`.
  - `FarEstimate F₂ p` ⇐ `far_of_actual` (the same constants, `ActualFar F₂`) ⇐ `Core.actual_far_of` (`BandSite F₂`)
    ⇐ `bandSite_any F₂`.
  Each holds for every family, because the family enters only as b ∈ Φ [L hunks; C Z12.19, Z12.20]. C₀ = 100000001 ≥ 1 and
  0 < η ≤ 1/20 hold for the chosen p.

## Part 4. The exterior through (H2)

**Theorem N8 [R, on paper, one referee].** Let b = 2ℓ ≥ 2^8192, t a target with inventory ν, and 1152 ≤ g with 8g ≤ b. Assume
`HighLaw g 1152 t` and |`normalized` ν j − 1| ≤ 1/100 for 974 ≤ j ≤ 1152. Then
|mixed ν g g − mixed ν g 1152| ≤ 10⁻¹⁰·|A_b|.
**Where it enters:** the step h₁ of `independent_bound_of` and of nothing else. In the compiled exterior, h₁ is the only
reader of the transfer predicate [L `independent_bound_of`, whose line h₁ calls `high_first_of` with `TransferRate b N`].

**Proposition 4.1 [P, on the Lean definitions].** For b = 2ℓ and every N ≥ 1, `TransferRate b N` is false (at N = 0 it
holds trivially with S = 0, but every exterior site asks 1000b ≤ N). Hence
`exteriorSite_of`, `exteriorSite_comp` and `exteriorSite_of_start` cannot serve F₂. So does `exteriorSite_const`, whose
condition "every whole component ≥ 2^1024" fails at the component 2.
*Proof.* `TransferRate b N` says: for all u, k, r with 12 ≤ u, 80u ≤ r, r + 16u ≤ 192u and k + 1 = 16u, there is S with
S ≤ b^u, `ActiveCount (b^(k+1)) (b^k) S` and 111·20^(4(r+k+1))·N² ≤ S [L].
Here `ActiveCount B K S` says: for every pair p with ¬(B | p₁K ∧ B | p₂K),
S·#{x < B : B | 2p₁x + 3p₂x²} ≤ 2B [L `ActiveCount`, `speed`].
Take (u, k, r) = (12, 191, 960), which satisfies the constraints, and p = (ℓ^(k+1), 0).
- b^(k+1) | ℓ^(k+1)·b^k iff b | ℓ^(k+1), which is false because ℓ^(k+1) is odd. So p is admissible.
- b^(k+1) = 2^(k+1)ℓ^(k+1) divides 2ℓ^(k+1)x iff 2^k | x. So the count is b^(k+1)/2^k = 2ℓ^(k+1), and S ≤ 2^(k+1) = 2^192.
- But 111·20^4608·N² > 2^192 whenever N ≥ 1. ∎
(Brute force at b = 6, 10, 14, 22 with k = 1, 2 gives exactly the count 2ℓ^(k+1): `checks.out`.) The ℓ-part of p is
killed, and the 2-part alone saves only 2^(k+1). This is the 2-adic obstruction of entry Z12.10 in the predicate's own terms.

**The discrepancy 0.035 against 2/1000.** The Lean line h₁ of `independent_bound_of` states
|mixed ν g g − mixed ν g 1152| ≤ 2·a·(1/1000), with a = |A_b| [L]. This is the compiled statement. The final step,
|mixed ν g g − a| ≤ h₁ + (11/10)(a/20) + a/100 ≤ a/10, would accept any h₁ ≤ 0.035a, which is N8 §0's figure: it is the
weakest value the arithmetic admits, not the Lean statement. N8's 10⁻¹⁰a is below both.

**Proposition 4.2 (the exterior at F₂) [P, given N8; the wiring is not compiled].** For every p with 0 < η ≤ 1/20 there is E
such that for every b ∈ F₂, b ≥ E, and every target t (b is even, so every t is allowed):
5|Σ_(n∈A_b) assignments − expectedInjections| ≤ expectedInjections.
This is the field `ExteriorSite F₂` [L].
*Proof.* Take K > 3840/(3η) and E := max(2^120000, 5K). Let b ≥ E, s := ⌊log₂ b⌋ ≥ 120000 and g := `guard p b`.
(i) *Guard.* rootLen b ≥ K, so g ≥ 3840. By `guard_room` (b ≥ 512), 8g ≤ b and 4g + 4 ≤ rootLen b − 2, hence 2g ≤ rootLen b [L].
(ii) *High law.* `high_law` holds under 2^s ≤ b, 120000 ≤ s, 3840 ≤ g, 2g ≤ rootLen b and 8g ≤ b, so it gives `HighLaw g 1152 t`
[L; C, for every family].
(iii) *Start at depths 974–1152.* This step uses `inventory_start_large` [L] with q = ℓ. Its hypotheses:
- ℓ ∈ primeFactors(2ℓ) and ℓ ≠ 2;
- b ≤ (ℓ^(v_ℓ(b)))^10 = ℓ^10, true because v_ℓ(2ℓ) = 1 and 2ℓ ≤ ℓ^10;
- 30 ≤ s, 2^s ≤ b;
- 8(1000(2T+10)² + 1) ≤ 2^⌊s/30⌋.
The left side of the last one increases with T. At T = 1152 it is 42 836 768 008, which lies between 2^35 and 2^36. So every
T ≤ 1152 is covered once ⌊s/30⌋ ≥ 36, i.e. b ≥ 2^1080 (`checks.out`). Hence |`normalized` ν T − 1| ≤ 1/100 for
974 ≤ T ≤ 1152 [P on the Lean statement]. Depth 974 is N8's least depth: j = i − n(i) = 974 at i = 1153 (n = 179), and j is
non-decreasing in i (`checks.out`; N8 §4 [R]).
(iv) *N8's other hypotheses.* b = 2ℓ ≥ 2^8192. 1152 ≤ g and 8g ≤ b hold by (i). ν = `inventory b t` has D ν ≤ 4 and
size ν = b [L `inventory_bound`, `inventory_sum`]. So N8 gives h₁ ≤ 10⁻¹⁰a.
(v) *The body of `independent_bound_of` with this h₁* [L]:
- `HighLaw` gives |high ν g − a| ≤ a/20;
- `low_first` and the start at 1152 give |mixed ν g 1152 − ρ₁₁₅₂a| ≤ (11/10)(a/20);
- |ρ₁₁₅₂a − a| ≤ a/100.
So |mixed ν g g − a| ≤ (10⁻¹⁰ + 0.055 + 0.01)a < a/10.
(vi) *The body of `exterior_of`* [L]. Independent = mixed·mass(b, b, 4g) and expectedInjections = a·mass, so
|independent − expected| ≤ expected/10. `decouple_relative` (b ∈ Φ, b ≥ 512) adds ≤ expected/100. Then 5(1/10 + 1/100) ≤ 1. ∎ (Template: `exterior_const`, the same bodies, another h₁ [L].)

## Part 5. The assembly

The compiled path is `eventual_bounds_of_sites` → `many_nice_of_sites` / `every_large_base_of_sites` [L, C]. The changes:
`Sites.bridge` is replaced by CF (Part 2), `discrepancy_of_original` by Part 3's `discrepancy_of_products` form, and
`Sites.exterior` is supplied by Proposition 4.2. Each remaining line is word for word.

| declaration | hypotheses | why they hold on F₂ |
|---|---|---|
| `mixing_exponential F₂ rate` | 1 ≤ rate | compiled for every family; gives 0 < η₀ ≤ 1/20 and `Mixing F₂ p` for p = ⟨rate, η₀⟩ [L, C] |
| Part 3 → `Joint.Discrepancy F₂ p` | CF(F₂) at p; `ActualFar F₂`; `ActualMany F₂` | Prop. 2.1; `bandSite_any`; `upperSite_any` |
| `fixed_of_discrepancy` | `Discrepancy F₂ p` | gives 5\|coefficient\| ≤ mainTerm for b ≥ B₁ [L] |
| `Mixing` at δ = 1/5 | — | gives the field `permutation` of `Bounds` for b ≥ B₂ [L] |
| `ExteriorSite F₂` | 0 < η ≤ 1/20 | Prop. 4.2, for b ≥ B₃ |
| `finite_bounds_of` | b ∈ Φ, b ≥ 2, `Bounds p b none` | general; internally `has_room` (b ≥ 2, b % 5 ≠ 1) [L] |
| `observed_ordinary`, `A_pos_family`, `mem_niceList` | b ≥ 512; b ∈ Φ | `A_pos_family` uses `full_sieve` with the fields mod 4, mod 5 [L] |
| `high_law`, `decouple_relative`, `guard_room`, `inventory_start_large` | as in Part 4 | Part 4 (i)–(vi) |

**The closing chain** [L `finite_bounds_of`, re-derived P]. Take b ≥ max(B₁, B₂, B₃, 512) in F₂, t = none, M = mainTerm(b),
O = observed = #nice(b) [L, `observed_ordinary` as used in `many_nice_of_sites`], V = value, S = Σ_n model.
- The coefficient bound is |O − V| ≤ M/5.
- The exterior bound is |S − M| ≤ M/5, so S ≥ 4M/5.
- The permutation bound is |V − S| ≤ S/5, so V ≥ 4S/5 ≥ 16M/25.
- Hence O ≥ 16M/25 − 5M/25 = **11M/25**. M > 0 because |A_b| > 0 (b ≥ 512), so #nice(b) > 0: b has a nice number. ∎

## Part 6. What a sceptic must check, in order of risk

1. **Theorem 20′ itself**: A1's Case B (Theorem 3, one full referee), Lemma W and the balance (b11) of A2, and the cited
   Theorem A. That (b1)–(b12) hold for all large b at **every** η ∈ (0, 1/20] with ρ = 10⁻⁶η² is proved
   (Proposition 2.1(d); `Z12/S2L-E1-REFEREE.md` §3), given that A2's list is complete, as (H1) states.
2. **N8's weighted step** (§4, with TV, Lemmas N8.2–N8.3; one referee). TV is cited. I checked only N8's interface here:
   hypotheses, depths, constants.
3. **D = `functional`** (Proposition 2.1(f)): two readings and mine, all of the definitions, not a Lean proof.
4. **Lemma 3.3 and Lemma 3.2**, the new consumer (about 40 lines here, refereed once), and Proposition 4.2's wiring: both
   are mechanical edits of compiled bodies, but neither is compiled.
5. That the compiled general path reads the sparse side only through `discrepancy_of_original`, and the transfer only
   through line h₁ [L `eventual_bounds_of_sites`, `independent_bound_of`; the census of Z12.19 C].
**What stays on paper:** (H1), (H2), TV, Theorem A, Parts 2–4. The rest is compiled.

## Sources; what I did not read

- **Read:** the brief; `TOOLS/IVORY-RULES.md`; `Z12/S2L-A1-MAJOR.md` and `Z12/S2L-A2-MINOR.md` in full, as text: I checked
  their statements and the interfaces, not their proofs; `Z12/S2L-R1-CONSUMER.md`; `Z12/N8-LOW-TRANSFER.md`: §0–§1 and
  §4 checked, §3 read in outline; the verdict lines of the four referee reports; the headings of entries Z12.10–Z12.21
  and the bodies of Z12.19/Z12.20 in part.
- **Lean read:** `Contour` (whole), `IntegralCharacter`, the definitions and `discrepancy_of_products` in `IntegralProducts`,
  `PermActual`, `PermFar`, `many_of_actual` in `PermMany`, `functional` in `IntegralJoint`, the definitions of `Joint`
  used above, `FiniteBound`, and the family patch's hunks for `Corollaries`, `LowComplete`, `LowExterior`, `LowInit`,
  `LowFourier` (`ActiveCount`), `LowMix` (`TransferRate`), `Fam.Active` (`comp_active_count`), `Fam.ConstExterior`,
  `MixingTheorem`, `OneRemaining`, `FiniteBound`, `MiddleBand` (`bandSite_any`), `UpperComplete` (`upperSite_any`),
  `SievePos` (`A_pos_family`), `Joint` (`BaseFamily`); statements of `observed_ordinary`, `inventory_bound` read from their uses only.
- **Not read:**
  - Lean bodies: `mixing_exponential`, `high_law`, `decouple_relative`, `bandSite_any`, `upperSite_any`, `actual_far_of`,
    `coefficient_from_products`, `fixed_of_discrepancy`.
  - Proofs on paper: TV, Theorem A, N6.3 (no longer used).
  - Reports: `Z12/N9-SPARSE-COMPARISON.md`, `Z12/N10-ASSEMBLY.md`, `Z12/N10-REFEREE.md`, `Z12/READING-MATH.md`; the referee
    reports beyond their verdicts.
