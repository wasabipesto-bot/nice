# Referee report on Z12/N2-ODD-PRIME-POWERS.md §2 (Lemmas 2.1 to 2.10)

Independent referee, one agent, alone. Working files: `Z12/n2-ref/`.

## State and next step

- 2026-12-24 12:24 UTC (`date -u`): file created. Read: `TOOLS/IVORY-RULES.md`, §0, §1 and §2 up to Lemma 2.7 of the report.
  Next: read the rest of §2, CONSEQUENCES.md §3 N2, then write own checks.
- 2026-12-24 12:27 UTC (`date -u`): read all of §2 and CONSEQUENCES.md §3 N2; refereed every proof by hand (notes to follow). Looked up
  only the statement shape of the package's `IntegralEntropy.Cover` / `IntegralCover.dual_cover` to confirm what
  Lemma 2.10 must deliver. Next: own exhaustive checks (`n2-ref/`) on the M4.
- 2026-12-24 12:31 UTC (`date -u`): `n2-ref/ref.py` written; smoke run (L21, L23, mutations) on the M4 clean. Two detached jobs started
  on the M4 at 12:30 UTC in `~/claude/z12-n2-ref/` (PIDs 14071 = parts L22 L24 L25 L26, 14073 = parts L27 L28 L29
  L210; end markers `A.done`, `B.done`). Next: write the per-lemma notes, then read the markers once.
- 2026-12-24 12:31 UTC (`date -u`): job B finished (12:31 UTC; output copied to `n2-ref/B.out`), job A still running at the one
  look. Next: write verdicts and notes; read A's marker once more after that.
- 2026-12-24 12:34 UTC (`date -u`): done. Job A stopped at part L24 with a type error of mine (b^(L−2) for L = 1 is a fraction), after
  L22 had completed; fixed and parts L24 L25 L26 rerun as job A2 (PID 14180, 12:33 to 12:33 UTC). All outputs copied
  to `n2-ref/` (`smoke.out`, `A1.out` = L22, `A2.out`, `B.out`). Verdict: all ten lemmas and their parts proved
  as stated; two editorial points. Nothing of mine runs on the M4 or ivory (checked by PID and `ps`). The marker of
  job A was read twice (once before it finished, once after) and A2's once. Next step: none of mine.

## Verdict table

Numbering is the report's: §2.1 holds Lemma 2.1, §2.2 Lemma 2.2, §2.3 Lemmas 2.3 and 2.4, §2.4 Lemma 2.5, §2.5
Lemma 2.6, §2.6 Lemma 2.7, §2.7 Lemma 2.8, §2.8 Lemma 2.9 and Corollary 2.9′, §2.10 Lemma 2.10 (§2.9 is a [J]
paragraph with no lemma and is not refereed). Checks: `n2-ref/ref.py` (mine; outputs `n2-ref/A1.out`, `n2-ref/A2.out`, `n2-ref/B.out`,
`n2-ref/smoke.out`).

| Lemma | Verdict | Remark (details below) |
|---|---|---|
| 2.1 (i), (ii), (iii) and the table | proved as stated | 40,080 pairs (p, a) checked, 0 failures |
| 2.2 (four bands) | proved as stated | fourth band recomputed from the definitions: real for b ≡ 0 (mod 5); exact interval endpoints checked for 2 ≤ b ≤ 1200, 0 failures |
| 2.3 (digit-sum class) | proved as stated | incl. the parenthetical for b ≡ 3 (mod 4) |
| 2.4 (size of the sieve) | proved as stated | exact counts for b ≤ 1200, see enumerations |
| 2.5 (a) to (d) | proved as stated | reading u₁, u₂ as natural numbers (as in the package); see note |
| 2.6 (alphabet sum) | proved as stated | needs b ≥ 2 only; sharp (equality at b = 2, x = 1/20) |
| 2.7 (count by valuations) | proved as stated | every step re-derived; F2 correct incl. p = 3 cubes; factor 2 against `startCost` proved; 658 exhaustive cases, 0 violations |
| 2.8 (a) to (h) | proved as stated | all eight parts; finite checks for p ∈ {2, 3, 5, 7} |
| 2.9 | proved as stated | √12 at p = 3 correct and not attained (max N/√(12p^t) = 1/√3) |
| Corollary 2.9′ | proved as stated | √(12/p) ≤ 2 with equality at p = 3: the package's constant 2 survives, under X² ≤ K |
| 2.10 (the net) | proved as stated | no arithmetic condition on b; only b ≥ N(t, δ, ε), as in the package |

No lemma is "not proved" and none needed a repair of substance. Two editorial points (not gaps) are in the notes to
2.5 and to the §2.6 preamble.

## Notes per lemma

**2.1.** (i) b odd ⟹ b mod 4 ∈ {1, 3}, and p^a ≡ 3 (mod 4) iff p ≡ 3 (mod 4) and a odd: correct. (ii) the order of
p mod 5 is 1, 2, 4, 4 for p ≡ 1, 4, 2, 3: correct. (iii) I recomputed every row by p mod 20 (the eight residues
coprime to 20, plus p = 5): p ≡ 1, 11 die by (ii); 19 needs a even and a odd; 9 gives a odd, b ≡ 4; 13 and 17 give
4 ∤ a, b ≡ ±2 (a odd), 4 (a ≡ 2 mod 4); 3 and 7 give a ≡ 2 (mod 4), b ≡ 4. p = 3 falls in the row "3, 7": only
a ≡ 2 (mod 4) (9, 729, 59049, …), all ≡ 4 (mod 5): correct. p = 5 ≡ 1 (mod 4): every a; and since 5 ∤ p for every
other p, the powers of 5 are the only admissible odd prime powers with b ≡ 0 (mod 5): correct. Prime bases: an odd
prime p is admissible iff p = 5 or p ≡ 9, 13, 17 (mod 20) (checked to 5000, 0 exceptions). The report says "every
prime p ≡ 9, 13, 17 (mod 20) is itself an admissible base", which is true; b = 5 is the other prime base.

**2.2.** Recomputed from the definitions len(m) = #digits, L = ⌊(b + 3)/5⌋ (the report's `rootLen`, line 182). With
ℓ = len n: len n² ∈ {2ℓ−1, 2ℓ}, len n³ ∈ {3ℓ−2, 3ℓ−1, 3ℓ}; len n² = 2ℓ−1 ⟹ n < b^(ℓ−1/2) ⟹ len n³ ≤ 3ℓ−1, and
len n² = 2ℓ ⟹ n ≥ b^(ℓ−1/2) ⟹ len n³ ≥ 3ℓ−1. Four pairs, sums 5ℓ−3, …, 5ℓ, residues 2, 3, 4, 0 mod 5, and
⌊(b+3)/5⌋ = ℓ in all four. So the fourth band (2L, 3L, b = 5L) exists exactly when b ≡ 0 (mod 5); for b = 5^a it is
the only band; for b ≡ 1 (mod 5) there is none. Each interval is the exact conjunction of the two length
conditions (real exponents L−1, L−2/3, L−1/2, L−1/3, L). Smallest cases: b = 3 (case 2) has the empty interval
[3^(1/3), 3^(1/2)) — harmless, since the lemma only describes n that exist. The program finds I_b by bisection on
the monotone f(n) = len n² + len n³ without using L and compares with integer endpoints computed from the table
(⌈·^(1/3)⌉, ⌈√·⌉ exactly). The consumer table: I re-did each inequality in case 4 (b = 5L, t = 2L, u = 3L), all
true, and confirmed by `grep` (text only) that `legal_bands` has 18 lines in 11 files = declaration, one
`#print axioms` line, 16 calls in 10 files, and that every calling declaration appears in the table. Whether the
Lean goals are the inequalities written there is the author's reading [L]; not refereed.

**2.3.** b(b−1)/2 = b·(m/2) ≡ m/2 (mod m) since b ≡ 1 (mod m); with m = 4w, r = 2w − 1,
r²(r+1) = 8w³ − 8w² + 2w ≡ 2w: correct. The parenthetical (b ≡ 3 mod 4: m/2 odd, n²(n+1) even, m even): correct.

**2.4.** β ≥ b^(1/6)α ≥ 2α needs b ≥ 64: correct. #integers in [α, β) ≥ β − α − 1 ≥ α − 1; N consecutive integers
contain ≥ ⌊N/m⌋ of every class; ⌊N/m⌋ > N/m − 1 ≥ (b^(L−1) − 1)/(b−1) − 1 ≥ b^(L−2) − 1 using b^(L−2) ≥ 1 (L ≥ 2 ⟺
b ≥ 7); integrality gives ≥ b^(L−2). All steps correct; Lemma 2.3 puts these n in A_b.

**2.5.** (a) trivial. (b) reduced denominator divides d, so ≤ H and prime to p; i = 0 gives 0/1, in F_p(b) since
H ≥ d ≥ 1. (c) b − 1 ≡ −1 (mod p). (d) q = p^i d, p^i ≤ H ≤ b^k ⟹ p^i ∣ b^k; r·b^k/q = r·w/d = j/d + z: correct for
every integer r and k ≥ 0. Editorial point: F_p(b) is written with "u₁ < u₂" and no sign; part (a)'s
"0 ≤ u₁/u₂" needs u₁ ≥ 0, i.e. u₁, u₂ ∈ ℕ, as in the package's `fractions`. Read that way, proved as stated.

**2.6.** x ∉ ℤ from 0 < 1/(10b) ≤ |x| ≤ 1/2. |S| = |sin πbx|/sin π|x|. Case |x|b ≥ 1: Jordan's inequality,
|S| ≤ b/2. Case y = |x|b < 1: g(t) = sin t/t decreasing on (0, π] (h = t cos t − sin t, h′ = −t sin t ≤ 0), so
|S|/b = g(πy)/g(πy/b) ≤ g(πy)/g(πy/2) = cos(πy/2) ≤ cos(π/20) as y ≥ 1/10. Numerics: π/20 = 0.15708 ∈ (0.157,
0.1571); using the lower end in −t²/2 and the upper end in t⁴/24 gives an upper bound 0.98770 < 0.9878: correct
direction. The only condition is b ≥ 2 (for b = 1, |S| = 1 > cos(π/20)·1); no parity. Equality at b = 2,
x = 1/20 (|1 + e(1/20)| = 2cos(π/20)), so the constant cos(π/20) cannot be lowered.

**2.7.** Re-derived line by line.
- F1 (linear congruence over a full residue system: 0 or gcd(μ, b) solutions), F2 (unit group mod p^e cyclic for
  odd p; y^r = w has 0 or gcd(r, φ(p^e)) solutions, ≤ 2 for squares, ≤ 3 for cubes — for p = 3 the gcd is 3 when
  e ≥ 2 and 1 when e = 1; for p ≡ 1 (mod 3) it is 3, else 1), F3 (3(j−1) ≤ a−1 from j − 1 < a/3, hence
  p^(j−1) ≤ p^(2j−2) ≤ p^(a−j) = b/q, using j ≥ 1): all correct.
- Regular: three classes mod p^j, each with p^(a−j) = b/q members in [0, b) (j ≤ a); the third class is empty for
  p = 3 (3x − 2 ≡ 1 mod 3): correct, ≤ 3b/q irregular. Regular ⟹ v(x₀), v(x₀ − 1), v(3x₀ − 2) ≤ j − 1.
- Non-units (the brief's point): handled by the valuation reduction. For a regular x₀ with e = v(x₀): 2e ≤ 2j − 2
  ≤ a − 1 and 3e ≤ a − 1 (F3), so x₀² ≡ d forces v(d) = 2e (d ≠ 0), and y = x₀/p^e is a unit root of y² ≡ d′
  (mod p^(a−2e)), a − 2e ≥ 1; ≤ 2 classes mod p^(a−2e) among y < p^(a−e) gives ≤ 2p^e. Cubes: ≤ 3p^(2e). Both
  bounds are attained (my census over 24 bases: square fibre = 2p^(j−1) at every base except 3, 9, 27, where it is
  1; cube fibre = 3p^(2j−2) at 9, 13, 19, 27, 37, 169, 243, 729; below the bound at 81, 625, 2187 (9/27, 25/75,
  81/243), equal to 1 for p ≡ 2 (mod 3), and 2 at 7, 49, 343, where the two excluded classes x ≡ 1 and x ≡ 3
  (mod 7) meet both cosets of the cubes — never above the bound).
- (i) v(x₀²(x₀ − 1)) ≤ 2(j − 1) < a: correct. First-digit total (b/q)(3 + 5m): correct.
- One more digit: ⌊n²/b^k⌋ and ⌊n³/b^k⌋ expansions correct (k ≥ 1 kills b^k z² and the higher terms mod b);
  the three gcds: gcd(2x₀, b) = p^v(x₀) ≤ p^(j−1); gcd(3x₀², b) ≤ 3p^(2j−2) (3 only for p = 3); gcd(x₀(3x₀ − 2), b)
  ≤ p^(j−1) because p ∣ x₀ makes 3x₀ − 2 a unit. Total ≤ (b/q)(4|D| + 1) ≤ (b/q)(8k + 1 + 4m): correct. My program
  checks the per-node bound and the finer gcd form at every good node reached; 0 violations.
- Induction and the closed form: 3 + 5m + Σ_{i<k}(8i + 1 + 4m) = 4k² − 3k + 2 + (4k + 1)m: correct.
- The factor 2: 2·startCost − C = 5k − 2 + 5m ≥ 0 for k ≥ 1, so C ≤ 2·startCost, and 2^⌊s/3⌋ ≤ b^(1/3) ≤ q with
  s = ⌊log₂ b⌋: correct. C/startCost → 2 (sup 1.9875 on my grid), so the factor 2 cannot be replaced by a smaller
  constant with this C. The propagation into `mean_start` (3 → 6) and `inventory_start` (1000 → 2000) is the
  author's [J] and is not refereed.
- "p = 3 enters at two places only": the regularity class 3x₀ − 2 and gcd(3x₀², b). F2 also differs for p = 3
  (gcd(3, φ) = 3 always for e ≥ 2) but the bound 3 is used uniformly, so the statement stands.

**2.8.** (a) clear. (b) valuations, x or y = 0 trivial. (c) q ∤ x ⟹ x ≠ 0, v(x) ≤ i − 1; v(z) ≥ 3i − 2(i − 1) =
i + 2 (B = 0 forces z = 0). (d) v(a) + v(R) ≥ v(a) + v(u) + 1 ≥ v(M) + 1. (e) comparability of M/g and R. (f) A ∣ W
makes A a p-scale; v(am) ≤ v(A) + v(T) − 2 ≤ v(W) − 2. (g) v(g) < v(T) since g ≤ q < T; a = 0 gives 0/1; R is
unused (harmless). (h) R⁵ ∤ m, d; (R⁵)³ ∣ G; G ∣ md·3qj ⟹ R⁵ ≤ 3qj ≤ 3R⁴ < R⁵ for R ≥ 4. All correct, for every
prime p. These are the c2 facts; none involves p = 2 or 3 specially.

**2.9.** p ≥ 5: p ∣ v ⟹ N = 1; p ∤ v ⟹ x(x − c) ≡ 0, one factor divisible by p^⌈t/2⌉, N ≤ 2p^⌊t/2⌋. p = 3: 3 ∤ u ⟹
N = 1; 3 ∣ u ⟹ 3 ∤ v, condition mod 3^(t−1) with the unit v, ≤ 2·3^⌊(t−1)/2⌋ residues (1 when t = 1), times 3
lifts. 6·3^((t−1)/2) = √12·3^(t/2): correct. The N = 1 subcases also satisfy the √12 form. Sharpness as the
author says: attained at even t for p = 3 (6/6, 18/18) and odd t for p ≥ 5 (2/2, 10/10); the √12 form itself is
never attained in my range (max N/√(12p^t) = 0.5774 = 1/√3).

**2.9′.** w = min(v(u), v(v)) finite because NOT(B ∣ uK ∧ B ∣ vK) excludes u = v = 0; the hypothesis is
w + κ < e, so t = e − w ≥ κ + 1; the count is p^(e−t)·N ≤ B√12·p^(−(κ+1)/2) ≤ (√(12/p))·B/X ≤ 2B/X. Correct;
the slack factor √(12/p) ≤ 2 is an equality at p = 3, so √12 is exactly absorbed and the package's constant 2
stands with the weaker hypothesis X² ≤ K (package: 2X² ≤ K). Exhaustively the corollary held even with X² = pK
in my range (an observation, not a claim of the report).

**2.10.** Checked step by step against the package's `Cover` (`IntegralEntropy.lean`: 0 ∈ A, bounded, and
Σ_x ‖𝒟_j f(x) − u(x)‖ ≤ |G|·δ for j ≤ t; looked up as text for the statement shape only).
- Choice of D (log(2D|Q|)/D → 0) and N: fine; N ≥ D gives ⌊b/D⌋ ≥ 1 block; blocks have sizes D, …, 2D − 1.
- Step 1: exactly b^(j−1) of the h ∈ G^j satisfy x + Σ_{i∈ω₀} h_i = y for non-empty ω₀; |M| ≤ K^(|s|−1)/b. Correct.
- Step 2: Σ_{a∈β} E_β(a) = 0 exactly; ‖E_β(a)‖₂ ≤ 2|β|C/√b uses |g| ≤ 1 (Q inside the disc, column not yet
  replaced); greedy Re⟨T, E⟩ ≤ 0; ‖T‖² ≤ #blocks·(2SC)²/b ≤ (2SC)²; T is exactly the difference. Correct.
- Step 3: m = 2^j − 1 < 2^t; telescoping with factors of modulus ≤ 1 gives mηb; column replacement with
  K = S ≥ 1, C = S^(m−1), change ≤ 2S^m√b ≤ ηb by (2(2D)^(2^t))² ≤ Nη² ≤ bη²; total 2mηb ≤ δb. Radial
  projection into the closed disc is 1-Lipschitz and fixes 𝒟_j f(x) (|𝒟_j f| ≤ 1). j = 0 handled. Correct.
- Step 4: |𝒜| ≤ 1 + (t + 1)(S|Q|)^((b/D)2^t) ≤ (t + 2)(2D|Q|)^((b/D)2^t); log ≤ (ε/2)b + (ε/2)b. Correct.
- "No condition on b": confirmed in the sense that matters — no divisibility, parity or prime-power hypothesis;
  the only hypothesis is b ≥ N(t, δ, ε), which the package's `dual_cover` also has (`N ≤ b`).

**Editorial point, §2.6 preamble (not a lemma).** "For b = p or b = p² no such q exists (both occur in 𝒪: every
prime p ≡ 9, 13, 17 (mod 20))": the parenthesis justifies only b = p. b = p² occurs in 𝒪 for p ≡ 3, 7, 13, 17
(mod 20) (9, 49, 169, 289, …), not for p ≡ 9 (a must be odd). The claim is true; the justification is incomplete.

## Enumerations [C] (`n2-ref/ref.py`, run on the M4 under `nice -n 19`; exact integers unless said)

| Part | Range | Cases | Result |
|---|---|---|---|
| L21: Lemma 2.1 (i), (ii), (iii), b mod 5 per row | odd primes p < 5000, 1 ≤ a ≤ 60 | 40,080 | 0 failures; odd prime bases = {5} ∪ {p ≡ 9, 13, 17 mod 20}: 0 exceptions |
| L22: Lemma 2.2, I_b by bisection on f(n) = len n² + len n³ (no L used) vs the table's exact integer endpoints and lengths | 2 ≤ b ≤ 1200 | 1,199 bases (959 with I_b ≠ ∅) | 0 failures; I_b = ∅ exactly for b ≡ 1 (mod 5) and b = 3 |
| L22 brute force: every n < b^(⌊b/5⌋+1) | 2 ≤ b ≤ 16 | all n | 0 failures |
| L23: Lemma 2.3 | b ≡ 1 (mod 4), 5 ≤ b ≤ 200,001; and every residue mod b − 1 for b ≡ 3 (mod 4), b ≤ 2003 | 50,000; 501 | 0 failures; no b ≡ 3 (mod 4) has a class |
| L24: Lemma 2.4, exact \|A_b\| (count of n in I_b in the good classes) vs b^(L−2) | b ≡ 1 (mod 4), b ≢ 1 (mod 5), 64 ≤ b ≤ 1200 | 228 bases | 0 failures; smallest \|A_b\|/b^(L−2) = 5.38 (b = 257); below 64 the bound fails only at b = 5 (\|A_5\| = 0), outside the hypothesis |
| L25: Lemma 2.5 (b), (c), (d) with exact fractions | p ∈ {3, 5, 7}: (b) every i < d < 400, p ∤ d; (c) b = p^a ≤ 343; (d) b = p^a ≤ 343, k ≤ 2, H ≤ min(b^k, 120), every q ≤ H, \|r\| ≤ 25 | 185,296; 584; 2,946,117 | 0 failures |
| L26: Lemma 2.6, closed form (cross-checked against the direct sum for b ≤ 40), floating point | 2 ≤ b ≤ 300 and b ∈ {343, 625, 729, 1001, 2187}; 4,001 grid points of [1/(10b), 1/2] plus t/(10b), both signs | 2,461,304 | max \|S\|/(cos(π/20)·b) = 1.000000000 at b = 2, x = 1/20 (the equality case); never above |
| L27: Lemma 2.7, exact count of n < b^k with W_k(n) not good, by extending only good words digit by digit (digits computed from n², n³ directly, not from the report's formula); 7 sets F per base (∅, {0}, {0,1}, the 3 and the b/4 most frequent first digits of squares and cubes, random 3 and b/2); first-digit sub-claims; the one-more-digit bound at every good regular node | 24 odd prime powers 3 … 2187 (p ∈ {3, 5, 7, 11, 13, 17, 19, 23, 29, 37}; 3^1…3^7, 5^1…5^4, 7^1…7^3, 11², 13², 17²), k up to b^k ≤ 1.5·10⁶ (k ≤ 13 for b = 3) | 658 (b, k, F) | 0 violations; largest q·bad/(b^k C) = 0.7778 (b = 37); 0 violations of the per-node bound (4\|D\| + 1)b/q and of the finer gcd form; all first-digit sub-claims hold |
| L27: C(k, m) ≤ 2·startCost(k, m) | 1 ≤ k < 200, 0 ≤ m < 400 | 79,600 | 0 failures; max ratio 1.9875 |
| L27: 2^⌊⌊log₂ b⌋/3⌋ ≤ q = p^⌈a/3⌉ | odd p < 200, b ≤ 10⁶⁰ | all | 0 failures |
| L28: Lemma 2.8 (a)–(h) | p ∈ {2, 3, 5, 7}, small exponents, integers in boxes of radius 20–60; (h) in valuation form with G = R^15 | (a) 144, (b) 937,024, (c) 3,257,400, (d) 267,624, (e) 29,900, (f) 83,964, (g) 742,800, (h) 50,000,069 | 0 failures |
| L29: Lemma 2.9, N for every (u, v) mod p^t | p^t ∈ {3, 9, 27, 81, 243, 5, 25, 125, 7, 49, 11, 121, 13, 169, 17, 19, 23, 29, 31} | 123,248 primitive pairs | 0 failures; max N/bound: 3/6, 6/6, 9/18, 18/18, 27/54 (p = 3, t = 1…5), 2/2, 5/10, 10/10 (p = 5), 2/2, 7/14, 2/2, 11/22, 2/2, 13/26, 2/2 ×5; max N/√(12p^t) = 0.5774 |
| L29′: Corollary 2.9′ with X² = K exactly, 0 ≤ κ ≤ t + 1 | same moduli as B = p^e | 457,192 | 0 failures |
| L210: Step 2 greedy rounding on random M (\|M\| ≤ C/b), random g in the disc, blocks D … 2D − 1 | 3 ≤ b ≤ 60, 1 ≤ D ≤ 6, 4 trials each | 1,368 | 0 failures (a greedy choice with Re⟨T, E⟩ ≤ 0 always existed; T equals the difference); max ℓ¹/(2SC√b) = 0.103 |
| L210: Step 1 matrix identity and \|M\| ≤ K^(\|s\|−1)/b, j = 2 | b ∈ {3, …, 6}, every ω₀, x | 54 | 0 failures |

**Mutation tests (each must be rejected, and was):**
- Lemma 2.2 with the package's three bands only (no case 4): rejected at 40 bases in 2 … 200, all ≡ 0 (mod 5) (5, 10, 15, …).
- Lemma 2.7's cube fibre with 2p^(2j−2) instead of 3p^(2j−2): rejected at b = 13, 19, 9, 27, 243.
- Lemma 2.9 at p = 3 with the p ≥ 5 bound 2·3^⌊t/2⌋: 1,514 violations in 59,048 pairs.
- Lemma 2.3 with r = (b − 1)/2 instead of (b − 3)/2: rejected at all 500 bases tried.

I read `Z12/n2/check.py`'s ranges only in the report's text (end of §2.8), after writing mine: my ranges are
larger for 2.2 (the author did not check 2.2 by exhaustion), 2.4 (likewise), 2.5, 2.8, 2.10 (likewise none), 2.7
(24 bases vs 16, 658 cases vs 344), larger for 2.3 (50,000 bases vs 4,999), and of the same order for 2.6 and 2.9. Where both measured the same quantity
the numbers agree (Lemma 2.9: identical maxima and 0.577; Lemma 2.7 fibres attained).

## Not covered

- Everything labelled [L] or [J] in §2: whether each Lean goal of the 16 `legal_bands` consumers is the inequality
  the table writes; whether `low_failures`'s consumers use only the count (so that the factor 2 is all that
  changes in `mean_start`, `inventory_start`); the [J] that no property of "odd denominator" beyond Lemma 2.5 (a)
  is consumed; whether `active_count`'s callers satisfy X² ≤ K; §2.9 (sizes) entirely.
- §1, §3, §4, and the outside package and paper (as instructed).
- Lemma 2.10 is an existence statement with non-explicit N; only Steps 1 and 2 were tested on instances. Lemma 2.6
  was tested on a floating grid (the proof is what carries it).
- Finite checks cannot reach the asymptotic regime of Lemmas 2.4, 2.7 at large b; for those the hand check above
  is the verdict and the enumeration only guards against slips.

## Judgement [J]: weight for N2, and §2 against §0

**Which lemmas carry weight for N2.** N2 (c > 0, B with #nice(b) ≥ c·M(b) for b ∈ 𝒪, b ≥ B) is not proved and §2
does not claim it. Within §2:
- Carry weight (each replaces a step where the dyadic argument genuinely does not transfer): **Lemma 2.7** (the only
  new argument of substance: no scale q with q³ ∣ b exists for b = p, p², and the valuation count replaces it at
  the price of a factor 2); **Lemma 2.10** (no fixed block size divides all large b ∈ 𝒪; uneven blocks with
  size-weighted survivors fix it at no cost in the rate); **Lemma 2.2** (the fourth band is real and is the only
  band for b = 5^a; its weight is in the 16 consumer goals, which are [L]); **Lemma 2.9 / 2.9′** (root counts for
  the low transfer; the √12 at p = 3 is exactly absorbed); **Lemma 2.6** (the alphabet gap without the even split).
- Bookkeeping (true, short, needed only to state things correctly): 2.1 (classification of 𝒪), 2.3 and 2.4 (a
  non-empty digit-sum class and |A_b| ≥ b^(L−2), the same bound as the package's), 2.5 (denominators prime to p),
  2.8 (valuation facts for p-scales).
- What §2 does not touch and N2 needs: the second sub-digit-scale argument with q⁶ ∣ b (`AuxInclusion`, the
  report's D10, which for b = p or p² has no analogue and no replacement yet), the sizes of kind c1b (§2.9 is [J]),
  and the regenerated layer D1 to D6. In my judgement these, not §2, decide N2; the refereed lemmas remove the
  arithmetic obstacles at the leaves the author found, and nothing more.

**Does §2 contradict §0?** No. §0's claims about §2 match: p = 3 only with a ≡ 2 (mod 4) (Lemma 2.1); every power
of 5, b ≡ 0 (mod 5), a fourth band 2L/3L (Lemma 2.2); primes ≡ 9, 13, 17 (mod 20) are bases and have no scale
strictly between 1 and b, and Lemma 2.7 replaces the initialisation by a count by valuations; Lemma 2.6 and Lemma
2.10 need no arithmetic condition on b (2.6 needs b ≥ 2, 2.10 needs b ≥ N(t, δ, ε), the same kind of threshold as
the package's — "no condition at all" is accurate in the sense intended). Two small mismatches of wording, neither
a contradiction: §0 and §2.6 cite only primes as bases without a scale, while b = p² (9, 49, 169, …) is the other
case; and Table C (§1.5) cites §2.6, §2.7, §2.8 by SECTION, whose lemmas are numbered one higher (2.7, 2.8, 2.9),
which is easy to misread.
