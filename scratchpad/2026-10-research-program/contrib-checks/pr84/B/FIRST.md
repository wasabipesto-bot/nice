# PR 84 (`unit-arcs`), referee B: first notes (written before the line-by-line reading)

Honesty note: the statement and the proof are in one file (NOTES.md, 9.8 kB); it was opened in one read, so the
proof text passed before my eyes once before these notes. The plan below is fixed from the statement and from the
definitions in XII15 §0–§2, §9.3–9.4.

## Statement in my words

For all integers h ≥ 2, N with m = hN ≥ 2048(h² + 2)², for all a with 1 ≤ a < h and gcd(a, h) = 1, and for both
Z ∈ {1, −1}: if x = Z + aN satisfies gcd(x, m) = 1 (equivalently gcd(Z + aN, h) = 1, as x ≡ Z mod N), then
J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉ (b = m + 1, J, K the low/high ends of [C12]). Sharper: at each end ε there is an
integer k with |k| ≤ √(2m) + 3h² + 1, k in the cube window of Lemma B (k ≥ 2 at high, k ≤ −1 at low), whose cube
digit D(k) equals the square digit at an address ρ ∈ 𝒜 (Lemma B(b)): a forced collision, hence the end is < E.

Diagonal application: x unit, Q(x³ − Z) ≡ 0 (mod m), m | rQ²(x² − 1), D = gcd(m, rQ²); then x ≡ Z mod m/D, so
h := m/gcd(m, x − Z) divides D, and x = Z + a·m/h with gcd(a, h) = 1 (reduced); h = 1 → x ∈ {1, m − 1} (Lemma T).

## What would refute it

- One (h, N, a, Z) with m ≥ 2048(h² + 2)² and a unit x = Z + aN with J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉.
- Weaker (refutes only the "more precisely"): an end with no window collision at |k| ≤ √(2m) + 3h² + 1.
- Application: x ≡ Z mod m/D failing (x² ≡ 1, x³ ≡ Z mod m/D does give x ≡ x·x² ≡ x³ ≡ Z: looks sound), or an h
  occurring in a later use with m below 2048(h² + 2)².

## Small exact cases

- Own digit code from the definitions of [C12] (long division for (x/m)², (x/m)³; b-adic digits of x²/m²,
  −x³/m³): exact J, K, first window collision. Every h 2..40, several N, every unit of the form.
- Below the bound: exhaustive for small h, sampled for larger: largest m with a long end / with no collision ≤ K*.
- Lemma-level: the identities c, s, B, ψ, e, R, (1), the expansion F − εx²/m = J₀ + τ + σ, (2), (3) on random data.

## Where a proof of this shape is weakest

- The selection lemma: claim that SOME residue class k (mod W) and lift i give an arc of length ≥ 1/30 inside the
  allowed side of the cut, uniformly in (h, a, Z, ε, N mod h³). XII15 needed a 17,656-class table for h ∈ {2,3,9};
  a general argument replacing a table is the novelty and the place to attack.
- The "h ∤ eu" orbit case: a coset of a subgroup of order ≥ 2 has a point on the longer side; but the arc must then
  fit on that side, and the midpoint statement needs care at the cut and at 0.
- The sweep: monotone movement of z′ with step ≤ η, the signs of κ at both ends, the endpoint choices of k₀.
- The constants: η + 2(K* + 12)/m < 1/30 at m = 2048(h² + 2)²; K* + 5 < m/10 (cube window); |k| ≤ m/h² − 5 type
  conditions needed for |σ| small.
