# FIRST (referee A, pull request 332), written from the record alone, before the contributed proofs

## What display (6) of C4.37 §3 says

Notation of §1 and §3: I = [1/2, 3/4), |I| = 1/4, P(t) = (t², t³), P'(t) = (2t, 3t²), β = R_*/N > 0,
H = ⌊b^(−γi)/β⌋ (≥ 1 at the record's parameters, ≫ b^(4γi)), e(x) = exp(2πix). F is the convolution of f with
F_D ⊗ F_D, so F is a trigonometric polynomial of coordinate degree at most D (so a polynomial test; the record says
|A|² is a polynomial test of degree ≤ 2D), F = Σ_(|k|∞ ≤ D) F̂(k) e(k·z). A(t, z) = H^(−1) Σ_(h<H) F(z + hβP'(t)).

(6): (1/|I|) ∫_I ∫_(T²) |A(t, z)|² dz dt = Σ_k |F̂(k)|² · (1/|I|) ∫_I |H^(−1) Σ_(h<H) e(hβ k·P'(t))|² dt.

This is an exact identity (no implied constant, no parameter condition): for each t, A(t, ·) = Σ_k F̂(k) p_k(t) e(k·z)
with p_k(t) = H^(−1)Σ_h e(hβ k·P'(t)), and Parseval on the torus (area one) gives the inner integral
Σ_k |F̂(k)|²|p_k(t)|²; then integrate a finite sum over I. It holds for every real β, every H ≥ 1, every finite
coefficient family; k·P'(t) = 2k₁t + 3k₂t². The factor 1/|I| = 4 on both sides. Only finiteness and continuity of
t ↦ |p_k(t)|² are needed (no Fubini on the left as the inner integral is computed pointwise).

## What the rest of §3 does with it

Low modes |k|∞ ≤ b^(m/3): coefficients O(|k|∞ b^(1−m)), total O(b^(2−2m/3)) (times the unit bound on each
normalised time response, which is ≤ 1 as |p_k| ≤ 1). High modes: each normalised response O(b^(−γi)); times
Σ|F̂|² ≤ 4. Then square root for (5). A Lean replacement of "the independent integral is small" must contain:
(a) the identity for the finite construction's F (polynomial with the coefficients of C4.86/C4.88), with the same
A, p_k, normalisation 4 and area one; (b) a split at the same radius ⌊b^(m/3)⌋ with the low and high boxes
complementary (no mode lost or doubled, k = 0 on the low side); (c) the high bound for every K above the radius
(no upper cutoff needed since the box is finite; but K ≤ D must not be assumed silently); (d) the unit bound
on the low side; (e) the passage from the sample mean E_j|A(t_j, Z_j)|² to the integral (freezing, (4),
unfreezing, Pr(J) → w/|I|): here that is 328's `time_mean` taken as given.

## What must be shown for the claims as the assignment states them

`six`: for every D, every a : ℤ² → ℂ, real β (both signs), H ≥ 1: 4∫_I ∫_[0,1)² |A|² = Σ_(box) |a_k|² 4∫_I |p_k|²,
with the inner integral of the REAL function |A|² (or its complex cast, equivalent if stated as such), integrability
of z ↦ |A(t,z)|² for each t and of t ↦ ∫|A(t,·)|² on I proved, not assumed. H = 0: A = 0 (division by zero), p = 0:
both sides 0, fine. `weighted_energy`: if Σ|a_k|² ≤ 1 and Σ_(low) |a_k|² (4∫|p_k|²) ≤ 16π²G^(−10) or
Σ_(low)|a_k|² ≤ 16π²G^(−10) (which of the two matters: with the unit bound they compose), and high responses ≤ 3G^(−4)
(from 330's `high`, which needs K > b^(m/3) and the record's H, β): ℰ ≤ 16π²G^(−10) + 3G^(−4)·Σ_high|a_k|² ≤ that sum.
`measured`: 328 `time_mean` with S = ℰ. `test`: Cauchy–Schwarz |E U A|² ≤ E|A|² ≤ ℰ + (512π+1)G^(−3).

## Where I expect it to be weakest

(1) Whether `six`'s H, β are the record's H, β at the point where `high` is applied (β = b^(i−m)/N > 0 and
H = ⌊b^(−γi)/β⌋; `high` of 330 needs β > 0). (2) The low-sum hypothesis: stated with or without the response
factor, and `Small` of C4.88 is on the coefficients at radius ⌊b^(m/3)⌋ — same box as 330's K > b^(m/3)?
(3) The end bound is a bound on |E_j U A|², (i.e. before the square root); compare with C4.92's bound on the same
object. (4) Whether the "translated test" of `test` is the same object (same window, same shift sample, same U)
as C4.92's `translated_test`. (5) The dependence on merged 326/328/330 sources that differ from the commits the
notes built against.
