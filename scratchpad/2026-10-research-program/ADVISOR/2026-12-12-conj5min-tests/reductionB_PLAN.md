# Reduction B: plan, written before any run (2026-12-12 06:22 UTC)

## What is computed

The advisor's construction (answers 1 and 2): n = R + C + H·B^(m+1), B = b^V, R = (B − 1)(1 + B^m)/d,
C = Σ_i C_i B^i + Σ_{j=1}^{q} b^(x_j) Σ_i D_ij B^i, all offsets multiples of P, q = b offsets (= p + 1),
x_j = t_j·V, t_q = z fixed. For prime p = b − 1: d = p, P = p², no lifts. For composite p: d = p (odd) or 2p
(even), P = d³, C_i ↦ C_i + pL_i with lifts L_i.

**The limiting count map** F_m(t) := lim_{V→∞} N(n)/V (N = digit counts of n² and n³ together), for t in the
chamber of the nominal offsets (52) of answer 2 (the region where the order of all sums of ≤ 3 offsets is that of
t⁰). It is computed exactly from the definitions by the cut formula: between consecutive sites (exponents
aV + Σ n_j x_j of the expanded powers), the digit at position c is ⌊b·frac(Σ_{sites above} coef·b^(e−c−1))⌋ when
that fraction is non-zero, and 0 or p by the sign of the lower part when it is zero; with all exponents ≡ 0 mod P
and b^P ≡ 1 mod d³, the fraction at the gap's bottom is frac(Σ_{sites above} coef), and over the gap the digits run
through the orbit of that fraction under ×b. So F_m is Σ_gaps (length/V)·(orbit frequency). Gap lengths are affine
in t; F_m is affine on the chamber; its Jacobian is exact (rational). The engine is first **validated** against
real roots in base 8 (exact big integers): its predicted ∂N/∂x_j·P must equal the measured first differences.

State strings: answer 2 (54)–(58) at b = 32 (A_*, A_j = A′ + (e_{j−1} − w)/10, largest-remainder counts of the
60-symbol words W_a, c_i = 16·a_i mod 31, last column corrected to sum 0, D_ij = −31K₀ + d_ij,
C_i = 31K₀ + [c_i⁽⁰⁾ − Σ_j d_{i−1,j}]_31, K₀ = 10⁶). H = H_const only (plus a positive leading site just above
band m + 1 for signs), since H's high terms do not scale with V.

Bases: **b = 32** (b − 1 = 31 prime: the prime branch). **Composite branch:** b = 28 (p = 27 = 3³, odd, 3 | p) or
b = 33 (p = 32 even) with the lifted variant, if the interior condition (the analogue of (8)) holds there at all;
if it fails at these small p, that is recorded as "not claimed by the advisor there" (it said p ≥ ~1000), and the
largest p I can run is tried instead.

m = 60, 120, 240, 480 (m a multiple of 60 as (55) requires).

## Reported per (b, m)

rank of the Jacobian (31 × 31 after dropping one count coordinate, the sum being fixed); its smallest singular
value (normalised by m); the solution t* of F_m(t) = (5(m + 1)/b)·**1**; whether t* is in the chamber (same order of
all 3-sums as t⁰, t increasing, 3t_q < 1, t_q < 2t_1); the distance of t* from t⁰ against the chamber's margin; the
rounding norm (65) B_actual = ½ max_c Σ_j |Δ_{j,c}|, Δ_j = P·∂F/∂t_j·(1/V)… i.e. the count change per step P.

## Kill criteria (fixed now)

- **K-rank:** the Jacobian is rank-deficient (rank < b − 1 in the b − 1 free count coordinates) for every m tried,
  beyond the index-(b − 1) lattice (a deficiency in the lattice directions is not repairable by collisions, which
  only fix bounded errors).
- **K-chamber:** the affine solution t* leaves the chamber for every m tried and the distance does not shrink with
  m (the advisor's argument predicts ‖t* − t⁰‖ = O(1/m)).
- **K-sign:** a required quantity is negative or non-integral in a way the collisions cannot repair: a negative
  gap length at t*, a needed state marginal outside the simplex (8), or a residual not in the congruence lattice.
- **K-engine:** the engine disagrees with real roots in base 8 (then nothing above is trusted, and that is
  reported instead).

**Supports:** full rank at every m, t* inside the chamber with ‖t* − t⁰‖ decreasing roughly like 1/m (or already
inside at m = 60), the composite-branch base behaving the same where its interior condition holds.

**Inconclusive:** computation too large for 300 s runs at the larger m; or the chamber missed at small m but
the distance decreasing.

## Reduced-size side tests

1. **Two-switch interaction** (answer 2, Test C, (74)), base 8: the smallest offsets for which a two-switch
   configuration passes a separation check; N₀₀ − N₀₁ − N₁₀ + N₁₁ = 0 and each switch giving its d_c regardless of
   the other. Kill: a non-zero interaction at a configuration meeting the separation check.
2. **Global rank on one real root**, base 8 (p = 7: the interior condition (8) fails there, so only rank and the
   affine structure can be tested, not feasibility): q = 8 offsets, Fact-2 states, an actual integer root; exact
   finite-difference Jacobian Δ_j = N(x + P e_j) − N(x), rank over the 7 free coordinates, and agreement with the
   engine.
