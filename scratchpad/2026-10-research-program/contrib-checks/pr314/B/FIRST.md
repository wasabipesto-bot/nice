# PR 314 (claim 313), referee B: FIRST.md (written from the record and the statements only, before NOTES.md and the proofs)

Sources read for this file: TRANSFER.md §§1, 3; EXPERIMENTS.md C4.37, C4.88, C4.90, C4.91; the statements (not the
proofs) of TTFloor … TTRecord; the definitions and statements they cite (`splitIndex`, `level`, `cutoff`, `Scale`,
`record_scale` of C4.80; `box`, `height` of C4.78; `radius` of C4.87; `prepared_test` of C4.88; `meanShift`, `move`,
`pulse`, `slope` of C4.89; `Regular`, `realAvg`, `empirical`, `response`, `spectrum`, `on_sample`, `bounded_test`,
`response_le` of C4.90; `response`, `W`, `estimate`, `saving` of C4.91; `window`, `sample` of C4.76).

## 1. The record's parameters and their ranges

b ≥ 2 integer; 0 < c, γ with 100γ < min(c, 1 − 4c) (so c < 1/4, and 100γ < 1/5: γ < 1/500); T = ⌈100/γ⌉ ≤ i ≤ d ≤ b/10
(Lean: natural division, d ≤ ⌊b/10⌋); N real ≥ b^((1−c+6γ)d); any ξ. Then i ≥ ⌈100/γ⌉ ≥ 50,001, b ≥ 10d ≥ 500,010,
γi ≥ 100. Per step: m = ⌊ci⌋ (natural floor), r = i − m, R = b^r (`level`, natural subtraction harmless since m ≤ i),
G = b^(γi) (real power), D = ⌈b^(m+γi)⌉ (`cutoff`), β = R/N, H = ⌊G⁻¹/β⌋ = ⌊N/(GR)⌋ (record §3: ⌊b^(−γi)/β⌋), the low radius
⌊b^(m/3)⌋ (`radius`, C4.87), a = b^(−3γi) = G⁻³ (the level at which C4.91's `saving` is used; the record's own a is b^(−γi)).
At the smallest point (b = 500,010, i = d = 50,001, γ ∈ [100/50,001, 1/500), c ∈ (100γ, (1 − 100γ)/4)) we have γi = 100
only if γ = 100/50,001, and then c·i ∈ (10,000, 10,000.25): ci can never be an integer at i = 50,001 with γi = 100; m = 10,000.

## 2. What "the sampled form holds at the record's parameters" must contain

The sampled quantities: ρ_k = mean over the sample points t_j ∈ [1/2, 3/4) of |p_k(t_j)|², p_k(t) = H⁻¹Σ_{h<H} e(hβ(2k₁t + 3k₂t²));
spectrum = Σ_{|k|∞≤D} |a_k|²ρ_k with a = `coeff` of the difference test (C4.88). A statement must fix: H = `steps G β`
with the SAME β = R/N that enters `meanShift`, `on_sample` and `saving`; the same window and normalisation in the two
`response`s; the low set = {|k|∞ ≤ ⌊b^(m/3)⌋} (exactly the box whose energy C4.88 bounds by 16π²b^(−10γi)), where only ρ_k ≤ 1
(`response_le`) is used; the high set = {⌊b^(m/3)⌋ < |k|∞ ≤ D} (complement inside the box, no gap, no overlap needed),
where `saving` gives ρ_k ≤ 833a; the total energy ≤ 1 (C4.88). Then spectrum ≤ L + 833a with L the low energy, and
`on_sample` (C4.90) converts the spectrum into the sampled mean square of the translated average at the curve points, with
`Small` and `Regular` taken from `prepared_test` and the function equality smooth = poly (C4.88, conclusion 1) used to
replace `poly D a` by `smooth q D f` (either direction of an equality serves).

## 3. My derivation of the scale inequalities (the hypotheses of `saving` at a = G⁻³ and of `on_sample`)

(S0) G = b^(γi) ≥ 2^100 ≥ 16.
(S1) β ≤ G⁻⁵, i.e. G⁵R ≤ N: need 5γi + i − m ≤ (1 − c + 6γ)d. Since m > ci − 1: LHS < (1 − c + 5γ)i + 1 ≤ (1 − c + 5γ)d + 1
     ≤ (1 − c + 6γ)d as soon as γd ≥ 1 (we have γd ≥ γi ≥ 100). Uses only 0 ≤ c ≤ 1 (so 1 − c + 5γ > 0), i ≤ d, γi ≥ 1.
     Margin: at least γd − 1 ≥ 99 in the exponent (strict, even at N = b^((1−c+6γ)d), ci an integer, i = d).
(S2) H ≥ 1, Hβ ≤ G⁻¹ < (H + 1)β (floor). From (S1) G⁻¹/β ≥ G⁴ so H ≥ ⌊G⁴⌋ ≥ G³ (G ≥ 2) and Hβ > G⁻¹ − β ≥ G⁻¹(1 − G⁻⁴)
     ≥ G⁻¹/2. So `on_sample`'s H|β| ≤ b^(−γi): β > 0, |β| = β, b^(−γi) = G⁻¹ (b > 0): holds for every K (no K in it).
(S3) N ≥ 8: N ≥ G⁵R ≥ 16⁵. β > 0: R, N > 0. No K.
(S4) 16HβK ≤ N: HβK ≤ K/G ≤ D/G for K ≤ D; so 16D ≤ N suffices (with G ≥ 1); D ≤ 2b^(m+γi) and N ≥ b^(5γi+i−m) give
     it when i − 2m + 4γi ≥ log_b 32, true since i − 2m > i(1 − 2c) − ... ≥ i/2 − 2. It is an UPPER bound on K: holds for
     all K ≤ N/(16Hβ) ≥ NG/16, far above D. So it holds for the whole box.
(S5) aH ≥ 1 ⇔ H ≥ G³: from (S2). No K. (With a = G⁻⁴ it needs H ≥ G⁴: at the record's parameters G⁻¹/β ≥ G⁴·b^(γd−1)
     by the margin of (S1), so H ≥ G⁴ there too; in the generic `Params` form (only G⁵β ≤ 1) it can fail at G⁵β = 1 with
     G⁴ not an integer.)
(S6) a²HβK ≥ 1 ⇔ K ≥ G⁶/(Hβ). Smallest K: K_min = ⌈G⁶/(Hβ)⌉ ∈ [G⁷, 2G⁷]; since Hβ ≥ G⁻¹/2, K ≥ 2G⁷ suffices. High
     frequencies have K ≥ ⌊b^(m/3)⌋ + 1 > b^(m/3), and b^(m/3) ≥ 2G⁷ ⇔ m ≥ 21γi + 3log_b 2; m > ci − 1 > 100γi − 1, so
     it needs 79γi ≥ 1 + 3log_b 2: true from γi ≥ 1/19 (b ≥ 2). Margin ~ b^(33γi)/b^(7γi). Also the frequency
     K = ⌊b^(m/3)⌋ itself satisfies it, so assigning the boundary frequency to the high set would also be covered.
(S7) `radius_lower`: 2G⁷ ≤ b^(m/3) (as S6). `depth`: (S1).
Hypotheses each needs: (S1) i ≤ d, γd ≥ 1, c ≤ 1 + 5γ; (S2) G⁴ ≥ 2, β > 0; (S4) K ≤ D and 16D ≤ N; (S6) 100γ < c (or
m ≥ 21γi + 3) and Hβ ≥ G⁻¹/2. Not needed anywhere here: 100γ < 1 − 4c, d ≤ b/10, γi ≥ 100 beyond γi ≥ 4 (G ≥ 16).
So the mutant "γi just below 100" cannot fail in these inequalities (room); "a = b^(−4γi)" cannot fail at the record's
parameters (room), only in the generic `Params` form; "H one larger" breaks Hβ ≤ G⁻¹ (always, strictly) and so
`on_sample`'s hypothesis; "low set dropped" breaks (S6) for small K (K < G⁶/(Hβ)) and the true ρ_k is near 1 for
HβK ≪ 1 (e.g. k = (0,0): ρ = 1).

## 4. My bound for the weighted sum

S, U finite, x_k = |a_k|² ≥ 0, Σ_S x ≤ 1, Σ_U x ≤ L, ρ_k ≤ 1 for all k, ρ_k ≤ B for k ∈ S \ U, B ≥ 0:
Σ_S xρ = Σ_{S∩U} xρ + Σ_{S\U} xρ ≤ Σ_{S∩U} x + BΣ_{S\U} x ≤ Σ_U x + B·1 ≤ L + B. No nesting U ⊆ S needed; a gap is
impossible since S \ U is the complement. Fails without: B ≥ 0 (B < 0 and Σ_{S\U}x < 1); ρ ≤ 1 on S ∩ U (ρ unbounded on
low modes); x ≥ 0 (automatic for norms); the low-energy bound on U. ρ_k ≥ 0 is not needed.
Then spectrum ≤ 16π²b^(−10γi) + 833b^(−3γi) ≤ (16π² + 833)b^(−3γi); with `on_sample` the translated mean square
≤ (16π² + 833 + 1024π + 4)b^(−3γi) = (16π² + 1024π + 837)b^(−3γi); with `bounded_test` the same for |E_j U·A|².

## 5. Degenerate cases to test

b^(m/3) an integer (b a cube, or 3 | m with b a cube) → the radius is exact and K = radius is low, K = radius + 1 high;
K exactly at the radius; γi = 100 exactly (γ = 100/i); i = d; ci an integer (needs i > 50,001 or γi > 100... e.g.
i = d = 60,000, γ = 1/600, c = 11/60) and ci just below one; N exactly b^((1−c+6γ)d) (choose an integral exponent so N is
an exact integer power). Where I expect weakness: (a) the boundary frequency and the floor in `radius` versus the
box convention box(L+1) = {|k|∞ ≤ L}; (b) sign/absolute value of β and b^(−(γi)) versus (b^(γi))⁻¹; (c) that the two
`response`s are the same function (window, division, phase β(2ut + 3vt²)); (d) the direction of the function equality;
(e) nothing here is display (6), (5) or (1); the bound has no content at a reachable size (b^(−300) at the edge).
