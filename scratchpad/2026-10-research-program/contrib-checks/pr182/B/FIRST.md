# PR 182, referee B: first note, from §1 of NOTES.md only (written before reading §§2–6)

Written 2026-12-26 from 19:25 UTC (date -u read at 19:25:38).

## The statement, every quantifier

For all constants 0 < δ < 1, f ≥ 0, κ ≥ 0, τ > 0, σ with κ + f < σ ≤ δ, there exist η > 0 and b₀ such that for every
admissible b ≥ b₀, every class 𝓘 of I_b modulo b − 1 (and A_b), every J ⊆ [a, L) (a = ⌈δL⌉) with |J| = g ≤ fL, every
integer vector (c_j)_{a≤j<L} with #{j ∉ J : gcd(c_j, b) = 1} ≥ τL, every B : (E, C) → ℂ with |B| ≤ 1, every real cubic P:
|E_{n∈𝓘} B(E(n), C(n)) e(P(n) + b⁻¹ Σ_{a≤j<L} c_j d_{L+j}(n³)²)| ≤ N^(−η).
η depends on (δ, f, κ, σ, τ) only; it precedes J, c, B, P, the class. The free part C is cube digits at positions L + j,
j ∈ J (a lookup table on the whole word is allowed, not a product of single-digit factors).

## Smallest parameters

- f = 0 (g = 0), κ = 0, σ = δ: a band version of EX.18 (units only in [δL, L)), weighted by an arbitrary bounded function
  of the top (1 − δ)L digits of n, the digits ≥ (1 + δ)L of n², ≥ (2 + δ)L of n³, and twisted by e(P). With B ≡ 1, P = 0
  it is EX.18 restricted to S ⊆ [δL, L): consistent, nothing new.
- f = 0, κ > 0: compare EX.19's first part (data n mod b^⌊λL⌋, n² above (1 + 2λ)L, n³ above (2 + 2λ)L, band from 8λL).
  Here the band starts at δ ≥ σ = the cube gap (EX.19: start ≥ 4 × gap) and top digits of n are also given. Stronger in
  shape, not contradicted by anything recorded.
- f > 0: the novelty. EX.19 gives at most ηL/2 single-digit factors (η unknown); here fL digits with f fixed before η,
  and any function of the joint word. Taking B = 1[C = w]·B′ shows: conditional on any prescribed word w at J,
  the phase average is ≤ N^(−η)/P(C = w)… only meaningful when η > f; the theorem does not claim that and does not need it.
- At every computable base (b ≤ 40, L ≤ 8) ⌊κL⌋, g, τL are 0, 1 or 2: the theorem says nothing checkable there.

## What would refute it

A sequence b → ∞ (admissible) with choices J, c, B, P, class making the average ≥ N^(−o(1)). Necessary conditions it
respects: (i) fibres of (E, C): n in a class, given E, ranges over ~N^(σ−κ)/b values; C has ≤ b^g ≤ N^f values; κ + f < σ
leaves N^(σ−κ−f) per fibre, so (E, C) cannot determine n. (ii) Units outside J are required (a unit at J could be
cancelled by B). (iii) Non-units would allow c_j ≡ 0 (trivial phase). Plausible adversaries: B correlated with a linear
digit phase that P supplies (e(n³/b^(L+j+1)) ≈ e(d_{L+j}/b)), so the per-digit mean that matters is the complete sum
|Σ_d e((c d² + k d)/b)|/b ≤ √(2/b) (b ≡ 0 mod 4 attains √(2/b)); τL of these still give a power of N. (R) of EX.6 (linear
phases /(b − 1) over ALL digits) is not of this form. Recorded statements: EX.6 C1–C3 are sufficient conditions, not
limits; EX.11 is about Weyl sums. Nothing recorded contradicts (1).

## Worked examples against the constraints

δ = .25, κ = 0, σ = .25, f = .20 < σ ✓; band .75L, outside J ≥ .55L ≥ .54L, τ = .53 ✓. δ = .01, f = .009 < σ = .01 ✓.
"exp(−Kb) for every K": N^(−η) = exp(−η b ln b/5) ✓.

## Where I expect a proof of this shape to be weakest

1. Paying b^g by Cauchy–Schwarz then repaying (2/b)^g by the matching condition: the repayment needs the digits of the
   DIFFERENCE at J to be equidistributed jointly with everything else; is that proved, or assumed (circular)?
2. The match condition: d_i(x + Δ) = d_i(x) forces d_i(Δ) ∈ {0, b − 1} only for the digit of Δ with the carry; must
   hold uniformly in x — a finite claim, testable.
3. The frequency used after the shifts must not depend on the shift (the contributor's own point (d)).
4. Losses N^(o(1)) in b and in divisor counts: uniform in J, c, B, P, class? A loss depending on J (positions) or on
   b-varying data would break η's independence.
5. Even b: the zero-frequency probability (2/b)^(τL) and complete Gauss sums vanishing/large at b ≡ 2, 0 mod 4.
