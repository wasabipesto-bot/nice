# PR 32, referee B: foundations and statement, written before reading the proof (2026-12-15 ~09:35 UTC)

## What it stands on (read first)

- [C12] (XII-2 §0): n = [a]^u[c]^v nice ⇒ u + v = L = ⌈b/5⌉, u ≤ K(a), v ≤ J(c); J(0) = 0, J(m) ≤ 1, K(m) = 2.
  So "every 1 ≤ x ≤ m − 1 has J, K < m/10" ⇒ no nice two-run number (argument of XII-7 §3.7 / XII-14 Thm U proof).
- XII-5 Lemma 1(c) / [X5.1]: cube digits are D(k) = ⌊b{F(k)/m}⌋, F(k) = X C(k,2) + Xk/m + X/m²; low end k = −j−1,
  high end k = j − 1. Lemma 2 (windows): an end ≥ E gives 2T−1 consecutive square positions (AP l + ps mod m, step
  s = x² mod m, digit ≡ A + l_p mod b) and 2T−1 consecutive cube positions, all 2(2T−1) digits distinct,
  T = ⌊(E−5)/2⌋. Consequence 2T − 1 ≤ m/g. Lemmas 3–6: minorant f, F = f̂ supported in [−2,2]; certificate: some
  1 ≤ h ≤ 2m−1 with |U(h)| ≥ δ_T, δ_T = (1/2 − ε_b)/(b/n₂ − 1/2); this uses only |V(h)| and Cauchy–Schwarz mass
  Σ F(h/b)|V(h)| ≤ b/n₂. Lemma 8: |U(h)| ≤ B_T(r) and ≤ r^{3/2}/(T² sin² πθ), θ = ‖pX/(e₀m) + η‖.
- XII-9 Theorem W (odd wall): m = G·M, G ≥ 3 odd, M odd prime, q·x³ = P'm + τ, **q ≥ 1 odd**, M ∤ τ,
  M ≥ 100 G q |τ| ⇒ J ≤ M/2 + 1 + 6Gq + √(2GqM/|τ|), K ≤ M/2 + 7 + 6Gq + √(2GqM/|τ|). The congruence is mod m (not
  mod Gm); oddness of q (so Gq odd) is used in W1 (k₁, k₂ integers). τ of either sign.
- XII-14 Lemma W (period P wall, any parity): gives P + 4qd + 5, useless for d = 7 (P = m/7 > m/10).
- XII-14 Corollary 7: for P ≥ 3,603,600, long end (≥ m/10) ⇒ q x³ ≡ τ (mod m), q even ≤ 12, τ odd, |τ| ≤ 396.
  Route: [X5.C] at α = 1/10 (r | 7, e₀r | 7, q = p ≤ 13, |τ| ≤ 56.66·7 < 397); halve while both even (m odd);
  q* odd excluded by [X9.W] (needs P ≥ 100·7·q*·|τ*|; 100·7·13·396 = 3,603,600 is the worst case of the product,
  but note q* odd ≤ 13 and |τ*| ≤ 396 are not simultaneously attained, so the threshold is generous); then
  P/2 + 553 + √(182P) < 7P/10.

## What (O7) needs (my account)

(O7): P ≥ 3,603,600 prime, m = 7P; every digit x in a class q x³ ≡ τ (mod m), q ∈ {2,…,12} even, τ odd, |τ| ≤ 396
has J(x), K(x) < m/10. For such a digit write qX = ζm + τ; m, τ odd, q even ⇒ ζ odd. Then the cube phase
X C(k,2)/m ≡ ζ C(k,2)/q + τ C(k,2)/(qm) (mod 1) carries a non-vanishing "fast" part of denominator dividing q (even),
and no odd-multiplier reflection with step 7q is available (Gq even: the XII-9 W1 midpoint (S ± e)/2 not integral).
Cube–cube collisions occur only at the period-P wall, which is too far. So (O7) needs square–cube collisions (the
coset law): a Fourier/certificate argument in which the square law V(h) is shown small at the frequencies where the
cube sum U(h) is large. In the certificate (Lemma 6) for m = 7P with P ∤ x (P | x gives g ≥ P and 2T − 1 ≤ 7):
h with P ∤ (h/m-denominator stuff) gives r ≥ P > T, and |U| ≤ √(7P)/T < δ_T; so only **h = jP, j = 1, …, 13** (and
negatives) survive — thirteen frequency pairs. At h = jP: the square digits y ≡ A + l_p, l_p = l + ps mod m; jP·y/b
= j y/7 − j y/(7b); since 7 | m, l_p mod 7 = (l + ps) mod 7. If 7 ∤ x, s ≢ 0 (mod 7) and the AP is equidistributed
mod 7 with period 7: V(jP) should be small (j ≠ 7) up to the slowly varying factor e(j y/(7b)), whose phase runs over
[0, j/7) — NOT negligible; the square weight must handle it. For j = 7 (h = m) the factor is e(−m y/b) ≈ e(y/b), no
residue structure at all: there U(m) large means X ≡ τ (mod m), q = 1 odd ⇒ odd wall. If 7 | x: s ≡ 0 (mod 7), the
AP is constant mod 7 and V(jP) is not small: a separate argument is needed (g = 7; data: ends up to 0.0611·m in
2x³ ≡ ±49 (mod 7m)).

## The claim (statement only)

For every prime P ≥ 3,603,600, m = 7P, b = m + 1: every 1 ≤ x ≤ m − 1 has J(x) < m/10 and K(x) < m/10; hence no nice
two-run number in base b. (Quantifiers: all such P; all digits x; both ends.) This is stronger than (O7) (it
replaces Corollary 7's route).

Refutation: a prime P ≥ 3,603,600 and a digit with an end ≥ 0.7P. Data so far (XII-14 §6): largest end at d = 7
is 0.0625·m (odd class), 0.0611·m in even classes; so a counterexample is not expected; the risk is in the proof.

Small exact tests: (i) the list of surviving frequencies (h = jP); (ii) for real bases 7P + 1, P ≈ 3.6·10⁶, the
classes q even, τ odd, both signs, 7 | x and 7 ∤ x: exact J, K; (iii) any lemma on V(jP) for APs mod m with
7 ∤ s versus 7 | s; (iv) margins at P = 3,603,623 (next prime above? to be checked).

Expected weak points: (a) the factor e(jy/(7b)) in V(jP) (or whatever replaces it) with T comparable to P;
(b) 7 | x: the claim that a quadratic "hit" is an actual equality of a square digit and a cube digit at positions
that are both inside the two windows (windows Q and P are at independent places; low end vs high end; sign);
(c) importing the odd wall where the multiplier is even, or halving mod 7m vs mod m; (d) the threshold:
whether 3,603,600 is what this proof needs, or merely copied from Corollary 7; (e) error terms absorbed by δ_T,
which is ~0.0127 at α = 1/10.
