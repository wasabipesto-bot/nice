# Pull request 310, referee A: FIRST.md (written from the record alone, before reading any contributed proof)

Source: `contrib/lumen/paired-heads/TRANSFER.md` (C4.37) §1 and §3, fourth paragraph and display (6).

## What the record says

Setting (§1, §3 third paragraph). b, c, γ with 100γ < min(c, 1 − 4c); T ≤ i ≤ d ≤ b/10; N ≥ b^((1−c+6γ)d); grid
t = (j + ξ)/N in I = [1/2, 3/4), uniform over grid points; m = ⌊ci⌋, r = i − m, R_* = b^r, β = R_*/N > 0,
D = ⌈b^(m+γi)⌉, I cut into ⌈|I|·b^(m+3γi)⌉ equal half-open J of length w ≍ b^(−m−3γi). F = f * (F_D ⊗ F_D): a
trigonometric polynomial of coordinate degree < D, ‖F‖∞ ≤ 2, ‖∇F‖∞ ≪ D (absolute constant). H = ⌊b^(−γi)/β⌋,
P′(t) = (2t, 3t²), A(t, z) = H^(−1)Σ_{h<H} F(z + hβP′(t)), G any complex test with |G| ≤ 1 (here a function of t).

Fourth paragraph, sentence by sentence, with what each asserts:
1. "Use Cauchy–Schwarz": |E_t G(t)A(t, z(t))|² ≤ (E_t|G|²)(E_t|A(t, z(t))|²) ≤ E_t|A(t, z(t))|²; E_t the SAME grid
   mean over I on both sides; needs only |G| ≤ 1 on the grid points.
2. "a polynomial test in z of degree at most 2D and norm at most four": for each fixed t, z ↦ |A(t, z)|².
3. "Freezing t in its first argument on each J costs O(DHβw) = O(b^(−3γi)) by the gradient bound": with one t_J ∈ J
   per interval, |E_t|A(t, z(t))|² − E_t|A(t_{J(t)}, z(t))|²| ≪ DHβw; only the first argument moves, z(t) stays.
   Proof I expect: |hβ(P′(t) − P′(t_J))| ≤ Hβ·|t − t_J|·(2 + 6·max t) ≪ Hβw, gradient ≪ D, and
   ||A|² − |A′|²| ≤ (|A| + |A′|)|A − A′| ≤ 4|A − A′|. Constant absolute; equality "= O(b^(−3γi))" uses
   D ≤ 2b^(m+γi), Hβ ≤ b^(−γi), w ≪ b^(−m−3γi).
4. "Apply (4)": with g_J = |A(t_J, ·)|²/4 (degree ≤ 2D, sup ≤ 1),
   |E_t|A(t_{J(t)}, z(t))|² − Σ_J Pr(J)∫|A(t_J, z)|²dz| ≪ b^(−5γi) (constant 4 × that of (4)).
5. "Unfreeze t with continuous uniform measure on each J at the same cost": Σ_J Pr(J)∫|A(t_J, z)|²dz is replaced by
   Σ_J Pr(J)·w^(−1)∫_J∫|A(t, z)|²dz dt, error ≪ DHβw (same Lipschitz bound in t, now for Lebesgue t).
6. "Replacing Pr(J) by w/|I| costs O(1/(Nw)) in total by counting grid points": Pr(J) = (Nw + O(1))/(N|I| + O(1)).
7. Display (6): (1/|I|)∫_I∫|A|²dz dt = Σ_k |F̂(k)|²·(1/|I|)∫_I|H^(−1)Σ_{h<H} e(hβk·P′(t))|²dt (Parseval at fixed
   t, then Fubini). An integral over t with Lebesgue measure; the weights of the k-sum are continuous averages.
   Implied constants in 3 to 6 are absolute (they may depend on nothing; c, γ enter only through the exponents),
   asserted for every b in the range of §1 (no "b large" is needed in these steps except to make w ≍ ... meaningful).
   The sum of the errors is O(b^(−3γi) + b^(−5γi) + 1/(Nw)), then a square root at the end of §3.

## What Lean statements would have to contain to be those sentences

- Cauchy–Schwarz: for any G with |G(t_j)| ≤ 1 on the sample, |E_j G·A(t_j, Z_j)|² ≤ E_j|A(t_j, Z_j)|², same mean.
- Freezing: an explicit Lipschitz hypothesis or proved gradient bound for F with constant ∝ D, and a bound
  ∝ D·H·|β|·w with an explicit constant; the frozen time a point of the closure of the cell of t (|t − t_J| ≤ w);
  the spatial argument the point of the ORIGINAL time.
- (4) at the frozen times (C4.89 `frozen`, which takes ANY τ_s: the tie τ_s ∈ J_s must be supplied by this PR).
- Unfreezing and Pr(J) → w/|I| and the integral: to BE display (6), a Lean integral over I (or an identification of
  a Riemann/sample mean with it) and the Fourier identity under it. A statement on the SAMPLE (mean over t_j of
  |p_k(t_j)|²) is not (6): it replaces 5–7 by a different end point; the later high-mode step (sixth paragraph,
  change of variables on an integral) would then not apply to it as written and would need a sampled replacement.
- The parameters: D = ⌈b^(m+γi)⌉, w = cell width, H|β| ≤ b^(−γi), H ≥ 1, under the hypotheses of §1 as Lean
  states them (`equation_two`).

## Where I expect a sampled formal statement to fall short or to differ

- Not (6): no integral, no Lebesgue unfreezing, no weights w/|I|; ρ_k is a SAMPLE mean, so no bound for it follows
  from the record's sixth paragraph. A sampled route can avoid the O(1/(Nw)) error entirely (count weights of the
  sample are exact), which is a genuine difference, not a weakening.
- The gradient bound is a hypothesis (Lipschitz 8πD), not a property of the record's convolution F; and F is a generic
  polynomial of degree ≤ D bounded by two, not the record's F.
- Weak points to check: the tag (left endpoint of the half-open cell; |t − tag| ≤ w; points at an endpoint; empty
  cells); whether the spatial point moves with the time; the return from the tagged diagonal to the diagonal at the
  sample times without a sum of errors over k; the constant 256π (8 from the displacement, 8πD Lipschitz, factor 4 for
  the square); the scale arithmetic (D ≤ 2b^(m+γi) needs b^(m+γi) ≥ 1; w = 1/(4M) with M = ⌈b^(m+3γi)/4⌉); Lean's
  division by zero (H = 0, empty window); sign of β.
