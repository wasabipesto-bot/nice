# PR 144, referee A: first notes

Order: `NOTES.md` is one short file in which the statement and the argument are interleaved. I read the whole of it
in one go, so these notes were written after a first reading of the argument, not before. They are kept as the
plan of attack.

## Statement in my words

For every m with 16,000,000 ≤ m < 10⁹, every Z ∈ {±1, ±2}, every unit digit x (gcd(x, m) = 1, 1 ≤ x < m) with
h = m/gcd(m, x − Z) in the ordinary cap (|Z| = 1: 10 ≤ h ≤ 100; |Z| = 2: 2 ≤ h ≤ 64), h ∤ u, and either end
ε ∈ {+1, −1}: IF the key (h, |Z|, A, B, g) of the row (computed from h, Z, a, N mod h) is in the accepted list, THEN
the ε-end of x is not long. Here A = ψ + Ge mod h, B = −a²(2x + Z)(x²)⁻¹ + Ga mod h, g = gcd(e, h), G = h(h−1)/2.
"Accepted" means: for both directions d = ±1 a recursive greedy covering of the torus of initial phases (p, q)
succeeds on every leaf of a subdivision of M/m ∈ (2/125, 1] into bands (T ≤ 128) and of the start r ∈ [2, h/g + 1]
(at most three bisections).

Claimed only as partial: 45,382 accepted keys covering 46,105,184 of 59,650,440 ordinary rows. No field discharged.

## What would refute it

- A row of an accepted key, an m in range and an end with a long end (needs real digits; B does that).
- A step of the reduction whose inequality runs the wrong way (margin H, thickening K, the g/(2h) term, drift
  bounds l and u' at the wrong end of the band or of the start range, the reflection by sign Z).
- A dependence of the test on something other than (h, |Z|, d·A, d·B, g) that the key forgets (e.g. N mod Dh², i,
  the sign of Z, or ε separately from d), or phases that do not move exactly linearly in n.
- A wrong identity among c, ψ, e, u, L, R (the increments A/h, B/h).

## Small exact tests

- Symbolic/integer check of the three identities and the increments on random rows (exact integers).
- Key enumeration and accounting totals (rows, skipped rows, classes, bits).
- My own covering test, written from the mathematics, on a sample of keys; plus a direct test that at every term
  the test calls safe, condition (1) of `unit-residuals/PROOF.md` holds exactly on real rows (adversarial phases:
  real rows chosen in accepted keys, both ends, all terms, not only the first hit).

## Where I expect weakness

- The cell test with an unknown carry offset w = τ − i: the translation by max(w, 0) and the closed bad arc.
- Real versus integer arcs (strictness at endpoints), the half-open good arc.
- The claim that negative Z reduces to positive Z with the key negated and "both directions already required".
