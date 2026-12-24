# P4-TBA: the open averaged statement (TBA) of the single-label line (report of assignment PA, wave 3)

*Prover agent of this program, working alone (assignment PA of `W3/BRIEF.md`). Nothing here is refereed. Labels:
**[P]** proved here; **[C]** computed (program, range); **[J]** judgement; **[L]** taken from elsewhere, not re-proved.
Working files: `W3/pa/`.*

## State and next step

- 2026-12-24 04:02 UTC: started. Read in full: `W3/BRIEF.md`, `TOOLS/IVORY-RULES.md`, `W2/P4-SINGLE-LABELS.md`,
  `W2/P4T-TOP-BAND.md`, `W2/REFEREE-P4T.md`, `W2/P4T2-BAND-JOINT.md`, `W2/REFEREE-P4T2.md`.
- Nothing runs anywhere (no process started on ivory, the M4 or eventeo).
- **04:40 UTC, the route found (proofs being written below, section by section; until a section exists its
  statement is only a plan):**
  1. *Lemma AC* (all coefficients): |Σ_{x<X} e(γ₀+γ₁x+γ₂x²+γ₃x³)| ≥ δX ⟹ one Q ≤ 2^226δ^−74 with ‖Qγ_i‖ ≤ B_iX^−i
     for i = 1, 2, 3 (B ≤ 2^785δ^−257), from the record's `invTop` (d = 2, 3) and Abel summation on sub-intervals
     where the non-integral remainder varies by ≤ 1/8. No integrality hypothesis.
  2. *Lemma ME* (E1 with smooth marks, at top level h = 0, m = L − 1): a "mark" is a smooth majorant ψ(n^e/b^(t+1))
     of a digit indicator at a TOP position t ≥ e·m − κ + G₁, with Fourier frequencies |g| ≤ G_max. For a middle
     pattern on good positions (t ≤ e·m − κ − 2) the joint sum equals b^(−#pattern)·Σψ up to an ABSOLUTE error
     X·b^(−#pattern−ρ), on every level-0 fibre with low part outside line E's kind of exceptional set. Reason: the
     marks perturb the three coefficient "windings" by at most Ω = 4rG_max·b^(κ−G₁+1), and the middle coefficients lie
     in the lattice b^(κ+1)X^(−i)ℤ; if B + B₀Ω < b^(κ+1), Lemma AC forces exact integrality of the middle part,
     i.e. Res⁺ as in line E's Lemma P. So G₁ = κ_B + log_b(8rG_max) + 1 does not depend on κ.
  3. *Ladder in κ, not in the top block:* κ_i = κ₀ + i(G₁ + 1) at the SAME level 0. top_i ⊔ gap_i ⊔ mid_i, with
     gap_i (G₁ + 1 levels per power) ⊆ top_(i+1). Decompose E by the first i with gap_i free of J; on that part
     every top J-hit is a mark, the middle count is the model's (Bonferroni with a non-negative weight), and the
     price is the band's own law: Σ over mark sets of Pr(marks) = 1 + O(√q·b^(−1/6) + G₁²q/b) with the one-power
     Lemma TOP-k only. Arithmetic ladder ⇒ no tripling, no determined set, no T-good blocks, no partial-block loss.
  4. *Expected main statement (Theorem U4):* #E(J, 1_J) ≤ (1 + O(b^(−δ/2)))·#I_b·P_b(1_J) for every q ≤ b^(1/3−δ),
     b ≥ b₅(δ); with Corollary B1 two-sided. This is the conclusion (TBA) was meant to give (Theorem S), obtained
     directly. (TBA) itself: summed form follows; per-position form needs a two-power pair law for the band (plan
     in §6).
- 04:50 UTC: the director's added step (the outside Lean proof of conjecture 1 and (TBA)) is answered in §9
  below: **no**, neither by content nor by method; (TBA) stays open in the record for every base.
- **Next step:** write §2 (Lemma AC with proof), then §3 (Lemma ME), §4 (ladder and Theorem U4), §5 ((TBA)),
  §6 (table, not checked). Each section is saved before the next is begun.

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
