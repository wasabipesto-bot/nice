# PR 308, referee A: FIRST (written before reading any contributed proof; from TRANSFER.md §§1–4 and the assignment's list of statement names only)

## What the record says (C4.37 §3, paragraphs 3 and 4, display (6))

Parameters (§1): b large (depending on c, γ), T = ⌈100/γ⌉ ≤ i ≤ d ≤ b/10, m = ⌊ci⌋, R_* = b^(i−m), β = R_*/N ≤ b^(−5γi),
D = ⌈b^(m+γi)⌉, w ≍ b^(−m−3γi), P(t) = (t², t³), P′(t) = (2t, 3t²), z(t) = R_*P(t) mod 1. F = f * (F_D ⊗ F_D): a
trigonometric polynomial with frequencies in |k|∞ < D (Fejér of order D), ‖F‖∞ ≤ 2, ‖∇F‖∞ ≪ D.

Paragraph 3. H = ⌊b^(−γi)/β⌋ (≫ b^(4γi), so H ≥ 1 for large b). After translating j by h < H (end loss O(H/N)),
the change of G (O(b^(−γi)) via §2.4) and the Taylor error (O(D b^(−2γi)/R_*)), "it remains to bound E_t G(t)A(t, z(t)),
A(t, z) = H^(−1) Σ_{h<H} F(z + hβP′(t))". Sign: z(t + h/N) = z(t) + hβP′(t) + …, so the translate is by +hβP′(t).
Implied constants: depend on c, γ only (absolute in the Taylor and end steps); asserted for b sufficiently large.

Paragraph 4. (i) Cauchy–Schwarz (|G| ≤ 1): |E_t G A|² ≤ E_t |A(t, z(t))|². (ii) For each FIXED t, z ↦ |A(t, z)|² is a
trigonometric polynomial of coordinate degree ≤ 2D and sup ≤ 4 (|A| ≤ ‖F‖∞ ≤ 2). (iii) Freezing: on each J replace
the first argument t by one point t_J (implicitly in J, or at least within O(w) of it); cost O(DHβw) =
O(b^(−3γi)) by the gradient bound (|hβ(P′(t) − P′(t_J))| ≤ Hβ·O(w), times ‖∇F‖ ≪ D, times 2·2 for the square).
(iv) Apply (4) to g_J = |A(t_J, ·)|²/4 (degree ≤ 2D, sup ≤ 1): E_t |A(t_J(t), z(t))|² = Σ_J Pr(J) ∫|A(t_J, z)|²dz
+ O(4 b^(−5γi)). (v) Unfreeze with continuous uniform measure on J (same cost); (vi) replace Pr(J) by w/|I|, cost
O(1/(Nw)); hence bound (6). Display (6): the inner integral is Parseval for A(t, ·), whose k-th coefficient is
F̂(k)·H^(−1)Σ_h e(hβ k·P′(t)) (character e(k·z) at z + hβP′ gives e(k·z)e(hβ k·P′(t))): ∫|A(t, z)|²dz =
Σ_k |F̂(k)|²·|H^(−1)Σ_h e(hβ k·P′(t))|².

## What Lean statements must contain to be these sentences (for a generic F = poly D a, since the finite smoother
of C4.85 is a node sum, not the convolution, and its Fourier form is 302's, not imported here)

- `move`/`meanShift`: translate by +hβ(2t, 3t²) with h from 0 to H − 1 and the factor 1/H (H = 0: 0, harmless).
- `expansion`: coefficient a(k)·H^(−1)Σ_h e(hβ(2k₁t + 3k₂t²)) with + sign; same box |k|∞ ≤ D.
- `power_poly`: |A|² = poly (2D) with c(ℓ) = Σ_{u−v=ℓ} â(u)conj(â(v)); box |ℓ|∞ ≤ 2D must contain all differences.
- `torus_mean`: mean of |A|² = c(0) = Σ|â(k)|² (the inner integral of (6), but as Riemann-sum limit).
- `grid_mean`: should need only q > 2D (Parseval on A, degree D), not q > 4D (exact_mean on |A|², degree 2D).
- `unit_family` / `frozen`: (4) of C4.81 applied with L = 2·cutoff (so D must be `cutoff` exactly), family
  g_J = |A(τ_J, ·)|²/4, `Bounded` needs |F| ≤ 2 at every real point; right side 4·b^(−5γi); weights Pr(J).

## Where a formal statement may fall short (to check)

1. `frozen` takes τ_J arbitrary: nothing ties τ_J to J, so it is (4) for a family, not the freezing step; the cost
   O(DHβw), the unfreezing, Pr(J) → w/|I|, ∫ dt, the Cauchy–Schwarz step and the translation of the sample (§3 ¶3)
   are not there. Observed side = A(τ_{J(t)}, z(t)), NOT A(t, z(t)).
2. Mean = Lean's limUnder of Riemann sums; identification with ∫ dz on paper only.
3. F is a generic Small polynomial: it is not the record's F nor (without 302's `as_poly`) C4.85's smoother; the
   bound ‖∇F‖ ≪ D is not used (freezing absent).
4. Possible slips: sign of the phase; conj on the wrong factor; box (2D + 1) vs 2D; grid alias at q = 2D;
   Lean's division by zero at H = 0, q = 0; whether `Small` is |F| ≤ 2 at every real point (needed for |A| ≤ 2).
5. Range: through `equation_two`'s hypotheses, b ≥ 500,010 and i ≥ 50,001; no content at reachable size.
