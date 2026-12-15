# XII-2, round 4: mixed pairs G3–F (2026-12-12 19:11 UTC)

*Correction 2026-12-15 03:05 UTC, from the second reading `READING-B-M4.md` (proved as stated, no gap; one slip): in
"T3 holds for D ≥ 71, H ≥ 25", the step "w ≤ 6.001/H" needed M₃ ≥ 2,000 while the lemma's hypotheses allow
M₃ ≥ 1,775; the bound w < 0.2401 is now derived directly for M₃ ≥ 1,775. The bound and everything after it are
unchanged.*

**Theorem MixGF.** Let b be a base with 12 | m and 9 ∤ m. The bases where both G3(m) and F(m) can be nonempty are
exactly these. Suppose n = [a]^u [c]^v is nice, with one digit in G3(m) and the other in F(m), in either order. Then
**m = 3·2^f for some f** (b = 3·2^f + 1; above 100,001 these are b = 196,609, 393,217, 786,433, …).

The proof uses `PROOF.md` (Lemma N), `PROOF3.md` (Lemmas P_τ, S_τ, E′_τ, W_τ, G3W, T3, Q3) and [C12]. The checks are
`check4.py` (part letters in brackets) and `check4.out` (exit 0).

## Lemma F3 (F digits when 3 | m)

Let 4 | m with 3 | M₄ = m/4, and let x ∈ F(m), t ∈ {±1, ±2}. Then τ = 8t and P = 4p, so X̃(S) = 8Y with
Y = t(S − 1) + p.

**Walls.** Every S with Y ≡ 0 (mod M₄/3) is a wall with e₀ = 3 (S odd) or 6 (S even), and s = 6. These S form one
class mod M₄/3.
- 2m = 8M₄ divides e₀·8Y: e₀Y is a multiple of 3·(M₄/3).
- 4m = 16M₄ divides 6·8Y = 48Y, i.e. M₄ | 3Y.
- The class: S ≡ 1 − p·t⁻¹ (mod M₄/3) when t is invertible mod M₄/3. For t = ±2 that holds because M₄ is then odd
  (Corollary 1's algebra); for t = ±1 always.

**Run bound.** s′ = 18, and E′_τ needs 3·18²·|τ| ≤ 4m, i.e. m ≥ 3,888. Then Lemma W_τ gives J(x) ≤ M₄/6 + 24 and
K(x) ≤ M₄/6 + 30. [F: wall classes and spacing, collisions at 5,544 walls, true J and K of 2,772 F digits (largest
run/bound 0.988).]

## Lemma G3W(c) (odd walls when M₃ is even)

Let 3 ∥ m, M₃ = m/3 even, d an odd prime dividing M₃, and H = M₃/d. With X = 3t(S − 1) + 2P′, every odd S with
X ≡ 0 (mod 2H) is a wall with e₀ = d and s = 4d. These S form one class mod 2H.
- 2M₃ | dX ⇔ 2H | X.
- 4M₃ | 4dX ⇔ H | X.
- The class: X ≡ 0 (mod H) fixes S mod H, which has odd members (S − 1 ≡ −2P′(3t)⁻¹ is even mod H). Among them, X
  alternates mod 2H.

Run bound: if 9s′² ≤ 4M₃ (for d ≥ 5 this means s′ = 4d and d ≤ √M₃/6), then J, K − 6 ≤ M₃/d + d + 4d.
[G: wall classes, collisions, true J and K.]

## T3 holds for D ≥ 71, H ≥ 25

Lemma T3's condition holds whenever D ≥ 71 is a prime, D ∥ M₃, and H = M₃/D ≥ 25.
- w = λ(2D) = (6M₃ + 2)/(HM₃) = (6 + 2/M₃)/H ≤ (6 + 2/1,775)/25 < 0.2401 (M₃ = DH ≥ 71·25 = 1,775).
- N ≥ 0.29D − (2D + 1)/H − 1 ≥ 0.21D − 1.04, so n ≥ 0.105D − 1.52.
- Then n²/D ≥ (0.105·71 − 1.52)²/71 = 0.496 > 0.4802 ≥ 2w. The left side increases with D for D > 15, and 2w
  decreases with H.

[T: t3_ok on 328,394 pairs (D, H), D ≤ 5,000, H ≤ 3,000, including D ≥ 37 with H ≥ 50.]

## Proof of Theorem MixGF

By [C12], b > 100,000; and b = 100,001 ≡ 1 (mod 5). For 100,001 < b ≤ 10⁶ the bound below is evaluated exactly
(`lib4.mix_closed`). It closes every base except b ∈ {196,609, 393,217, 786,433}, all of the form 3·2^f + 1
[C: census, 49,997 closed, 3 open].

Let b > 10⁶. Then M₃ = m/3 > 333,333 and M₄ = m/4 > 250,000. Write M₃ = 2^f Q with Q odd. Since 4 | m and 3 ∥ m,
f ≥ 2 and 3 ∤ Q.
- **F digit:** Lemma F3 applies (3 | M₄, m ≥ 3,888): its run is ≤ M₄/6 + 30 = m/24 + 30.
- **G3 digit,** case by case:
  1. Q has a prime d ≤ √M₃/6: G3W(c) gives ≤ M₃/d + 5d + 6 ≤ M₃/5 + (5/6)√M₃ + 6.
  2. Else, if f ≤ 4: G3W(b) with d = 1 (s = 2^{f+2} ≤ 64, and 9·64² ≤ 4M₃) gives ≤ M₃/2^f + 3·2^{f+1} + 6
     ≤ M₃/4 + 102.
  3. Else f ≥ 5, Q > 1, and every prime of Q exceeds √M₃/6 > 96. Take a prime D | Q.
     - If D ∥ M₃: H ≥ 2^f ≥ 32, so T3 applies and the run is < 0.29M₃ + 6.
     - If D² | M₃: Q3 (D ≥ 37) gives < 8M₃/D + 7 < 0.09M₃ + 7.
  4. Q = 1, i.e. m = 3·2^f: the exception.
- **Sum.** In cases 1–3 the G3 run is ≤ 0.29M₃ + 102 = 0.0967m + 102. Hence K(a) + J(c) ≤ m/24 + 0.0967m + 132
  < m/5 ≤ L for m > 2,200. So no word passes both ends. ∎

## Kill test (before the proof was written)

`kt4.py`: every base with 12 | m, 9 ∤ m, b mod 5 ≠ 1, b ≤ 160,000 (6,000 bases). G3 and F are found by brute
force; J and K by the C12 definitions.
- 37 end-passing mixed pairs, all at b ≤ 133 (b = 13, 25, 49, 97, 133).
- None above 133 to 160,000.
- 9 words pass the digit sum; none is nice.
- **Every one of the 37 lies in a base where the lemmas give no closure** (mix_closed False), as predicted.

[K: the consistency check.]

## Lemma table

| lemma | statement | status |
|---|---|---|
| F3 | F digits with 3 \| M₄: runs ≤ M₄/6 + 24 (+6) | **proved here** (via W_τ, with an explicit wall class) |
| G3W(c) | odd-S walls for M₃ even, spacing 2M₃/d, runs ≤ M₃/d + 5d | **proved here** |
| T3 for D ≥ 71, H ≥ 25 | T3's condition holds | **proved here** (analytic inequality, plus grid) |
| Theorem MixGF | G3–F nice ⇒ m = 3·2^f | **proved here** (census to 10⁶, analysis beyond) |
| m = 3·2^f | — | **open**: G3 has no short-step walls when M₃ is a power of 2. Measured at f = 10, 12, 14, 16: the F digits' ends are ≤ 0.011m and the G3 digits' ends ≤ 0.10m, so no pair passes. A proof needs a G3 run bound for M₃ = 2^f |
| G3–G4′, the rest of G4′ | — | **not attempted this round** |
