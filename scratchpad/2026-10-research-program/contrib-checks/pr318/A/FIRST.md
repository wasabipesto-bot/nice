# PR 318, referee A: FIRST (written before reading the contributed argument beyond its statement)

## Display (5) of C4.37 §3, as the record states it

Setting (§1): b integer, I = [1/2, 3/4), t = (j + ξ)/N in I, j integer, any 0 ≤ ξ < 1, real N > 0; averages are
over these grid points (equal weight, normalised by their number). At step T ≤ i ≤ d: m = ⌊ci⌋, r = i − m,
R_* = b^r, β = R_*/N, D = ⌈b^(m+γi)⌉; z(t) = R_*·(t², t³) mod 1. Hypotheses of the Transfer: 0 < c < 1/4, γ > 0,
100γ < min(c, 1 − 4c), b sufficiently large, z_* ≥ 3b/4 (unused in §3), T ≤ d ≤ b/10, N ≥ b^((1−c+6γ)d).

(5): for every complex G(t) with |G| ≤ 1 that depends only on the first r digits of t² and of t³ (equivalently,
a function of the pair of floors ⌊R_*·(t², t³)⌋), and every φ on the torus with |φ| ≤ 1, constant on the half-open
squares of side b^(−m), with Πφ = the AREA average of φ on each parent square of side b^(1−m) and f = φ − Πφ:
|E_t G(t) f(z(t))| ≪ b^(−γi/2), the implied constant depending on c, γ only (§1: "Constants may depend on c, γ"),
uniform in ξ, N, d, i (in range), G, φ; "b sufficiently large".

## What a finite Lean statement must contain to do this work

- The tests: all φ with |φ| ≤ 1 constant on half-open b^(−m) squares (Lean: `UnitTest` and `Flat (b^m)`; check
  which half-open convention `Flat` uses and whether φ is read only on [0,1)²).
- The difference: φ minus the area average over the parent. Lean uses `differenceTest` (C4.88), which I expect
  to be φ minus an equal-weight mean of φ at b² points (child corners). For flat φ these coincide iff each child
  square of the parent contains exactly one of the b² points and φ is read there at a point of that half-open
  child. The parent of z: side b^(1−m), lower-left corner b^(1−m)⌊b^(m−1)z⌋; children corners
  parent + b^(−m)(a₁, a₂), 0 ≤ a < b. Need m ≥ 1 (else "parent" at side b is meaningless; m − 1 as a natural
  number would be 0 and the formula would silently change). This identification is on paper only.
- The multiplier: any G bounded by one as a function of the floors of R_*·P(t) (Lean: U(`digits R t`) with
  `bounded` asking ‖U‖ ≤ 1 only on realized pairs). Must be no weaker: a multiplier that reads a finer digit
  is NOT admissible (it can correlate with f: obstruction, to be tested).
- The average: the grid sample on [1/2, 3/4), normalised by its cardinality; no extra shift averaged.
- The bound: C·b^(−γi/2) with an explicit C independent of ξ, N, d, G, φ; the record's "b sufficiently large"
  replaced by the range hypotheses (which in the record's parameters force b ≥ 500,010, i ≥ 50,001).

## What must be shown (the expected assembly)

|E G f(z)| ≤ |E G (f − F)(z)| + |E G (F − A)| + |E G A|, with F the (finite) smoothing of f (C4.88's
`prepared_test` smoothing bound: (64 + 36π²)b^(−γi/2)), the translation step (316: (32 + 40π + 36π²)b^(−γi)),
and the translated average by Cauchy–Schwarz (314: squared modulus ≤ (16π²+1024π+837) b^(−3γi), root gives
√C·b^(−3γi/2) ≤ √C·b^(−γi/2) when b ≥ 1 and γi ≥ 0). Then b^(−γi) ≤ b^(−γi/2) for b ≥ 1.

## Where I expect it to be weakest

1. The corner-mean versus area-mean identification (not in Lean); boundary and corner conventions; m = 0.
2. The glue: same U (as a function of t in 314, of the digit pair in 316 and C4.88), same sample/window
   normalisation, same F (`smooth` vs `poly` by the function equality), same H (`steps`), same R = `level`.
3. Whether each input's multiplier hypothesis is met by `bounded` (realized pairs only) rather than a global bound.
4. The constants sum and C₀'s square-root term: 16π² + 1024π + 837.
5. Uniformity and range: bound is vacuous-looking only by size (b ≥ 500,010); C₀ ≈ 96+125.7+710.6+√(157.9+3217+837)
   ≈ 997 — so the bound is below the trivial 2 only when b^(γi/2) > ~500, which at γi ≥ 100 holds for every b ≥ 2.
