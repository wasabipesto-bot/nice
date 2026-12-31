# PR 304, referee A: FIRST (written 2026-12-31 11:56 UTC, before reading the contributed proofs)

Read so far: the assignment, the issue 303, C4.37 §§1-4 (TRANSFER.md), the entries C4.37, C4.81, C4.84, C4.85
and the printouts of C4.81. Of 304 only the summary of its statements in the assignment.

## What the fifth paragraph of §3 says

Objects: f = φ − Πφ (φ bounded by one, constant on half-open squares of side b^(−m); Πφ its average, an
INTEGRAL average, on each parent square of side b^(1−m)), so |f| ≤ 2 and ∫_parent f = 0 for each of the
P² = b^(2(m−1)) parents. F = f ∗ (F_D ⊗ F_D), F̂(k) = f̂(k)·F̂_D(k₁)F̂_D(k₂), Fejér multipliers in [0, 1].
(6): the quantity to bound is Σ_k |F̂(k)|²·W(k), W(k) = |I|^(−1)∫_I |H^(−1)Σ_h e(hβk·P′(t))|² dt ∈ [0, 1].

1. "At |k|∞ ≤ b^(m/3), the coefficient is bounded by O(|k|∞ b^(1−m))": for every integer k with
   |k|∞ ≤ b^(m/3) (real inequality), |F̂(k)| ≤ C·|k|∞·b^(1−m), C absolute (the record allows dependence on c, γ;
   none is needed), asserted for every b, m in the range of §1. Derivation (mine): on a parent Q with corner c,
   ∫_Q f(z)e(−k·z)dz = ∫_Q f(z)(e(−k·z) − e(−k·c))dz since ∫_Q f = 0; |e(θ) − 1| ≤ 2π|θ| and
   |k·(z − c)| ≤ (|k₁| + |k₂|)b^(1−m) ≤ 2|k|∞b^(1−m); ∫|f| ≤ 2: |f̂(k)| ≤ 8π|k|∞b^(1−m). The restriction
   |k|∞ ≤ b^(m/3) is not used by this bound; it holds for every k.
2. "Smoothing does not increase any coefficient": |F̂(k)| ≤ |f̂(k)| (multiplier in [0, 1]).
3. "The total contribution of these modes is O(b^(2−2m/3))": Σ_{|k|∞≤b^(m/3)} |F̂(k)|²W(k)
   ≤ #modes·max ≤ (2b^(m/3) + 1)²·(8π b^(m/3) b^(1−m))² ≈ 256π²·b^(2−2m/3). The count is the worst coefficient
   times the number of modes. A Bessel-type argument (Σ_{|k|≤T}|f̂(k)|² ≪ (T/P)²·‖f‖₂²) would give
   ≪ b^(2m/3)·b^(2−2m) = b^(2−4m/3): the record loses exactly the factor #modes ≈ b^(2m/3) by not using
   orthogonality. What the argument needs afterwards: this term ≪ b^(−γi) so that its square root fits in (5);
   with m ≥ 100γi − 1 either exponent suffices by a wide margin.

## What a statement about the FINITE construction (C4.85 smoother, coefficients of 302) must contain

- The coefficient is that of the Lean F = `smooth q D f` = `poly D (coeff q D f)`, coeff = multiplier·sampled
  (sampled = discrete Fourier coefficient of the q² node values, NOT f̂).
- The cancellation must be on the SAMPLES: for each parent, the sum of f over the nodes in it is zero. This
  needs q to be a multiple of P (otherwise parents hold unequal node counts). For the record's f this is a
  consequence of the integral mean zero only when the mesh is a multiple of b^m (each child sampled equally):
  that derivation is not part of 304 and must not be read into it (306).
- Individual bound: |coeff(k)| ≤ C|k|∞/P for |f| ≤ 2, every k, explicit C (expect 8π), on the mesh.
- Total: for weights w_k ∈ [0, 1] (or any w_k ≤ 1), Σ_{k ∈ box, |k|∞ ≤ b^(m/3)} |coeff(k)|² w_k ≤ C'·b^(2−2m/3)
  or better, C' explicit and absolute, all b ≥ 2, m ≥ 1, D ≥ 1, at q = meshSize b m D = (2D+1)b^m.
- No relation between T and P may be smuggled in: for small m, b^(m/3) ≥ b^(m−1)/2 (e.g. m = 1: P = 1), the
  parent-grid Bessel inequality fails by aliasing and another route (the full energy bound) is needed.

## Where a formal statement could fall short

- Cancellation assumed (hypothesis `Centered`) instead of derived: fine for 304, but the record's sentence
  "f has mean zero on each parent" is an integral statement; the bridge is elsewhere.
- Bessel on the parent grid needs P > 2T; a hidden separation hypothesis, or a case split done wrongly at 2T = P.
- The real cutoff |k|∞ ≤ b^(m/3) against an integer radius ⌊b^(m/3)⌋ (float/rpow floor; perfect cubes).
- Weights: (6)'s W(k) are in [0, 1]; a statement with only w ≤ 1 is still true (negative w lowers the left
  side) but says nothing about (6) itself, which is not in Lean; the identification is on paper.
- Natural-number subtraction m − 1 at m = 0 (excluded by m > 0?), division by zero at P = 0, D = 0.
- Constant: 4π for one parent-offset difference (|k₁|+|k₂| ≤ 2|k|∞ and each coordinate offset < 1/P), then
  8π with |f| ≤ 2 through mean square ≤ 4; total (8π T/P)² = 64π²b^(2−4m/3) at T = b^(m/3), P = b^(m−1).
- Small tests: P = 1 (Centered on the whole torus: sum zero), L = 1 (f = 0 on nodes), 2T = P aliasing,
  k = 0 (coeff 0), axes and corners of the box, complex data.
