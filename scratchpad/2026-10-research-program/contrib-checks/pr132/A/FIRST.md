# PR 132 (`cube-pair`), referee A: first notes

Order: I read the claim in the assignment and in `NOTES.md` (which carries a proof sketch) and the Lean files
before writing this file; the brief asks for it before the proof. I record that deviation here and in the report.

## Statements, in my own words

- `no_long`: for all naturals m, x, t and integers A, e: if m ≥ 16,000,000, t ≥ 7, t odd, 10⁶·t² ≤ m, 2t ∣ m,
  e ∈ {1, −1}, x³ = 2mA + 8e, 1 ≤ x < m, then NOT `F12S.Long (m+1) x` (no low end J ≥ ⌈m/10⌉ and no high end
  K ≥ ⌈m/10⌉ in base b = m+1). No hypothesis on A's parity, on Adm m, on gcd(x², m).
- `fours`: for all m, x, t, A, τ: if m ≥ 9·10¹², 1 ≤ x < m, 2x³ = 4mA + τ (`Rel m x 4 2 A τ`), |τ| = 16,
  t odd, 7 ≤ t ≤ 3000, 2t ∣ m, then not Long. (Since 10⁶·3000² = 9·10¹², the size hypothesis of `no_long` follows
  exactly at the cutoff.)
- `shape`: m ≥ 9·10¹², 1 ≤ x < m, Rel m x 4 2 A τ, |τ| = 16, m = 4RP, R odd, R ≤ 3000, R ≠ 5,
  (R = 3 → 3 ∣ P), Long (m+1) x ⟹ R = 1.

## What would refute it

An m in range with odd t ≥ 7, 2t | m, t² ≤ m/10⁶, and x with x³ ≡ ±8 (mod 2m) having an end ≥ ⌈m/10⌉. Since the
Lean compiles or not, the real risks are: (i) the Lean statement differs from the claim (signs, `Rel` shape, Long
vs field); (ii) a hidden hypothesis or axiom; (iii) the explicit constants in the proof (all inside Lean, so
checked by Lean if it compiles).

## Small exact cases

Constants: δ = 8(m+1)g/m² with g = m/(2t): δ = 4(m+1)/(t m) ≤ 4/7·(1+1/m) ≤ 7/12 at t = 7, m ≥ 16e6 (worst t = 7).
7/24 arc: carry arc [1−δ, 1) or [0, δ) at distance ≤ 7/24 from c = 1/2 ± 5/24. Tent bound: 1/√r + √r/T
(the notes write √m/T; Lean's `rho_le` form to be read). r ≥ m/(16t²) ≥ 62500. T = ⌊m/(100t)⌋ ≥ 9√m. Window:
t·n ≤ 2tT ≤ m/50, g ≤ m/14, E = ⌈m/10⌉, lo + E − 7.

## Where a proof of this shape is weakest

Window containment for the low end (lo = −E, indices up to −1 versus lo + E − 7); the reduced denominator lower
bound (that r·16t² is a multiple of m for both harmonics j = 1, 2 and both signs); the carry-direction sign
(e = −1 borrow); the use of Lemma C's exact hypotheses (coefficient of n(n−1)/2 vs n²/2).
