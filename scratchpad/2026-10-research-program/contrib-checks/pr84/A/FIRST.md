# PR 84 (unit-arcs), referee A: before reading the proof

Written after reading only the statement (NOTES.md "Theorem and use") and the definitions it needs (XII15 §0, §1,
Lemma A, Lemma B).

## Statement in my words

For every integer h ≥ 2, every N with m = hN ≥ 2048(h² + 2)² (b = m + 1), every a with 1 ≤ a < h and gcd(a, h) = 1,
every Z ∈ {1, −1}, if x = Z + aN satisfies gcd(x, m) = 1 (so g = gcd(x², m) = 1), then J(x) < ⌈m/10⌉ and
K(x) < ⌈m/10⌉ (J, K the low/high ends of [C12]). Stronger form claimed: for each end ε there is k with
|k| ≤ √(2m) + 3h² + 1, k in the cube window of that end, with D(k) equal to some square digit of that end's address
set; this collision bounds the end.

Second claim (diagonal application): if x is a unit digit, Q(x³ − Z) ≡ 0 (mod m) and m | rQ²(x² − 1), then with
D = gcd(m, rQ²), h := m/gcd(m, x − Z) divides D, and x = Z + aN with N = m/h, gcd(a, h) = 1 (h ≥ 2), or x = Z
(h = 1, then Lemma T).

## What would refute it

A unit x = ±1 + a·m/h, m above the bound, with J or K ≥ ⌈m/10⌉; or (weaker) the first collision at an index
beyond √(2m) + 3h² + 1 (refutes the stated mechanism, not the theorem). For the application: a unit x with the
two congruences and h ∤ D.

## Small exact tests

- Exact J, K by my own digit code (from [X5.1] and the C12 definitions) for all units ±1 + a·m/h at m just above
  2048(h² + 2)² for h = 2..6 (m ≈ 7·10⁴ .. 3·10⁶): ends short (~√m) so early termination is cheap.
- The size condition in exact integer arithmetic at the smallest admissible m (multiples of h above the bound).
- The diagonal reduction: x³ ≡ Z, x² ≡ 1 mod M ⇒ x ≡ Z mod M (x = x³·(x²)⁻¹, valid since x unit): test on
  random moduli.

## Where a proof of this shape is weakest

- Lemma A needs (i) and (ii) at the colliding k: boundary arcs (z′ near 0 or 1, t near ±1) — the "cut".
- The choice between the two lifts t₊ ∈ (0,1), t₋ = t₊ − 1: a uniform argument that one of them hits an address
  in 𝒜 within the stated index bound, for every residue a, both signs Z, both ends ε; the low end window is
  [−E, −1] (negative k) and address set {3, …, E − 2}.
- Dependence on N mod h³ / parity of h (C(k) has denominator 2; h even).
- The constant 2048: whether it covers the low end's shifted address set and the window [2, E − 5].
