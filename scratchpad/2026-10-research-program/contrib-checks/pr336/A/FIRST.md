# PR 336 (parent-integral), referee A: first notes (written 18:02 UTC 2027-01-01, before reading the Lean proofs)

Read so far: claim 333, NOTES.md (statements), TRANSFER.md §3 first paragraph, C4.94 entry, and the recorded
definitions `Flat` (C4.85), `UnitTest`, `child`, `average`, `residual`, `address` (C4.88), `differenceTest`,
`split_gap` (C4.88), `point`, `nodes`, `combine`, C4.94's `paired` (statement).

## The statement in my own words

Identity. For all naturals P ≥ 1, b ≥ 1, every u = (u₁, u₂) with u₁, u₂ ∈ {0, …, P−1}, and every function
φ : ℝ² → ℂ with `Flat (P·b) φ` (for z, w in [0,1)², equal ⌊Pb z₁⌋, ⌊Pb z₂⌋ give φ z = φ w; nothing outside
[0,1)²), φ is integrable on Q = [u₁/P, (u₁+1)/P) × [u₂/P, (u₂+1)/P), volume(Q) = 1/P², and

  (1/vol Q)·∫_Q φ = b^(−2) Σ_{a ∈ {0..b−1}²} φ((a₁ + b u₁)/(Pb), (a₂ + b u₂)/(Pb)) = `average P b φ u`.

Derivation (mine): Q ⊂ [0,1)² since u_j ≤ P−1. Q = disjoint union over a of C_a = Π [(bu_j+a_j)/(Pb),
(bu_j+a_j+1)/(Pb)); on C_a, ⌊Pb z_j⌋ = bu_j + a_j (exactly, half-open), which equals the floor at the corner,
so φ = φ(corner_a) on C_a by Flat. Hence φ restricted to Q is a finite sum of constants times indicators of
measurable rectangles: integrable with no measurability hypothesis (equal to a simple function on Q, pointwise),
∫_Q φ = Σ_a φ(corner_a)/(Pb)², divide by 1/P²: b^(−2)Σ. No limit. Values of φ off Q never enter.

Torus form. For m ≥ 1, z = torus(curve R t) ∈ [0,1)² always; differenceTest b m φ z = φ z − average(b^(m−1), b,
φ, address(b^(m−1), z)); with P = b^(m−1), address = (⌊Pz₁⌋, ⌊Pz₂⌋) ∈ nodes P, so the identity gives
differenceTest = φ z − mean P φ (address). Flat(b^m) = Flat(P·b) needs b^(m−1)·b = b^m, i.e. m ≥ 1.

`five`. C4.94's `paired` with differenceTest replaced by φ(z) − mean_{b^(m−1)} φ(⌊b^(m−1) z⌋); same hypotheses
(hb, hc, hγ, hgap, hi, hid, hdb, hN, ξ, UnitTest, Flat(b^⌊ci⌋), Shift.bounded), same constant C₀ =
96 + 40π + 72π² + √(16π² + 1024π + 837) ≈ 997.17441, same rate b^(−γi/2). m ≥ 1 from `split_gap`.

## What would refute or weaken it

- `mean` defined with the wrong normaliser (1/P, or child area), or with `volume` instead of real volume in a way
  that makes ∞/0 conventions enter; a set integral over a closed tile (measure-equal, fine for integrals, but the
  parent choice for the address would differ only in `address`, which is the floor and not changed here).
- integrability stated under an extra hypothesis (measurability, boundedness) the notes deny; or obtained only
  a.e. (the notes say pointwise).
- `five` with a different hypothesis list, different empirical object (sample weights), or a mean evaluated at a
  different parent (e.g. ⌈ ⌉, or address at level b^m).
- b = 0 or P = 0 allowed with a degenerate identity (Lean: 0/0 = 0) passing for content.
- u outside nodes P: tile leaves the square where Flat says nothing; then the identity should fail (mutant).

## Small exact tests planned

Rational exact integration of a flat complex test on b = 2..5, P = b^(m−1), m = 1..3, all parents: corner mean vs
area mean with exact Fractions; mutants: normalisation 1/P; neighbouring parent; closed tiles (measure same:
identity survives; partition disjointness fails); flat at level not a multiple (P·b ∤ level) fails; b = 1
trivially true (one child = parent); m = 0 in at_torus (P = b^(0−1) = b^0 = 1 in ℕ; flatness at b^0 = 1 vs
needed b: mismatch).

## Where I expect it weakest

`at_torus` and `five` at the m − 1 natural subtraction; whether `five` quantifies exactly as `paired`; the cast of
the real mean to ℂ; whether the identity needs φ to be Flat at exactly P·b as a natural product matching
b^(m−1)·b vs b^m (a rewrite). Nothing about the record's convolution: this is only Π for flat φ.
