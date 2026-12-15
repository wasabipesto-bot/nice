# PR 32, referee A: FIRST.md (written before reading the proof beyond its statement)

**Statement, own words.** For every prime P ≥ 3,603,600, with m = 7P and b = 7P + 1: for every digit x with
1 ≤ x ≤ m − 1, both J(x) < m/10 and K(x) < m/10, where J, K are the low/high ends of [C12] (XII-2 §0). By the
argument of XII-14 Theorem U (proof, last paragraph) this gives: base b has no nice two-run number.

Quantifiers: ∀ prime P ≥ 3,603,600, ∀ x ∈ [1, m − 1], both ends. No exception classes, no dependence on P beyond
the threshold. Since the claim avoids [X5.C], the classification "end ≥ m/10 ⇒ q·x³ ≡ τ small" must be rederived
(the "thirteen frequencies ±jP").

**What would refute it.** One prime P ≥ 3,603,600 and one digit with J or K ≥ ⌈7P/10⌉. The XII-14 data: largest end
at d = 7 is 0.0625·m (odd class x³ ≡ ±49 mod 7m, wall m/14) and 0.0611·m in an even class at m ≈ 9.2·10⁶. So the
claim is numerically plausible with margin ~0.04·m; a refutation would need a class not seen in data.

**Small exact cases.** The theorem itself only at m ≥ 2.5·10⁷ (all-digit program out of reach at that size on our
budget); tests: (i) lemmas with small instances (the frequency list: which j in 1..13? is jP an arithmetic
consequence of the window length 2T−1 ≈ 0.7P and m/T < 20.01?), (ii) the claim "quadratic hits are actual matches"
for multiples of seven on small bases 7P + 1 by exact digits, (iii) the classes q·x³ ≡ τ (q even, τ odd, q ≤ 12,
|τ| ≤ 396) at a real base 7P + 1 with P ≥ 3,603,600: compute exact ends of digits in those classes (few digits per
class, CRT construction), plus a random sample of digits.

**Expected weak points.** (1) Completeness of the frequency list: a Fourier/large-sieve argument on a window of
length ~0.7P with modulus m = 7P sees frequencies a/m; "±jP" for j = 1..13 suggests frequencies j/7 — but j/7 for
j > 6 aliases mod 1; why 13 pairs? Need to derive. (2) The odd wall [X9.W] hypotheses: G = 7 odd, q odd, M ∤ τ,
M ≥ 100·G·q·|τ| — must check q, τ bounds after reduction and that q is odd (not imported to even q). (3) Uniformity:
constants must not hide dependence on x; the square-window "units" (gcd(x, m) = 1) case via a sine-squared weight
must give an explicit bound beating m/10. (4) Multiples of seven (7 | x): gcd(x², m) = 49 ∤ m... actually 7 ∥ m, so
7 | x gives 7 | X, and "lifted slope ±1" — check both ends, both signs. (5) Threshold arithmetic at P = 3,603,623
(smallest prime ≥ 3,603,600? to verify).
