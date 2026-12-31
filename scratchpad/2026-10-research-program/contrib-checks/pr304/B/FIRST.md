# Pull request 304, referee B: FIRST.md (written 2026-12-31, before reading the contributed argument)

Sources read before this file: the recorded text (TRANSFER.md §§1 to 4, the C4.37 entry with its pointers, the
entries C4.81, C4.84, C4.85), and the statements and definitions of 302 and 304 as the assignment quotes them.
Nothing of the contributed notes, Lean proofs or `check.py` has been read.

## 1. What the fifth paragraph of §3 states

Objects: φ bounded by one, constant on the half-open squares of side b^(−m); Πφ its area average on each parent
square of side b^(1−m) (P = b^(m−1) parents per axis); f = φ − Πφ, |f| ≤ 2; F = f ∗ (F_D ⊗ F_D), so F̂(k) =
f̂(k)·F̂_D(k₁)F̂_D(k₂) with F̂_D(n) = (1 − |n|/D)₊ ∈ [0, 1]. The paragraph bounds the part of (6) with |k|∞ ≤ b^(m/3).

- S1 "At |k|∞ ≤ b^(m/3), the coefficient is bounded by O(|k|∞ b^(1−m))": for every integer k ≠ 0 with
  |k|∞ ≤ b^(m/3), |F̂(k)| ≤ C·|k|∞·b^(1−m), C absolute (it may not depend on b, m, i, D, φ). Asserted at every
  step T ≤ i ≤ d of the record (b large); the proof in S2 in fact gives it for every b ≥ 2, m ≥ 1 and every k.
- S2 "f has mean zero on each parent and one can subtract the character at one corner": f̂(k) =
  Σ_parents ∫_parent f(z)(e(−k·z) − e(−k·z_u)) dz, z_u the lower-left corner. |e(−k·z) − e(−k·z_u)| ≤
  2π|k·(z − z_u)| ≤ 2π|k|₁·b^(1−m) ≤ 4π|k|∞·b^(1−m), and ∫|f| ≤ 2: C = 8π (my reading of the implied constant).
  The record's mean zero is an INTEGRAL mean over each parent.
- S3 "Smoothing does not increase any coefficient": |F̂(k)| ≤ |f̂(k)| because 0 ≤ F̂_D ≤ 1.
- S4 "The total contribution of these modes is O(b^(2−2m/3))": Σ_{|k|∞ ≤ b^(m/3)} |F̂(k)|²·W(k) with W(k) the
  t-average in (6), W ∈ [0, 1]; the record counts modes: (2b^(m/3) + 1)² ≤ 9b^(2m/3) modes times (8π b^(m/3)
  b^(1−m))², i.e. ≤ 576π²·b^(2−2m/3) (absolute constant). The record uses it only as a negligible term
  (b^(2−2m/3) ≤ b^(2−66γi) given m ≥ 100γi − 1).

What a Lean statement about the FINITE construction of C4.85 must contain to do the same work: (i) the coefficients
are those of the finite F, i.e. (by 302 `as_poly`) c(k) = multiplier(k)·s(k), s the SAMPLED coefficients on the q²
nodes; (ii) a cancellation hypothesis that the finite object can see, i.e. on the samples, so it must be the vanishing
of each parent's sample sum, which needs q to be a multiple of P (q = (2D + 1)b^m = P·(2D + 1)b); (iii) the bound for
every k in the box |k|∞ ≤ b^(m/3), compared as a real inequality with the integer box of radius ⌊b^(m/3)⌋; (iv) a sum
weighted by any W(k) ∈ [0, 1] (or W ≤ 1); (v) a constant and exponent at least as good as b^(2−2m/3). That the record's
f satisfies the sample hypothesis is NOT this pull request's subject (306).

## 2. My own derivation (from the definitions: q = PL, nodes j/q, s(k) = q^(−2)Σ_j f(j/q)e(−k·j/q),
## c(k) = s(k)(1 − |k₁|/D)₊(1 − |k₂|/D)₊, hypothesis: each parent's L² samples sum to zero)

Write a node as v = L·u + j, u ∈ {0..P−1}², j ∈ {0..L−1}² (division with remainder; bijective), so v/q = u/P + j/q.
With g_j(u) = f((Lu + j)/q) and ĝ_j(k) = P^(−2)Σ_u g_j(u)e(−k·u/P):

  s(k) = L^(−2) Σ_j e(−k·j/q)·ĝ_j(k) = L^(−2) Σ_j (e(−k·j/q) − 1)·ĝ_j(k)   (the "−1" costs nothing because
  Σ_j ĝ_j(k) = P^(−2)Σ_u e(−k·u/P)·Σ_j g_j(u) = 0 by the hypothesis).

Phase: 0 ≤ j_i ≤ L − 1, so j_i/q < 1/P and |k·j/q| ≤ |k|₁(L − 1)/(PL) < 2|k|∞/P; |e(θ) − 1| = 2|sin πθ| ≤ 2π|θ|,
hence |e(−k·j/q) − 1| ≤ 4π|k|∞/P (constant 4π, strict for k ≠ 0).

- Individual: |s(k)| ≤ (4π|k|∞/P)·L^(−2)Σ_j|ĝ_j(k)| ≤ (4π|k|∞/P)·sqrt(input) (Cauchy–Schwarz twice), input =
  mean of |f|² over the q² nodes. With |f| ≤ 2: |c(k)| ≤ |s(k)| ≤ 8π|k|∞/P. Same 8π as my reading of S2.
- Sum over the box |k|∞ ≤ T: |s(k)|² ≤ L^(−2)Σ_j|e(−k·j/q) − 1|²|ĝ_j(k)|² ≤ (4πT/P)²·L^(−2)Σ_j|ĝ_j(k)|²; sum over k and
  use Bessel on the P-grid for each j: if 2T < P the box injects into (ℤ/P)², so Σ_{|k|∞≤T}|ĝ_j(k)|² ≤ mean_u|g_j|²
  (finite Parseval, equality over all P² residues). Hence low ≤ (4πT/P)²·input, NO count of modes. If 2T ≥ P,
  (4πT/P)² ≥ 4π² > 1 and the full energy bound of 302 (Σ_{box}|c|² ≤ input, 0 < D ≤ q) suffices; for T ≥ D the extra
  terms vanish. So low ≤ (4πT/P)²·input for every natural T. Exponent of T/P: 2. Constant expected: 16π².
- Expected sharp constants (my prediction, to be measured): for fixed k the extremal centred data put
  ĝ_j(k) ∝ conj(e(−k·j/q) − mean_j), giving |s(k)|² ≤ Var_j(e(k·j/q))·input; the low sum is a sum over k of
  independent quadratic forms (the ĝ_j(k), k in the box, are free when 2T < P), so sup low/input = max_k Var_j.
  At the corner k = (T, T), L → ∞, T/P → 0: Var ≈ (2π)²·2·(T/P)²/12, i.e. ratio low/((T/P)²·input) → 2π²/3 ≈ 6.58
  against 16π² ≈ 157.9 (room ≈ 24). For 2T ≥ P the ratio is ≤ (P/T)² ≤ 4. Individual with |f| ≤ 2: about 2π
  (complex data) against 8π. Subtracting at the parent's centre instead of the corner halves the phase: 4π → 2π
  in the crude bound (room 2 in the constant, 4 in the square).
- Digit scale: P = b^(m−1), L = (2D + 1)b, q = (2D + 1)b^m, T = ⌊b^(m/3)⌋, input ≤ 4:
  low ≤ 16π²·4·T²/P² ≤ 64π²·b^(2m/3)·b^(2−2m) = 64π²·b^(2−4m/3). The record's b^(2−2m/3) is weaker by exactly the
  mode count b^(2m/3): the record multiplies a uniform individual bound by the number of modes, Bessel does not.
  I expect 2 − 4m/3 to be RIGHT. Weights W ≤ 1: Σ|c|²W ≤ Σ|c|²·max(W, 0) ≤ low; negative W only lowers the left side.
- Content: 64π²b^(2−4m/3) < 4 iff b^(4m/3 − 2) > 16π²; b = 2: m ≥ 7; b = 10: m ≥ 4 (to be computed exactly).

## 3. Hypotheses without which each must fail

- Cancellation only globally: f = e(x₁) on q nodes has s(1, 0) = 1, c(1, 0) = 1 − 1/D; for P large this exceeds
  8π/P (the assignment's case P = 96, L = 2, D = 192: 191/192 against 8π/96 ≈ 0.26 and 4π/96).
- Mesh not a multiple of P: parents then hold different numbers of nodes at different offsets; the decomposition
  v = Lu + j breaks, and "sample sum zero on each cell of side 1/P" does not cancel the character at the corner.
  Expect a counterexample to the individual bound.
- 2T ≥ P: Bessel fails (P = 2, T = 1, g = (−1)^(u₁): Σ = 2 against 1); low_energy should survive by the case split.
- L = 1: the hypothesis forces f = 0 at every node: all statements trivial.
- Small with bound 3 or above: individual scales linearly; 8π must be replaced by 12π.

## 4. Degenerate cases to test

k = 0 (c = 0 exactly); P = 1 (one parent: global mean zero; bound (4πT)²·input, trivially above energy for T ≥ 1);
L = 1; T = 0 (low = |c(0)|² = 0); T above D (the multiplier kills |k_i| ≥ D); corners and axes of the box
(|k|₁ = 2|k|∞ at the corners is where 4π is used); complex data; D = q and D = 1; b^m a perfect cube (radius exact)
and not.

## 5. Where a formal statement may fall short of the record

(a) Cancellation on samples is a hypothesis, the record's is an integral mean (bridge = 306). (b) The coefficient is
of the finite F (multiplier·sampled), not f̂; "smoothing does not increase" becomes |c| ≤ |s| (`contracts` of 302).
(c) Lean's real power b^(m/3) and natural floor: rounding at perfect cubes. (d) The weights of (6) are averages in
[0, 1]; a Lean statement with W ≤ 1 only is wider. (e) Lean division by zero: P = 0 or D = 0 must be excluded or
harmless. (f) Nothing here identifies the F̂(k) of (6) with the Lean coefficients unless 302 `as_poly` and an
identity (6) for the finite F are available: (6) is not in this pull request.
