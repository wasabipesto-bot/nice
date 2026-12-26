# PR 178 (twisted-slopes), referee B: the statement before the proof

Written 2026-12-26 from 13:23 UTC, before reading §§2–4 of the contribution. Read so far: §1 (statement, digit
consequence, scope), §5 (its range statement and its short proof) and §6 (reproduction), and our definitions
(`EX/CONDITIONAL.md` §0, `PUBLIC/OPEN.md` P13, `EXPERIMENTS.md` EX.1, EX.5, EX.6, `EX/Q-CUBES.md` §1).
Slip of order: §5 holds its own proof in the same 30 lines as its ranges, so I read that proof before writing
this file.

## 1. The statement in my words

Data: b admissible (b mod 5 ≠ 1, b mod 4 ≠ 3; prime power NOT required), L = ⌊(b+3)/5⌋ (= ⌈b/5⌉ on admissible b,
the two differ only at b ≡ 1 mod 5), N = b^L, I_b = {n : len_b(n²) + len_b(n³) = b}, A_b = {n ∈ I_b : n²(n+1) ≡
b(b−1)/2 mod b−1}. 𝓘 = A_b or one class r mod b−1 intersected with I_b.

For every τ ∈ (0,1) there are η = η(τ) > 0 and b₀ = b₀(τ) such that for every admissible b ≥ b₀, every 𝓘, every
integer sequence (c_j)_(8k≤j<L) with gcd(c_j, b) = 1 for at least τL indices j ∈ [.01L, .99L] (the others arbitrary
integers, non-units and 0 allowed), every real polynomial P of degree ≤ 3 (no restriction on its coefficients), and
every B : ℤ³ → ℂ with |B| ≤ 1:

  |E_(n∈𝓘) B(n mod T, ⌊n²/(N T²)⌋, ⌊n³/(N² T²)⌋)·e(P(n) + b⁻¹Σ_(8k≤j<L) c_j d_(L+j)(n³)²)| ≤ N^(−η),

with λ = min(1/1000, τ/100), k = ⌊λL⌋, T = b^k. Nothing in b₀ or η may depend on P, B, c, the class or b.

What W sees: n mod b^k (equivalently the lowest k digits of n, n², n³), the digits of n² at positions ≥ L + 2k and
of n³ at positions ≥ 2L + 2k (the text: "highest L − 2k positions"). Given W, n is confined to an arithmetic
progression of difference b^k inside a window of length about b^(L+2k)/(2n) ≤ b^(2k+1)/2, i.e. about b^(k+δ)/2 terms
when n ≈ b^(L−δ), δ ∈ (0, 1]. So (1) is equivalent to: the conditional L¹ norm of the twisted phase given that
information is ≤ N^(−η), and it contains a short-progression statement (progressions of about b^(k+δ) terms).

Digit consequence: add factors f_i(digit) with |f_i| ≤ 1 at any u ≤ ηL/2 positions of n² and n³; bound N^(−η/3).

## 2. Trivial bound, square root, budget

- Trivial: 1. Square-root cancellation over 𝓘: |𝓘|^(−1/2) ≈ (b^(L−1)/(2b))^(−1/2) ≈ N^(−1/2+O(1/L)). Over one
  W-cell (≈ b^(k+δ)/2 terms) square root is ≈ N^(−λ/2) ≥ N^(−1/2000): so necessarily η ≤ about λ/2 (or the claim
  would beat square root inside the cells; the conditional L¹ norm over cells of M terms is ≳ M^(−1/2) for a random
  phase). Not a contradiction: η is unspecified.
- Model value: with the twist matched to one Fourier frequency of the digit product, the average is about
  ∏_(j∈S) |φ̂_j| ≈ b^(−|S|/2) ≥ N^(−1/2) (quadratic Gauss sums have |mean| = b^(−1/2), for b ≡ 2 mod 4 exactly 0 at
  integer frequency but not at real ones). So any η ≤ τ/2·(1 − o(1)) is consistent with the obvious resonances.
- Fourier ℓ¹ mass of free factors (EX.5): a bounded single-digit function has shifted weight W(f) = Σ_j sup_t
  |f̂((j+t)/b)| ≤ about √b·log b (Cauchy–Schwarz plus the log from the sup over t), up to b trivially; a quadratic
  phase has exactly √b. The product over the full digit range of u = n² or n³ factorises exactly (u = Σ d_j b^j, no
  carries mod b^(2L) / b^(3L)), so the ℓ¹ mass of a product with u free factors and all other positions 1 is at most
  ∏ W(f_i)·(C log b)^(5L) ≤ b^u·N^(o(1)), and each frequency adds a real cubic + quadratic to P. With a fraction δ of
  the positions (u = δL free factors) the cost is up to b^(δL/2) (√b each, attainable) or b^(δL) (the text's
  bound b each), to be paid by N^(−η): δ < 2η needed with √b, δ < η with the text's b. The text takes u ≤ ηL/2, which
  is inside the budget; the "fixed positive fraction" is η/2 of L, unknown and tiny. This step needs nothing of the
  proof of (1) except its uniformity in P (all real coefficients, unbounded heights).
- (C log 2b)^(5L) = N^(5 log(C log 2b)/log b) = N^(o(1)): fine for b ≥ b₀(η).

## 3. What would refute it, or a likely lemma

1. A twist P (degree ≤ 3) or a choice of non-unit c_j making the average ≫ b^(−|S|/2)-scale trends fail to
   decrease with L at fixed shape; in particular the matched twists P(n) = h n³/b^(L+j+1) (the Fourier frequencies
   of single cube digits), rational coefficients a/q with q | b, b ± 1, b − 1 (the sieve modulus), small q, and
   near-rational ones.
2. A cell of W in which the phase is constant or a polynomial: would need the middle cube digits to be determined
   by (n mod b^k, top digits). On a cell, n = n₀ + b^k m (m < M ≈ b^(k+δ)/2) and n³ mod b^(2L) = y₀ + 3n₀²b^k m +
   3n₀b^(2k)m² + b^(3k)m³; at middle positions ≥ L + 8k the quadratic term moves less than b^(4k+δ−8k) of a unit:
   **on a cell the middle cube digits are the digits of the real linear sequence t₀ + θm, θ = 3n₀²b^k/b^(2L) mod 1.**
   So the cell sums are digit-phase sums along Bohr sequences; a cell resonates when θ·b^i is near a rational with
   denominator ≲ M at many levels i. The likely lemmas: the count of such n₀ (discrete spacing of θ in n₀:
   consecutive cells change θ by about 6n₀b^(3k)/b^(2L)), and the twist's linear coefficient P′(n₀)b^k matching hθ.
   P(n) = h n³/b^(2L) matches it at every cell — the proof must then use the smallness of the digit-product's Fourier
   coefficient, not cell-wise cancellation.
3. At every computable base k = 0 (L < 1000), so T = 1 and W = B(⌊n²/N⌋, ⌊n³/N²⌋), which determines n to within
   b^L/(2n) ≤ b/2 integers and exactly at the top of I_b: (1) with k = 0 is false at small b (take B = conjugate phase).
   Not a counterexample (k ≥ 1 for b ≥ about 5000), but it means **the W part of (1) cannot be tested on data at
   all**; only the B ≡ 1 case, twists and free factors can.
4. For lemmas with a finite form: the curvature identity of §6 (a polynomial identity: test by exact rationals);
   the reduction of the linear coefficient mod 1 with a small common denominator on a short interval of integers
   (test: for real α and integers n in a short interval, the claimed representation); exclusion of integers from size
   inequalities (an interval (x, x + small) containing no integer; test at the ends of both ranges).

## 4. Where a proof of this shape is weakest (expected before reading)

- The large-twist case: a cubic coefficient α₃ with ‖α₃ q‖ tiny lets P vary by ≫ 1 across one cell; after one
  van der Corput difference the twist still has a quadratic part. The claim "uniform in all real P" needs the
  near-rational case with denominators up to a power of b.
- The passage from the actual discrete slopes θ(n₀) (a quadratic in n₀ modulo 1, spacing ≈ 6n₀b^(3k)/b^(2L)) to a
  continuous count: if the slope moves by less than 1/M between cells the continuous count is fine; it moves by
  about b^(3k−L) ≪ 1/M, so consecutive cells have nearly equal slopes and exceptional sets come in runs.
- Every loss b^(o(L)) against an unnamed η: must be o(1) in the exponent uniformly in P.
- Dependence on 176: the cell sums are exactly 176's object (local slopes) with an extra polynomial; whatever 176
  proves only for the pure phase or only for unit c_j, 178 cannot use with arbitrary P without re-proof.
