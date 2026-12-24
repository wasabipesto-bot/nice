# P4-TBA: the open averaged statement (TBA) of the single-label line (report of assignment PA, wave 3)

*Prover agent of this program, working alone (assignment PA of `W3/BRIEF.md`). Nothing here is refereed. Labels:
**[P]** proved here; **[C]** computed (program, range); **[J]** judgement; **[L]** taken from elsewhere, not re-proved.
Working files: `W3/pa/`.*

## State and next step

- **Director's note, 06:41 UTC (2026-12-24).** One sentence changed by the director after the referee's confirmation
  reading (`W3/REFEREE-P4-TBA.md`, section "Confirmation of the repairs", the one place not confirmed): in §4.4 the
  range for the size exp(O(1/δ)) of b₅(δ) read "[δ₀, 1/3)" and now reads "[δ₀, δ₁] with δ₁ < 1/3", with the size
  for δ → 1/3 added in the referee's form. It is a remark, not a numbered statement; nothing else was changed.
- **Refereed and repaired, 06:21 UTC (2026-12-24).** Referee's report: `W3/REFEREE-P4-TBA.md` (evidence `W3/pa-ref/`).
  Its verdict: no error in the mathematics of the route; Lemma AC, Lemma ME, Corollary U4, Lemma PL proved as
  stated; Theorem U4, the first display of Proposition 5.1 and Theorem TBA proved after two repairs of the size
  conditions. Both repairs and the small points asked for are made in this file. Changed places: §3.5, the
  sentence under the table (line 257); §4.1, (S₄) (viii) (lines 285–288) and its two consequences (lines
  292–293); §4.2, hypothesis of Theorem U4 (line 297); §4.3, Step 2 (lines 335–336) and Step 3 (d) (line 369);
  §4.4, the size of b₅(δ) and (viii) (lines 386–394); §5.1, hypothesis of Proposition 5.1 (line 424) and the
  weighted form after it marked [J] (lines 434–436); §5.3, (S₅), b₆(δ) with (B1) and (B2), hypothesis of
  Theorem TBA, b_A(δ) (lines 483–496), four places of its proof (lines 507–510, 516, 525–526, 529) and the check
  for q = 1, 2 (lines 540–544); §8, item 4 (lines 620–621). No lemma, proposition or theorem changed other than
  in its hypotheses. The words "not refereed" and "no independent referee" below (line 3, §0, the titles of
  §§4 and 5, §6, the end of §8's list) describe the state before that report.
- **State: the report is complete in the form below; nothing of mine runs anywhere** (ivory: two runs of
  `W3/pa/me_test.py`, 2 s and 1 s, ended; the M4 and eventeo were not used; no PID to record).
- Done: §0 result; §1 why the recorded routes stopped; §2 Lemma AC; §3 marks, Lemma ME, test; §4 Theorem U4 and
  Corollary U4 (two-sided single-label count for |J| ≤ b^(1/3−δ)); §5 (TBA): summed form, pair law, per position
  with C_A = 6; §6 narrowest open statement; §7 table; §8 not checked, rules, slips; §9 the director's added step
  (the outside Lean proof of conjecture 1 does not give (TBA)).
- **Next step (for whoever continues):** the three repairs of §6 towards |J| ≤ b^(1/2−δ): two-sided marks
  (minorants), Lemma PL inside the gap sums of §4, a bottom ladder in place of Lemma G. Open inside this file:
  the weighted form after Proposition 5.1 ([J], not used).
- History: started 04:02 UTC; route found 04:40 UTC; added step answered 04:50 UTC (these three times were typed
  by hand, see §8).

## 0. Result in short

Setting of the record (`W2/P4-SINGLE-LABELS.md`): b ≥ 2^100, b mod 5 ≠ 1, I_b the roots n whose square and cube
have b digits together, J a set of q labels, E(J, 1_J) = {n ∈ I_b : every label of J occurs exactly once among the
b digits of n², n³}, P_b(1_J) the model probability (b independent uniform digits; ≈ e^(−q)).

- **Corollary U4 [P, not refereed] (§4).** For every δ ∈ (0, 1/3) there is an effective b₅(δ) such that for
 every b ≥ b₅(δ) with b mod 5 ≠ 1 (composite b: also 6^ω(b) ≤ b^(δ/2), 14·3^ω(b) ≤ b^δ, as in Corollary B1) and
 **every J with |J| ≤ b^(1/3−δ): | #E(J, 1_J)/(#I_b·P_b(1_J)) − 1 | ≤ 7b^(−δ/2).** The upper bound is new (Theorem U4,
 explicit); the lower bound is the record's Corollary B1. This is the conclusion of the record's Theorem S,
 now without the hypothesis (TBA); the record had the upper bound up to c₁(ln b)³/ln ln b.
- **Theorem TBA [P, not refereed] (§5.3).** (TBA) of P4T §5.1 holds as stated, with C_A = 6, for every
 δ ∈ (0, 1/3), b ≥ b_A(δ) and q ≤ b^(1/3−δ): for every p ∈ Θ₁ and w ∈ J,
 #{n ∈ E : digit_p(n) = w} ≤ 6·#{n ∈ I_b : digit_p(n) = w}·P_b(1_J) + b^(−3)·#I_b·P_b(1_J).
 (For every non-leading top position of top-distance ≥ D₂ = O(1/δ²), with 5·#I_b/b in place of the first term.)
 **Proposition 5.1 [P]:** the summed form, Pr(E ∩ {a J-hit in the top ≈ 9,400q levels}) ≤ 3b^(−δ/2)·P_b(1_J).
- **How (§§2–3).** *Lemma AC [P on the record's `invTop`, `linear_sum_bound`]:* a cubic exponential sum of size
 ≥ δX has one Q ≤ 2^226δ^(−74) with ‖Qγ_i‖ ≤ 2^786δ^(−257)X^(−i) for i = 1, 2, 3, also on sub-intervals, with no
 integrality hypothesis. *Lemma ME [P]:* line E's Theorem E1 with r ≤ b/3 smooth weights ("marks":
 Fejér-smoothed majorants of digit indicators) on TOP positions, at top level 0, on every fibre with low part
 outside one exceptional set and on every sub-interval of it, with an absolute error; the gap between marks
 and pattern is G₁ = 74d + 2ρ₂ + 6 levels whatever the top discard κ is. *The ladder* is then in κ
 (κ_(i+1) = κ_i + G₁ + 1) at the same level 0: the gap of one step lies in the marked top of the next, and E is
 decomposed by the first gap free of J-labels. The band's own law is needed only for one power at a time
 (Lemma TOP-k of the record); for (TBA) per position also a pair law for a bounded number of digits (Lemma PL).
- **What the earlier routes lacked (§1)**, **the narrowest open statement (§6):** the same count for
 b^(1/3−δ) < |J| ≤ b^(1/2−δ); the exponent 1/3 comes from three losses of the method, each with a named repair.
- **The outside Lean proof of conjecture 1 (§9):** it neither contains nor implies (TBA) or any count for a
 prescribed sub-family J.
- **[C] (§3.5):** a toy-size test of the mechanism of Lemma ME (b = 6): supports it for every leading digit.

## 1. Why the recorded routes stopped, and what is different here

1. *The top block.* Theorems U, U2, U3 fix a top block of ĥ digits of n (level ĥ ≥ 1) so that the digits above
 the band are constant on a block ("determined set", T-good blocks). The band of level ĥ_i (≈ 3ĥ_i + κ levels)
 must lie in the determined set of the next level, which forces ĥ_(i+1) ≥ 3ĥ_i + κ: a geometric ladder, about
 log₃ b steps, and Lemma G's loss q/R_t with R_t ≤ log₃ b. U2/U3 replace the union bound by products over
 bands, which needs the band's own joint law and reaches (ln b)³/ln ln b.
2. *One marked band position by runs* (P4T2 Proposition 2.2): the marked digit is constant on runs of x, E1 is
 applied run by run, and the error b^(−d)X per run allows a mark only within ≈ ρ levels of the middle.
3. *Any norm of 1_E* loses e^(q/r′) (P4T2 §4.5), and (CF_η)/(TB*) ask for a statement about the middle given a
 band digit that the record's E1 could not give.
Here: (i) a mark is a trigonometric polynomial in n^e/b^(t+1); its frequencies shift the three coefficients of
the phase by at most Ω, and the middle's coefficients live in a lattice of spacing b^(κ+1); so a mark may sit
anywhere above a gap of G₁ levels, and E1 holds jointly with any r ≤ b/3 marks (Lemma ME). (ii) At top level 0
nothing above the middle is "determined": every position above the gap is markable, so no exceptional top
blocks, no T-good blocks, no partial-block term. (iii) The unavoidable gap of G₁ levels is made markable by
the next step of a ladder in κ, which is arithmetic (κ_i = κ_0 + i(G₁ + 1)), so it has as many steps as needed
(k_max ≈ q/(δ ln b)) and the event "all k_max gaps are hit" has probability ≤ b^(−5)e^(−q).
## 2. Lemma AC: a cubic exponential sum that is large has all three coefficients near rationals with one denominator [P, on the record's `invTop` and `linear_sum_bound`, which are [L]]

Notation: e(t) = exp(2πit), ‖t‖ = distance to the nearest integer. Inputs **[L]** (Lean-checked in the record,
quoted from `LEAN610/BLUEPRINT-6.md` D2): (IT_d) for a real polynomial phase of degree ≤ d ∈ {2, 3} with leading
coefficient γ_d, an integer M ≥ 1 and 0 < δ ≤ 1: |Σ_{m<M} e(phase(m))| ≥ δM implies an integer
1 ≤ Q ≤ 2^a·δ^(−e) with ‖Qγ_d‖ ≤ 2^c·δ^(−f)·M^(−d), where (a, e, c, f) = (6, 2, 16, 6) for d = 2 and (31, 10, 74, 26)
for d = 3; (LS) |Σ_{m<M} e(γ₀ + γ₁m)|·‖γ₁‖ ≤ 1/2. In this section δ is the size of the sum (in §§3–4 it is always
b^(−d), and the letter δ is the range exponent of the record).

Constants: B₀(δ) = 2^226·δ^(−74), B₃(δ) = 2^269·δ^(−90), B₂(δ) = 2^554·δ^(−182), B₁(δ) = 2^785·δ^(−257).

**Lemma AC.** Let γ₀, …, γ₃ be real, φ(x) = γ₀ + γ₁x + γ₂x² + γ₃x³, X ≥ 1 an integer, 0 < δ ≤ 1, and
|Σ_{x<X} e(φ(x))| ≥ δX. Then there is ONE integer 1 ≤ Q ≤ B₀(δ) with
 ‖Qγ₃‖ ≤ B₃(δ)·X^(−3), ‖Qγ₂‖ ≤ B₂(δ)·X^(−2), ‖Qγ₁‖ ≤ B₁(δ)·X^(−1).
No integrality hypothesis on the γ_i is made (the record's `es_chain` assumes γ₃M₃ ∈ ℤ etc. and concludes exact
integrality; here the conclusion is approximate and unconditional).

*Proof.* Two tools. *(Classes)* as in D2: for integers Q ≥ 1, r < Q let Y_r = #{y ≥ 0 : Qy + r < X}; then
Σ_r Y_r = X, S = Σ_r S_r with S_r = Σ_{y<Y_r} e(φ(Qy + r)); if |S| ≥ δX some r has Y_r ≥ 1 and |S_r| ≥ δY_r; if
Q ≤ X then X/(2Q) ≤ Y_r for every r. *(Abel on pieces)* Let a_y be complex numbers and ϑ a real function on the
integers of an interval [0, Y), with total variation V = Σ_y |ϑ(y+1) − ϑ(y)|. Cut [0, Y) greedily into consecutive
intervals on each of which the variation of ϑ is ≤ 1/8 (a new interval starts at the first point where the
variation since the last start exceeds 1/8); their number is N ≤ 8V + 1. If |Σ_{y<Y} a_y e(ϑ(y))| ≥ D, then one
piece I has |Σ_{y∈I} a_y e(ϑ(y))| ≥ D/N, and by partial summation on I (U = the partial sums of a over initial
segments of I; |e(α) − e(β)| ≤ 2π|α − β|): |Σ_{y∈I} a_y e(ϑ(y))| ≤ max|U|·(1 + 2π/8) < 2·max|U|. So there is an
interval I′ ⊆ [0, Y) with |Σ_{y∈I′} a_y| ≥ D/(2N).
*Remark (M).* In (IT_d), if the sum over M terms is ≥ D with D ≥ δ*·Y for some Y ≥ M, then with δ_eff = D/M ≤ 1:
Q ≤ 2^a·δ*^(−e) and ‖Qγ_d‖ ≤ 2^c·δ_eff^(−f)·M^(−d) = 2^c·M^(f−d)·D^(−f) ≤ 2^c·δ*^(−f)·Y^(−d), because f ≥ d and
M ≤ Y, D ≥ δ*Y. (So a large sum over a short piece costs nothing extra.)

*Stage 1.* (IT₃) with M = X: 1 ≤ Q₃ ≤ 2^31δ^(−10), Q₃γ₃ = z₃ + θ₃ with z₃ ∈ ℤ, |θ₃| ≤ τ₃X^(−3), τ₃ := 2^74δ^(−26).
If Q₃ > X: take Q = Q₃ (≤ B₀). Then ‖Qγ₃‖ ≤ τ₃X^(−3) ≤ B₃X^(−3), and X² < 2^62δ^(−20) ≤ 2B₂, X ≤ 2B₁ make the
other two bounds trivial (‖·‖ ≤ 1/2). So let Q₃ ≤ X.
*Stage 2.* Take r < Q₃ with Y_r ≥ 1 and |S_r| ≥ δY_r. For integers y ≥ 0,
 φ(Q₃y + r) = φ(r) + β_r y + γ₂′y² + (Q₃γ₃)(Q₃²y³ + 3Q₃ry² + 3r²y), γ₂′ := Q₃²γ₂, β_r := γ₁Q₃ + 2γ₂Q₃r,
and (Q₃γ₃)(Q₃²y³ + 3Q₃ry² + 3r²y) ≡ ϑ(y) := (θ₃/Q₃)·((Q₃y + r)³ − r³) (mod 1). ϑ is monotone on y ≥ 0 and, as
Q₃y + r < X, its total variation on [0, Y_r) is ≤ |θ₃|X³/Q₃ ≤ τ₃. (Abel on pieces) with a_y = e(φ(r) + β_r y + γ₂′y²),
D = δY_r, N ≤ 8τ₃ + 1 ≤ 9τ₃: an interval I′ ⊆ [0, Y_r) with |Σ_{y∈I′} a_y| ≥ δ₂Y_r, δ₂ := δ/(18τ₃) ≥ 2^(−79)δ^27.
A shift of y does not change the leading coefficient γ₂′, so (IT₂) with Remark (M) (Y = Y_r, δ* = δ₂) gives
1 ≤ Q′ ≤ 2^6δ₂^(−2) ≤ 2^164δ^(−54) and ‖Q′γ₂′‖ ≤ 2^16δ₂^(−6)Y_r^(−2) ≤ 2^16·2^474δ^(−162)·(2Q₃/X)² ≤ 2^554δ^(−182)X^(−2).
Put Q := Q′Q₃². Then 1 ≤ Q ≤ 2^164δ^(−54)·2^62δ^(−20) = B₀; ‖Qγ₂‖ = ‖Q′γ₂′‖ ≤ B₂X^(−2);
‖Qγ₃‖ ≤ Q′Q₃·‖Q₃γ₃‖ ≤ 2^164δ^(−54)·2^31δ^(−10)·2^74δ^(−26)·X^(−3) = B₃X^(−3).
*Stage 3.* If Q > X then X < B₀ ≤ 2B₁ and the bound for γ₁ is trivial. Let Q ≤ X; take ρ < Q with Z_ρ ≥ 1 (class
sizes for Q) and |S_ρ| ≥ δZ_ρ. Write Qγ₃ = z + θ₃′, Qγ₂ = z′ + θ₂′ with z, z′ ∈ ℤ, |θ₃′| ≤ B₃X^(−3), |θ₂′| ≤ B₂X^(−2).
For integers ζ ≥ 0,
 φ(Qζ + ρ) ≡ φ(ρ) + (Qγ₁)ζ + ϑ₂(ζ) + ϑ₃(ζ) (mod 1), ϑ₂(ζ) = (θ₂′/Q)((Qζ + ρ)² − ρ²), ϑ₃(ζ) = (θ₃′/Q)((Qζ + ρ)³ − ρ³),
both monotone on ζ ≥ 0 with total variations ≤ B₂ and ≤ B₃ on [0, Z_ρ). (Abel on pieces) with ϑ = ϑ₂ + ϑ₃
(variation ≤ B₂ + B₃), N ≤ 8(B₂ + B₃) + 1 ≤ 2^558δ^(−182): an interval I′ with
|Σ_{ζ∈I′} e(φ(ρ) + (Qγ₁)ζ)| ≥ δZ_ρ/(2N). By (LS), ‖Qγ₁‖ ≤ N/(δZ_ρ) ≤ 2QN/(δX) ≤ 2·2^226δ^(−74)·2^558δ^(−182)·δ^(−1)/X
= B₁X^(−1). ∎

**Lemma AC′ (sub-intervals).** Let 0 ≤ Y₁ < Y₂ ≤ X be integers and |Σ_{Y₁≤x<Y₂} e(φ(x))| ≥ δX. Then there is an
integer 1 ≤ Q ≤ B₀(δ) with ‖Qγ₃‖ ≤ B₃X^(−3), ‖Qγ₂‖ ≤ (B₂ + 3B₃)X^(−2), ‖Qγ₁‖ ≤ (B₁ + 2B₂ + 9B₃)X^(−1). In particular
all three are ≤ B′(δ)·X^(−i) with **B′(δ) := 2^786·δ^(−257)**.

*Proof.* Y := Y₂ − Y₁ ≤ X; φ(Y₁ + y) has coefficients γ₃′ = γ₃, γ₂′ = γ₂ + 3γ₃Y₁, γ₁′ = γ₁ + 2γ₂Y₁ + 3γ₃Y₁². The sum
is ≥ δ′Y with δ′ := δX/Y ∈ [δ, 1]. Lemma AC for (Y, δ′): Q ≤ B₀(δ′) ≤ B₀(δ) and, each B_i being c_i·δ^(−f_i) with
f_i ≥ i, ‖Qγ_i′‖ ≤ c_iδ′^(−f_i)Y^(−i) = c_iδ^(−f_i)X^(−f_i)Y^(f_i−i) ≤ B_i(δ)X^(−i). Then ‖Qγ₂‖ ≤ ‖Qγ₂′‖ + 3Y₁‖Qγ₃‖
≤ (B₂ + 3B₃)X^(−2) and ‖Qγ₁‖ ≤ ‖Qγ₁′‖ + 2Y₁‖Qγ₂‖ + 3Y₁²‖Qγ₃‖ ≤ (B₁ + 2B₂ + 6B₃ + 3B₃)X^(−1) (Y₁ ≤ X). ∎

**In powers of b.** For b ≥ 2^100 and δ = b^(−d), d ≥ 1: B₀ ≤ b^(74d+3) and B′ ≤ b^(257d+8). Put
**κ_Q := 74d + 3, κ_B := 257d + 8.**
## 3. Marks, and Lemma ME: line E's Theorem E1 with smooth weights on TOP positions [P on §2 and on line E's Lemmas C, R, D4.1–D4.5, (F0)–(F8)]

### 3.1 Parameters, fibres, positions

b ≥ 2^100, b mod 5 ≠ 1, L = ⌊(b+3)/5⌋, **m := L − 1 (top level 0: no top block is fixed)**; 3m < b. Integers
j ≥ 1, ρ ≥ 1, σ ≥ 0, ρ₂ ≥ 1, and
 d := 3j + ρ, κ_Q := 74d + 3, κ_B := 257d + 8, W_Q := 4j + ρ + 2κ_Q + σ + 3, ℓ := ⌊log₂ b⌋,
 λ := 4(W_Q(ℓ + 1) + j + 4), G₀ := 2^(λ/2), N := b^(1+2ρ₂), η := b^(−1−ρ₂), **G₁ := 74d + 2ρ₂ + 6**.
*Fibres.* For integers s ≥ λ, 1 ≤ H ≤ b − 1, a < b^s: n = n₀ + x·b^s, n₀ := H·b^m + a, x < X := b^T, T := m − s.
Every n ∈ [b^(L−1), b^L) lies on exactly one fibre; I_b = [A, B) meets a fibre in {x ∈ [Y₁, Y₂)} for integers
0 ≤ Y₁ ≤ Y₂ ≤ X depending on (H, a) (for H·b^m + x·b^s + a ≥ A is "x ≥ x_A + 1[a < a_A]" with
A − H·b^m = x_A·b^s + a_A, and likewise at B). Digits of n^e below level s depend on a only. n₀ < b^(m+1).
*Positions.* For integers κ, ω: 𝓜_κ(s) := {(e, t) : s + λ ≤ t ≤ e·m − κ − 2} (line E's middle with top discard κ);
𝒯_ω := {(e, t) ∈ Π : t ≥ e·m − ω}.

### 3.2 Marks

F_N(u) = Σ_{|g|<N} (1 − |g|/N)e(gu) = N^(−1)(sin πNu/sin πu)² is the Fejér kernel: F_N ≥ 0, ∫₀¹F_N = 1, and for
0 < |u| ≤ 1/2, F_N(u) ≤ 1/(4Nu²), so ∫_{η≤|u|≤1/2} F_N ≤ 1/(2Nη) = b^(−ρ₂)/2. For a label w ∈ [b] let
I_w = [w/b, (w+1)/b], I_w′ = I_w + [−η, η], I_w″ = I_w + [−2η, 2η] (arcs of ℝ/ℤ), c_N := (1 − b^(−ρ₂)/2)^(−1) ≤ 1 + b^(−ρ₂),
 **ψ_w := c_N·(1_{I_w′} ∗ F_N).**
(ψ1) ψ_w is a real trigonometric polynomial of degree < N; ψ̂_w(g) = c_N·1̂_{I_w′}(g)(1 − |g|/N), so
 |ψ̂_w(g)| ≤ c_N·min(1/b + 2η, 1/(π|g|)) and ψ̂_w(0) = c_N(1/b + 2η).
(ψ2) 0 ≤ ψ_w ≤ c_N, and ψ_w ≥ 1 on I_w (for θ ∈ I_w: ∫_{I_w′} F_N(θ − u)du ≥ ∫_{−η}^{η} F_N ≥ 1 − b^(−ρ₂)/2).
(ψ3) ψ_w ≤ c_N·1_{I_w″} + b^(−ρ₂) (for θ ∉ I_w″: ∫_{I_w′} F_N(θ − u)du ≤ ∫_{|u|≥η} F_N ≤ b^(−ρ₂)/2, and c_N ≤ 2).
(ψ4) W_ψ := Σ_g |ψ̂_w(g)| ≤ c_N(1 + (2/π)(1 + ln N)) ≤ 4 + 1.3(1 + 2ρ₂)ln b. **Size condition (W): 4 + 1.3(1 + 2ρ₂)ln b ≤ b**,
 so W_ψ ≤ b.
For a position p = (e, t) and n put θ_p(n) := n^e/b^(t+1) mod 1; digit_p(n) = w iff θ_p(n) ∈ [w/b, (w+1)/b). The
*mark* (p, w) is the weight ψ_{p,w}(n) := ψ_w(θ_p(n)) ≥ 1[digit_p(n) = w]. For a finite set 𝔪 of marks,
ψ_𝔪 := ∏_{(p,w)∈𝔪} ψ_{p,w} (ψ_∅ = 1).

### 3.3 Resonance and the exceptional set

For a configuration (ι, pos) and 𝐡 ∈ Freq, 𝐡 ≠ 0, with μ = lvl(𝐡), 𝐀, 𝐁 as in D4.2:
 **Res_Q(𝐡, a) :⟺ there is an integer 1 ≤ Q ≤ b^(κ_Q) with b^λ | Q(𝐀 + 3a𝐁) or b^λ | Q·a·(2𝐀 + 3a𝐁)**
(line E's Res⁺ with κ replaced by κ_Q; it depends on a mod b^λ only).
**Proposition X′.** Let 𝒥 be the family of sets J′ ⊂ {2, 3} × {0, …, b−1} with 1 ≤ #J′ ≤ j, resW_{J′}(a′) :=
Σ_{𝐡∈Freq(J′), 𝐡≠0, Res_Q(𝐡,a′)} Wt(𝐡), E_gcd := {a′ < b^λ : gcd(a′, b^λ) > G₀}, E_res := {a′ ∉ E_gcd :
Σ_{J′∈𝒥} resW_{J′}(a′) > b^(−j−ρ)}, **𝔈 := E_gcd ∪ E_res**. Then #𝔈 < b^(λ−σ). 𝔈 depends only on (b, j, ρ, σ).
*Proof.* Line E's proof of Proposition X word for word with κ_Q for κ and W_Q for W: it uses κ only in
Σ_{Q≤b^κ} Q ≤ b^(2κ) and in the identity W = 4j + ρ + 2κ + σ + 3, and it uses no size hypothesis beyond b ≥ 2 and
t + 1 ≤ b for the positions (F8). ∎

### 3.4 Lemma ME

**Lemma ME.** Let the parameters be as in 3.1 with (W). Let κ, ω, s be integers with
 κ ≥ κ_B, ω ≥ 0, **κ − ω ≥ G₁**, λ ≤ s, 2s + λ + κ ≤ m.
Let 0 ≤ r ≤ b/3, positions p₁, …, p_r ∈ 𝒯_ω (p_i = (e_i, t_i); they need not be distinct) and real trigonometric
polynomials ψ₁, …, ψ_r of degree < N with W_i := Σ_g |ψ̂_i(g)|; Ψ(n) := ∏_i ψ_i(θ_{p_i}(n)). Then for every fibre
(H, a) with **a mod b^λ ∉ 𝔈**, all integers 0 ≤ Y₁ ≤ Y₂ ≤ X, every J′ ⊆ 𝓜_κ(s) with #J′ ≤ j and every v : J′ → [b]:

 | Σ_{Y₁≤x<Y₂} Ψ(n)·(1[digit_p(n) = v(p) ∀p ∈ J′] − b^(−#J′)) | ≤ 2·(∏_i W_i)·X·b^(−#J′−ρ)  (n = n₀ + x b^s).

There is no exceptional set of H, the error is absolute (relative to the full length X, also when Y₂ − Y₁ is
small), and the gap G₁ between marks and pattern does not depend on κ.

*Proof.* For J′ = ∅ the left side is 0. Let J′ ≠ ∅. Expand the pattern by (F7) and every ψ_i in its Fourier series:
 Σ_x Ψ·1[pattern] = Σ_{𝐠} Σ_{𝐡∈Freq(J′)} (∏_i ψ̂_i(g_i))·(∏ dcoef)·S(𝐠, 𝐡),
 S(𝐠, 𝐡) := Σ_{Y₁≤x<Y₂} e(Φ(n)), Φ(n) := (E₂ + F₂)n² + (E₃ + F₃)n³,
with E_e = Σ_{p∈J′, power e} h_p/b^(t_p+1) (D4.1) and F_e := Σ_{i: e_i=e} g_i/b^(t_i+1), |g_i| < N. The terms with 𝐡 = 0
add up to b^(−#J′)·Σ_x Ψ(n) (F2). Hence the left side of the lemma is at most
Σ_𝐠 ∏|ψ̂_i(g_i)|·Σ_{𝐡≠0} Wt(𝐡)|S(𝐠, 𝐡)|, and it suffices to prove the

**Claim.** If 𝐡 ≠ 0, Wt(𝐡) ≠ 0 and |S(𝐠, 𝐡)| ≥ b^(−d)·X, then Res_Q(𝐡, a).

Given the claim: |S| < b^(−d)X unless Res_Q(𝐡, a) (⟺ Res_Q(𝐡, a mod b^λ), as n₀ ≡ a mod b^λ), and then |S| ≤ X.
As a mod b^λ ∉ 𝔈, resW_{J′}(a mod b^λ) ≤ b^(−j−ρ); Σ_𝐡 Wt(𝐡) ≤ b^(2#J′) (F8, t + 1 ≤ 3m < b). So the left side is
≤ ∏W_i·X·(b^(−3j−ρ+2#J′) + b^(−j−ρ)) ≤ 2∏W_i·X·b^(−#J′−ρ) (#J′ ≤ j).

*Proof of the claim.* In x (n = n₀ + x b^s) Φ is γ₀ + γ₁x + γ₂x² + γ₃x³ with γ_i = γ_i^mid + π_i, where
 γ₃^mid = b^(3s)E₃, γ₂^mid = b^(2s)(E₂ + 3n₀E₃), γ₁^mid = b^s(2n₀E₂ + 3n₀²E₃) (D4.1),
 π₃ = b^(3s)F₃, π₂ = b^(2s)(F₂ + 3n₀F₃), π₁ = b^s(2n₀F₂ + 3n₀²F₃).
(a) *The marks move the coefficients little.* With r_e marks of power e (r₂ + r₃ = r), t_i ≥ e_i·m − ω and |g_i| < N:
|F₃| ≤ r₃N·b^(ω−3m−1), |F₂| ≤ r₂N·b^(ω−2m−1); with n₀ < b^(m+1) and X = b^(m−s):
 |π₃|X³ ≤ r₃N b^(ω−1), |π₂|X² ≤ r₂N b^(ω−1) + 3r₃N b^ω, |π₁|X ≤ 2r₂N b^ω + 3r₃N b^(ω+1);
all three are ≤ **Ω := 3rN·b^(ω+1)**.
(b) *Lemma AC′* (δ = b^(−d)): an integer 1 ≤ Q ≤ B₀ ≤ b^(κ_Q) with ‖Qγ_i‖ ≤ B′X^(−i), B′ ≤ b^(κ_B). Hence
 ‖Qγ_i^mid‖ ≤ ‖Qγ_i‖ + Q|π_i| ≤ (B′ + B₀Ω)·X^(−i) (i = 1, 2, 3), and
 B′ + B₀Ω ≤ b^(κ_B) + b^(74d+3)·3r·b^(1+2ρ₂)·b^(ω+1) ≤ b^κ + b^(74d+2ρ₂+ω+6) ≤ 2b^κ < b^(κ+1)
(3r ≤ b; κ ≥ κ_B; κ ≥ ω + G₁).
(c) *The middle coefficients lie in a lattice of spacing b^(κ+1)X^(−i).* M₃ := b^(3T−κ−1), M₂ := b^(2T−κ−1) (integers,
T ≥ κ + 1). γ₃^mid·M₃ = Σ_{power 3} h_p·b^(3m−κ−2−t_p) ∈ ℤ because t_p + κ + 2 ≤ 3m on 𝓜_κ(s). So Qγ₃^mid ∈ M₃^(−1)ℤ and
‖Qγ₃^mid‖ < b^(κ+1)X^(−3) = 1/M₃: **Qγ₃^mid ∈ ℤ.** Then
Qγ₂^mid·M₂ = Q·Σ_{power 2} h_p·b^(2m−κ−2−t_p) + 3n₀·(Qγ₃^mid)·b^(2T−κ−1−s) ∈ ℤ (t_p + κ + 2 ≤ 2m; 2T − κ − 1 − s ≥ T + λ − 1 ≥ 0
as T ≥ s + λ + κ), and ‖Qγ₂^mid‖ < b^(κ+1)X^(−2) = 1/M₂: **Qγ₂^mid ∈ ℤ.**
(d) *Resonance*, as in line E's Lemma P. b^μE₂ = 𝐀, b^μE₃ = 𝐁, μ ≥ s + λ + 1 (D4.2).
Case μ ≥ 2s + λ: Qγ₂^mid = Q·b^(2s−μ)(𝐀 + 3n₀𝐁) ∈ ℤ, so b^(μ−2s) | Q(𝐀 + 3n₀𝐁), so b^λ | Q(𝐀 + 3n₀𝐁).
Case μ < 2s + λ: M₁ := b^(μ−s); γ₁^mid·M₁ = n₀(2𝐀 + 3n₀𝐁) ∈ ℤ, so Qγ₁^mid ∈ M₁^(−1)ℤ; and
‖Qγ₁^mid‖ < b^(κ+1)X^(−1) ≤ 1/M₁ because M₁ ≤ b^(s+λ−1) and T ≥ s + λ + κ. So Qγ₁^mid = Q·n₀(2𝐀 + 3n₀𝐁)/b^(μ−s) ∈ ℤ and,
as μ − s ≥ λ + 1, b^λ | Q·n₀(2𝐀 + 3n₀𝐁).
In both cases Res_Q(𝐡, n₀) with this Q ≤ b^(κ_Q); n₀ ≡ a (mod b^λ). ∎

**Why this is not Proposition 2.2 of P4T2 again.** There the marked digit is cut into runs and the pattern sum
is bounded run by run (error b^(−d)X per run), which allows a mark only where there are few runs, i.e. within
≈ ρ levels of the middle's top. Here the mark is a trigonometric polynomial; what matters is only by how much
its frequencies can move the three coefficients (Ω ≈ N·b^ω windings), against the spacing b^(κ+1) of the lattice
in which the middle's coefficients live. So a mark may sit anywhere above the gap, the leading digits included,
and any number r ≤ b/3 of marks is allowed at the price ∏W_i ≤ b^r in the error.

### 3.5 Test of the mechanism at toy size [C]

Program `W3/pa/me_test.py` (ivory, 2 s and 1 s; outputs `W3/pa/me_test_out_b6.txt`, `me_test_out_b6_H234.txt`).
b = 6, m = 8, s = 2, X = 6^6 = 46,656; fibres n = H·b^m + x·b^s + a for every leading digit H = 1, …, 5 (a = 7; for
H = 1, 5 also a = 6). Sharp marks (digit indicators, not the smooth majorants) at the levels e·m, patterns g
levels below; the total-variation distance between the joint law and (law of the marks) × (uniform pattern):

| g | mark (2, 2m) × pattern (3, 3m − g) | mark (3, 3m) × pattern (2, 2m − g) | two marks × two patterns |
|---|---|---|---|
| 1 | 0.010 – 0.079 | 0.096 – 0.351 | 0.58 – 0.81 |
| 2 | 0.002 – 0.009 | 0.038 – 0.053 | 0.11 – 0.29 |
| 3 | 0.002 – 0.003 | 0.007 – 0.009 | 0.036 – 0.118 |
| 4 | 0.001 – 0.005 | 0.002 – 0.003 | 0.028 – 0.049 |

(ranges over the seven fibres; at g = 5, 6, 7, where only sampling noise is left, the values are 0.003–0.012
for the pairs and 0.026–0.065 for the quadruples, so g ≥ 4 is at the noise level). The distance falls by about a factor b per level of gap, which is the
boundary effect of sharp indicators, and no leading digit H behaves differently. This is the picture behind
Lemma ME (marks and patterns decouple across a gap, on every level-0 fibre); it is not a test of its constants.

## 4. Theorem U4: the upper bound for every label once, for all q ≤ b^(1/3−δ) [P on §§2–3 and the record's Lemmas W, B, LOW, TOP, TOP-k, G; not refereed]

Notation of the record (`W2/P4-SINGLE-LABELS.md`): J a set of q ≥ 1 labels, E = E(J, 1_J) = {n ∈ I_b : every label
of J occurs exactly once among the b digits of n², n³}, Y^S_J(n) ∈ ℕ^J the counts of the labels of J on the
positions S, Z_S = |Y^S_J|, P_g(y) the model probability with g independent uniform digits, Pr = uniform on I_b.

### 4.1 Parameters

Given δ ∈ (0, 1/3), b, q:
 ε := b^(−δ/2), R_b := ⌈q/ε⌉, K′ := ⌈max(e²q, q + ln(6/ε))⌉, **j := q + K′**,
 ρ := 3q + ⌈2q/ln b⌉ + 9, σ := ⌈q/ln b⌉ + 6, ρ₂ := 2q + ⌈q/ln b⌉ + 9, k_max := ⌈(q + 5 ln b)/(δ ln b)⌉ + 1,
and d, κ_Q, κ_B, W_Q, λ, N, η, G₁, 𝔈 as in §3 for these (j, ρ, σ, ρ₂). All of d, κ_B, G₁, W_Q are O(q + ln b) with
absolute constants (d ≤ 28.3q + 1.5δ ln b + 20), and λ = O((q + ln b) ln b).
**The ladder is in the top discard κ, at the same level 0:**
 κ_i := κ_B + G₁ + i(G₁ + 1), ω_i := κ_i − G₁ (0 ≤ i ≤ k_max); so ω_0 = κ_B and **ω_(i+1) = κ_i + 1**.
Position sets, for u ∈ U_b := {λ, 2λ, …, R_bλ} and 0 ≤ i < k_max (levels, in both powers e ∈ {2, 3}):
 B_u = [0, u), Γ_u = [u, u + λ), mid_i(u) := 𝓜_(κ_i)(u) = [u + λ, e·m − κ_i − 2],
 gap_i := [e·m − κ_i − 1, e·m − ω_i − 1] (G₁ + 1 levels per power, γ := 2(G₁ + 1) positions), top_i := 𝒯_(ω_i).
Then Π = B_u ⊔ Γ_u ⊔ mid_i(u) ⊔ gap_i ⊔ top_i, **top_(i+1) = top_i ⊔ gap_i**, and the gaps are pairwise disjoint.
The two leading positions lead = {(2, ℓ₂ − 1), (3, ℓ₃ − 1)} lie in top_0 (ℓ_e − 1 ≥ e·m); top_0 has at most
ν₀ := 2ω_0 + 3 other positions (ℓ_e ≤ e·m + e); no gap position is leading.
**Size conditions (S₄):** (i) b ≥ 2^100, b mod 5 ≠ 1, 1 ≤ q ≤ b^(1/3−δ); (ii) (W) of §3.2; (iii) (2R_b + 1)λ + κ_(k_max)
≤ m; (iv) κ_(k_max) + ρ₂ + 5 ≤ L/3; (v) β* := 2(R_b + 1)λ + 2κ_(k_max) + 9 satisfies β* + q ≤ b/4; (vi) with
x := (q/b)^(1/2): γx ≤ b^(−δ) and ν₀x ≤ 1; (vii) 16k_max ≤ b; **(viii) μ* ≥ ε/3**, where μ* := 1 − q(β* + q)/b − q²/b.
All hold for b ≥ b₅(δ) (4.4). ((i)–(vii) do not imply (viii), not even μ* > 0: (v) gives q(β* + q)/b ≤ q/4 only, and
the referee's parameter set b = 2^(10^14+1), δ = 2.46·10^(−13), q = 0.98967·b^(1/3−δ) satisfies (i)–(vii) with μ* < 0
[C, the referee's `W3/pa-ref/mu_sign.py`].)
Put 𝒦 := (1 + ε/(3μ*))·e^(2qβ*/b), F := e^(2q(β*+q)/b), y := (1 + x)^γ − 1,
S_B := Σ_e Σ_(t<R_bλ) Σ_(v∈J) π_(e,t)(v) (Lemma LOW), ℓ_e(J) := 1.01·q^(1/e)/(b^(1/6) − 1) + q/#I_b (Lemma TOP (i)),
 **𝒯₀ := ℓ₂(J) + 2ℓ₃(J) + 4.04·((1 + x)^(ν₀) − 1) + 4.04·(1 + x)^(ν₀)·y/(1 − y).**
Two consequences of (viii), used in 4.3: μ* > 0 and 1 + ε/(3μ*) ≤ 2; and **𝒦·F·P_b(1_J) ≤ 2**, because
𝒦·F ≤ 2e^(4qβ*/b + 2q²/b), P_b(1_J) ≤ (1 − q/b)^(b−q) ≤ e^(−q + q²/b), and 4qβ*/b ≤ q − 4q²/b by (v).

### 4.2 Statement

**Theorem U4.** Under (S₄) (i)–(viii),
 #E(J, 1_J)/#I_b ≤ [ P_b(1_J)·𝒦·(1 + F·(1 + b^(−L/4))·S_B + F·(1 + b^(−ρ₂))^q·𝒯₀) + b^(−4)e^(−q) ] / (1 − q/R_b).

**Corollary U4.** For every δ ∈ (0, 1/3) there is an effective b₅(δ) such that for every b ≥ b₅(δ) with
b mod 5 ≠ 1 (for composite b also 6^ω(b) ≤ b^(δ/2) and 14·3^ω(b) ≤ b^δ, as in Corollary B1) and every J with
q ≤ b^(1/3−δ): **#E(J, 1_J) ≤ (1 + 7b^(−δ/2))·#I_b·P_b(1_J)**; with Corollary B1,
 **| #E(J, 1_J)/(#I_b·P_b(1_J)) − 1 | ≤ 7b^(−δ/2).**
This is the conclusion of the record's Theorem S without the hypothesis (TBA).

### 4.3 Proof of Theorem U4

**Step 0 (exceptional low parts; the bottom by Lemma G).** N := {n ∈ I_b : n mod b^λ ∉ 𝔈}. I_b is an interval, so
#(I_b ∖ N) ≤ #𝔈·(#I_b/b^λ + 1) ≤ 2b^(−σ)#I_b (Proposition X′; b^λ ≤ #I_b). E_u := {Y^(Π∖Γ_u)_J = 1_J}; then
E ⊆ E_u ∪ {Z_(Γ_u) ≥ 1}, the Γ_u are disjoint, and Lemma G gives
 Pr(E)·(1 − q/R_b) ≤ max_(u∈U_b) Pr(E_u ∩ N) + 2b^(−σ). (G)
No full blocks are needed anywhere below (Lemma ME holds on sub-intervals of fibres), so the term 3b^(−1/3) of the
record's Theorems U, U2 does not occur.

**Step 1 (the first clean gap).** For n let i*(n) := min{i ≥ 0 : Z_(gap_i)(n) = 0}; F_i := {i* = i} (i < k_max),
F_∞ := {i* ≥ k_max}. Let 𝔐_i be the family of sets 𝔪 ⊆ top_i × J of marks with pairwise distinct positions,
pairwise distinct labels, and pos(𝔪) ∩ gap_(i′) ≠ ∅ for every i′ < i (so ∅ ∈ 𝔐_i only for i = 0; |𝔪| ≤ q).
For n ∈ E_u ∩ F_i put 𝔪(n) := {(p, digit_p(n)) : p ∈ top_i, digit_p(n) ∈ J}. Its labels are distinct (n ∈ E_u,
top_i ∩ Γ_u = ∅); it meets every gap_(i′), i′ < i (gap_(i′) ⊆ top_i and Z_(gap_(i′))(n) ≥ 1); so 𝔪(n) ∈ 𝔐_i. As
Z_(gap_i)(n) = 0: Y^(mid_i(u))_J(n) = 1_J − c_B(n) − 1_(lab 𝔪(n)), c_B := Y^(B_u)_J. With ψ_𝔪 ≥ 1[𝔪 exact] ≥ 0 (3.2):

 1[n ∈ E_u ∩ F_i] ≤ Σ_(𝔪∈𝔐_i) ψ_𝔪(n)·1[ Y^(mid_i(u))_J(n) = 1_J − c_B(n) − 1_(lab 𝔪) ]. (∗)

**Step 2 (one fibre, one mark set).** Fix u, i, 𝔪 ∈ 𝔐_i, r := |𝔪|, and a fibre Φ = (H, a; [Y₁, Y₂)) at s = u with
a mod b^λ ∉ 𝔈. c_B is constant on Φ; put y := 1_J − c_B(Φ) − 1_(lab 𝔪). If y ≱ 0 the indicator in (∗) vanishes on Φ.
Otherwise, Lemma B (K = K′), upper inequality, times ψ_𝔪 ≥ 0:
 ψ_𝔪·1[Y = y] ≤ ψ_𝔪·(Σ_(k<K′) (−1)^k T_k(Y) + T_(K′)(Y)), Y := Y^(mid_i(u))_J.
Each T_k is a combination, with coefficients ≥ 0, of indicators of patterns on |y| + k ≤ q + K′ = j positions of
mid_i(u) (as in line E's Lemma F), and the coefficients times b^(−#positions) sum to E_mod T_k (model with
g := #mid_i(u) digits). Lemma ME applies with κ = κ_i, ω = ω_i, s = u (κ_i ≥ κ_B; κ_i − ω_i = G₁; λ ≤ u;
2u + λ + κ_i ≤ m by (iii); r ≤ q ≤ b/3; the marks are in 𝒯_(ω_i), of degree < N, W_ψ ≤ b), so
 Σ_(x∈Φ) ψ_𝔪·T_k(Y) = E_mod T_k·(Σ_(x∈Φ) ψ_𝔪 + 2θ·b^(r−ρ)·X) for k ≤ K′.
By Lemma B in the model, Σ_(k<K′) (−1)^k E_mod T_k ≤ P_g(y) + E_mod T_(K′); and E_mod T_k ≤ q^k/k! (y! = 1). Hence
 Σ_(x∈Φ) ψ_𝔪·1[Y = y] ≤ (P_g(y) + 2q^(K′)/K′!)·Σ_(x∈Φ) ψ_𝔪 + 2b^(r−ρ)e^q·X.
b − g ≤ 2(u + λ) + 2κ_i + 7 ≤ β*. Lemma W: (f) 2q^(K′)/K′! ≤ (ε/3)e^(−q); (c) P_g(y) ≥ e^(−q)μ*, and μ* > 0 by (viii),
so P_g(y) + 2q^(K′)/K′! ≤ (1 + ε/(3μ*))·P_g(y) (this step needs μ* > 0); (e), with
c := 1_J − y and g − q ≥ b/2: P_g(y) ≤ (b/(g − q))^(|c|)·P_g(1_J) ≤ F^([c≠0])·P_g(1_J); (d) P_g(1_J) ≤ e^(2qβ*/b)P_b(1_J). So

 Σ_(x∈Φ) ψ_𝔪·1[Y = y] ≤ 𝒦·P_b(1_J)·F^([c≠0])·Σ_(x∈Φ) ψ_𝔪 + 2b^(r−ρ)e^q·X, c = c_B(Φ) + 1_(lab 𝔪). (∗∗)

**Step 3 (sum over fibres and mark sets).** The fibres at level u that meet I_b number ≤ (#I_b/b^m + 2)b^u, and
X = b^(m−u), b^m ≤ #I_b/2; so Σ_Φ X ≤ 2#I_b. From (∗), (∗∗), for fixed u:
 #(E_u ∩ N ∩ ∪_(i<k_max) F_i) ≤ 𝒦P_b(1_J)·Σ_(i<k_max) Σ_(𝔪∈𝔐_i) Σ_(n∈I_b) F^([c(n,𝔪)≠0])ψ_𝔪(n) + 4e^q#I_b·Σ_i Σ_𝔪 b^(|𝔪|−ρ).
(a) *𝔪 = ∅ (i = 0).* Σ_n F^([c_B(n)≠0]) ≤ #I_b + F·#{n ∈ I_b : Z_(B_u)(n) ≥ 1} ≤ #I_b·(1 + F(1 + b^(−L/4))S_B): for t < u
the residues r mod b^(t+1) with digit_t(r^e) = v number π_(e,t)(v)b^(t+1), and each has ≤ #I_b/b^(t+1) + 1 elements
in the interval I_b; b^(t+1) ≤ b^(R_bλ) ≤ b^(−L/4)#I_b by (iii).
(b) *𝔪 ≠ ∅: from marks to digits (Lemma EN).* For r ≥ 1 marks at distinct positions of top_(k_max):
 Σ_(n∈I_b) ψ_𝔪(n) ≤ c_N^r·#{n ∈ I_b : digit_p(n) = w ∀(p, w) ∈ 𝔪} + 4·4^r·b^(−ρ₂)·#I_b.
*Proof.* By (ψ3), ψ_𝔪 ≤ ∏(c_N·1[θ_p ∈ I_w″] + b^(−ρ₂)) ≤ c_N^r∏1[θ_p ∈ I_w″] + r2^(r−1)b^(−ρ₂), and
∏1[θ_p ∈ I_w″] ≤ 1[𝔪 exact] + Σ_p 1[θ_p ∈ I_w″ ∖ [w/b, (w+1)/b)]. The last set is inside two windows of length 3η.
*Window count:* for p = (e, t) ∈ Π with top-distance d = ℓ_e − t and a window [c, c + ν) ⊂ ℝ/ℤ:
#{n ∈ I_b : θ_p(n) ∈ window} ≤ ν·b·#I_b + 4b^(d−1) + 4. (For d ≥ 2 the proof of Lemma TOP (ii) with b^t replaced by
ν·b^(t+1): ≤ ν(B − A) + νA + 2b^(d−1) + 2 per non-wrapping piece; for d = 1 only k = 0 occurs and the count is
≤ ν·b·A/e + 1; and A ≤ #I_b·1.01/(b^(1/6) − 1).) With ν = 3η = 3b^(−1−ρ₂) and (iv): each position contributes
≤ 7b^(−ρ₂)#I_b; c_N^r ≤ 2; 14r + r2^(r−1) ≤ 4·4^r. ∎
(c) *The band's own law, one power at a time.* For S ⊆ top_(k_max) put S′ := S ∖ lead. Then
 Pr(digit_p ∈ J ∀p ∈ S) ≤ 1.01·x^(|S′|), and ≤ ℓ_e(J) if S contains the leading position of power e.
*Proof.* Lemma TOP-k on [A′, B′) = I_b for the k_e positions of S′ of power e (d₁ ≥ 2): the bound is
(q/b)^(k_e)·(1 + [A·b^(2−d₁) + 2b^w + (B^e − A^e)/b^(t_k)]/#I_b) ≤ (q/b)^(k_e)·(1 + 1.01/(b^(1/6) − 1) + 4b^(d_k)/#I_b)
≤ 1.01(q/b)^(k_e) (B^e ≤ 2b^(ℓ_e); d_k ≤ κ_(k_max) + 3; (iv)). The probability is ≤ the minimum over e, and
min ≤ 1.01(q/b)^(max(k₂,k₃)) ≤ 1.01(q/b)^((k₂+k₃)/2). Leading digit: Lemma TOP (i) summed over w ∈ J. ∎
For fixed positions S the events "digits at S equal a given injective labelling" are disjoint and inside
{digit_p ∈ J ∀p ∈ S}. Hence Σ_(𝔪∈𝔐_i, 𝔪≠∅) Pr(𝔪 exact) ≤ Σ_S Pr(digit_p ∈ J ∀p ∈ S) over the non-empty S ⊆ top_i
meeting gap_0, …, gap_(i−1). For i = 0: the three S ⊆ lead give ≤ ℓ₂(J) + 2ℓ₃(J); those with S′ ≠ ∅ give
≤ 4·1.01·((1 + x)^(ν₀) − 1). For i ≥ 1: S = (S ∩ lead) ⊔ (S ∩ top_0 ∖ lead) ⊔ ⊔_(i′<i)(S ∩ gap_(i′)) with non-empty
gap parts: ≤ 4·1.01·(1 + x)^(ν₀)·y^i. Sum over i (y < 1 by (vi)): **Σ_(i<k_max) Σ_(𝔪∈𝔐_i, 𝔪≠∅) Pr(𝔪 exact) ≤ 𝒯₀.**
(d) *Error terms.* #{𝔪 ∈ 𝔐_i : |𝔪| = r} ≤ (bq)^r (|top_i| ≤ b). So Σ_𝔪 b^(|𝔪|) ≤ 2(b²q)^q ≤ 2b^(3q) and
4e^q·k_max·2b^(3q−ρ) ≤ 8k_max·b^(−9)e^(−q) (b^(−⌈2q/ln b⌉) ≤ e^(−2q)); Σ_𝔪 4·4^(|𝔪|)b^(−ρ₂) ≤ 8(4bq)^q b^(−ρ₂) ≤ 8b^(2q−ρ₂)
≤ 8b^(−9)e^(−q), times k_max and 𝒦·F·P_b(1_J) ≤ 2 (4.1; from (viii) and (v)).
Together, for every u:
 Pr(E_u ∩ N ∩ ∪_(i<k_max) F_i) ≤ 𝒦P_b(1_J)·[1 + F(1 + b^(−L/4))S_B + F·c_N^q·𝒯₀] + 24k_max·b^(−9)e^(−q).

**Step 4 (no clean gap among k_max).** F_∞ ⊆ ∪ over (p_0, …, p_(k_max−1)) ∈ gap_0 × ⋯ × gap_(k_max−1) of
{digit_(p_i) ∈ J ∀i}; by (c), Pr(F_∞) ≤ 1.01(γx)^(k_max) ≤ 1.01·b^(−δk_max) ≤ 1.01·b^(−5−δ)e^(−q) ((vi); the choice of k_max).

**Step 5.** By Steps 3, 4 and (G), with 2b^(−σ) ≤ 2b^(−6)e^(−q) and (vii):
24k_max b^(−9)e^(−q) + 1.01b^(−5−δ)e^(−q) + 2b^(−6)e^(−q) ≤ b^(−4)e^(−q). □

### 4.4 Proof of Corollary U4, and the sizes

Take ε = b^(−δ/2), q ≤ b^(1/3−δ). *Sizes:* K′ ≤ 7.39q + (δ/2)ln b + 3, j ≤ 8.39q + (δ/2)ln b + 3, ρ ≤ 3.05q + 10,
d = 3j + ρ ≤ 28.3q + 1.5δ ln b + 20; κ_B = 257d + 8, G₁ = 74d + 2ρ₂ + 6 ≤ 2100q + 111δ ln b + 1600, both O(q + ln b);
k_max ≤ q/(δ ln b) + 5/δ + 2; κ_(k_max) = O((q + ln b)(q/ln b + 1)/δ) = O(b^(2/3−2δ)/δ); λ = O((q + ln b)ln b);
R_bλ = O(b^(δ/2)·q(q + ln b)ln b) = O(b^(2/3−3δ/2)ln b). So (ii)–(v), (vii) hold for b ≥ b₅(δ), and
γx, ν₀x = O((q + ln b)·q^(1/2)·b^(−1/2)) = O(b^(−3δ/2) + b^(−1/3−δ/2)ln b): (vi) holds and both are o(ε) once
b^(δ/2) exceeds an absolute constant (about 10⁵, from ν₀ ≈ 14,600q) times a few units. These conditions alone are
met from b = exp(O(1/δ)) on, but the *Terms* below also need qβ*/b = o(ε), i.e. b^(2δ) large against ln b, i.e.
δ·log₂ b ≥ (½ + o(1))·log₂(1/δ) + O(1). So **b₅(δ) = exp(O(δ^(−1)·ln(1/δ)))**; it is exp(O(1/δ)) only for δ in a
compact range [δ₀, δ₁] with δ₁ < 1/3, with a constant depending on δ₀ and δ₁ (as δ → 1/3 the terms of size
b^(−(1−3δ)/18) need (1 − 3δ)·ln b large: b₅(δ) = exp(O(δ^(−1)·ln(1/δ) + (1 − 3δ)^(−1)))); plus Corollary B1's requirement for composite b.
[C, the referee's `W3/pa-ref/chain.py` and `mu_sign.py`, not mine: for 10^(−8) ≤ δ ≤ 0.2 the binding condition is (vi),
b^(δ/2) ≥ 4177 (from γ ≈ 4177q; my "about 10⁵" is an over-estimate), i.e. b about 10^(7.25/δ); the least δ·log₂ b
for the bound 1 + 7ε at the top q, prime b, on a scan from 24.5 in steps of 0.5, is 24.5 for δ ≥ 10^(−8) and 25, 27,
28.5, 30, 33.5 at δ = 10^(−9), 10^(−10), 10^(−11), 10^(−12), 10^(−14).]
*Terms:* q/R_b ≤ ε; μ* = 1 − O(b^(−3δ/2)ln b), so (viii) holds for b ≥ b₅(δ) and Corollary U4 is not touched by it;
qβ*/b = O(q·R_bλ/b + q·κ_(k_max)/b) = O(b^(−5δ/2)ln b + b^(−3δ)/δ) = o(ε), so
𝒦 ≤ 1 + 0.34ε, F = 1 + o(ε). S_B ≤ q[(Z₂ + Z₃)/b + 2R_bλ/b + 14·3^ω b^(−1/2)] ≤ 2·6^ω b^(−δ) + o(ε) ≤ (2 + o(1))ε (as in
Corollary B1; o(ε) for prime b, where π ≤ 3/b). ℓ₂(J) ≤ 1.01√q·b^(−1/6)(1 + o(1)) ≤ (1.01 + o(1))ε and
ℓ₃(J) = O(b^(−1/18−δ/3)) = o(ε); the x-terms of 𝒯₀ are o(ε). b^(−4)e^(−q) ≤ 2b^(−4)P_b(1_J) (Lemma W (c) with g = b).
Hence the ratio is ≤ (1 + 0.34ε)(1 + (3.01 + o(1))ε)(1 + 2b^(−4))/(1 − ε) ≤ 1 + 7ε for b ≥ b₅(δ)
(prime b: ≤ 1 + 2.5ε). The lower bound is Corollary B1 of the record. □

### 4.5 Where the exponent 1/3 enters, and what the ladder costs

- *The gaps.* Each gap has γ ≈ 4200q positions. In 𝒯₀ a forced hit in a gap costs γ·x = γ(q/b)^(1/2), because
 the band's law is used one power at a time and through a geometric mean; this is o(1) iff q³ ≪ b. (The true
 probability of a hit in a gap is ≈ γq/b ≈ 4200q²/b; §6, item 2.)
- *The bottom.* Lemma G costs q/R_b = ε, and the R_b = ⌈q/ε⌉ bottom bands enter β*, so the factor e^(2qβ*/b) needs
 q·R_bλ ≪ b, i.e. q³·b^(δ/2)·ln b ≪ b (§6, item 3).
- *The leading digits.* ℓ₂(J) ≈ √q·b^(−1/6) is o(1) iff q ≪ b^(1/3) (§6, item 1; the same term is in Theorem B).
- *The ladder itself* costs nothing of this kind: k_max ≈ q/(δ ln b) steps, κ_(k_max) = O(q²/(δ ln b)) levels, and
 the requirements κ_(k_max) ≪ b and q·κ_(k_max) ≪ b hold up to q = b^(1/3). Nothing in the proof uses a top block:
 the determined set, T-good blocks, the tripling ladder ĥ_(i+1) = 3ĥ_i + κ and the partial-block term 3b^(−1/3−h) of
 the record's Theorems U, U2, U3 do not occur.

## 5. (TBA) itself [P on §§2–4; not refereed]

Throughout, parameters and (S₄) as in §4. The record's band Θ₁ (P4T §5.1: levels e·m₁ − κ_rec − 1 ≤ t ≤ eL − ĥ₁ + D_T
with ĥ₁ = κ_rec + 6 + D_T, κ_rec = 26d_rec + 1) lies in top_0: its lowest level is e·m − (e·ĥ₁ + κ_rec + 1), and
e·ĥ₁ + κ_rec + 1 ≤ 4κ_rec + 19 + 3σ_rec ≤ 104d_rec + 23 + 3σ_rec ≤ 257d + 8 = ω_0, because d_rec = 3(j + 1) + ρ_rec ≤ d
(ρ ≥ ρ_rec + 3) and σ_rec ≤ q/ln b + 6. Its positions have top-distance ≥ ĥ₁ − D_T − 2 = κ_rec + 4.

### 5.1 The summed form (what Theorem S used) [P]

**Proposition 5.1.** Under (S₄) (i)–(viii), for the set top_1 = top_0 ⊔ gap_0 of all positions of level ≥ e·m − κ_0 − 1
(about 9,400q top levels of each power; it contains Θ₁):
 Pr(E ∩ {Z_(top_1) ≥ 1}) ≤ 𝒦·F·(1 + b^(−ρ₂))^q·𝒯₀·P_b(1_J) + b^(−4)e^(−q) + (q/R_b)·Pr(E),
and this is ≤ 3b^(−δ/2)·P_b(1_J) for b ≥ b₅(δ) (composite b: under the two conditions on ω(b) of Corollary U4;
they enter only through Pr(E) ≤ (1 + 7ε)P_b(1_J) in the last term).
*Proof.* E ∩ {Z_(top_1) ≥ 1} ⊆ (E_u ∩ {Z_(top_1) ≥ 1} ∩ N) ∪ (I_b ∖ N) ∪ (E ∩ {Z_(Γ_u) ≥ 1}) for every u; average over
u ∈ U_b as in Lemma G. For n ∈ E_u ∩ {Z_(top_1) ≥ 1} ∩ F_i the mark set 𝔪(n) of Step 1 is not empty (i = 0:
Z_(gap_0)(n) = 0, so the hit is in top_0; i ≥ 1: 𝔪(n) meets gap_0). So (∗) holds with the sum restricted to
𝔪 ≠ ∅, and Steps 2–4 give the bound without the term 𝔪 = ∅. Sizes as in 4.4: 𝒯₀ ≤ (1.01 + o(1))ε, q/R_b ≤ ε,
Pr(E) ≤ (1 + 7ε)P_b(1_J). □
**[J]** (not proved here, and not used anywhere in this report): the same with weights gives
E[Z_(top_1); E] = O(b^(−δ/2))·P_b(1_J), because on E_u ∩ F_i, Z_(top_1) ≤ |𝔪(n)|, and the sums of 4.3 (c) with the weight
|S| are bounded in the same way. Not written out.

### 5.2 Three lemmas for one band position

**Lemma TOP-k′ (one digit prescribed).** In Lemma TOP-k let one position t_(i₀) ∈ S carry the condition
digit = w₀ instead of digit ∈ J. Then the count is ≤ b^(−1)(q/b)^(k−1)·[(B′ − A′) + A·b^(2−d₁) + 2b^w + (B′^e − A′^e)/b^(t_k)].
*Proof.* The proof of Lemma TOP-k uses the set G of residues mod b^w only through |G|; here |G| = q^(k−1)b^(w−k). ∎
Hence, as in 4.3 (c): for S ⊆ top_(k_max) ∖ lead, p₀ ∈ S of power e₀, k₀ := #(S of power e₀) − 1, k₁ := #(S of the
other power): Pr(digit_(p₀) = w₀, digit_p ∈ J ∀p ∈ S ∖ {p₀}) ≤ 1.01·min(b^(−1)(q/b)^(k₀), (q/b)^(k₁)) ≤ 1.01·b^(−1/2)x^(k₀+k₁).

**Lemma TOP-low (a lower bound for one digit).** Let p = (e, t) with top-distance 3 ≤ d ≤ L/3 and w ∈ [b]. Then
#{n ∈ I_b : digit_p(n) = w} ≥ 0.9·#I_b/b.
*Proof.* y_k := k·b^(t+1) + w·b^t, f(z) = z^(1/e), S_k := {x ∈ [A, B) : y_k ≤ x^e < y_k + b^t}. Let k₁ be the least k with
y_k ≥ A^e and k₂ the largest with y_k + b^t ≤ B^e. For k₁ ≤ k ≤ k₂, S_k is an interval of length
f(y_k + b^t) − f(y_k) ≥ b^t f′(y_(k+1)) ≥ b^(−1)(f(y_(k+2)) − f(y_(k+1))) (f′ decreasing). Summing: Σ|S_k| ≥
b^(−1)(f(y_(k₂+2)) − f(y_(k₁+1))) ≥ b^(−1)(B − A − A/b), since y_(k₂+2) > B^e and f(y_(k₁+1)) ≤ f(A^e + 2b^(t+1)) ≤
A + 2b^(t+1)f′(A^e) ≤ A + A·b^(2−d) (A^e ≥ b^(ℓ_e−1)). Each S_k holds ≥ |S_k| − 1 integers and there are
≤ (B^e − A^e)/b^(t+1) + 1 ≤ 2b^(d−1) + 1 values of k. So the count is ≥ (#I_b − A/b)/b − 2b^(d−1) − 1 ≥ 0.9#I_b/b
(A ≤ #I_b; b^d ≤ b^(L/3)). ∎

**Lemma PL (pair law: the deep digits of one power are independent of everything above them and of the other
power).** Let d′, ρ₂′ ≥ 1 be integers, N′ := b^(1+2ρ₂′), e₀ ∈ {2, 3}, and 𝔪 = 𝔪_D ⊔ 𝔪_R a set of r ≤ b/3 marks
(any real trigonometric polynomials ψ_i of degree < N′ at positions p_i = (e_i, t_i) ∈ Π, W_i = Σ|ψ̂_i|) such that
(a) every mark of 𝔪_D has power e₀, they sit at distinct levels, and the highest of these levels, t_D, has
 top-distance ℓ_(e₀) − t_D ≥ 257d′ + 11;
(b) every mark of 𝔪_R of power e₀ has level ≥ t_D + 2ρ₂′ + 3;
(c) every level is ≥ 74d′ + 2ρ₂′ + 7.
Put Ψ_D(θ) := ∏_(i∈𝔪_D) ψ_i(b^(t_D−t_i)θ). Then
 | E_(n∈I_b)[ψ_𝔪(n)] − (∫₀¹Ψ_D)·E_(n∈I_b)[ψ_(𝔪_R)(n)] | ≤ 1.02·b^(−d′)·∏_i W_i.
*Proof.* ψ_(𝔪_D)(n) = Ψ_D(θ_D(n)) with θ_D(n) = n^(e₀)/b^(t_D+1) mod 1. Ψ_D is a trigonometric polynomial with
Ψ̂_D(G) = Σ over (g_i) with Σg_i b^(t_D−t_i) = G of ∏ψ̂_i(g_i); Σ_G |Ψ̂_D(G)| ≤ ∏_(D)W_i, Ψ̂_D(0) = ∫Ψ_D. Expanding also
the marks of 𝔪_R, the difference is Σ_(G≠0) Ψ̂_D(G) Σ_(𝐠′) ∏_(R)ψ̂_i(g_i′)·E_n[e(Φ(n))], Φ(n) = F₂n² + F₃n³,
F_(e₀) = (G + Σ_(i∈𝔪_R, e_i=e₀) g_i′·b^(t_D−t_i))/b^(t_D+1). By (b) the sum over 𝔪_R here has modulus ≤ r·N′·b^(−2ρ₂′−3) ≤ 1/2−,
so, G being a non-zero integer, |F_(e₀)| ≥ b^(−t_D−1)/2. Suppose |Σ_(A≤n<B) e(Φ(n))| ≥ b^(−d′)·B. Lemma AC′ on
[A, B) ⊆ [0, B) (X = B, δ = b^(−d′); the coefficient of n^(e₀) is F_(e₀)): an integer 1 ≤ Q ≤ b^(74d′+3) with
‖Q·F_(e₀)‖ ≤ b^(257d′+8)·B^(−e₀) ≤ b^(257d′+9−ℓ_(e₀)) (B^(e₀) ≥ b^(ℓ_(e₀)−1)). By (c), Q·|F_(e₀)| ≤ b^(74d′+3)·r·N′·b^(−t_min−1) ≤ 1/2, so
‖Q·F_(e₀)‖ = Q|F_(e₀)| ≥ b^(−t_D−1)/2 ≥ b^(257d′+10−ℓ_(e₀))/2 by (a): a contradiction. So every such sum is < b^(−d′)B, and
B/#I_b ≤ 1.02 (B ≤ βP + 1, #I_b ≥ (β − α)P − 1, β/α ≥ b^(1/6)). ∎
*Addendum (the integral).* If the ψ_i of 𝔪_D are the marks ψ_(w_i) of 3.2 built with ρ₂′ (so η′ = b^(−1−ρ₂′)), then
∫Ψ_D ≤ c^(r_D)·b^(−r_D) + 4^(r_D)·b^(−ρ₂′), r_D = |𝔪_D|, c = c_(N′): by (ψ3), and because under Lebesgue measure the events
{b^(a)θ mod 1 ∈ [w/b, (w+1)/b)} for distinct a ≥ 0 are independent of probability 1/b, while each enlargement
I″ ∖ [w/b, (w+1)/b) has measure 4η′.

### 5.3 (TBA) with an absolute constant, for every band position below the top O(1/δ²) levels [P]

Constants depending on δ only: **r* := ⌈2/δ⌉ + 3, d′ := 3r* + 4, ρ₂′ := 2r* + 4, g₀ := 2ρ₂′ + 3, D₀ := 257d′ + 11,
D₂ := D₀ + r*·g₀** (= O(1/δ²)). n* := ν₀ + 1 + r*γ (≥ the number of positions of top_(r*) other than a given one).
**(S₅):** (S₄) (i)–(viii); n*x ≤ b^(−δ/2); n*(D₂ + 1)q/b ≤ 0.01; 16q(n* + 2) ≤ b²; 4 + 1.3(1 + 2ρ₂′)ln b ≤ b (this is (W)
of 3.2 for the marks ψ′ built with ρ₂′, so that W ≤ b in Lemma PL); κ_(k_max) + ρ₂′ + 5 ≤ L/3 (this is (iv) for ρ₂′,
for the window count of Lemma EN with ρ₂′). No relation between ρ₂′ and ρ₂ is used (ρ₂′ > ρ₂ for every q < ⌈2/δ⌉).
**b₆(δ)** is a threshold such that for every b ≥ b₆(δ) and every 1 ≤ q ≤ b^(1/3−δ): (S₅) holds, and
 (B1) 1.01·b^(−1/2)·(24·2^(r*)·b^(−2) + 12r*·b^(−1−δ/2)) ≤ b^(−3/2); (B2) 𝒦·F·c_N^q ≤ 1.13·(1 − q/R_b).
It exists: by 4.4, (S₄) holds and 𝒦, F, c_N^q are 1 + o(1) and q/R_b ≤ ε, uniformly in q ≤ b^(1/3−δ); n* = O((q + ln b)/δ);
r*, d′, ρ₂′, D₂ depend on δ only. ((B2) gives 1/(1 − q/R_b) ≤ 1.13, as 𝒦, F, c_N ≥ 1.)

**Theorem TBA.** For every δ ∈ (0, 1/3), every b ≥ b₆(δ) with b mod 5 ≠ 1, every J with 1 ≤ q ≤ b^(1/3−δ), every
non-leading p₀ ∈ top_0 of top-distance ≥ D₂ and every w₀ ∈ J:
 #{n ∈ E(J, 1_J) : digit_(p₀)(n) = w₀} ≤ (5/b + b^(−3))·#I_b·P_b(1_J) ≤ 6·#{n ∈ I_b : digit_(p₀)(n) = w₀}·P_b(1_J) + b^(−3)#I_bP_b(1_J).
In particular **(TBA) of P4T §5.1 holds with C_A = 6** for every δ ∈ (0, 1/3), every b ≥ b_A(δ) and every J with
q ≤ b^(1/3−δ): all p ∈ Θ₁ are in top_0 with top-distance ≥ κ_rec + 4 ≥ 39δ ln b, which is ≥ D₂ once ln b ≥ C/δ³
(so b_A(δ) := max(b₆(δ), e^(C/δ³))).
No condition on ω(b) is used here: only mark sets 𝔪 ∋ (p₀, w₀) occur, so S_B (Lemma LOW, Step 3 (a)) does not
enter, and Pr(E) is not used (Lemma G's argument is applied to E ∩ 𝒟 itself: Z_(∪Γ_u) ≤ q on E).

*Proof.* Write 𝒟 := {digit_(p₀) = w₀}. As in Lemma G, restricted to 𝒟:
 Pr(E ∩ 𝒟)(1 − q/R_b) ≤ max_u Pr(E_u ∩ 𝒟 ∩ N) + 2b^(−σ).
For n ∈ E_u ∩ 𝒟 ∩ F_i the mark set 𝔪(n) contains (p₀, w₀) (p₀ ∈ top_0 ⊆ top_i, w₀ ∈ J). So (∗) holds on 𝒟 with the sum
over 𝔐_i(p₀, w₀) := {𝔪 ∈ 𝔐_i : (p₀, w₀) ∈ 𝔪}; Steps 2, 3 (b), (d) and 4 give
 Pr(E_u ∩ 𝒟 ∩ N) ≤ 𝒦F·P_b(1_J)·c_N^q·Σ₀ + (24k_max b^(−9) + 1.01b^(−5−δ))e^(−q),
 Σ₀ := Σ_(i<k_max) Σ_(𝔪∈𝔐_i(p₀,w₀)) Pr(𝔪 exact).
Every position set S = pos(𝔪) belongs to exactly one i (S ⊆ top_i, S meets gap_(i−1) ⊄ top_(i−1)). Claim:
**Σ₀ ≤ 4.4/b**; then Pr(E ∩ 𝒟) ≤ (5/b + b^(−3))P_b(1_J): by (B2) the main term is ≤ 1.13·(4.4/b)·P_b(1_J) < (4.98/b)·P_b(1_J),
and with e^(−q) ≤ 2P_b(1_J), 2b^(−σ) ≤ 2b^(−6)e^(−q), (vii) and 1/(1 − q/R_b) ≤ 1.13 the other terms are
≤ 2.26·(1.5b^(−8) + 1.01b^(−5) + 2b^(−6))·P_b(1_J) ≤ b^(−3)P_b(1_J). The
second form follows from Lemma TOP-low (5/0.9 < 6).

*Large sets, |S| > r*.* Lemma TOP-k′ (drop leading positions): the sum over the labellings of a fixed S of
Pr(𝔪 exact) is ≤ 1.01·b^(−1/2)·x^(|S′|−1), S′ = S ∖ lead, |S′| − 1 ≥ r* − 2. For S ∈ pos(𝔐_i) with i ≥ r*: as in 4.3 (c),
the sum of x^(|S′|−1) is ≤ 4(1 + x)^(ν₀)y^i, and Σ_(i≥r*) ≤ 24·(2b^(−δ))^(r*) (y ≤ 2γx ≤ 2b^(−δ), (1 + x)^(ν₀) ≤ e). For i < r*:
S′ ∖ {p₀} is a set of ≥ r* − 2 positions among ≤ n*: ≤ 4·Σ_(k≥r*−2)(n*x)^k/k! ≤ 12·b^(−(δ/2)(r*−2)) per i. With r* ≥ 2/δ + 3:
(δ/2)(r* − 2) ≥ 1 + δ/2, so the large sets contribute ≤ 1.01·b^(−1/2)·(24·2^(r*)b^(−2) + 12r*b^(−1−δ/2)) ≤ b^(−3/2) by (B1).

*Small sets, |S| ≤ r*.* Then i ≤ r* − 1 and S ⊆ top_(r*). Split S: the positions of power e₀ other than the
leading one have top-distances; the r* windows [D₀ + (k − 1)g₀, D₀ + k·g₀), 1 ≤ k ≤ r*, lie below D₂ ≤ d(p₀), and
the ≤ r* − 1 positions of S other than p₀ leave one window, say the k-th, empty. Put S_D := positions of S of
power e₀ with top-distance ≥ D₀ + k·g₀ (p₀ ∈ S_D), S_nd := the other non-leading positions of S of power e₀
(top-distance < D₂), S₁ := the non-leading positions of the other power; 𝔪_D := the marks on S_D, 𝔪_R := the rest.
With the marks ψ′ of 3.2 for ρ₂′ (majorants of the digit indicators), Pr(𝔪 exact) ≤ E_n[ψ′_𝔪], and Lemma PL
applies ((a): top-distances in S_D are ≥ D₀; (b): a position of S_nd is more than g₀ levels above every position of
S_D, and the leading position is higher still; (c): all levels are ≥ e·m − ω_(k_max); W ≤ b by the fourth
clause of (S₅)):
 E_n[ψ′_𝔪] ≤ (∫Ψ_D)·E_n[ψ′_(𝔪_R)] + 1.02·b^(|S|−d′).
Sum over the labellings (w₀ fixed): by the addendum, Σ_(labels of S_D∖p₀) ∫Ψ_D ≤ c^(r*)b^(−1)(q/b)^(|S_D|−1) + (4q)^(r*)b^(−ρ₂′); by
Lemma EN for ρ₂′ (with the fifth clause of (S₅) in place of (iv)) and 4.3 (c), Σ_(labels of 𝔪_R) E_n[ψ′_(𝔪_R)] ≤ 1.01c^(r*)(q/b)^(max(|S₁|,|S_nd|)) + (16q)^(r*)b^(−ρ₂′). So the sum
over the labellings of S of Pr(𝔪 exact) is
 ≤ (1.03/b)·(q/b)^(|S_D|−1)·(q/b)^(max(|S₁|,|S_nd|)) + 3(16q)^(r*)b^(−ρ₂′) + 1.02·q^(r*)·b^(r*−d′).
S is determined by (S ∩ lead, S_D ∖ {p₀}, S_nd, S₁); S_D ∖ {p₀} and S₁ range over subsets of ≤ n* positions and
S_nd over subsets of < D₂ positions. Hence the main terms sum to at most
 (1.03/b)·4·(1 + q/b)^(n*)·[Σ_(k₁) C(n*, k₁)(q/b)^(k₁)(D₂ + 1)^(k₁) + Σ_(k′≥1) D₂^(k′)·k′·n*^(k′−1)(q/b)^(k′)]
 ≤ (4.12/b)·e^(0.01)·[e^(0.01) + 0.02] ≤ 4.3/b
((1 + q/b)^(n*) ≤ e^(n*q/b); in the bracket the first sum is the part |S_nd| ≤ |S₁|, with Σ_(k′≤k₁) C(D₂, k′) ≤ (D₂ + 1)^(k₁), the
second the part |S_nd| = k′ > |S₁|; (S₅)). The two error terms, over the ≤ (n* + 2)^(r*) sets S: ≤ 3(16q(n* + 2))^(r*)b^(−ρ₂′)
+ 1.02(q(n* + 2)b)^(r*)b^(−d′) ≤ 3b^(2r*−ρ₂′) + 1.02b^(3r*−d′) ≤ 5b^(−4).
Together Σ₀ ≤ 4.3/b + b^(−3/2) + 5b^(−4) ≤ 4.4/b. □
*Small q (checked again for q = 1, 2 after the referee's report).* Nothing above needs q large. For q ≤ r* there are no
large sets. q = 1: the only mark set is {(p₀, w₀)} (i = 0, S = S_D = {p₀}, 𝔪_R = ∅), and Lemma PL with its addendum
gives Σ₀ ≤ c/b + 4b^(−ρ₂′) + 1.02·b^(1−d′). q = 2: the sets are {p₀} and {p₀, p₁}; among the r* ≥ 10 windows one is
empty, and p₁ lies in exactly one of S ∩ lead, S_D, S_nd, S₁, each covered by the count of the main terms. The two
error terms 3b^(2r*−ρ₂′) + 1.02b^(3r*−d′) do not depend on q, and the clauses of (S₅) hold for q = 1, 2 when b ≥ b₆(δ).

**Remark (the top D₂ levels).** For a position p₀ of top-distance < D₂ (it is not in Θ₁ once ln b ≥ C/δ³) the
same proof with Lemma TOP-k′ alone, in place of Lemma PL, gives the bound with 5/b replaced by
C·(q + ln b)(1 + q³/b)/b [J: the sums are those above with min(b^(−1)(q/b)^(k₀), (q/b)^(k₁)); not written out]. An
absolute constant there needs the joint law of one shallow digit of n^(e₀) with one or two digits of the other
power: the frequencies of a shallow mark are major-arc for Lemma AC′, so Lemma PL does not apply as it stands.

## 6. The narrowest open statement, and what the three losses of §4 are

With §§4–5 the single-label line for "every label of J exactly once" is closed up to q = b^(1/3−δ) (subject to the
referee): two-sided count, (TBA) summed and per position. What is open next, as narrowly as I can state it:

**(N) [open].** For every δ > 0 and b ≥ b(δ), b mod 5 ≠ 1: for every J with b^(1/3−δ) < |J| ≤ b^(1/2−δ),
#E(J, 1_J) = (1 + o(1))·#I_b·P_b(1_J).

Why I state it with the same main term [P for the model identity, J for the rest]: Lemma W (a) gives
P_(b−1)(1_J − e_w) = P_b(1_J) = P_(b−1)(1_J) exactly (w ∈ J). So in the model, whatever value one digit takes, in J
or not, the other b − 1 digits complete the event with the same probability: the non-uniform law of the two
leading digits does not change the main term. The exponent 1/3 enters §4 through three losses, each of the
method and each with a named repair:
1. *The leading digits* (ℓ₂(J) ≈ √q·b^(−1/6) in 𝒯₀, and the same term in Theorem B's τ_top): a one-sided bound, because
 a majorant cannot express "this top digit is not in J". Lemma ME is an equality with an absolute error and
 holds for any trigonometric polynomials, so it also holds for minorants; with both, the events
 {the set of J-hits in top_i is exactly 𝔪} can be weighted two-sidedly and the term disappears. Not done.
2. *Two hits in two gaps* (the factor y² ≈ γ²q/b in 𝒯₀): the one-power bound gives (q/b)^(max(k₂,k₃)), which for one
 square and one cube position is q/b instead of (q/b)². Lemma PL gives (q/b)² when the positions of one power
 are deep, as in 5.3; with it the gap sums need γ·q/b ≪ 1, i.e. q² ≪ b/4200. Not done inside §4.
3. *The bottom* (q/R_b = ε and e^(2qβ*/b) with β* ⊇ 2R_bλ: q³b^(δ/2)ln b ≪ b): Lemma G averages over R_b bands. A bottom
 ladder "first clean band Γ_u" needs no averaging (the digits below u are functions of the low part a, no
 marks are needed), but it needs the joint law of J-hits in several low bands (a Lemma LOW for k digits). Not
 done.
Beyond q ≈ b^(1/2) the gap of G₁ = Θ(q) levels is hit with probability Θ(q²/b) ≳ 1, and the route needs an inverse
theorem with G₁ = o(b/q): the wall of line E's j ≈ b/(10⁴ log b), reached from the top band.
**These routes fail beyond b^(1/3−δ) for the three reasons above; none of the three is the joint control of an
unbounded number of band digits** (the brief's kill criterion does not apply: §4 controls any number r ≤ q of
band digits jointly with the middle through Lemma ME, and the band's own law is used only one power at a time,
in 5.3 two powers for a bounded number of digits).
Also open in this line, unchanged by this report: multiplicities ≥ 2 (P4T §5.4). [J] With marks, the factor
m!/(m − c)! ≤ M̄^(|c|) of Lemma W (e) is paid per mark, so bounded M̄ looks reachable for the top; the bottom needs
the joint law of low digits as in 3.

## 7. Table: used / proved here / taken from where

| Statement | Status here | Source |
|---|---|---|
| `invTop` (d = 2, 3), `linear_sum_bound` | [L] used | `LEAN610/BLUEPRINT-6.md` D2 (Lean library of the record) |
| (F0)–(F8), D4.1, D4.2, D4.5; Lemmas C, R, B, F; Proposition X (its proof) | [L] used | `LEAN610/BLUEPRINT-6.md` D3, D4; `PUSH24/E/PROOF.md` §§2–5 |
| Lemma 1.1 (I_b an interval), #I_b ≥ (b^(1/3) − 1)P − 1 | [L] used | `PUSH24/E/PROOF.md` §1 |
| Lemmas W, LOW, TOP, G; Corollary B1 | [L] used (refereed in the record) | `W2/P4-SINGLE-LABELS.md` §§4, 5 |
| Lemma TOP-k | [L] used (refereed in the record) | `W2/P4T2-BAND-JOINT.md` §3 |
| Lemma AC, Lemma AC′ | [P] here | §2 |
| Marks (ψ1)–(ψ4), Proposition X′, Lemma ME | [P] here | §3 |
| Theorem U4, Corollary U4 (with Lemma EN, the window count, 4.3 (c)) | [P] here | §4 |
| Proposition 5.1 (summed (TBA)) | [P] here | §5.1 |
| Lemmas TOP-k′, TOP-low, PL; Theorem TBA ((TBA) with C_A = 6) | [P] here | §§5.2, 5.3 |
| Toy test of the mechanism of Lemma ME | [C] | §3.5; `W3/pa/me_test.py`, outputs `W3/pa/me_test_out_b6*.txt` |
| The outside proof of conjecture 1 does not give (TBA) | [L] statements, [J] method | §9 |
| (N), the three repairs, multiplicities | open; [J] | §6 |

## 8. Conjectures 1, 2, 4; not checked; weak points; rules; what runs

**Conjectures.** Nothing here bears on the existence of nice numbers: the statements are for |J| ≤ b^(1/3−δ), far from
|J| = b, and no claim about the existence or non-existence of nice numbers is made.

**Not checked / weak points (for the referee, in the order of risk as I see it).**
1. *Lemma ME, step (b)–(c):* the passage from "‖Qγ_i‖ small" to "Qγ_i^mid ∈ ℤ" through the bound Ω on the marks'
 share and the lattice b^(κ+1)X^(−i)ℤ; in particular that ONE Q serves all three coefficients (this is why
 Lemma AC is needed instead of `es_chain`), and the bound |π_1|X ≤ 3rN·b^(ω+1) (it uses n₀ < b^(m+1) and X = b^(m−s)).
2. *Lemma AC:* the Abel step on pieces and Remark (M) (a large sum over a short piece gives the bound at the
 long length because f ≥ d in `invTop`); the exponents 226/74, 269/90, 554/182, 785/257 were computed by hand,
 once, and not by a program. Only B₀ ≤ b^(74d+3), B′ ≤ b^(257d+8) are used later; a slip in the exponents would
 change κ_Q, κ_B, G₁ by constants and nothing else.
3. *Step 2 of 4.3:* Lemma B's upper inequality multiplied by ψ_𝔪 ≥ 0, with the absolute error of Lemma ME summed
 over patterns; the identity "coefficients × b^(−#positions) = E_mod T_k".
4. *4.3 (c) and (d):* the counting of position sets by gaps, and the sizes of the error sums; (S₄) is asserted
 for b ≥ b₅(δ) from orders of magnitude (4.4), I computed no explicit b₅; my margin for the constant 7 in 4.4 is
 for b^(δ/2) large against ≈ 10⁵, an over-estimate (the referee's recomputation of the thresholds is quoted in 4.4).
5. *5.3:* the split by an empty window, the sums of the small sets, and the claim Θ₁ ⊆ top_0 (it compares the
 record's parameters with mine: d_rec ≤ d).
6. I used the record's lemmas as stated in the files; I did not re-derive Lemma TOP-k or Proposition X; for
 Proposition X′ I checked that the proof of X does not use (S) or the top discard, by reading it.
7. The test of §3.5 is at toy size (b = 6, 46,656 values of x per fibre, sharp marks): it supports the picture
 (decay b^(−g) in the gap g, the same for every leading digit H), not the lemma.
No independent referee has read §§2–5. By the rules, nothing of this is to be recorded as proved before that.

**Rules.** No subagent; nothing sent, posted or pushed; no outside model; other agents' files and the outside
clone were read only (nothing run from the clone). Computation: two runs of `me_test.py` on ivory, 2 s and 1 s,
under `nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout 60`, the load read first in a call of its own
(0.63 and 0.56); nothing under /tmp or /dev/shm; no ssh to the M4 or eventeo. **Slips:** (1) three clock times
in the "State" section (04:02, 04:40, 04:50 UTC) were typed by hand from the `date -u` output of neighbouring
calls instead of being produced in the same call; the later ones are produced by the call. (2) The second load
reading and its run were sent as two calls in one message (the reading came back first, 0.56).

## 9. The outside proof of conjecture 1 and (TBA) (the director's added step)

Read (not built, not run; all statements below are **[L]**, read from the files of the unmodified clone
`Z12/src-df752ab/conjectures/submissions/1-perfperfperf/Niceness-1-Lean-494/`): `README.md`, `GUIDE.md`,
`Exact.lean`, `Joint.lean`, `FiniteBound.lean`, and the headline statements of `Bands.lean`, `PermActual.lean`,
`PermFar.lean`, `PermProjection.lean`, `PermMasks.lean`, `MixingTheorem.lean`, `CarryFar.lean`,
`CarryUniform.lean`, `ManyPacket.lean`, `ManyConclusion.lean`, `MiddleUniform.lean`, `Exterior.lean`.

**Answer: no.** The package neither contains nor implies by its method the single-label count for a prescribed
sub-family J (neither (TBA), nor the upper bound of Theorem S, nor the lower bound of Corollary B1), for bases
2^k or any other base.

**9.1 What its counting statements are about [L].** Bases b = 2^k, k ≥ 3, 4 ∤ k (`powTwoFamily`); roots in the
sieve set `A b`. The only test functions are indexed by `Joint.Target b := Option {p // p ∈ swaps b}`:
`none` is "pandigital" (all b labels once), `some (i, j)` is a level-one swap profile (two labels twice, two
labels missing, in a prescribed pattern). `Joint.observed b t` is the number of roots with that profile, and it
is read off as ONE coefficient (`Joint.index b t`, a full histogram of all b labels) of the generating
polynomial `Joint.actual b = Σ_n digitProduct(word n)`. The comparison statements are
`Joint.Discrepancy` (|coefficient of actual − projected| ≤ #A_b·e^(−b), for these targets only),
`Joint.Bounds` / `Joint.finite_bounds` (11·M ≤ 25·observed ≤ 41·M with M = `mainTerm b`, three margins of 1/5),
`Joint.finite_conclusion` (the inequality of conjecture 1 at one base), `Joint.fixed_accuracy`. No declaration
counts roots in which a sub-family J of labels occurs exactly once and the other labels are free; no
declaration has precision 1 + o(1) (the README says that no convergence of the normalised ratio is claimed).

**9.2 Why the method does not give counts for a prescribed sub-family [J], with the reasons.**
(a) *The analytic input needs uniform masks at a positive proportion of the positions.* The minor-arc statement
is `Circle.ActualMany` (`PermActual.lean`): for bounded masks f_i : digits → ℂ, one per position, with at least
λ·b positions whose masks have Gowers norm ≤ d: |Σ_n ∏_i f_i(digit_i)| ≤ e^(−rate·b)·#A_b (masks elsewhere
arbitrary and bounded; proved through `Carry.word_uniform`). Its companion `Circle.ActualFar` and the model's
`Circle.complex_projection_bound` (4ε^(#S−4ℓ) for masks that are `Weak`, i.e. have ALL Fourier coefficients,
the mean included, at most ε) are of the same kind. For the full label set the extraction masks are
f(d) = z_d with independent unimodular z_d, which are uniform for most z. For a sub-family J with q = |J| ≪ b
the extraction masks are f(d) = 1 for d ∉ J and z_d for d ∈ J: mean ≥ 1 − 2q/b, so no position is uniform or
weak, for any z; the statements have empty hypotheses. Splitting f = mean + g helps only for the products with
at least λ·b factors g (g has small Gowers norm when q/b is small); the products with fewer than λ·b factors g
are joint pattern counts on up to λ·b positions, top positions included, to relative precision 1 + o(1): that
is the E1-type statement with band positions which (TBA) asks for, and the package has no such statement (its
bound for the non-uniform positions is the trivial |f_i| ≤ 1, which loses the factor e^(−q) that is the whole
main term here).
(b) *The precision is a constant factor.* The main-term evaluation is taken with margins 1/5
(`Joint.Bounds.permutation`, `.exterior`): the off-diagonal rational frequencies are bounded in ℓ¹ by a fixed
fraction of the diagonal (`Joint.permutation_l1`, a mixing statement for random bijections positions → labels,
specific to the full label set), and the exterior digits (a guard of ⌊3η·rootLen⌋ positions at both ends of
both words) enter through a count of injections to within a factor 1 ± 1/5. A two-sided count for J needs
1 + O(b^(−δ/2)).
(c) *The comparison is with the main term of the full label set.* The inclusion "pandigital ⊂ E(J, 1_J)" gives
only the lower bound #E ≥ (11/25)·M, which is smaller than #I_b·P_b(1_J) by a factor e^(−b+q+o(b)).
So what remains of (TBA) after that proof is all of it: every base, the whole range of |J| beyond
c₁(ln b)³/ln ln b. What the package shows that is relevant in kind: exponential-sum control with *arbitrary
bounded masks on the band positions* is available when a positive proportion of the other masks is uniform;
the single-label problem is the opposite regime (no uniform mask, precision 1 + o(1)).

**9.3 Not checked.** I did not build the package and did not read its 473 files beyond those named; whether its
proof is correct is the business of assignment R1 of `Z12/BRIEF.md`. The answer above depends only on the
statements of the named declarations.
