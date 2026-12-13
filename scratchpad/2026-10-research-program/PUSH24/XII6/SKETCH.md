# XII-6 sketch: a compiled exact bridge for conjecture 12 (2026-12-13 ~14:15 UTC)

## What the bridge must establish for [B_lo, B_hi]

Per base b (b ≢ 1 mod 5; m = b − 1, L = ⌈b/5⌉), with J, K exactly as in `DAN12/C12` (J capped at L − 1, K(m) = 2):

**(B)** "the set 𝒫_b of pairs a ≠ c, a ≥ 1, with K(a) + J(c) ≥ L is the explicit list printed, and for every pair
in it every word [a]^u [c]^v with u + v = L, 1 ≤ u ≤ K(a), 1 ≤ v ≤ J(c) is not nice."
This is the stronger and cheaper form: it needs J and K exactly only on the few digits that can be in a pair,
and the conclusion "no nice two-run root in base b" follows from the C12 reduction (proved).

## Per-digit quantities: thresholds, not ends

A pair has max(K(a), J(c)) ≥ h := ⌈L/2⌉ (if both ≤ h − 1, the sum is ≤ 2h − 2 ≤ L − 1).

- **Pass 1.** For every digit decide "J(x) ≥ h?" and "K(x) ≥ h?" by the probe sieve; every survivor gets its exact
  end (definitional carry / long division in `__int128`). Result: S_J = {c : J(c) ≥ h} with exact J, likewise S_K.
- **Pass 2 (only if S_J or S_K is non-empty).** M_J = max J on S_J. The partners a of c ∈ S_J need
  K(a) ≥ L − J(c) ≥ L − M_J, so sieve the high end again at cut L − M_J (< h) and take exact K on the survivors;
  symmetrically the low end at L − M_K. Then 𝒫_b = {(a, c) : a ≠ c, K(a) + J(c) ≥ L} over the exact lists is
  complete: a pair with J(c) ≥ h has K(a) ≥ L − M_J, a pair with K(a) ≥ h has J(c) ≥ L − M_K.
- A fixed lower cut (e.g. m/16) in one pass is the alternative; it is complete only if max end + cut ≤ L, which the
  program must test and fall back from. Two-pass at h is cheaper (≈ m/h ≈ 10 probes per digit-end) since most
  bases have no survivor at all. The cut is a parameter; both are measured.
- **Words.** For each pair and each admissible u: digit-sum congruence n²(n+1) ≡ b(b−1)/2 (mod m) with
  n ≡ ua + vc (C12's filter), then an exact full-digit check of n², n³ (below).

## Why the sieve is exact, not heuristic

It discards a digit only on an exhibited collision of two digit values at two positions inside the window
(square–cube, or square–square by periodicity of the square progression). A collision among the first E₀ low
digits proves J < E₀; among the forced high digits for u = E₀ it proves K < E₀. So a discard is a proof; a survivor
is only "undecided" and goes to the exact end. The digits are evaluated by closed forms (re-derived here, below);
the closed forms are the one place a bug could make a discard false, so they are tested against the definitional
recurrences on every digit of many bases, and every discard is tested against the exact end on every digit of
every base 101…≥3,000 and on samples at large b.

## Digit formulas (my derivation)

b ≡ 1 (mod m), so b^{−k} ≡ 1 − km + C(k+1, 2)m² (mod m³) and b^{k} ≡ 1 + km + C(k, 2)m² (mod m³).
For a rational −θ, θ ∈ (0, 1) with denominator D coprime to b, the b-adic digits are y_k = ⌊b θ_{k+1}⌋ with
θ_k = {b^{−k} θ} (mod-D inverse).
- **Low cube** (−x³/m³): digit k = ⌊b{X(1 − (k+1)m + C(k+2,2)m²)/m³}⌋, X = x³.
- **Low square** (x²/m² = 1 − θ, θ = (m² − x²)/m², x < m): y′_k = ⌊b{x²((k+1)m − 1)/m²}⌋; the digits of x²/m² are
  those of y′ plus one with carry: positions < k₀ are 0, k₀ = first k with y′_k < m gets y′ + 1, positions > k₀ are
  y′_k. Writing the numerator as m·A + β: β = (−x²) mod m fixed, A_k = (α₀ + (k+1)s) mod m with s = x² mod m, and
  the digit is A + [A·m + β·b ≥ m²]: an arithmetic progression mod m, invertible in O(1) (two candidate A per
  value, one modular inverse of s per digit).
- **High square** ((x/m)², digit j ≥ 1): numerator x²(1 + (j−1)m) mod m² = m·A_j + s, A_j = (q + (j−1)s) mod m
  (x² = qm + s), digit A + [A·m + s·b ≥ m²].
- **High cube** ((x/m)³, digit j ≥ 1): ⌊b{X(1 + (j−1)m + C(j−1,2)m²)/m³}⌋.
Cube phases are walked by second differences (pairs (α, β) with R = α m² + β, all in 64 bits up to m ≈ 3·10⁹);
the digit is α + [m²α + bβ ≥ m³] (one 128-bit product, no division).

## Exact word check

m·n = a b^L − (a − c) b^v − c, so n² = P²/m² and n³ = P³/m³ with P a sparse polynomial in b (6 and 10 terms);
1/m² = Σ (j+1) b^j and −1/m³ = Σ C(j+2,2) b^j b-adically, so every digit of n², n³ comes from one signed
`__int128` carry recurrence; the remaining carry must vanish at the top (self-check). Validated against Python big
integers.

## Plan

C file `bridge.c`, modes: `run LO HI [cut]`, `enum LO HI` (E lines at ⌈3m/40⌉ for the XII5 comparison), `brute b`
(exact ends of every digit, pairs), `sievetest LO HI E0frac` (every discard vs exact end), `word b a c u v`.
Validate 101…20,000 against `enum_101_30001.out`, halfblock CAND lines and brute force; time at 10⁵…8·10⁶.
