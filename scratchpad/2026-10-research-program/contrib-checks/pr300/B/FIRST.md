# Pull request 300, referee B: first reading (written before the contributed argument was read)

Written 2026-12-31 from `TRANSFER.md` §§1 to 4 (C4.37), the entry C4.37 of `EXPERIMENTS.md`, the definition
of the weights and the four properties of 298 taken as given, and the statement list of the assignment only.

## 1. What the first two paragraphs of §3 state

Setting (§1, §3 first lines): b large, 0 < c < 1/4, γ > 0, 100γ < min(c, 1 − 4c), T ≤ i ≤ d ≤ b/10,
N ≥ b^((1−c+6γ)d), any shift ξ; m = ⌊ci⌋, R_* = b^(i−m), D = ⌈b^(m+γi)⌉, ρ = b^(−m−γi/2); z(t) = R_*(t², t³)
mod 1 on the grid of I = [1/2, 3/4). G(t): any complex test, |G| ≤ 1, depending only on the first r digits
(§3 line 1). φ: |φ| ≤ 1, constant on the half-open squares of side b^(−m); Πφ its parent average; f = φ − Πφ.

Paragraph 1 (display (5)): |E_t G(t) f(z(t))| ≪ b^(−γi/2). Not offered here.

Paragraph 2, three claims, F = f * (F_D ⊗ F_D) (continuous convolution on the torus):
- (S1) |E_t G f(z(t)) − E_t G F(z(t))| = O(b^(−γi/2)), "by §2.4": off the strips (distance ≤ ρ from
  b^(−m)ℤ in either coordinate) a move of at most ρ in both coordinates does not change f; the kernel moves a
  coordinate by more than ρ with mass O(1/(Dρ)); the strips have probability O(b^(−γi/2)).
- (S2) ‖F‖∞ ≤ 2 (explicit constant).
- (S3) ‖∇F‖∞ ≪ D (absolute constant; the proof via ‖F_D′‖₁ = O(D)).
Implied constants: absolute or depending on c, γ only ("Constants may depend on c, γ"); asserted for b
sufficiently large in the range of §1, uniformly in N, ξ, Z, G, φ. Nothing is said about G being independent
of f − F; the proof is by absolute values, so G may be arbitrary with |G| ≤ 1.

What a Lean statement must contain to stand beside them: the same three bounds, for a function F built from f
with the strip/tail argument, with constants independent of b, q, D, B, the sample and G; the strips of §2.4
exactly (closed, both coordinates, union, wrap at 0 and 1); every G with |G| ≤ 1 on the sample; f bounded by 2
and constant on the half-open b^(−m) squares. The later steps of §3 use more of F than (S1)–(S3): F a
trigonometric polynomial of coordinate degree ≤ 2D ("polynomial test in z of degree at most 2D"), its
coefficients (bounded by O(|k|b^(1−m)) for small k: "Smoothing does not increase any coefficient"),
Σ|F̂|² ≤ 4, and the translation average A(t, z). None of that is in (S1)–(S3).

Πφ keeps the cell condition: a parent square of side b^(1−m) is the disjoint union of b² half-open child
squares of side b^(−m), so Πφ is constant on each child square; f = φ − Πφ is constant on the half-open
b^(−m) squares and |f| ≤ 2. Yes.

## 2. My own derivation for the finite F

Weights w_j(x) = |Σ_{a<D} e(a(x − j/q))|²/(Dq), j < q; W_j(z) = w_{j₁}(z₁)w_{j₂}(z₂);
F(z) = Σ_{j∈[0,q)²} W_j(z) f(j/q). Given (298): w ≥ 0; Σ_j w_j(x) = 1 for 0 < D ≤ q; Σ_j |w_j(x) − w_j(y)|
≤ 4πD|x − y|; Σ_{j far} w_j(x) ≤ 8/(Dρ), "far" = circle distance from x to j/q at least ρ.

- Sup: |F(z)| ≤ Σ W_j |f| ≤ 2(Σw)(Σw) = 2. Needs mass one (q ≥ D) and |f| ≤ 2. Constant 2, no loss.
- Lipschitz: with a = w_{j₁}(z₁), u = w_{j₂}(z₂), a′ = w_{j₁}(w₁), v = w_{j₂}(w₂):
  |au − a′v| ≤ a|u − v| + |a − a′|v (a, v ≥ 0). Summed: Σ_j |W_j(z) − W_j(w)| ≤ 1·4πD|z₂ − w₂| + 4πD|z₁ − w₁|·1.
  Times sup|f| ≤ 2: |F(z) − F(w)| ≤ 8πD(|z₁ − w₁| + |z₂ − w₂|) (ℓ¹ distance, constant 8π). Also trivially ≤ 4.
  Expected room: the true ℓ¹ derivative of the weights, Σ_j |w_j′(x)|, is below 4πD (the 4π comes from two
  Cauchy–Schwarz steps); I expect the observed ratio |ΔF|/(D|Δz|₁) to stay well below 8π (≈ 25.13).
- Pointwise error off the strips: for z ∈ [0, 1)² with neither coordinate within ρ (closed) of (1/B)ℤ, and
  f constant on the half-open squares [a/B, (a+1)/B) × [a′/B, (a′+1)/B):
  F(z) − f(z) = Σ W_j(z)(f(j/q) − f(z)) (mass one). For a node with circle distance < ρ from z in BOTH
  coordinates: in one coordinate x, y = j_k/q ∈ [0, 1), |x − y − n| < ρ, n ∈ {−1, 0, 1}; n = ±1 forces x within
  ρ of 1 or of 0, both in (1/B)ℤ (a = B, a = 0), excluded; so |x − y| < ρ on the line, and a cell wall a/B
  between them would be within ρ of x; so ⌊Bx⌋ = ⌊By⌋ and the term is 0. Every other node is far in one
  coordinate: |f(j/q) − f(z)| ≤ 4 and the union of the two far sets has weight ≤ 8/(Dρ) + 8/(Dρ).
  So |F(z) − f(z)| ≤ 64/(Dρ). Expected room: 4·16 is the union bound times the full oscillation; a tie at
  distance exactly ρ is far (`Far` has ≥) and z at distance exactly ρ from a wall is on the strip (`closeTo`
  has ≤): consistent, no gap at ties.
- Mean over a finite sample with an arbitrary multiplier: for points Z_j ∈ [0, 1)², |G_j| ≤ 1,
  |(1/#W) Σ G_j (F − f)(Z_j)| ≤ (1/#W) Σ |F − f|(Z_j) ≤ 64/(Dρ)·(#off/#W) + 4·#strip/#W
  ≤ 64/(Dρ) + 4·#boundary/#W. On the strip |F − f| ≤ |F| + |f| ≤ 4. G = conj phase of (F − f)(Z_j) attains
  the middle quantity: the bound must hold for it, and does, since only absolute values are used.
- At the record's parameters: Dρ ≥ b^(m+γi)·b^(−m−γi/2) = b^(γi/2), so 64/(Dρ) ≤ 64 b^(−γi/2); with the strip
  probability ≤ 9π² b^(−γi/2) (294 `fine`, taken as given): total (64 + 36π²) b^(−γi/2) ≈ 419.3 b^(−γi/2).

## 3. Hypotheses without which each must fail

- Sup and Lipschitz: q ≥ D (q = D − 1 aliases: mass 1 + 2/D at a node for D > 1, so |F| up to 2(1 + 2/D)²);
  |f| ≤ 2 (bound 3 breaks the 2 and the 8π).
- Local error: f constant on HALF-OPEN cells (constant on closed squares is impossible for non-constant f, or
  with the cell condition dropped any jump inside a cell breaks it); z off BOTH strips (one strip only: a point
  near a wall in the other coordinate); closed strips (open strips: z exactly ρ from a wall with a node exactly
  on the wall side within distance < ρ? — the node at distance < ρ across the wall is the failing case only
  when z is strictly closer than ρ, so open-vs-closed matters only at exact ties; to be tested); z and nodes
  in [0, 1)² (a sample point outside: its cell index and the node's differ although close on the circle).
- grid_error: |G| ≤ 1 (modulus 2 doubles the error side), points in the unit square, the same B for f and for
  the strips, ρ > 0.

## 4. Degenerate cases to compute

A point on a cell wall (on the strip: distance 0); a node at distance exactly ρ (far); cells that wrap (z near
1 and a node near 0: different cells, excluded by a = B); both coordinates near a wall (counted once in the
union); B = 1 (f constant on [0,1)²: F = f exactly, error 0 on every point); empty sample (both means 0 by
Lean's division by zero; the record's sample is not empty); the adverse multiplier (G = conj phase of error).

## 5. Where I expect a formal statement to fall short

(i) The Lean F is a node sum, not the record's convolution: (S1)–(S3) only for that F. (ii) The later steps
of §3 need F a trigonometric polynomial of degree < D with coefficients controlled by f's; the finite F IS
such a polynomial (each w_j has frequencies |k| < D), with F̂(k) = (1 − |k₁|/D)(1 − |k₂|/D)·(discrete Fourier
coefficient of f on the q-grid), but the coefficient bounds are not the continuous ones and none of it is
in this pull request. (iii) A Lipschitz bound in the ℓ¹ distance in place of ‖∇F‖∞. (iv) `record_error` can
only be tested generically: its range begins at b ≥ 500,010, i ≥ 50,001.
