# PR 88 (two-lifts), referee A: before reading the proof

Statement (my words): for every integer m = b − 1 ≥ 10⁹ (no condition on the factorisation of m) and every digit
1 ≤ x ≤ m − 1 with gcd(x, m) = 1, both J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉ ([C12] ends, XII15 §0 definitions).

Refutation: a single (m, x), m ≥ 10⁹, unit x, with J(x) or K(x) ≥ ⌈m/10⌉.

Small exact tests: the shift identity Σ_{ξ∈α+ℤ} H(ξ)H(l−ξ) (an exact convolution of tents, testable by exact
integration of piecewise polynomials); the two-lift vanishing (1) at small m against exact digits; the ledger
(finite, exact rationals with explicit tail bounds); the eight ±2 progression bounds.

Expected weak points: (a) the tails of the H-series (sinc² decays like 1/ξ², tails must be bounded rigorously and
the sums over n of |Û(n)| too); (b) uniformity in m of the ledger: margins quoted at m = 10⁹ must be monotone in m;
(c) the reduction to "small denominators near ±1, ±2": an exhaustive list of directions with every residue and the
parity shift η; (d) the handoff to #84 at h = H ≤ 24 needs m ≥ 2048(H²+2)² — fine at 10⁹ for H ≤ 24
(2048·578² = 684,204,032) but only if every H that occurs is ≤ 24, and #84 is not proved; (e) "near ±2" is a
new case not covered by #84.
