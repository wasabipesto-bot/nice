# Pull request 300, referee A: FIRST.md (written 2026-12-31 06:08 UTC, before any contributed proof was read)

Source: C4.37, `contrib/lumen/paired-heads/TRANSFER.md` §§1 to 4, read whole; the entry C4.37 of `EXPERIMENTS.md`.

## What the first two paragraphs of §3 say

Setting (§1, §3 head). Base b, c, γ with 100γ < min(c, 1 − 4c), a step T ≤ i ≤ d with m = ⌊ci⌋, r = i − m,
R_* = b^r, D = ⌈b^(m+γi)⌉, ρ = b^(−m−γi/2) (from §2.4); the grid t = (j + ξ)/N in I = [1/2, 3/4), every average a
grid average (count of the sample as denominator); z(t) = R_*(t², t³) mod 1 on the two-torus. G(t): any complex
test with |G| ≤ 1 depending only on the first r digits in the two slots. φ: |φ| ≤ 1, constant on the half-open
squares of side b^(−m); Πφ its average on the parent squares of side b^(1−m); f = φ − Πφ, so |f| ≤ 2 and f is
again constant on the b^(−m) squares (every b^(−m) square lies in exactly one parent square, b^(1−m)ℤ ⊂ b^(−m)ℤ,
so Πφ is constant on it: f keeps the cell condition; yes).

Paragraph 1 (the approximation step). F = f * (F_D ⊗ F_D), the convolution on the torus with the Fejér kernel
F_D(x) = D^(−1)|Σ_{0≤a<D} e(ax)|² (as in §2.2). Claim: |E_t G(t) f(z(t)) − E_t G(t) F(z(t))| = O(b^(−γi/2)).
Reason given: at a point z(t) not within ρ of b^(−m)ℤ in either coordinate, every displacement of at most ρ in
both coordinates stays in the cell of z(t), so |f − F|(z(t)) ≤ 4·(kernel mass moving some coordinate by > ρ)
= O(1/(Dρ)) = O(b^(−γi/2)) (§2.4: Dρ ≥ b^(γi/2)); at the other points |f − F| ≤ 4 and their grid probability is
O(b^(−γi/2)) (the first strip sentence of §2.4). Quantifiers: for all G, φ as above, all ξ, all N ≥
b^((1−c+6γ)d), all i in [T, d]; "O" with a constant that may depend on c, γ only (§1: "Constants may depend on
c, γ"), asserted for b sufficiently large (the threshold of (1)). The argument itself gives an absolute constant:
4·(two one-dimensional tails) + 4·(strip constant).

Paragraph 2 (regularity). ‖F‖∞ ≤ 2 (kernel ≥ 0, mass one, |f| ≤ 2) and ‖∇F‖∞ ≪ D (absolute constant: L¹ norm of
F_D′ is O(D), by Cauchy–Schwarz with L² norms √D and O(D^(3/2))). Used later as a Lipschitz bound in the
displacement on the torus.

## What the later steps of §3 need of F (beyond paragraphs 1 and 2)

(a) F is a trigonometric polynomial of coordinate degree at most 2D (in fact < D), so that |A|² is "a polynomial
test of degree at most 2D and norm at most four" for (4) (C4.81 needs the closed box |k|∞ ≤ 2D and sup ≤ 1 after
dividing by 4); (b) its coefficients: F̂(k) = f̂(k)·F̂_D(k₁)F̂_D(k₂) and "Smoothing does not increase any
coefficient" (|F̂(k)| ≤ |f̂(k)|), with |f̂(k)| = O(|k|∞ b^(1−m)) for |k|∞ ≤ b^(m/3); (c) Σ|F̂(k)|² ≤ 4 (Parseval);
(d) the translation average A(t, z) and the identity (6) (an integral identity in Fourier coefficients); (e) the
gradient bound used twice (Taylor error, freezing t). A finite construction of F (a sum over nodes) would have to
supply (a) to (c) for ITS F: its coefficients are then the discrete coefficients of f sampled at the nodes times
the kernel's, not f̂(k); (b) would need a discrete analogue of the coefficient bound of a step function.

## What a finite statement must contain to stand beside paragraphs 1 and 2

- A defined F with |F| ≤ 2 for |f| ≤ 2; a Lipschitz bound C·D·|z − w| (any norm; the record's is a gradient bound,
  so Euclidean/ℓ¹ on ℝ², hence on the torus by periodicity) with C absolute.
- |mean_j G_j F(Z_j) − mean_j G_j f(Z_j)| ≤ C·b^(−γi/2) for EVERY G with |G_j| ≤ 1 (the multiplier arbitrary and
  possibly correlated with the error), for f with |f| ≤ 2 constant on the HALF-OPEN squares of side b^(−m),
  Z_j = fractional parts of R_*(t², t³), the sample of I with its own count, the record's ρ and D; C absolute.
- The strip set must be the record's: either coordinate within ρ of b^(−m)ℤ, closed (exact hits in), on the
  circle (a point near 1 is near the line 0 ≡ 1).

## Where a formal statement could fall short (to attack)

1. F is not the convolution: a node sum Σ_nodes w(z − node) f(node) samples f at nodes (a quadrature of a step
   function); then what (b), (c) of §3 need is about a different object and is not proved by these statements.
2. The cell argument at the edges: a point near 0 and a node near 1 (wrap-around) must be in the strips; the tie
   at distance exactly ρ (`Far` with ≥ against `closeTo` with ≤): a node at circle distance exactly ρ must be
   counted as "far" or the point as in the strip; a half-open cell boundary hit by a node.
3. The local error: 4 × (tail in coordinate 1 + tail in coordinate 2) needs the tail of 298 for each coordinate
   with the other coordinate's weights summing to one; constant 4·2·(8/(Dρ)) = 64/(Dρ) if 298's tail is 8/(Dρ).
4. The strip probability: 294's `fine` must be applied with exactly R = level, B = b^m, δ = ρ and the sample of
   I; the constant 9π² gives 4·9π² = 36π².
5. The range: the hypotheses of `equation_two` force b ≥ 500,010, i ≥ 50,001: no content at a reachable size; and
   64·b^(−γi/2) + 36π²·b^(−γi/2) is below 1 only when b^(γi/2) > 64 + 36π² ≈ 419.3.
6. Empty sample (division by zero gives 0) and sample points outside [0, 1)² (the torus map gives [0, 1)²).
