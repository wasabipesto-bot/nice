# Pull request 306, referee A: first reading (written before the contributed proofs, 2026-12-31 12:03 UTC)

Source: `contrib/lumen/paired-heads/TRANSFER.md` §3 (C4.37), its first and fifth paragraphs; §1 for the parameters.

## What the first paragraph of §3 states

At a step T ≤ i ≤ d with m = ⌊ci⌋, r = i − m (§1), and z(t) = R_*P(t) mod 1 on the two-torus:
- G(t): ANY complex function of t with |G| ≤ 1 that depends only on the first r fractional base-b digits of t² and
  of t³ (the "two slots"). Only |G| ≤ 1 is used in §3 itself; the digit dependence is used in the translation step
  (third paragraph: G unchanged under t → t + h/N except on a set of probability O(b^(−γi))).
- φ: a complex function on the torus [0, 1)² with |φ| ≤ 1, constant on each half-open square
  [a₁b^(−m), (a₁+1)b^(−m)) × [a₂b^(−m), (a₂+1)b^(−m)), 0 ≤ a₁, a₂ < b^m.
- Πφ: on each parent square of side b^(1−m) (half-open, b^(2m−2) of them), the constant equal to the AREA average
  b^(2m−2)·∫_parent φ. Since the b² children of a parent are half-open squares of equal area b^(−2m) and φ is
  constant on each, this area average equals the plain mean of the b² child values (any point of each child, e.g.
  its lower-left corner). True on paper; no quadrature identity needed beyond "constant on a set of known area".
- f = φ − Πφ. Consequences used later (implicit): |f| ≤ 2; f constant on the same half-open squares of side b^(−m)
  (Πφ is constant on parents, which are unions of children); ∫_parent f = 0 for every parent; ∫|f|² ≤ ∫|φ|² ≤ 1
  (orthogonal projection), used in "Σ|F̂|² ≤ 4" (the record only needs ≤ 4 there, which |f| ≤ 2 gives).
- Display (5): |E_t G(t) f(z(t))| ≪ b^(−γi/2), E_t the grid average over t ∈ I, the implied constant depending on
  c, γ only, for b sufficiently large, uniformly in N, ξ and i ∈ [T, d].

## The fifth paragraph and "f has mean zero on each parent"

"At |k|∞ ≤ b^(m/3), the coefficient is bounded by O(|k|∞ b^(1−m)). Indeed f has mean zero on each parent and one can
subtract the character at one corner of that parent." Here the coefficient is F̂(k) of the convolution, and the proof
reads: f̂(k) = Σ_parents ∫_parent f(z)·(e(−k·z) − e(−k·c_parent)) dz, and |e(−k·z) − e(−k·c)| ≤ 2π|k|·|z − c|₁ ≤
4π|k|∞·b^(1−m), so |f̂(k)| ≤ 2·4π|k|∞·b^(1−m) (|f| ≤ 2, total area one). "Mean zero" is an INTEGRAL statement.
"Smoothing does not increase any coefficient": |F̂(k)| ≤ |f̂(k)| (Fejér multipliers in [0, 1]). Total over
|k|∞ ≤ b^(m/3): about (2b^(m/3)+1)²·(8π b^(m/3) b^(1−m))² = O(b^(2−2m/3))·const; the record's count; a Bessel
argument would give O(b^(2−4m/3)), which is what 304 is said to claim.

For the FINITE smoother of C4.85 (F = node sum on the q² mesh, coefficients = multiplier × SAMPLED coefficients
s_q(k) = q^(−2) Σ_nodes f(node)e(−k·node)), the same work needs: for every parent u, Σ over the mesh nodes in u of
f(node) = 0. That holds for f = φ − Πφ only if every child is hit by the same number of mesh nodes, i.e. the mesh
is aligned: b^m | q (the record's mesh in C4.85 is q = (2D+1)b^m, aligned). With an unaligned mesh it fails
(different child counts). So a sample statement must contain: (1) the mesh is a multiple of b^m; (2) each child
receives exactly (q/b^m)² nodes (half-open convention, nodes on edges to the cell above/right); (3) the parent sum of
f is then (q/b^m)²·Σ_a (v_a − M) = 0 with M the equal-weight mean; (4) the mean square over the mesh ≤ 1 (needed only
if the energy bound uses the mean square; the record uses ≤ 4).

## Where a formal statement could fall short

1. Πφ defined by corner values: equal to the area average only for φ constant on half-open children; if Lean never
   uses the area average, nothing to prove, but the equality to the record's f is then on paper only.
2. Domain: the record's φ lives on the torus; a Lean φ on ℝ² with `Flat` only inside [0,1)², f extended by zero
   outside. Harmless if no statement evaluates f outside [0, 1)² (mesh nodes j/q with j < q are inside).
3. The floor arithmetic of addresses: ⌊P z⌋ as a natural; a node j/q with q = P·b·r must give parent ⌊j/(br)⌋ and
   child ⌊j/r⌋ mod b exactly (real floor of a rational: exact if done by integer division).
4. Sampled versus integral: "mean zero on each parent" as a sample statement is a different statement; the
   coefficient bound of the fifth paragraph is then for sampled coefficients; the identification with f̂(k) or F̂(k)
   is not needed if all later steps are carried by the finite F, but (6) and the integral of the record are not here.
5. The end statement under the record's parameters inherits the range b ≥ 500,010, i ≥ 50,001 (C4.80): no content at
   a reachable size; and it can only PREPARE (5): the translation, the high modes, (6) and (5) itself are not in it.
6. The exponent: the record's low-mode total is O(b^(2−2m/3)); what §3 needs at the end is that the total over all
   errors is O(b^(−γi)) before the square root (so that (5) gets b^(−γi/2)); with m ≥ 100γi − 1 either exponent gives
   far more than needed. A Lean bound b^(−10γi) is a weakening of the exponent for convenience; check it is implied.
7. G in the record depends only on the first r digits; a Lean statement for any |G| ≤ 1 is wider (fine).
