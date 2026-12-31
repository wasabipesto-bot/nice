# Pull request 308, referee B: FIRST (written before reading the contributed argument; 2026-12-31 12:01 UTC)

Sources: TRANSFER.md (C4.37) §§1 to 4; EXPERIMENTS.md C4.37, C4.81; the assignment's statement list for 308.

## What the record says (§3, third and fourth paragraphs, display (6))

Third paragraph. Parameters of §1 at a step i (m = ⌊ci⌋, R_* = b^(i−m), β = R_*/N ≤ b^(−5γi), D = ⌈b^(m+γi)⌉,
w ≍ b^(−m−3γi)); F = f ∗ (F_D ⊗ F_D) (the record's convolution, ‖F‖∞ ≤ 2, ‖∇F‖∞ ≪ D, frequencies |k|∞ < D).
H = ⌊b^(−γi)/β⌋ ≫ b^(4γi). Translating j by h < H and Taylor gives "it remains to bound E_t G(t)A(t, z(t))" with
A(t, z) = H^(−1)Σ_{h<H} F(z + hβP′(t)), P′(t) = (2t, 3t²), z(t) = R_*P(t) mod 1, E_t the grid mean over I.
Fourth paragraph. (i) Cauchy–Schwarz (|G| ≤ 1): |E_t G A|² ≤ E_t|A(t, z(t))|². The square is taken of the
AVERAGE A (after summing over h), not the average of squares. (ii) "a polynomial test in z of degree at most 2D and
norm at most four": |A|² = A·conj(A), A of coordinate degree ≤ D (< D for the record's F), so |A|² has degree
≤ 2D; |A| ≤ ‖F‖∞ ≤ 2 so |A|² ≤ 4. (iii) Freezing t in the FIRST argument of A on each J (t ↦ t_J in A(·, z), the
second argument z(t) kept) costs O(DHβw) = O(b^(−3γi)) (gradient bound; constant absolute, given ‖∇F‖ ≪ D). (iv)
"Apply (4)" to the family g_J = |A(t_J, ·)|²/4 (degree ≤ 2D, sup ≤ 1): the grid mean E_t|A(t_J(t), z(t))|² equals
Σ_J Pr(J)∫|A(t_J, z)|²dz + O(4·b^(−5γi)). (v) unfreeze in the integral (same cost), (vi) Pr(J) → w/|I| costs
O(1/(Nw)), giving display (6): (1/|I|)∫_I∫|A(t,z)|²dz dt = Σ_k |F̂(k)|²·(1/|I|)∫_I |H^(−1)Σ_h e(hβ k·P′(t))|² dt.
The inner identity of (6) is Parseval for fixed t: ∫|A(t,z)|²dz = Σ_k |F̂(k)|²|pulse_k(t)|². Implied constants:
depend at most on c, γ; asserted "for b sufficiently large" in the range of §1.

## Own derivations from the definitions

F(z) = Σ_{|k|∞≤D} a_k e(k·z). s_k(t) = 2k₁t + 3k₂t² (= k·P′(t)). For H ≥ 1:
A(t, z) = Σ_k a_k·π_k(t)·e(k·z), π_k(t) = H^(−1)Σ_{h<H} e(hβ s_k(t)) (sign +, because e(k·(z + hβP′)) =
e(k·z)e(hβ k·P′)). π_k = 1 when βs_k ∈ ℤ (exact resonance, includes k = 0, β = 0, H = 1); otherwise
π_k = (e(Hβs_k) − 1)/(H(e(βs_k) − 1)); |π_k| ≤ 1 always. H = 0 with Lean's 0⁻¹ = 0: A = 0, π = 0.
Coefficients of A: c_k = a_k π_k on the same box (degree does not grow). t any real (negative t fine; s_k is a
polynomial in t); z any real (periodic).
|A|² = Σ_{u,v ∈ box D} c_u conj(c_v) e((u − v)·z) = Σ_{|ℓ|∞≤2D} C_ℓ e(ℓ·z), C_ℓ = Σ_{u − v = ℓ} c_u conj(c_v)
(ALL ordered pairs in box D × box D with difference ℓ; box (2D) closed; C_(−ℓ) = conj C_ℓ; C_0 = Σ|c_k|²).
D = 0: |A|² = |a_0|², degree 0. Coinciding differences (u − v = u′ − v′) are summed in one coefficient.
Torus mean (constant coefficient) = C_0 = Σ_k |a_k|²|π_k|² = "diagonal" ≤ Σ|a_k|².
Grid mean over the q × q points (j/q, j′/q): Σ_ℓ C_ℓ·[q | ℓ₁ and q | ℓ₂] = C_0 iff no nonzero ℓ in box (2D)
with q | ℓ is reached with C_ℓ ≠ 0; guaranteed for every coefficient choice iff q > 2D (least order 2D + 1;
q ≥ 1 for D = 0). At q = 2D the multiples (±2D, 0), (0, ±2D), (±2D, ±2D) alias: e.g. D = 2, a_(2,0) = a_(−2,0)
= 1, H = 1: |A|² = 4cos²(4πz₁), mean 2, on the grid of order 4 every point gives 4. (Grid exactness by Parseval
for A needs only that the characters of box D be orthogonal on the grid, i.e. differences in box 2D: q > 2D,
not q > 4D.)
Bounds: |F| ≤ 2 everywhere ⇒ |A| ≤ 2 (mean of H values, H ≥ 1) ⇒ |A|²/4 ≤ 1. With bound 3, |A|²/4 ≤ 9/4 fails.

## Applying (4) (C4.81 `equation_four`) to |A|²/4 with t frozen per cell

Needs: the family g_s(z) = |A(τ_s, z)|²/4, s < M = cells, each `poly (2·cutoff)` with |g_s| ≤ 1 at every real z
(`Bounded M (2D) …`), D = cutoff (the same D as F's degree, so L = 2D matches equation_four's degree 2·cutoff),
plus the hypotheses of equation_two. Gives |E_t g_{J(t)}(z(t)) − Σ_s P_s·C_0(τ_s)/4| ≤ b^(−5γi); times 4:
|E_t |A(τ_{J(t)}, z(t))|² − Σ_s P_s·diag(τ_s)| ≤ 4b^(−5γi), with P_s the actual sample shares (not w/|I|, not
1/M). It does NOT give: the Cauchy–Schwarz step, the freezing and unfreezing costs (A(t, z(t)) vs A(τ_J, z(t))), the
replacement Pr(J) → w/|I|, the integral over t, the record's F (convolution) or its frequency/gradient bounds,
the Taylor/translation step, or any bound on (6). τ_s is arbitrary: nothing ties τ_s to the cell. A test with
`Small` failing (|F| up to 3) breaks the sup hypothesis; L = 2D − 1 breaks the degree when C_(±2D) ≠ 0.
Range: the hypotheses of equation_two force b ≥ 500,010, i ≥ 50,001 (C4.81): no content at a computable size.

## Where I expect a formal statement to fall short

The square/average order; conj on the wrong factor; π normalisation 1/H vs 1/H² in the diagonal; grid order bound
(2D vs 4D, or 2D allowed); equal weights in the target; τ unrelated to cells (fine but must be said); H = 0
handling; whether `diagonal` uses |π|² with the record's sign; whether `frozen` silently assumes β small or H
tied to β (it should not need either).

## Tests planned (own code, M4 or a few seconds here)

Exact cyclotomic arithmetic (rational β, t, grid points: phases are roots of unity of a common order) for the
expansion, the square, the grid means q = 2D + 1.. and the alias q = 2D; 60-digit checks off-grid, outside the
unit square, negative t, irrational-looking β; |A| ≤ 2 on random Small F (normalised random polys); a small-grid
discrepancy check with the family |A(τ_s, ·)|²/4 and the mode mass computed; mutants listed in the assignment.
