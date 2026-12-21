# PR 142 (unit-pairs), referee A: statement before the proof

(Written after reading NOTES.md §Scope and the Lean statements of `wide`, `Ordinary`, `c12_65b`; the proof
paragraphs of NOTES.md were skimmed together with the scope, so this is not fully blind.)

## Statement in my words

`wide`: for all naturals m, x and integers Z with m ≥ 16,000,000, 1 ≤ x < m, gcd(x, m) = 1, m | x³ − Z³,
and with H := m / gcd(m, x − Z) satisfying 65 ≤ H and either (|Z| = 1 and H ≤ 231) or (|Z| = 2 and H ≤ 159):
neither end of x in base m + 1 is long (`¬ Long (m+1) x`, i.e. no run of the high or low end reaching ⌈m/10⌉).
No upper bound on m, no admissibility of m.

`no_long`: the same conclusion if m = D·H for some integer D, H odd, Range H u (65 ≤ H, u = 1 and H ≤ 231, or
u = 8 and H ≤ 159), and x³ = mA + v with v = ±u.

`Ordinary` := the field `c12_65b` of `F12S.Remaining10` with the second and fourth disjuncts (the cube-congruence
disjuncts with the enlarged caps 231 and 159) removed; nothing else changed.

`c12_65b : Ordinary → (type of the field)`.

## What would refute it

A modulus m ≥ 16,000,000 and a unit x with m | x³ − Z³ (|Z| ∈ {1,2}), H in the range, and a run at the high or low
end of x in base m+1 of length ≥ ⌈m/10⌉. Or (formally) a mismatch between the type of `c12_65b h` and the field.

## Small exact tests

The algebraic identities (pair shift Δ = 4(m+1)m l D v mod (m+1)T; mixed second difference) can be tested with
random integers. The placement inequalities (0.493 m ≤ WJ ≤ 0.507 m, 100JH ≤ m, last position within 10(q+5) ≤ m)
at the extremes: m = 16,000,000, W = uH² largest (H = 231, u = 1: W = 53,361; H = 159, u = 8: W = 202,248) and
smallest (H = 65, u = 1: W = 4,225). Drift bound |Δ| ≤ (154/625)T at H = 65, u = 8.

## Where it should be weakest

The common margin: the drift interval (length up to 4(m+1)·m·8D ≈ 32m³/65 vs T = 2m³: 16/65 ≈ 0.2462 < 0.2464)
against the half-turn distance 0.493 — 2 × 0.2464 = 0.4928 < 0.493: a margin of 0.0002 T. That is the binding
place, together with the rounding of J. Also: whether the positions k + nH and k + nH + 2D stay in the allowed
range (2 ≤ p, 10(q+5) ≤ m), and whether the low end uses the right sign convention.
