# PR 92, referee A: statement before reading the proof

Statement (my words). For every integer m = b − 1 ≥ 16,000,000 (no condition on the factors of m) and every
x with 1 ≤ x < m, gcd(x, m) = 1, put X = x³ and E = ⌈m/10⌉. If J(x) ≥ E or K(x) ≥ E (J, K the high / low
end lengths of the two-run digit as in XII15), then at least one of:
 (1) there is N ∈ {1,…,5} and a sign with x² ≡ ±N (mod m);
 (2) there is Z ∈ {±1, ±2} with H_Z = m / gcd(m, x − Z) ≤ 231 if |Z| = 1, ≤ 159 if |Z| = 2.
Refinement with t₀ = m·‖X/m‖ (distance to nearest integer): if t₀ ≤ 20 then X ≡ Z³ (mod m) for some
Z ∈ {±1, ±2} and (2) holds with THAT Z (caps 231/159); if t₀ > 20 then (1) holds, or (2) with caps 100 (|Z|=1),
64 (|Z|=2).

What refutes it: a unit x at some m ≥ M with a long end and x² ≢ ±1..±5, and m/gcd(m, x∓1) > 231 (resp. caps),
or a long end with t₀ ≤ 20 and X ≢ Z³ for every Z in the list, or t₀ > 20 with H_Z in (100, 231].

Exact tests possible: the ledger (finite sums of explicit Fourier weights; tails by integral comparison) in
exact rationals / intervals; sinc values with rigorous bounds (Taylor with remainder, or interval sin);
the caps as the smallest H at which a ratio exceeds 1; the 865 phase cases.

Where a proof of this shape is weakest: (i) the infinite sums (tails) of x_j Y_i — the ratio .975 leaves 2.5 %,
so a tail handled by an asymptotic instead of an inequality could matter; (ii) the step that converts "a
denominator q with ‖qβ‖ small" into "x ≡ Z mod m/h" (exhaustiveness of the case split); (iii) uniformity of
the spacing argument in m (the claim is for every m ≥ M: monotonicity in m must be argued, not just M checked);
(iv) the "extra zero line" surcharge in §4; (v) the shared denominator of §6 (different zero resultants of one
digit may want different q).
