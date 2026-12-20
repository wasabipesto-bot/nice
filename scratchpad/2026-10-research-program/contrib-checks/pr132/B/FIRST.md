# PR 132 (`cube-pair`), referee B: statement before the proof

## The statements in my words

`no_long` (Exhaust.lean). For all natural numbers m, x, t and integers A, e: if
m ≥ 16,000,000, t odd, t ≥ 7, m ≥ 10⁶·t², 2t ∣ m, e ∈ {1, −1}, x³ = 2mA + 8e (over ℤ), 1 ≤ x < m,
then in base b = m + 1 neither end of x is long: not J(x) ≥ ⌈m/10⌉ and not K(x) ≥ ⌈m/10⌉
(J, K as `F12S.JGe`, `F12S.KGe`, both capped at L − 1, L = ⌈b/5⌉).
No hypothesis on gcd(m, x²), on A's parity or on admissibility. In particular it covers the class
(4; 1; 8) (x³ = 4mA' ± 8, A = 2A') as well as (4; 2; 16), and degenerate x such as x = 2 (A = 0, e = 1).

`fours` (Apply.lean). m ≥ 9·10¹², 1 ≤ x < m, 2x³ = 4mA + τ, |τ| = 16, t odd with 7 ≤ t ≤ 3000 and 2t ∣ m
⟹ ¬Long(m+1, x). It is `no_long` with x³ = 2mA ± 8 (τ = ±16 ⟹ e = ±1); 10⁶·3000² = 9·10¹² is exactly the
cutoff, so equality at t = 3000, m = 9·10¹² is used. "2t ∣ m" with t odd is "t ∣ m/2" (m even), equivalently.

`shape` (Apply.lean). m ≥ 9·10¹², same relation, m = 4RP, R odd, R ≤ 3000, R ≠ 5, (R = 3 ⟹ 3 ∣ P),
Long(m+1, x) ⟹ R = 1. (R ≥ 7: t = R; R = 3: t = 9, 18 ∣ 12P iff 3 ∣ P; R = 5 excluded since t = 5 < 7;
P is not assumed prime.)

## What would refute `no_long`

One m ≥ 16·10⁶ with an odd t ≥ 7, 2t ∣ m, m ≥ 10⁶t², and one x < m with x³ ≡ ±8 (mod 2m) whose first
⌈m/10⌉ low digits of x²/m², −x³/m³ (b-adic) are 2⌈m/10⌉ distinct values, or whose forced high digits through
u = ⌈m/10⌉ are distinct. Both ends are monotone in the length (prefix property), so a test only needs the
first collision.

## Small exact cases

- Real moduli at and just above m = 10⁶t² for t = 7, 9, 11, 13, 15 (m = 49·10⁶ …), and m ≥ 16·10⁶ with
  t = 7 below the size bound (m = 14k for 16·10⁶ ≤ m < 49·10⁶): all x with x³ ≡ ±8 (mod 2m), exact J, K by
  first collision.
- Below the size hypothesis: m = 4P, t = P (2t ∣ m always): the known long ends of class (4; 1; 8)
  (x³ ≡ ±8 mod 4m, hence mod 2m) refute the statement with the size hypothesis removed. Data: the exact run
  (b ≤ 1.6·10⁷) and `PUSH24/XII11/data/elines_1001_1e6.txt`.
- Lemmas: the arc inequality Re((2/3)e(v) − (1/2)e(2v)) ≥ 1/6 for |v| ≤ 7/24 (min over v; boundary);
  the displacement U(k+g) − U(k) against bq + εδ on real x.

## Where I expect a proof of this shape to be weakest

- The step from "long" to "a whole window of consecutive cube labels is distinct", and the claim that the
  window has length ≥ ~m/50 (window containment, cdiv vs floor, the end of the window against L − 1).
- The bound on the Weyl/Fejér average via the reduced denominator: r ≥ m/(16t²) needs gcd(numerator, m)
  control of the phase x³/m-type frequency; with no gcd hypothesis on x this could fail (e.g. x even
  with large common factor), so "reduced denominator ≥ m/(16t²)" is the first thing to attack.
- Uniformity in t (t up to √m/1000) and the sign e in the 5/24 shift.
