# Referee report on W3/C4-M.md (rectangles with a carry: Lemma LY, Theorems G0, S0, S0+, (M0-cc))

Brief: `W3/BRIEF-C4M-REF.md`. Files: `W3/c4m-ref/`. Started 2026-12-25 03:00 UTC (`date -u`). Final version 03:17 UTC (`date -u`).

## 1. Verdicts

| Statement | Verdict | One line |
|---|---|---|
| [C] loose end: 326 × 2 at pinned b = 26 has no carry | confirmed | my own computation: class of 697 has 326 prefixes, closure {0, 338}, one cube class in each column, (C) in neither |
| [C] largest carry rectangle at b = 26 is 26 × 3 | the 26 × 3 confirmed (carry, m = 26, closure {0, 225, 226}); "largest" not recomputed | the full closure at b = 26 is too large for my program |
| Lemma 0 (the lift) | proved as stated | the lift is canonical, no arc is chosen; defined for every pair and every y, y = 0 included |
| Lemma LY (any e) | proved as stated | every letter and sign checked; strict bound; congruence mod U; any triple |
| Corollary LY0 | proved after a wording repair (defect 1) | "\|Ω\| =" must be "\|Ω\| ≤" (b = 7, prefixes 1, 2, 6); the bound on \|Y\| holds |
| Lemma AF | proved as stated | — |
| Theorem G0 | proved as stated | K ≥ 3; g of the consecutive triple of least span; 12 = 4·3; the bound is far from sharp (largest Kk/(12B + Kg) seen 0.08) |
| Theorem S0 | proved as stated; VACUOUS in every range searched | no block of ≥ 3 prefixes exists there (my exhaustive search, §3) |
| Lemma AB | proved as stated | any e for the congruence and \|Λ\|R < U; e = 0 for the carry criterion |
| Corollary C0, C0′ | proved as stated | both directions, every y (gcd(3y, b) > 1 and y = 0 included) |
| Proposition LT | proved as stated | 3^(2/3) from p = 3 only; no window condition used |
| Theorem S0+ | proved as stated | 17.1 = 7 + 7 + (3^(2/3) + 1) = 17.08 |
| (M0-cc) ⇒ (M) at e = 0 with 17.1 + C | proved (exact) | — |

## 0. What I read

`W3/C4-M.md`: **read whole** (lines 1–301: State, Running processes, §0–§6). `W3/BRIEF-C4M-REF.md`: read whole.
The author's files in `W3/c4m/`: `runV.summary` and `runP.out` read in part (the rows compared below); the other files
(`cm.c`, `loose.py`, `lytest.py`, `s0test.py`, `abe.py`, `apblock.py`, `pairs.py`, the run outputs) **not read**; none of
the author's code was used. My programs: `W3/c4m-ref/` (`loose.py`, `blocks.c`, `block2.c`, `maxcarry.c`, `stmts.c`).

## 2. The proofs, step by step

- **Lemma 0 (the lift).** H_y(x) = (Z − y³)/B with Z = n³ mod BN is canonical: no arc and no choice enters; it is defined
  for every pair, carry or not, y = 0 included (H = Z/B). B | Z − y³ because Z − y³ ≡ BT (mod BN); H ≡ T (mod N); a
  window value v puts H in [(vN − y³)/B, ((v+1)N − y³)/B), length U; U < N (B ≥ 2). ✓ Every later statement uses only
  this. 
- **Identity.** Σc = 0, Σcx = β(x₁ − x₂) + α(x₃ − x₂) = 0, Σcx² = αβh(x₃ − x₁) = Q, Σcx³ = αβh(x₃ − x₁)(x₁ + x₂ + x₃) = QS:
  checked by expansion. ✓
- **Lemma LY.** ΣcᵢT(xᵢ, y) = B²QS + 3ByQ ✓; z ≡ that (mod N), B | N gives B | z and z′ ≡ BQS + 3Qy (mod U) ✓;
  z = β(H₁ − H₂) + α(H₃ − H₂) with |Hᵢ − H₂| < U gives |z| < PU, |z′| < P·b^e, strict ✓. It needs only equal windows
  of the three prefixes at y. Any e, any triple (progression or not). ✓
- **Corollary LY0.** g | z′ and the g solutions per v are right. **Defect 1 (wording):** "|Ω| = g(2⌊(P−1)/g⌋ + 1)" is
  only "≤": two v in (−P, P) that are congruent mod B give the same solutions when 2P − 1 > B. Smallest case: b = 7,
  s = 1, e = 0, prefixes 1, 2, 6 (P = 5, g = 1): the formula gives 9 > B = 7 ≥ |Ω|. The bound |Y| ≤ g(2⌊(P−1)/g⌋ + 1)
  ≤ 2(P − 1) + g, which is all that is used later, holds. The progression case ✓.
- **Lemma AF.** z′ a multiple of g ≥ P in (−P, P) is 0; z = 0 is collinearity. ✓
- **Theorem G0.** Σᵢ(x_{i+2} − xᵢ) = x_K + x_{K−1} − x₂ − x₁ ≤ 2(x_K − x₁) < 2U = 2B (e = 0) gives a consecutive triple
  of span w < 2B/(K − 2) (the least one; any consecutive triple with that property works); P = w/h ≤ w; LY0;
  K/(K − 2) ≤ 3. ✓ The quantifiers: K ≥ 3 (K = 2 is not covered and not claimed); g is the g of THAT triple. The
  sentence on (M): for rectangles in which that triple has g ≤ μb^s/K, |X||Y| < (12 + μ)b^s. ✓
- **Theorem S0.** (a) P ≤ x₃ − x₁ ≤ k/3 gives 3(P − 1) < k; g ≤ P − 1 would give k ≤ 3(P − 1) by LY0; so g ≥ P and AF. ✓
  (b) consecutive triples span ≤ k/3; overlapping collinear triples give one line. ✓ (c) the J − 1 gaps exceed k/6 and
  sum to < B. ✓ Note that blocks of ≥ 3 prefixes need k ≥ 12 (two gaps ≥ 1, each ≤ k/6).
- **Lemma AB.** Λ = λM ∈ ℤ; T(x′₀ + Mt) − T(x′₀) = 3Mtỹ² + 3M²t²Bỹ + M³t³B² (from (ỹ + MtB)³ − ỹ³) ✓; mod B, Λt ≡ 3My²t;
  a combination of the t equal to 1 gives Λ ≡ 3My² ✓; |Λ|R < U (one interval) ✓; at e = 0 the carry criterion and
  ‖3My²/B‖ < 1/R ✓.
- **Corollary C0.** AB with a pair (R = 1): both directions ✓, for every y, including gcd(3y, b) > 1 and y = 0 (then
  3My² = 0: no carry, as W1 of C4-QT). H(x′) − H(x) ∈ {ρ, ρ − B}: |Λ| < B and Λ ≡ ρ ✓. **C0′:** gcd over y of
  gcd(B, 3y²) = gcd(B, 3·gcd(Y)²) (gcd of squares = square of gcd) ✓; one class iff for d = M(X) ✓.
- **Proposition LT.** With N = B² at e = 0, B² | 3dỹ² + 3d²Bỹ; the case split a₁ ≠ a₂ / a₁ = a₂ gives (i), (ii) for
  every pair; at a pair realising α_p = v_p(M(X′)) and γ_p, adding gives α_p + γ_p ≥ n − 2t/3; product over p | b and
  the count of multiples of G in an interval of length B. ✓ (3^(2/3) from p = 3 only.) No window condition is used.
- **Theorem S0+.** |X|k = Jk + Σ(|Xⱼ| − 1)k; Jk < 7B; 2-blocks < 7B; on blocks of ≥ 3, Yⱼ⁰ carry-free (S0 (b) + AB),
  LT, (|Xⱼ| − 1) ≤ Rⱼ, Σ span < B; 7 + 7 + (3^(2/3) + 1) = 17.08 < 17.1. ✓ The Corollary (|Yⱼ^c| ≤ CMⱼ ⇒ 17.1 + C) ✓.
- **(M0-cc) ⇒ (M) at e = 0 with 17.1 + C:** exact, by S0+ (it bounds every (W\*) rectangle, carry or not). ✓

## 3. My tests (the M4; programs and outputs in `W3/c4m-ref/`; none of the author's code)

- **Loose end** (`loose.py`, `loose.out`, ivory, 3 s): pinned b = 26 (L = 5, s = 2, e = 1): the window class of x = 697 at
  Y = {0, 338} has 326 prefixes; its closure is exactly {0, 338}; each column has ONE cube class; (C) holds in neither
  column. The author's 26 × 3 (Y = {0, 225, 226}): a (W\*) rectangle, column 0 one cube class, columns 225 and 226 26
  classes each (a carry, m = 26), closure {0, 225, 226}, and exactly 26 prefixes share its windows.
- **Can blocks of ≥ 3 prefixes occur?** (`blocks.c` direct; `block2.c` reduced.) `blocks.c`: every triple
  x, x + g₁, x + g₁ + g₂ of valid prefixes with g₁, g₂ ≤ B/6, k = number of suffixes with three equal windows (so the
  triple × those suffixes is the largest (W\*) rectangle on these prefixes): (1, 0) b = 6 … 216 (21 bases) and (2, 0)
  b = 4 … 12, (3, 0) b = 4, 6 with all gap pairs; progressions only at (1, 0) b = 256 … 1000 (9 bases), (2, 0) b = 16 … 40
  (9), (3, 0) b = 8, 9, 10. A block triple needs max(g₁, g₂) ≤ k/6: **none anywhere**; the largest k/(6 max gap) is 0.22.
  `block2.c` uses S0 (a)'s own reduction (g = gcd(3Q, B) ≥ P and Y inside the subgroup 3Qy ≡ 0 of size g, so g ≥ 6·max
  gap is necessary) to make the search exhaustive over ALL gap pairs ≤ B/6 and all x: (1, 0) every b = 7 … 675,
  (2, 0) every b = 4 … 45, (3, 0) every b = 3 … 12, (4, 0) b = 3 … 6: **no block triple**; largest k/(6 max gap) on the gcd-filtered pairs 0.22. So Theorem S0 (a), (b) and the block
  sum of S0+ are vacuous in all these ranges, and there S0+ already gives |X||Y| < 14·b^s (6B + k + k·(number of
  two-prefix blocks) < 13B + k). Consequence for the record: (M0-cc) is open only through blocks that no computation
  has produced; a proof that blocks of ≥ 3 prefixes cannot exist at e = 0 would prove (M) at e = 0 with constant 14.
- **All statements on every maximal (W\*) rectangle** (`stmts.c`/`stmts2.c`, closure of the window classes as in
  `maxcarry.c`; for each rectangle every pair and every triple of its prefixes and every column):
  parameter sets (s, e) and b: (1, 0) b = 7, 9, 16, 27, 49, 64, 81, 120, 128, 216, 243, 343; (2, 0) b = 6, 7, 8, 9, 12; (3, 0)
  b = 3, 4, 6; (1, 1) b = 8, 9, 16, 27, 49; (2, 1) b = 3, 4, 7, 9; (1, 2) b = 7 (primes 2, 3 to the 7th/5th power, 7 to the
  3rd, e = 0, 1, 2). Every maximal rectangle (up to 643,275 per set), every pair and triple of its prefixes, every
  column: 6.7·10⁶ triple-columns at (1, 0) b = 343, 5.8·10⁷ at (1, 1) b = 49. **0 failures** of Lemma LY (bound and
  congruence, every e), LY0, AF, AB (pairs, every e), C0 (both directions and the set {ρ, ρ − B}), G0 (on 13,000+
  rectangles with K ≥ 3), S0 (c), LT (every (C\*)-class of ≥ 2 prefixes), and of S0+ (no block occurs). No block of ≥ 3
  prefixes in any of them. Mutants (each must fail, and does): LY with |z′| < (P − 1)b^e (up to 12,740 failures per
  set); AB mod U at e ≥ 1 (up to 281,827); G0 with the pigeonhole "least consecutive span < B/(K − 2)" (fails at every
  e = 0 set, up to 166 rectangles); LT with |Y| ≤ M/2 + 1 (3 classes per set); C0 with y in place of y² (did NOT fail: no pair in a rectangle separates y from y²; the mutants "y dropped" (2,111 and 7,747 failures at (1, 0) b = 49 and (2, 0) b = 9) and "difference = ρ only" (629 and 1,268) fail, `runI.out`).
  Mutants that did NOT fail (they test nothing in these ranges, and I say so): G0 with constant 4, with g of the worst
  consecutive triple, with g dropped, with k ≤ (w − 1) + g, with gcd(Q, B): the G0 inequality is far from tight here
  (largest k/(2(w − 1) + g) = 0.67, largest Kk/(12B + Kg) = 0.076); LY0 with gcd(Q, B); C0 without the 3 (no pair
  with v₃(My²) = v₃(B) − 1 occurs in a rectangle); LT with M + 1 (largest (k − 1)/M = 0.67).
- **Spot checks of the author's carry maxima** (`maxcarry.c`, largest carry rectangle with both sides ≥ 2 by closure,
  at sets the author did not compare): (1, 0) b = 120: 2 × 11 = 22; b = 300: 2 × 15 = 30; (1, 1) b = 45: 22 × 3 = 66; (2, 0)
  b = 25: 12 × 6 = 72; (2, 1) b = 12: 24 × 2 = 48; (3, 0) b = 4: 6 × 2; b = 5: 2 × 11; b = 6: 12 × 4 = 48: **all eight equal to
  `runV.summary`**. Also pinned b = 7, 9, 14 and (1, 0) b = 24 equal. (1, 1) b = 80 overflowed my hash table; (2, 0)
  b = 30, (2, 1) b = 14, (3, 0) b = 9 and (3, 1) were stopped by me unfinished (§6).

## 4. Defects and remarks

1. **Corollary LY0, wording.** "|Ω| = g·(2⌊(P − 1)/g⌋ + 1)" is false when 2P − 1 > b^s (two admissible v congruent
   mod b^s give the same solutions); smallest case b = 7, s = 1, e = 0, prefixes 1, 2, 6 (P = 5, g = 1): 9 > 7 ≥ |Ω|.
   Repair: "≤". Nothing later uses the equality.
2. **Theorem S0 and its uses are vacuous in every range searched** (§3): no (W\*) rectangle at e = 0 contains a block of
   ≥ 3 prefixes — not only in the author's ranges (which the author says) but in exhaustive searches over all triples
   at s = 1 up to b = 675, s = 2 up to b = 45, s = 3 up to b = 12, s = 4 up to b = 6, with progressions and all gap
   pairs. Theorems S0, S0+ and Corollary are proved, but the test of their block parts exercised nothing. What this
   changes: in these ranges (M0-cc) holds trivially and S0+ gives |X||Y| < 14·b^s; (M0-cc) is open only for blocks that
   no search has produced, and "no block of ≥ 3 prefixes exists at e = 0" would by itself prove (M) at e = 0.
3. **The G0 bound is far from tight** (largest Kk/(12b^s + Kg) = 0.076, largest k/(2(w − 1) + g) = 0.67): mutants that
   weaken its constants do not fail in any computable range; only the pigeonhole step (span < 2b^s/(K − 2)) is sharp
   enough for a mutant to fail. Not a defect of the proof.

## 5. What the record may state (the sentences I would sign)

- **Loose end [C]:** at pinned b = 26 the 326 × 2 rectangle (Y = {0, 338}) contains no carry (one cube class per column;
  a (C\*) but not a (C) rectangle); the 26 × 3 rectangle Y = {0, 225, 226} contains carries (26 classes in two columns).
- **Lemma 0, Lemma LY, Lemma AF, Lemma AB, Corollaries C0, C0′, Proposition LT, Theorems G0, S0, S0+:** proved as
  stated (LY and the congruence part of AB at every e; the rest at e = 0); Corollary LY0 with "≤" in place of "=".
- **(M0-cc) with constant C implies (M) at e = 0 with constant 17.1 + C** (exact). [C] No block of ≥ 3 prefixes occurs
  in any (W\*) rectangle in the ranges of §3, so there (M0-cc) holds vacuously; whether such blocks exist at all is
  the open question to which (M) at e = 0 reduces. (M) itself, (M0-cc) and anything at e = 1 beyond LY and AB are open.

## 6. Not covered; slips; what runs

**Not covered.** The largest carry rectangle at pinned b = 26 (the full closure is too large for my program; only the
author's 26 × 3 was verified, and the 326 × 2); the author's (1, 1) b = 80 and (2, 0) b = 30 maxima (my closure
overflowed or I stopped it); pinned s ≥ 3; e = 1 beyond LY and the congruence of AB; any proof of (M0-cc) or of the
non-existence of blocks; the [J] parts.

**Slips.** (1) Three times I stopped my own shell drivers (runD 34998, runD2 35786, runE 34999, runG 36380) to free a
slot; their current children (block2 at b = 602, 675, 45, 12) were seen with `ps`, not recorded at start; two of them
ended by themselves between my `ps` and my `kill`, so the kill reported "no such process"; children maxcarry 36152 ((2, 0) b = 30), 36603 ((2, 1) b = 14) and 36829 ((3, 0) b = 9, with its driver runJ 36825, recorded)
I stopped by PIDs read from `ps`. (2) A first `maxcarry` compile used a nested function (not
supported on the M4's compiler); fixed. (3) `stmts.c` was extended three times while runs were going (binaries
stmts, stmts2, stmts3, stmts4 on the M4); the file `stmts.c` in `W3/c4m-ref/` is the last version (= stmts4), whose
outputs are a superset of the earlier ones. (4) `loose.py` ran on ivory (3 s, nice 19, address cap, timeout, load 0.13).

**What runs:** nothing of mine (checked 03:17 UTC on the M4 and on ivory). Outputs copied into `W3/c4m-ref/`.
