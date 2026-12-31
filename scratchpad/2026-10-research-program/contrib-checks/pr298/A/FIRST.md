# PR 298, referee A: FIRST (written before reading the contributed proofs)

Read so far: the record C4.37 (`paired-heads/TRANSFER.md` §§1 to 4), the entries C4.37, C4.80, C4.81 of
EXPERIMENTS.md, the assignment's summary of 298's end statements. No contributed proof read.

## The kernel facts the record uses (C4.37)

Record's kernel (§2.2): F_H(x) = H^(−1)|Σ_{0≤a<H} e(ax)|², a trigonometric polynomial of degree H − 1, F_H ≥ 0,
∫_0^1 F_H = 1. With D = ⌈b^(m+γi)⌉ and ρ = b^(−m−γi/2), Dρ ≥ b^(γi/2).

K1 (§2.4, tail). "Convolution with F_D ⊗ F_D moves either coordinate by more than ρ with probability
O(1/(Dρ)) = O(b^(−γi/2)), by integrating F_D(x) ≪ 1/(D‖x‖²)." Content: ∫_{‖s‖>ρ} F_D(s) ds ≤ C/(Dρ), C absolute
(no dependence on b, i, c, γ, D, ρ); for every D ≥ 1 and ρ > 0 (trivial for ρ > 1/2). Union over two coordinates
gives 2C/(Dρ). Implicitly also used: the mass within ρ is ≥ 1/2 once C/(Dρ) ≤ 1/2 ("majorizes half the
indicator"), which follows from K1 and mass one.

K2 (§3, sup). ‖F‖∞ ≤ 2 for F = f * (F_D ⊗ F_D), |f| ≤ 2: needs F_D ≥ 0 and mass one (exact).

K3 (§3, gradient). "‖∇F‖∞ ≪ D … the derivative of F_D has integral of its absolute value O(D) … L² norms √D and
O(D^(3/2))." Content: ∫|F_D′| ≤ C′D, C′ absolute; equivalently ∫|F_D(x − s) − F_D(y − s)| ds ≤ C′D|x − y|.
My constant: |F_D′| ≤ 2|B||B′|/D, ‖B‖₂ = √D, ‖B′‖₂ = 2π(Σ_{a<D} a²)^(1/2) ≤ 2πD^(3/2)/√3, so C′ = 4π/√3.

K4 (§3, used later, NOT offered here): F is a trigonometric polynomial of coordinate degree < D (needed to apply
(4), degree ≤ 2D), "smoothing does not increase any coefficient" (F̂_D(k) = (1 − |k|/D)_+ ∈ [0, 1]),
Σ|F̂|² ≤ 4; the change in the expectation (K1 + strip estimates + f flat off strips). Also §2.4 applies (4) to a
smoothed strip indicator, which needs it to be a polynomial of degree ≤ 2D with integral O(b^m ρ).

## What discrete statements could stand beside them

Weights w_j(x) = F_D(x − j/q)/q, j < q, x any real. Beside K2: w_j ≥ 0, Σ_j w_j = 1 (exact Riemann sum of a
trigonometric polynomial of degree D − 1 on q nodes: needs q ≥ D; fails at q = D − 1 by aliasing). Beside K1:
Σ_{j: ‖x − j/q‖ ≥ ρ} w_j ≤ C/(Dρ), C absolute, uniform in q ≥ D and in x (not only at nodes), ties included.
Beside K3: Σ_j |w_j(x) − w_j(y)| ≤ C′D|x − y|, C′ absolute, uniform in q ≥ D.
They must contain: the record's normalisation of F_D (|B_D|²/D), circle distance in the tail (every integer
translate), real x (not node-aligned), absolute constants, hypotheses only 0 < D ≤ q, and at the record's scale
D = ⌈b^(m+γi)⌉, ρ = b^(−m−γi/2) the tail 8/(Dρ) ≤ 8b^(−γi/2).

## Where a formal statement could fall short

1. It is a different object: Σ_j w_j(x) f(j/q) samples f at nodes; it is not f * F_D. Whether §3 can be run with
   it (degree, coefficients of the sampled step function, Σ|F̂|² ≤ 4, the change in expectation, the translation
   average) is not decided by these statements. K4 is not offered.
2. `kernel` convention (H^(−1) or not; |B|² or Re), `Far` with ≥ vs >; `outside` over j < q with circle distance.
3. Tail argument for D ρ < 1 or ρ > 1/2 (trivial cases) and H ≤ q needed to sum Σ_j|B_a|² = aq.
4. `record_kernel`: no hypothesis on c, γ: is cutoff ≥ 1 (so D > 0) for all real c, γ; does Dρ ≥ b^(γi/2) hold
   with the real power and ⌊ci⌋ for negative arguments; q ≥ D only. A multiple of b^m above 2D (`meshSize`).
5. Translation bound on the line |x − y| not the circle: fine (weaker, still true).
6. Dependence: should need only C4.74's definitions and C4.81's `block_zero`, not `equation_two`/`equation_four`.
