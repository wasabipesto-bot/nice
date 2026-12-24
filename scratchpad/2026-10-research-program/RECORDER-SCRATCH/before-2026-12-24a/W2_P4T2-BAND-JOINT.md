Refereed once (`W2/REFEREE-P4T2.md`); the referee's repairs 1 to 7 applied 2026-12-24 01:13 UTC.

# P4T2: one band digit jointly with E (report)

*Written 2026-12-24 01:02–01:06 UTC by a prover agent of this program, working alone (assignment P4T2, second round on
`W2/P4T-TOP-BAND.md`, refereed once with repairs 1–5 applied, "P4T" below). Nothing here is refereed. Labels: **[P]**
proved here (written to be checked line by line); **[C]** computed (program, range); **[J]** judgement; **[L]** taken from
elsewhere, not re-proved. Working files `W2/p4t2/` (`PROTOCOL.md` fixed 00:55 UTC before any run; `topk.py`,
`out_topk_*.txt`; `params_u3.py`, `params_u3_out.txt`; `RUNNING.md`). Notation of P4T and of the report
`W2/P4-SINGLE-LABELS.md` throughout: I_b, positions (e, t), top-distance d(p) = ℓ_e − t, J (q labels), m ≡ 1, E = E(J, m),
P_g, Y, Z, the ladder ĥ_i, bands Θ_i, determined sets T′_i, fibres, N_i, ξ, K_i, Π_r, U₀, Lemmas W, LOW, TOP, T′, TOP′,
JT, G; E1, M1, Lemma P, es_chain (D2), Lemma 1.2 of line E (`PUSH24/E/PROOF.md`, `LEAN610/BLUEPRINT-6.md` §4).*

## 0. Result in short

**Main statement. Theorem U3 [P] (two-sided P4 for every label once, q up to (ln b)³/ln ln b; conditional only on line
E's E1, M1 and Lemma 1.2, each checked once).** Fix ε ∈ (0, 1/8] and c₁ < 1/(6√3·ln 3) = 0.0876… . There is b₄(ε, c₁)
such that for every b ≥ b₄ with b mod 5 ≠ 1 (composite b: b₄ also absorbs 6^ω(b) ≤ b^(1/12), as in P4T) and every J with
q ≤ c₁(ln b)³/ln ln b, every label prescribed once:
  1 − 2ε ≤ #E(J, 1_J)/(#I_b·P_b(1_J)) ≤ 1 + 3ε.
This extends Corollary U2 of P4T (q ≤ c₀(ln b)², c₀ < 0.657) by a factor ≍ ln b/ln ln b. It answers route (3): the
factor 2^q in U2's last term is an artefact of counting all label sets that may sit in the top uncovered band; U3 counts
only sets of size ≤ k₀ ≈ 2q/(θ ln b) and pays for more band hits by the band's own joint law at a level where a band hit
costs b^(−θ) (Lemmas TOP-k, JT⁺, [P]). [C, `params_u3.py`, explicit bound, ε = 1/8, prime b]: largest q found 3,158 at
b = 2^100 (U2: 1,436), 31,378 at 2^200 (U2: 8,318), see §4.4 for the full table.

**The other routes.**
- **(1) Fourier stratification (C10U) [P reduction + J].** The rarity of E CAN be carried as a product: by the
  characteristic function over the q labels, Pr(digit_p = w ∧ E) = ∫_(T^J) e(−Σθ_v)·E[1[digit_p = w]·∏_(all positions)ψ_θ]
  dθ exactly (ψ_θ(v) = e(θ_v) on J, 1 off J): no norm of 1_E appears. **Proposition 1.2 [P]:** if the "edges exact,
  middle iid" comparison (CF_η) holds for these product functions uniformly in θ with absolute error
  η ≤ b^(−3)·P_b(1_J), then (TBA) holds with C_A = e^(4q(β+q)/b) (= 1 + o(1) when q(β + q) = o(b)), β ≥ #𝓔, for every p₀ ∈ 𝓔, and the upper
  bound of P4 follows; the lower bound follows from Proposition 1.2 (c) when Pr(Z_𝓔 ≥ 1) = o(1), or from Theorem B (m ≡ 1).
  The needed precision is absolute ≈ b^(−3)e^(−q), i.e. relative e^(−q) at θ = 0. C10U proves the one-polynomial,
  two-edge analogue at precision 2b^(−1.2A−3/2); [J] what is missing is a two-power version (the concatenation
  b^(ℓ₂)n³ + n² has leading coefficient b^(ℓ₂) and the two edges of width D ≥ 2a′ ≈ 0.8b each cover ≥ 1.6b > b positions), and [J] C10U's proof, carried over with its
  envelope condition g·ln G/ln b ≤ 1/3 (g = 46) unchanged, would cap q near b^(1/138) even if that version holds. Not attempted further.
- **(2) Tilted M1 / one bad position [P + precise stopping point].** Lemma P fails for a band position exactly at
  es_chain's integrality step: the band frequency adds to γ_e a rational of denominator b^(t+1−es) > M_e, inside the
  major-arc tolerance. Written out (the P4T remark): **Proposition 2.2 [P]** (E1 with ONE marked position of any kind,
  via runs of the marked digit and an incomplete-sum version of E1, Lemma 2.1) and **Corollary 2.3 [P]** (M1 with one
  marked position): relative error b^(−ρ)(1 + 2K_pX/N_p), K_p = number of runs of {digit_p = w} on the fibre. *Stopping
  point:* the error is δX per run, so it is useful only for positions whose digit makes ≤ b^(ρ − 1 − 2q/ln b) runs: the
  top ≈ ρ levels below the block-constant digits; the band reaches depth ≈ κ′ = 29(3j + ρ) + 1 > 29ρ, so less than 1/29
  of each band, and raising ρ widens the band 29-fold. *Our route fails* below the top ≈ ρ levels of each band. [P] every inverse
  theorem for cubic sums must allow major arcs of width ≥ δ^(−3)X^(−3) (example Σ e(cx³/X³)); [J] within this route (good
  positions plus partial summation against such a theorem) even an optimal inverse theorem would leave at least two
  thirds of each band; other routes are not excluded. Putting the bad position last changes nothing: the loss occurs in
  the single-pattern count on short runs, before the product structure is used.
- **(4) Joint information per step:** table §5. Remark 6.1 of P4T bounds only arguments using (Pr(E), band marginals,
  "q hits on E"); U2/U3 go beyond it by using the joint law of E with all *coarser* band digits (M1 on fibres where they
  are determined) and the joint law of band digits among themselves.
- **Tests [C] (§6).** (T1) Lemma TOP-k's main term: supported at b = 1002, 1003, 2003, 2004 (10⁶ samples each). (T2) by
  the fixed rule: no evidence either way (one entry 3.3σ above the slack at b = 1002, separation D = 2, where the
  lemma's additive term exceeds its main term, so the lemma itself is not at stake).
- **Narrowest open statement (§7):** (TBA) of P4T §7 for c₁(ln b)³/ln ln b ≤ |J| ≤ b^(1/3−δ).
- **Kill criterion: not met** (route (3) gives an extension). **Conjectures 1, 2, 4: nothing moves.**

## 1. Route (1): the C10U mechanism, and what it would have to prove

**1.1 The mechanism [L, `DAN12/C10U/PROOF.md` §§0.5, 2, 4, 7].** C10U writes χ(θ) = E_n e(θ·s_P(n)) as Σ_h F̂_θ(h)Z(h) with
F̂_θ(h) = ∏_i φ_i(b^iα) (product formula, Lemma 2.1: the Fourier transform of a digit-product function is a product of
local factors, the factor at position i governed by the fractional digit a_(i+1)(h)); compares with a model χ_mod that
keeps the D lowest and D highest digit positions exactly and replaces the middle by iid uniform digits (twisted by the
residue mod b − 1); and bounds sup_θ|χ − χ_mod| (Proposition 7.5): frequencies with small |Z(h)| in L¹ by envelopes and
the arc-mass lemma 4.1 (the weight of a major arc depends only on a prefix and a suffix of the frequency's digits, the
free middle digits summing to G per digit), large |Z(h)| by the b-smooth dichotomy (§6). The edges are handled "for
free" because their digits are the prefix/suffix variables of the arc-mass lemma.

**1.2 Carrying the rarity as a product [P].** For v ∈ J and θ ∈ T^J = (ℝ/ℤ)^J put ψ_θ(u) = e(θ_u) if u ∈ J, ψ_θ(u) = 1
otherwise. For any finite set Q of positions, ∏_(p∈Q)ψ_θ(digit_p) = e(Σ_v θ_v Y^Q_v), and ∫_(T^J) e(Σ_vθ_v(Y_v − 1))dθ =
1[Y_v = 1 ∀v ∈ J] (Y_v integers). Hence, for any law of n and any position p₀ and label w,

  (1.1)  Pr(digit_(p₀) = w and E) = ∫_(T^J) e(−Σ_vθ_v)·E[1[digit_(p₀) = w]·∏_(p∈Π)ψ_θ(digit_p)] dθ.

Let 𝓔 ⊆ Π (the *edges*, p₀ ∈ 𝓔 allowed) and 𝓜 = Π ∖ 𝓔, g = #𝓜, φ(θ) := E_unif ψ_θ = 1 + Σ_(v∈J)(e(θ_v) − 1)/b. For iid
uniform digits on 𝓜, φ(θ)^g is the characteristic function of their J-count vector, so for every c ∈ ℕ^J,
∫ e(−Σθ_v)·e(Σθ_v c_v)·φ(θ)^g dθ = P_g(1_J − c) (= 0 unless c ≤ 1_J).

**(CF_η) [open].** For every θ ∈ T^J and for f = 1[digit_(p₀) = w]·∏_(p∈𝓔∖{p₀})ψ_θ(digit_p) (and for f = ∏_(p∈𝓔)ψ_θ):
  |E_(n∈I_b)[f(n)·∏_(p∈𝓜)ψ_θ(digit_p(n))] − E_(n∈I_b)[f(n)]·φ(θ)^g| ≤ η.

**Proposition 1.2 [P].** Assume (CF_η) for an edge set with #𝓔 ≤ β ≤ b/4 − q. Then
(a) |Pr(digit_(p₀) = w ∧ E) − E_(I_b)[1[digit_(p₀) = w]·P_g(1_J − c_𝓔(n))]| ≤ η, c_𝓔(n) the J-count of the digits on 𝓔;
(b) |Pr(E) − E_(I_b)[P_g(1_J − c_𝓔(n))]| ≤ η;
(c) if η ≤ b^(−3)P_b(1_J), then (TBA) holds at p₀, w with C_A = e^(4q(β+q)/b) and additive term b^(−3)#I_bP_b(1_J); and
#E/(#I_b P_b(1_J)) ∈ [(1 − qβ/(b − q))·Pr(Z_𝓔 = 0) − b^(−3), e^(4q(β+q)/b) + b^(−3)].
*Proof.* (a), (b): insert (CF_η) into (1.1) (the error integrates to ≤ η over a torus of measure 1); the main term is
∫e(−Σθ)E[1[·]e(Σθ_v c_(𝓔,v))]φ^g dθ = E[1[·]P_g(1_J − c_𝓔)] by Fubini and §1.2. (c) P_g(1_J − c) ≤ (b/(g − q))^(|c|)P_g(1_J)
≤ e^(2q(β+q)/b)P_g(1_J) (Lemma W (e), m ≡ 1) and P_g(1_J) ≤ e^(2qβ/b)P_b(1_J) (W (d)); so the main term of (a) is
≤ e^(4q(β+q)/b)Pr(digit_(p₀) = w)P_b(1_J). Lower bound: P_g(1_J − c) ≥ 1[c = 0]P_g(1_J), and Lemma W (d) gives
P_g(1_J) ≥ (1 − q(b − g)/(b − q))P_b(1_J) ≥ (1 − qβ/(b − q))P_b(1_J). □

*So:* rarity is carried in the θ-integral of product functions (cancellation, not a norm), and the estimate that
must hold is (CF_η) **uniformly in θ at absolute precision η ≈ b^(−3)e^(−q)**, for product functions with one factor
replaced by a digit indicator. At θ = 0 the integrand has size Pr(digit_(p₀) = w); after integration the answer is
≈ e^(−q) of that: the comparison must be exact to relative e^(−q), as M1 is (through ρ ≈ q/ln b) for the middle alone.

**1.3 What C10U gives and what it lacks [J, C10U read for statements and mechanism, proofs not re-checked].**
- C10U Theorem B/Proposition 7.5 is (CF)-type for ONE polynomial P(n) with leading coefficient ≤ b^(a′), edges of width
  D ≥ λ_bK₁ + K₂ + a′ with K₁ = e·m₀ + a′ + 1 (so D ≥ 2a′), precision 2b^(−1.2A−3/2) for w ≤ b^A, product functions
  whose local factors have envelope sums G with g·ln G/ln b ≤ 1/3 (g = 46 for cubes), b ≥ B₀(3) ≤ e^(946.23).
- **Gap 1 (two powers).** The digit string of n² followed by n³ is that of P(n) = b^(ℓ₂)n³ + n² (n² < b^(ℓ₂) on I_b), a
  single cubic, but a′ = ℓ₂ ≈ 2b/5 and the two edges of width D ≥ 2a′ ≈ 0.8b each cover ≥ 1.6b > b = w positions: the edges swallow the string. Necessarily so: the middle of
  that string contains the leading digits of n² and the trailing digits of n³, which are not uniform. A genuinely
  two-polynomial version (frequencies (h₂, h₃), arcs in two variables, four edges, transfer and dichotomy for the pair)
  is needed; line E's E1 is the two-power statement, but pattern by pattern, not for product functions.
- **Gap 2 (envelope).** For ψ_θ the local factor is (1/b)Σ_u e(−ut) + (1/b)Σ_(u∈J)(e(θ_u) − 1)e(−ut); the second part has
  envelope sum ≈ 2q, so G ≈ 2q + O(ln b), and g·ln G/ln b ≤ 1/3 caps q at ≈ b^(1/138)/2.
- **Gap 3 (precision).** η ≈ b^(−3)e^(−q) needs A ≈ (q + 1.5 ln b)/(1.2 ln b); C10U's parameters grow polynomially in A
  (W_low ≈ O(A²log b) ≤ b), which looks affordable for q ≤ b^(1/138).
- **Gap 4 (residues).** C10U's model carries a twist by the residue mod b − 1 because the digit sum sees it; whether the
  label-count functions need a twist for the pair is unknown (P4's tests saw no residue-class bias).
- **Verdict on route (1) [J]:** the reduction (Proposition 1.2) is complete and the target (CF_η) is the right one; a
  two-power C10U at precision b^(−3)e^(−q) would prove (TBA) and P4 two-sided for m ≡ 1 up to q ≈ b^(1/138), not up to
  b^(1/3−δ). Writing that version is a project of the size of C10U itself; not attempted here.

## 2. Route (2): one bad position (the P4T remark, written out)

**2.1 Where Lemma P fails [P].** In Lemma P the phase of a frequency vector 𝐡 is γ₀ + γ₁x + γ₂x² + γ₃x³ with
γ₃ = b^(3s)E₃ = Σ_(e_i=3) h_i·b^(3s−t_i−1), etc. Stage 1 of es_chain needs (i) γ₃M₃ ∈ ℤ with M₃ = b^(3T−κ−1), i.e.
t_i + κ + 2 ≤ 3(s + T) for every cube position (and (ii) the analogue for squares). For a band position p = (3, t_p),
t_p > 3m − κ − 2, its term h_p b^(3s−t_p−1) has reduced denominator up to b^(t_p+1−3s) > M₃, while es_chain's tolerance
is ‖Q₃γ₃‖ ≤ 2^74δ^(−26)X^(−3) ≥ 1/b^(t_p+1−3s) exactly when t_p ≥ 3m − κ (up to the constants of (1.3)(d)): so
"‖Q₃γ₃‖ small ⇒ Q₃γ₃ ∈ ℤ" fails, and with it Res⁺. For a square band position the same happens in stage 2 (ii), and in
the case μ < 2s + λ in the γ₁ step. One bad position spoils exactly this integrality step; all other steps (classes,
stage 3, Lemma C, Proposition X) do not involve it. Since band patterns are genuinely non-uniform on a fibre (P4T §1,
Lemma BAND), no repair of this step can give an unconditional uniform count; a conditional count is what is needed.

**2.2 Lemma 2.1 (E1 for initial segments) [P, line E's proof read with the replacements below].** Put κ′ := 29d + 1
(instead of 26d + 1), W′ := 4j + ρ + 2κ′ + σ + 3 = 178j + 59ρ + σ + 5, λ′ := 4(W′(ℓ + 1) + j + 4), and (S′): b ≥ 2^100,
b ≥ 64(W′ + h)log₂ b; admissibility λ′ ≤ s, 2s + λ′ + κ′ ≤ m; middle 𝓜′(s, m) with κ′, λ′. Then there is a set 𝔈′ of
residues mod b^(λ′), #𝔈′ < b^(λ′−σ), such that for every admissible s, H, a with a mod b^(λ′) ∉ 𝔈′, every frequency vector
𝐡 ≠ 0 of a pattern J ⊆ 𝓜′(s, m), #J ≤ j, with Wt(𝐡) ≠ 0 and ¬Res⁺(𝐡, a) (Res⁺ with Q ≤ b^(κ′)), and **every integer
1 ≤ Y ≤ X**: |Σ_(x<Y) e(phase(𝐡, n₀ + xb^s))| < δX.
*Proof.* Suppose |S_Y| ≥ δX. Then Y ≥ δX and |S_Y| ≥ δY. Apply es_chain with (Y, δ) instead of (X, δ). Its hypotheses
need 2^80δ^(−26)M_e < Y^e for M₃ = b^(3T−κ′−1), M₂ = b^(2T−κ′−1), and 2^80δ^(−26)M₁ < Y for the M₁ of Lemma P's second case;
as Y ≥ δX these follow from 2^80δ^(−29)M_e < X^e and 2^80δ^(−27)M₁ < X, which hold since 2^80δ^(−29) = 2^80b^(29d) ≤ b^(κ′)
(b ≥ 2^80) and M₃ ≤ b^(3T−κ′−1), M₂ ≤ b^(2T−κ′−1), M₁ = b^(μ−s) ≤ b^(s+λ′−1) < b^(T−κ′) (admissibility). The Q produced
satisfies Q ≤ 2^68δ^(−22) ≤ b^(κ′). From here Lemma P's two cases go through verbatim (they use only Qγ_i ∈ ℤ, the
good-position inequalities, now with κ′, and λ′ ≤ s), giving Res⁺(𝐡, a). Proposition X's count uses κ only through
Σ_(Q≤b^κ)Q ≤ b^(2κ) and the identity W = 4j + ρ + 2κ + σ + 3, both of which hold with κ′, W′; so #𝔈′ < b^(λ′−σ). □

**2.3 Proposition 2.2 (E1 with one marked position) [P].** Under the hypotheses of Lemma 2.1, let J′ ⊆ 𝓜′(s, m) with
1 ≤ #J′ ≤ j, v : J′ → [b], and let p be ANY position not in J′ and w ∈ [b]. Let N_p := #{x < X : digit_p = w} and K_p the
number of maximal runs of consecutive x with digit_p = w. Then
  |#{x < X : digit = v on J′ and digit_p = w} − N_p·b^(−#J′)| ≤ N_p·b^(−#J′)·b^(−ρ)·(1 + 2K_pX/N_p).
*Proof.* Split {x : digit_p = w} into its runs I. For each run, expand the pattern indicator as in E1's proof (F7):
#{x ∈ I : pattern} = Σ_𝐡(∏dcoef)·Σ_(x∈I)e(phase(𝐡, ·)). The 𝐡 = 0 term is |I|·b^(−#J′) ((F2)). For 𝐡 ≠ 0 with Wt ≠ 0:
if ¬Res⁺, |Σ_(x∈I)| ≤ |S_(Y₂)| + |S_(Y₁)| < 2δX (I = [Y₁, Y₂), Lemma 2.1); otherwise |Σ_(x∈I)| ≤ |I| and the weight is
counted in resW⁺_(J′)(a) ≤ b^(−j−ρ). With |∏dcoef| ≤ Wt and Σ Wt ≤ b^(2#J′) ((F2), (F8)), the error on I is
≤ 2δX·b^(2#J′) + |I|b^(−j−ρ). Summing over the K_p runs, the error is ≤ 2K_pδX·b^(2#J′) + N_pb^(−j−ρ), and
δb^(2#J′) = b^(−3j−ρ+2#J′) ≤ b^(−#J′−ρ), b^(−j−ρ) ≤ b^(−#J′−ρ). □

**Corollary 2.3 (M1 with one marked position) [P].** Same hypotheses; P ⊆ 𝓜′(s, m) ∖ {p}, y ∈ ℕ^J, K′ ≥ 1 with
|y| + K′ ≤ j, and η_p := b^(−ρ)(1 + 2K_pX/N_p) ≤ 1. Then
  |Pr_x(digit_p = w ∧ Y^P_J = y) − Pr_x(digit_p = w)·P_(#P)(y)| ≤ Pr_x(digit_p = w)·(η_p e^q + 3q^(K′)/K′!)/y!.
*Proof.* Lemma B of line E (Bonferroni) multiplied by 1[digit_p = w] ≥ 0, as in the report's Lemma M1⁺: each
E_x[1[digit_p = w]∏_vC(Y^P_v, μ_v)] is a sum over tuples of disjoint subsets of P of pattern counts on |μ| ≤ j positions
of 𝓜′ jointly with digit_p = w, each equal to Pr_x(digit_p = w)·b^(−|μ|)(1 + θη_p) by Proposition 2.2. The M1 bookkeeping
gives the bound with 2b^(−ρ) replaced by η_p. □

**2.4 The stopping point, precisely.**
1. *Runs.* For a position p of power e at level t on a fibre, ⌊n^e/b^t⌋ is monotone in x and changes V_t times; the
   value w of its last digit recurs at most once per b consecutive values, so K_p ≤ V_t/b + 2, while N_p ≈ X/b at
   depth ≥ 1. So K_pX/N_p ≈ V_t + 2b, and Corollary 2.3 is useful (η_pe^q ≤ εe^(−q)) iff V_t ≲ ε·b^(ρ)e^(−2q):
   for the levels within ρ − 1 − (2q + ln(1/ε))/ln b of the highest non-constant level of the block.
2. *Why only that.* The inverse theorem bounds an incomplete sum by δX, i.e. relative to the FULL length; on a run of
   length ≈ X/V_t the relative error is δV_t. The band of a fibre reaches V_t ≈ b^(κ′ + (e−1)h + O(1)) (its lowest
   level is e·m − κ′ − 1), while δ = b^(−d), d = 3j + ρ, and κ′ = 29d + 1 > 29ρ. So Corollary 2.3 covers less than 1/29 of
   the band's depth, and raising ρ (to cover deeper levels) raises κ′, hence the band's depth, 29 times as fast.
3. *Our route fails below the top ≈ ρ levels of each band.* [P] every inverse theorem for cubic sums must allow major arcs
   of width ≥ δ^(−3)X^(−3) (example below); [J] within this route (good positions plus partial summation against such a
   theorem) even an optimal inverse theorem would leave at least two thirds of each band; other routes are not excluded. For γ₃ = c·X^(−3) with c ≥ 1, Σ_(x<X)e(γ₃x³) ≈
   X∫₀¹e(cu³)du, of size ≍ Xc^(−1/3); so |S| ≥ δX is compatible with ‖Qγ₃‖ ≍ δ^(−3)X^(−3) for Q = 1: every inverse theorem
   for cubic sums has major-arc width ≥ δ^(−3)X^(−3) (C10U's Theorem A notes f_d ≥ d). The good-position condition then
   needs κ ≳ 3d, the band reaches depth ≳ 3d, and partial summation reaches depth ≤ d − 3j: at most a third.
4. *Bad position last, product structure for the rest.* Corollary 2.3 IS that construction (condition on the bad digit
   = restrict to its runs; Bonferroni over the middle). The loss is in step 1 (one pattern count on short runs) and
   precedes any use of the product structure. **Our route fails for the band positions below the top ≈ ρ levels.**
5. *What it does give.* For shallow band positions (V_t ≤ εb^ρe^(−2q)) the joint law of the marked digit with the
   middle count is the model's, at relative precision ε. It does not give (TB) at those positions: (TB) also counts the
   other band digits, which are outside 𝓜′ (P4T §5.2).

## 3. Lemmas TOP-k and JT⁺ [P]

**Lemma TOP-k (k digits of one power on an interval).** Let e ∈ {2, 3}, S = {t₁ > ⋯ > t_k} levels of n^e with top-distances
d_i = ℓ_e − t_i, d₁ ≥ 2, w := t₁ − t_k + 1 (so d_k = d₁ + w − 1), J a set of q labels, [A′, B′) ⊆ I_b. Then
  #{n ∈ [A′, B′) : digit_t(n^e) ∈ J ∀t ∈ S} ≤ (q/b)^k·[(B′ − A′) + A·b^(2−d₁) + 2b^w] + (q/b)^k·(B′^e − A′^e)/b^(t_k).
*Proof.* V(n) := ⌊n^e/b^(t_k)⌋ and digit_(t_i)(n^e) = digit_(t_i−t_k)(V). The condition says V mod b^w lies in a set G of
residues with |G| = q^k b^(w−k). For r ∈ G put y_j := j·b^(w+t_k) + r·b^(t_k) and S_j := {x ∈ [A′, B′) real :
y_j ≤ x^e < y_j + b^(t_k)}; n is counted iff n ∈ S_j for some r, j. For fixed r, as in Lemma TOP′ with the period b^(t+1)
replaced by b^(w+t_k) and the window b^t by b^(t_k): #{j : S_j ≠ ∅} ≤ (B′^e − A′^e)/b^(w+t_k) + 2; the S_j with j ≥ j₀ + 2
have total length ≤ (B′ − A′)/b^w (telescoping of f(z) = z^(1/e)); the two first have length ≤ 2b^(t_k)f′(A′^e) ≤
A·b^(t_k−ℓ_e+1) = A·b^(1−d_k). Integers: ≤ length + 1 each. Sum over r ∈ G: |G|/b^w = (q/b)^k, |G|·A·b^(1−d_k) =
(q/b)^k·A·b^(w+1−d_k) = (q/b)^k·A·b^(2−d₁), |G|·2 = (q/b)^k·2b^w, |G|(B′^e − A′^e)/b^(w+t_k) = (q/b)^k(B′^e − A′^e)/b^(t_k). □

**Lemma JT⁺.** Let J (q ≤ b labels), D with 2 ≤ D ≤ L/4, positions p₁, …, p_r (r ≥ 1) as in Lemma JT (d₁ ≥ D,
d_i ≥ d_(i−1) + D), and S a set of k ≥ 1 levels of one power e with top-distances d′₁ < ⋯ < d′_k, d′₁ ≥ d_r + D, d′_k ≤ L/2.
Then #{n ∈ I_b : digit_(p_i) ∈ J ∀i, digit_t(n^e) ∈ J ∀t ∈ S} ≤ #I_b·(q/b)^k·[(q/b)^r + 4qr²b^(1−D) + 4r·b^(2−D)].
*Proof.* With S_r, 𝒫_r, N_r ≤ 3r·b^(d_r) from the proof of Lemma JT, apply Lemma TOP-k to every cell of 𝒫_r inside S_r
and add: the count is ≤ (q/b)^k[#S_r + N_r(A·b^(2−d′₁) + 2b^w) + 2b^(d′_k)] (Σ over cells of (B′^e − A′^e)/b^(t_k) ≤
B^e/b^(t_k) ≤ 2b^(d′_k)). N_rA·b^(2−d′₁) ≤ 3rA·b^(2+d_r−d′₁) ≤ 3r·b^(2−D)#I_b. N_r·2b^w + 2b^(d′_k) ≤ 6r·b^(d_r+w) + 2b^(d′_k)
≤ 8r·b^(d′_k) (d_r + w ≤ d′₁ − D + w = d′_k + 1 − D ≤ d′_k) ≤ r·b^(2−D)#I_b (d′_k ≤ L/2, D ≤ L/4, #I_b ≥ 0.8b^(L−2/3)).
With #S_r ≤ #I_b[(q/b)^r + 4qr²b^(1−D)] (Lemma JT) the claim follows. □

## 4. Route (3): Theorem U3

### 4.1 Statement

Parameters as in Theorem U2 (P4T §4.1) except **D := R̄ + 4 + ⌈(q + ln(1024qR̄²/ε))/ln b⌉** (larger), and choose an
integer 2 ≤ R′ ≤ R and an integer k₀ ≥ 0; put s₀ := ⌈(k₀ + 1)/2⌉, B(q, k₀) := Σ_(k≤min(k₀,q)) C(q, k), and
Π″_r := ∏_(i≤r)(q|Θ_i|/b) + 8qr²b^(2−D+r). (S₂) as in U2.

**Theorem U3 [P].** Under (S₂), for m ≡ 1,
  #E/#I_b ≤ { P_b(m)·[U₀ + Σ_(r=1)^(R′−1)K_(r+1)Π_r + K_(R′)·B(q, k₀)·Π_(R′−1)] + 2·(e·q|Θ_(R′)|/(s₀b))^(s₀)·Π″_(R′−1)
        + (R′ + 1)ξ } / (1 − q/R_b).

### 4.2 Proof

Steps 0–5 of P4T §4.2 hold verbatim with R′ in place of R (they use R only as an upper index; Step 0's separation and
inclusions hold for all i ≤ R). They give, for every u ∈ U_b,
Pr(E_u) ≤ Σ_(r=0)^(R′−1)[…] + Pr(E_u ∩ A_(R′)), with the r-terms bounded by ξ + U₀P_b(m) (r = 0) and ξ + K_(r+1)P_b(m)Π_r.

**Step 6′.** E_u ∩ A_(R′) ⊆ E_u ∩ A_(R′−1) ⊆ (E_u ∩ A_(R′−1) ∩ {Z_(Θ_(R′)) ≤ k₀}) ∪ (A_(R′−1) ∩ {Z_(Θ_(R′)) ≥ k₀ + 1}).
(i) On a level-(u, ĥ_(R′)) fibre Φ ⊆ N_(R′) on which A_(R′−1) holds (it is constant there, Θ_i ⊆ T′_(R′) for i < R′),
E_u ∩ {Z_(Θ_(R′)) ≤ k₀} ∩ Φ ⊆ {Y^(𝓜(u,m_(R′))) = m − c(Φ) − z} for z := Y^(Θ_(R′))_J, and on E_u (m ≡ 1) z ≤ m − c(Φ)
componentwise with |z| ≤ k₀: z = 1_S, S ⊆ supp(m − c(Φ)), #S ≤ k₀, at most B(q, k₀) vectors. For each, as in U2 Step 4,
Pr_x(Y^𝓜 = m − c − 1_S) ≤ K_(R′)P_b(m). Summing over fibres: ≤ ξ + K_(R′)B(q, k₀)P_b(m)Pr(A_(R′−1)) ≤ ξ + K_(R′)B(q,k₀)P_b(m)Π_(R′−1).
(ii) If Z_(Θ_(R′)) ≥ k₀ + 1 then for some e the positions of Θ_(R′) in power e carry ≥ s₀ J-labels, so some set S of s₀
such levels has all digits in J. Hence A_(R′−1) ∩ {Z_(Θ_(R′)) ≥ k₀ + 1} ⊆ ⋃ over tuples (p₁, …, p_(R′−1)) ∈ Θ₁ × ⋯ × Θ_(R′−1),
e ∈ {2, 3}, S ⊆ Θ_(R′) ∩ (power e), #S = s₀, of the event of Lemma JT⁺ (r = R′ − 1, k = s₀). Its hypotheses: the tuple is
separated by D (U2 Step 0 (ii)), d′₁ ≥ min d(Θ_(R′)) ≥ max d(Θ_(R′−1)) + D, d′_k ≤ L/2, D ≤ L/4. Summing Lemma JT⁺ over the
∏_(i<R′)|Θ_i| ≤ b^(R′−1) tuples and the ≤ 2·C(|Θ_(R′)|, s₀) ≤ 2(e|Θ_(R′)|/s₀)^(s₀) choices of (e, S):
Pr ≤ 2(e|Θ_(R′)|/s₀)^(s₀)(q/b)^(s₀)[∏_(i<R′)(q|Θ_i|/b) + (4q(R′ − 1)²b^(1−D) + 4(R′ − 1)b^(2−D))b^(R′−1)]
≤ 2(eq|Θ_(R′)|/(s₀b))^(s₀)·Π″_(R′−1).
**Assembly** as in U2 (Lemma G for the bottom; R′ + 1 sets N). □

### 4.3 Corollary U3 (the statement of §0) [P]

Take θ := 1/√3, H′ := ⌊b^(1−θ)/(40q)⌋, R′ := max{i : ĥ_i ≤ H′}, s₀ := ⌈q/(θ ln b)⌉ + 1, k₀ := 2s₀ − 1; assume
q ≤ c₁(ln b)³/ln ln b with c₁ < 1/(6√3 ln 3).
(1) *Sizes.* q = O(ln³ b): j, κ, W, c = O(ln³ b); ρ, σ, D = O(ln² b); λ = O(ln⁴ b); R_b = O(ln³ b). H′ ≤ H_* for large b, so
R′ ≤ R, and R′ ≥ log₃(2H′/c + 1) − 1 ≥ (1 − θ)log₃ b − 7 log₃ ln b − O(1).
(2) *(S₂)*, μ_i ≥ 1 − o(1), K_i ≤ 2 (5qĥ_i/b ≤ b^(−θ)/8 for i ≤ R′), U₀ = 1 + ε + o(1): as in P4T §4.3 (4), with β₁ = O(ln⁷ b).
(3) *Chain.* q|Θ_i|/b ≤ 5qĥ_i/b ≤ (b^(−θ)/8)·3^(i−R′) (|Θ_i| ≤ 5ĥ_i, ĥ_i/ĥ_(R′) ≤ 3^(i−R′)); so Σ_(r=1)^(R′−1)K_(r+1)Π_r ≤
2[(8/7)q|Θ₁|/b + 4qR̄³b^(1−D+R̄)] = o(1) (D ≥ R̄ + 4).
(4) *Term (i).* Λ := ln(1/∏_(i≤R′−1)(q|Θ_i|/b)) ≥ (R′ − 1)(θ ln b + ln 8) + (R′(R′ − 1)/2)ln 3 ≥ (1 − θ²)(ln b)²/(2 ln 3) −
O(ln b·ln ln b) by (1) (θ(1 − θ)/ln 3 + (1 − θ)²/(2 ln 3) = (1 − θ²)/(2 ln 3)); at θ = 1/√3 this is (ln b)²/(3 ln 3) − O(ln b ln ln b).
Since k₀ ≤ 2q/(θ ln b) + 3, B(q, k₀) ≤ min(2^q, (eq/k₀)^(k₀)) and ln B(q, k₀) ≤ (2q/(θ ln b) + 3)·ln(eθ ln b/2 + O(1)) ≤
(2c₁/θ)(ln b)²(1 + O(1/ln ln b)). As 2c₁/θ = 2√3c₁ < 1/(3 ln 3), for large b: K_(R′)B·e^(−Λ) ≤ ε/32. The additive part of
Π_(R′−1): 2·B·4qR̄²b^(1−D+R̄) ≤ 2^(q+3)qR̄²·b^(−3)e^(−q)ε/(1024qR̄²) ≤ ε/b³.
(5) *Term (ii)* (to be divided by P_b(m) ≥ e^(−q)/2): eq|Θ_(R′)|/(s₀b) ≤ e·b^(−θ)/(8s₀) ≤ b^(−θ) and θs₀ ln b ≥ q + θ ln b, so
2(·)^(s₀) ≤ 2e^(−q)b^(−θ); with Π″_(R′−1) ≤ 1 + 8qR̄²b^(2−D+R̄) ≤ 2, term (ii)/P_b(m) ≤ 8b^(−θ) = o(1).
(6) *Exceptional part:* ≤ 0.3ε as in P4T §4.3 (7) (σ, D_T unchanged).
(7) *Total:* ≤ (1 + ε + ε/32 + 0.3ε + o(1))/(1 − ε) ≤ 1 + 3ε for ε ≤ 1/8 and large b (at ε = 1/8: 1.1704/0.875 = 1.338 < 1.35).
Lower bound: Theorem B (report) with this ε; for q = O(ln³ b) every term of Δ_B but ε/μ is o(1). □

*Remark (where the constant comes from).* With a stopping level where a band hit costs b^(−θ), the chain's product is
e^(−(1−θ²)(ln b)²/(2 ln 3)), and each band hit beyond k₀ costs b^(−θ/2); balancing the label count B(q, k₀) ≈
e^((2q/(θ ln b))ln ln b) against the product gives q ≲ θ(1 − θ²)(ln b)³/(4 ln 3·ln ln b), maximal at θ = 1/√3.

### 4.4 Numbers [C]

`params_u3.py` (M4, run 2; output `params_u3_out.txt`) evaluates the explicit bound of Theorem U3 (prime b of size 2^k,
ε = 1/8, the edge sums by the prime-base bound π ≤ 3/b as in P4T), minimised over every R′ ≤ R and k₀ on a 5 % grid, and
Theorem B's Δ_B; the largest q with upper ≤ 1 + 3ε and lower ≥ 1 − 2ε is located by doubling and bisection to 2 %
(this assumes the condition is monotone in q, which the program does not check).

| b | Theorem U3: largest q | at (R′, R, k₀) | U2 (P4T) | c₁(ln b)³/ln ln b, c₁ = 1/(6√3 ln 3) |
|---|---|---|---|---|
| 2^100 | 3,158 | (24, 39, 204) | 1,436 | 6,882 |
| 2^200 | 31,378 | (52, 98, 925) | 8,318 | 47,316 |
| 2^400 | 267,883 | (103, 220, 3,629) | 39,634 | 331,880 |
| 2^1000 | 4,104,428 | (258, 594, 21,019) | 279,029 | 4,459,229 |

The optimal R′ is about R/2, i.e. θ ≈ 1/2 (asymptotically 1/√3 = 0.577). The reported optimum depends on the k₀ grid (the
bound is steep in k₀); the referee's exact k₀ search gives the same reach to within 2 %.

### 4.5 Where route (3) stops [P for the counting, J for "any chain"]

In any bound of this chain type, a term that does not carry E's factor e^(−q) must be beaten by band-hit probabilities
alone; the ladder gives at most ∏_i(q|Θ_i|/b) ≥ e^(−(ln b)²/(2 ln 3)(1+o(1))) (at most log₃ b levels, factors ≥ 3^(i−R)·b^(−1)),
and each further hit in one band costs at least ≈ q|Θ|/b ≥ b^(−1). Keeping E's factor in the last term costs the number
of label sets that can sit in the uncovered top band, ≥ C(q, k₀) with k₀ ≥ q/ln b; so ln C(q, k₀) ≳ (q/ln b)ln ln b must
stay below (ln b)²/(2 ln 3): **q ≲ (ln b)³/ln ln b is where our chains stop.** Beyond it the last term needs the joint law
of E with the digits of the uncovered band, i.e. (TBA) or (CF).

## 5. Route (4): which joint information each step uses

| step | information about E jointly with digits | beyond P4T Remark 6.1 [J]? |
|---|---|---|
| Lemma G (Theorem U) | Pr(E) on fibres; band marginals; "q hits on E" | no: optimal for that information (Remark 6.1, [J]) |
| U2/U3 chain, terms r < R′ | E jointly with ALL coarser band digits (M1 on fibres where Θ₁..Θ_r are determined) | yes |
| Lemmas JT, JT⁺, TOP-k | band digits jointly with each other (no E) | yes (but without E) |
| U2 last term | E jointly with coarser bands; labels in the top uncovered band: any (2^q) | — |
| U3 last term (i) | as U2 but ≤ k₀ labels in the top band: B(q, k₀) | — |
| U3 last term (ii) | drops E; band digits jointly (JT⁺) | — |
| Corollary 2.3 | ONE marked digit (any position) jointly with the middle count, error ∝ its number of runs | yes, for shallow positions |
| (TBA) (open) | E jointly with ONE band digit | — |
| (CF_η) (open) | E-type product functions jointly with ALL edge digits | — |

## 6. Tests [C]

Protocol `W2/p4t2/PROTOCOL.md` (00:55 UTC, before any run). `topk.py` (Python integers), M4, one process (`nice -n 19`,
`nohup`), b = 1002, 1003, 2003, 2004 (b + 3 mod 5 = 0, 1, 1, 2: shapes 0, 1, 2 covered; shape 3 not, against the
protocol's "all four shapes": the protocol's base list was itself wrong when written, since {1002, 1003, 2003, 2004}
has shapes 0, 1, 1, 2; the run followed that list), 10⁶ uniform samples of I_b each,
q = ⌊b/4⌋ random labels. 20 statistics per base (`out_topk_*.txt`).
- **(T1) Lemma TOP-k** (three consecutive levels, three spread levels, pairs; d₁ = 3, 5; both powers): every ratio
  observed/(q/b)^k within 1 + 3σ + 2/b; largest (ratio − 1)/σ = 2.76 (b = 1002, pair of n² digits at d = 3, 4).
  **Supports** (rule as fixed).
- **(T2) JT⁺-type** (one position at d = 3, two levels of either power at d = 3 + D, 4 + D, D = 1, 2): one entry at
  (ratio − 1 − 2/b)/σ = 3.28 (b = 1002, n² at d = 3 with n³ at d = 5, 6; ratio 1.028, z = 3.54), all others below 2.2.
  By the fixed rule: **no evidence either way.** [J] At D ≤ 2 and q = b/4 the lemma's additive term 4qr²b^(1−D) exceeds
  its main term, so the lemma as stated is not tested there; the protocol's rule tested the main term only.
- Duplicated statistics: "T2 p₁ = e2 d3, S = e2 × 2, D = 1" coincides with "T1 e2 consec3 d3" (same three positions).
  These tests say nothing about b → ∞.

## 7. The narrowest open statement

**(TBA) above Theorem U3's range [open].** There are an absolute C_A and, for each δ ∈ (0, 1/3), a b_A(δ), such that for
every b ≥ b_A(δ) with b mod 5 ≠ 1, every label set J with c₁(ln b)³/ln ln b ≤ |J| ≤ b^(1/3−δ) (c₁ < 0.0876), every position
p of the band Θ₁ of P4T §5.1 and every w ∈ J:
  #{n ∈ I_b : digit_p(n) = w, every label of J exactly once among the b digits of n², n³}
   ≤ C_A·#{n ∈ I_b : digit_p(n) = w}·P_b(1_J) + b^(−3)#I_b·P_b(1_J).
By P4T's Theorem S it gives P4 two-sided for m ≡ 1 up to b^(1/3−δ) (rate 7b^(−δ/2) on that range; below c₁(ln b)³/ln ln b
the two-sided statement is Corollary U3 with fixed ε). It follows from (TB*) (P4T Proposition 5.2) and from (CF_η) with
η ≤ b^(−3)P_b(1_J) (Proposition 1.2 here); whether it follows from the report's own (TB) is not shown.

## 8. Table: used / proved here / taken from where

| item | status | source |
|---|---|---|
| E1, M1, Lemma B, Lemma P, Proposition X, Lemma 1.2, (F2), (F7), (F8) | [L] written, checked once | `PUSH24/E/PROOF.md`; `LEAN610/BLUEPRINT-6.md` §4 |
| es_chain (D2) | [L] (stage 1 compiled per the blueprint) | `LEAN610/BLUEPRINT-6.md` §4 D2 |
| Lemmas W, LOW, TOP, T, G; Theorem B | [P] in the report, refereed | `W2/P4-SINGLE-LABELS.md` |
| Lemmas T′, TOP′, JT; Theorem U2 Steps 0–5 | [P] in P4T, refereed once | `W2/P4T-TOP-BAND.md` |
| Lemma TOP-k, Lemma JT⁺, Theorem U3, Corollary U3 | [P] here | §§3, 4 |
| Proposition 1.2 ((CF_η) ⇒ (TBA), P4 two-sided) | [P] here | §1 |
| Lemma 2.1 (E1 for initial segments) | [P] here, as a reading of line E's proof with the listed replacements | §2.2 |
| Proposition 2.2, Corollary 2.3 | [P] here | §2.3 |
| §2.4 items 1, 2 (stopping point) | [P] up to the stated approximations (N_p ≈ X/b, V_t ≈ the number of changes of ⌊n^e/b^t⌋) | §2.4 |
| §2.4 item 3: arc width ≥ δ^(−3)X^(−3) / "two thirds within this route" | [P] / [J] | §2.4 |
| C10U mechanism, constants, gaps 1–4 | [L] statements read; [J] the gaps | `DAN12/C10U/PROOF.md` |
| §4.5 ("our chains stop at (ln b)³/ln ln b") | [J] (for any chain of this type) | §4.5 |
| tests | [C] | §6, `W2/p4t2/` |
| U3 numbers | [C] (arithmetic only) | `params_u3.py`, `params_u3_out.txt` |

## 9. Conjectures 1, 2, 4

Nothing here moves them; nothing is claimed about the existence of nice numbers. Theorem U3 controls events of
probability e^(−O(q)) for q ≤ c₁(ln b)³/ln ln b; the conjectures need all b labels at probability e^(−Θ(b)).

## 10. Not checked; weak points; rules; what runs

- **Weakest steps, for a referee:** Lemma 2.1 (I read Lemma P and Proposition X for every use of κ and X; a referee
  should do the same); Proposition 2.2's run decomposition with the incomplete-sum bound; Lemma TOP-k's residue count
  |G| = q^k b^(w−k) and the boundary term; Step 6′ (ii) (the pigeonhole over the two powers and the summation of
  Lemma JT⁺); Corollary U3 (4), the comparison 2√3c₁ < 1/(3 ln 3) and the lower-order terms.
- **Not checked:** C10U's proofs (only statements and mechanism read); whether a two-power C10U exists; the composite-base
  absorption (as in P4T); b₄ beyond `params_u3.py`; the D2 statement for lengths not of the form b^T (it is stated
  for every integer X ≥ 1, which Lemma 2.1 uses).
- **Rules.** ivory: edits; `topk.py` (2·10³ samples, seconds); `params_u3.py`: **slip:** its first run on ivory ran
  to the 250-second timeout with no output (a grid far larger than intended; within IVORY-RULES' 300 s cap but beyond
  "a few seconds"); then two short runs (≈ 12 s and ≈ 5 s) on a coarser grid, and the full grid moved to the M4. All
  under `nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout`, load read first (≤ 0.10); nothing under /tmp or
  /dev/shm. M4: `~/claude/w2-p4t2/` only, one process of mine at a time, `nice -n 19`, `nohup`, busy count read in its
  own call before each start (2 before two timing runs of < 1 s, 1 before run 1, 2 before run 2). Run 1 (`run.sh`,
  PID 43359) 00:55:37–00:59:02 UTC; run 2 (`params_u3.py`, PID 43903) started 01:01:36 UTC, finished 01:01:50 UTC (`DONE2`). Protocol
  deviation: shapes (see §6). Nothing killed.
- **What runs:** nothing of mine (both M4 runs finished; checked 01:06 UTC). Nothing of mine runs on ivory.
