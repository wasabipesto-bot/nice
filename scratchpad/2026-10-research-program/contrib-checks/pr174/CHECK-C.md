# CHECK-C: third reading of pull request 174 (short-periods), its non-effective argument, and the junction

## State

- (12:25:08 UTC) Started; read `ASSIGNMENTS-2026-12-26c.md`, `ASSIGNMENTS-2026-12-26.md` lines 9–33, `BRIEF-CHECK.md`, NOTES.md whole.
- (12:27:15 UTC) FINAL. My verdicts and §§1–6 were written before I opened CHECK-A and CHECK-B (opened at 12:27, after the
  verdict table; I then read only their verdict sections). They agree with mine: no gap; K, κ, b₀ not numbers. Referee A
  re-derived 172's two lemmas itself, so for A the verdict is unconditional; mine stays conditional on them, as written.
  Nothing of mine runs; I ran nothing on the M4.

## Verdict

**PROVED AS STATED (non-effective), conditional on pull request 172's two lemmas (its §2 covering lemma and its §3
counts of quadratic near-integers), which are under check in this batch, and on C4.21 §§1–2 as recorded.** I found **no
gap**. The argument is a contradiction along a sequence of bases; every loss absorbed as b^(o(1)) is a divisor-type
quantity of numbers ≤ b^(O(1)), a constant depending on fixed exponents, or a count of choices that is b^(o(1)) along the
sequence; and every final contradiction uses a **fixed** gap in exponents (listed in §2), which no o(1) loss closes. K and
κ are existences: the text gives no value and none can be extracted without making every o(1) explicit. **Written before
I opened CHECK-A or CHECK-B.**

Verdicts per statement:

| Statement | Verdict |
|---|---|
| §1 conventions; (1) the combined phase of gap combinations | proved (λ = 3ℓL²/(bB²), ε = C/B: the y² coefficient of Σw_i(P_y(x_i + d_i) − P_y(x_i)) is 3Σw_i d_i/(bB²)) |
| §2, (2) m ≤ b^(o(1))(B + b + bT²/B) | proved (profile count 3^ω·d^(2/3), targets 2L/d, the case d_i > L_i fixing both cubes mod bT³, 1 + B/T² representatives kept) |
| §3, (3) at s = 1: m ≤ b^(1+o(1)) | proved (the count Σ_z gcd(z, t) ≤ (t²/b)τ(t), 36bτ(t) pairs) |
| §3, (5) Z ≤ b^(o(1)) | proved (selector with coefficients ≤ 4^ω: main term ≥ 2^ω, error < 2^ω; arc C/B, J = ⌊B/(2C)⌋) |
| §3, (3) at 2 ≤ s ≤ 7: m ≤ b^(1/4)B | proved (T ≤ b^(2 − 3/(2(s+1)) + o(1)); at s = 2, T² ≤ b^(3+o(1)) < b^(13/4); s ≥ 3: T² ≤ b^(4+o(1)) < b^(2s − 3/4)) |
| §4, many columns, 2 ≤ s ≤ 7 | **proved as stated, re-derived line by line (§8)**; two harmless slips in intermediate constants (the determinant is < 1/2, not 1/4; 12^(1/3) ≈ 2.29 is rounded to 3), one terse step written out (k/m) |
| §5, α = 1 and no cover at positive S (s = 1) | proved (checked every exponent, below) |
| §6, a repeated distance, spread, (10), (11) | proved |
| §7, interpolation lemma (12) | proved |
| §7, the second denominator (t ≤ b^(o(1))) and one residue mod b (n ≤ b^(1/10 + o(1))) | proved |
| The theorem (∃K for 1 ≤ s ≤ 7; ∃κ at s = 1) | **proved as stated, non-effective**, conditional on 172's §§2–3 |

## 1. The quantifier structure (the main question)

**The statement:** ∃K ∀b ≥ 2 ∀s ∈ {1, …, 7} ∀(X, Y) with (W\*) at e = 1, n ≥ 2: mn ≤ K·b^(1/3)·b^s; and ∃κ > 0 ∃b₀ ∀b ≥ b₀ (s = 1):
mn ≤ b^(4/3 − κ).

**The contradiction (§1).** If no K exists, there are (b_i, s_i, X_i, Y_i) with n_iμ_i → ∞, μ = m/(b^(1/3)B). (i) **Finitely
many s:** pass to a subsequence with s fixed. (ii) **Bounded b:** for each fixed (b, s) the ratio mn/(b^(1/3)B) is at most
(b − 1)·B/b^(1/3) ≤ b^(s+1), so a sequence with ratio → ∞ has b_i → ∞. The constant for small b is the maximum of finitely
many finite numbers over b ≤ b₁ and s ≤ 7; it need not be independent of s, because s ranges over seven values. So
"fails along a sequence ⇒ an absolute K exists" is right, and the K so obtained is max(K_large, max_{b≤b₁, s≤7} b^(s+1)),
with b₁ itself non-effective. (iii) **The κ claim:** if no κ, for each j there are arbitrarily large b with
mn > b^(4/3 − 1/j); choosing b_j increasing gives mn ≥ b^(4/3 − o(1)) along b_j → ∞. Right. The s = 1 case of the K claim
follows from the κ claim (mn ≤ b^(4/3) = b^(1/3)B for b ≥ b₀) and finitely many b < b₀.

**What is fixed before the limit:** s; the exponents η = 1/36 (§4), ρ (§5, chosen once α and S are fixed along a
subsequence), ξ (in each exclusion), λ = 1/4, 9/10 and the degrees l = 3, 1 (§7); the constants of the cited lemmas.
**What varies with b:** the rectangle, m, n, M, q, G, T, the columns chosen, the distance d, the starts, the sites, D, D′.
**The o(1):** "b^(o(1))" means a quantity ≤ b^(ε_i) with ε_i → 0 along the sequence. Each instance is one of: τ(L) or
C^(ω(L)) for L ≤ b^(O(1)) (uniform in L, hence in every divisor, column pair and rectangle: τ(L) ≤ L^(O(1/ln ln L))); counts of
choices bounded by such quantities (selector weights ≤ ω4^ω, bins, approximating rationals with denominators b^(o(1)));
rectangle-dependent quantities that the argument proves to be b^(o(1)) along the subsequence (the span of l + 1 sites, the
Vandermonde D, D′, g_Y, t). The last kind is legitimate in a sequence argument: each is proved ≤ b^(ε) for every fixed
ε > 0 eventually (a diagonal choice of ε_i → 0), and every later step uses it only through an inequality with a fixed
exponent gap. I checked that each use is of that kind. **Where "for every fixed ξ" is turned into "b^(o(1))"** (§6: the
discarded points within b^(o(1)), the bin diameters b^(o(1))), the passage is the standard diagonal one and is right.

**The strict gaps that survive the losses** (each fixed, positive):
- §5, case β ≤ 2: m ≪ b^(3α − 2 − S/2 + 2ρ) against m = b^(α + o(1)): gap 2 − 2α + S/2 − 2ρ > 0 by the choice of ρ.
- §5, case β > 2: exponents 7α/3 − 13/9 + ρ, 1/2 and 2α − 7/6 + ρ against α (2/3 − ρ ≤ α ≤ 1, ρ < 1/50): the gaps are
  α − (7α/3 − 13/9 + ρ) ≥ 1/9 − ρ, α − 1/2 ≥ 1/6 − ρ and α − (2α − 7/6 + ρ) ≥ 1/6 − ρ, all > 0.
- §5, the cover steps: the exceptions are b^(4/3 − α − ρ/3 + o(1)) = o(n): gap ρ/3.
- §6: (d/v)^(1/3) ≤ b^((1 − ξ)/3 + o(1)) = o(n) with n ≥ b^(1/3 − o(1)): gap ξ/3.
- §7, degree three: ‖Du³/b‖ ≤ b^(−7/4 + o(1)) < 1/b: gap 3/4. Degree two: 1/t² ≥ b^(−4/3 − o(1)) > b^(−3/2 + o(1)): gap 1/6.
- §7, final: n ≤ b^(1/10 + o(1)) against n ≥ b^(1/3 − o(1)): gap 7/30.
- §3 (2 ≤ s ≤ 7): at s = 2, (2) gives m ≤ b^(o(1))(B + bT²/B) ≤ b^(2 + o(1)) (T² ≤ b^(3 + o(1))) against m > b^(1/4)B = b^(9/4): gap 1/4;
  for s ≥ 3, bT²/B ≤ b^(5 − s + o(1)) against b^(s + 1/4): gap ≥ 9/4.
- §4 (η = 1/36): (4/3 + η)/3 = 49/108 < 1/2 (gap 5/108); 4/3 + η − 3/2 = −5/36; k/m ≤ b^(5/6 − s/2 + η + o(1)), at s = 2 exponent −5/36.
None of these closes under b^(o(1)) losses.

## 2. The s = 1 chain, step by step (where exponents are chosen and divisor bounds enter)

- **§5.** Subsequence m = b^(α+o(1)), 1/3 ≤ α ≤ 1 ((3) and n ≤ b). Cover at S needs S ≤ 2α − 2/3 (cn ≤ b^(1 − S/2 + o(1)), n ≥ b^(4/3 − α − o(1))).
  A gap d ∈ [b^(S+ρ), b^β]: (1) with L = C = 1, λ = 3d/b³, R = √(2b²/(3d)) ≤ b^(1 − (S+ρ)/2); exceptions per covering
  interval of length b^(1 − S/2): 2^(2/3)Nλ^(1/3) = O(b^(−S/2)d^(1/3)) ≤ b^(4/3 − α − ρ/3) = o(n); so a cover at S + ρ. At most
  (2α − 2/3)/ρ steps, each on a subsequence, c halved each time: fine. No gap: case β ≤ 2 (groups) and β > 2 (one interval,
  then the two closest columns, δ ≤ b^(α − 1/3 + o(1)), the covering in x with R ≤ √b): **every exponent checked** (§1 above).
  No divisor bound enters §5.
- **The exclusion corollary** (end of §5): a combination with L = 1, C ≤ b^(o(1)), ℓ ≥ b^ξ, ℓ^(1/3) = o(n) gives a cover at
  S = ξ (R ≤ b^(1 − ξ/2 + o(1)), exceptions (3ℓ)^(1/3) + 8C + O(C) = o(n), intervals O(1 + C) = b^(o(1))). Right; note that the
  covering lemma is used with Nε = C > 1, which 172's consequence 1 allows (cells of length 1/ε, 12J intervals).
- **§6.** The √b-separated subset has m′ ≥ m/(2b^ξ + 1) for every ξ; its consecutive gaps lie in [b^(1−ξ), 3b²/m′] for a
  fraction ≥ 2/3; bins of length min(b, n³)/ln b: b^(o(1)) bins; in a bin a weight-2 combination has ℓ^(1/3) ≤ n/(ln b)^(1/3) =
  o(n), so diameter ≤ b^(o(1)): **this is where the bin length is chosen so that ℓ^(1/3) = o(n) holds even for ℓ near b.**
  Right. Spread (no class mod v ≥ b^ξ holds a fixed fraction of Y) by (1) with L = v; (10). The linear consequence (the
  determinant argument; slope error b^(−2+o(1)) from span b^(1+o(1)), denominator b^(o(1)) by spread); (11): the integer
  6d(x − x*) mod b² in b^(o(1)) residues; u = b²/gcd(6d, b²) ∈ [b^(1−o(1)), b^(1+o(1))]. Right.
- **§7, interpolation.** D is the Vandermonde of l + 1 sites of span b^(o(1)) (averaging); DF − A = Σ(F(j_i) − n_i)·DL_i with
  integer DL_i, so its coefficients are ≤ b^(−1 + o(1)); |E| ≤ b^(−1 + lλ + o(1)) = o(1) on [0, H) as lλ < 1 (fixed); on J,
  |E| = ‖E‖ ≤ 2D/b; Lagrange at sites b^(λ − o(1)) apart gives b^(−1 − aλ + o(1)). Right, and D is common to the family.
- **§7, second denominator.** b | Du³ (degree 3, gap 3/4); with b = gt, u = gv, gcd(t, v) = 1: t | Dg², so t³ ≤ Db²;
  degree 2: 3D(y − y₀)v²/t² is zero or ≥ 1/t² (gap 1/6), so t² | 3Dg_Y and t ≤ b^(o(1)) by (10). Right.
- **§7, one residue.** The starts lie in ≤ t classes mod b (u k mod b = g(vk mod t)); the phase at x = r + bk is linear in k
  with θ_y = 3(2rby + y²)/b² (I expanded it); (12) with l = 1, λ = 9/10; ≤ b^(1/10 + o(1)) numerator residues; each a quadratic
  target modulo Q = b²/gcd(3D′, b²) with unit leading coefficient, ≤ 2b/√Q + 2^(ω(Q)) = b^(o(1)) columns by 172's covering
  lemma (the weights (c, −a − c, a)/gcd(a, c) give Q | Δ on any three solutions). Right.
- **Divisor bounds enter** at: (2) (τ(b)², 3^ω), (3) at s = 1 (τ(t)), (5) (ω4^ω, Γ, 2^ω), the bins and rationals of §6, 2^(ω(Q))
  in §7. All of numbers ≤ b^(O(1)), so b^(o(1)) uniformly.

## 3. Every use of pull request 172 and of C4.21

| Cited | Where proved, hypotheses | Use in 174 | Status |
|---|---|---|---|
| 172 §2 covering lemma (Q \| Δ on all triples ⇒ size ≤ 2V/√Q + 2^(ω(Q))) | 172 §2; any Q ≥ 1, any set of integers in an interval: **no base, no s** | §1 item 1; §4 final; §7 final (quadratic with unit leading coefficient, via the triple weights) | inside; conditional on 172 |
| 172 §3 near-integer counts (nonflat 2^(2/3)Nα^(1/3) + 8Nε; flat points in ≤ 12J intervals of length R; εR ≤ 1/24) | 172 §3; any quadratic, any N, ε < 1/2: **no base, no s** | §1 item 2 (paraphrased correctly: O(1 + Nε) intervals = 12J); §4 (6), (7); §5; §6 | inside; conditional on 172 |
| C4.21 §1, the kernel bound before absorption | C4.21 §1 (my pr166 reading): base-free; s ≥ 8 enters only at 15b³ ≤ 6r, after this bound | (5), with arc C/B, J = ⌊B/(2C)⌋, R = N, W = 2N − 1 (the Fejér step needs only arc ≤ 1/(2J)) | inside |
| C4.21 §2, the unit lift and the local cube counts; the simultaneous count 3^ω\|V − U\|² | C4.21 §2; pure algebra modulo p^E and CRT; s ≥ 8 entered there only through bT³ ≤ B (fixing the cubes) and T² ≤ B (representatives) | §2: the cubes are fixed by the profile argument instead (d_i > L_i), and 1 + B/T² representatives are kept | inside: the cited count does not need s ≥ 8 |
| our M15 PC0 (via 172 §3) | M15 §1, every base | indirect | inside |

**None of the cited steps needs s ≥ 8.** The two places where C4.21 used s ≥ 8 are exactly the two that 174 replaces.

## 4. What data can and cannot show

The theorem is non-effective: no finite computation tests K or κ; the lemmas (2), the profile counts, (3) at s = 1, (4),
the interpolation identity, the denominator implications can be tested at small b. I ran nothing (the brief's B reader
computes; my part is the reading).

## 5. The junction inside our line (assuming C4.21, 168, 172, 174 all stand)

- **What holds.** For every b ≥ 2 and s ≥ 1, every (W\*) rectangle at e = 1 with n ≥ 2 has mn ≤ C(b, s)·b^(1/3)·B with
  C = 1000 for 2 ≤ b ≤ 209 and every s (168); C = 1000 for b ≥ 210 and s ≥ 8 (172; C4.21 gives 32000F, 1000F with its threshold,
  superseded there); C = K (undetermined, absolute) for b ≥ 210 and 1 ≤ s ≤ 7 (174). **No gap at the seams:** b = 209/210 meet
  (168 covers every s up to 209), s = 7/8 meet (174 to 7, 172 from 8). So **one absolute constant max(1000, K) for every
  b ≥ 2 and every s ≥ 1**, and at s = 1 the power saving mn ≤ b^(4/3 − κ) for large b. s = 0 has no two columns.
- **Superseded entries.** The size-bound statements of C4.19 (primes, p^s ≥ 1.49·10²⁴·p^(19/3)), C4.20 (ω ≤ 2, b ≤ 10⁸,
  b^s ≥ 8.9·10²¹·b^(19/3)) and C4.21 (32000F, 1000F) are superseded in full; C4.18 (Theorem M, a table of intervals) likewise;
  C4.8–C4.17 are lemmas and partial bounds (S2, S2′, Theorem L, the pair counts PC) that remain as tools, their size-bound
  conclusions superseded. Nothing in them is contradicted.
- **(M), (MF), P16, P17.** (M) at e = 1 (both sides ≥ 2, carry or not; `W3/BRIEF-C4M.md` lines 21–22) holds at every base and
  every s with constant max(1000, K); with C4.10 (e = 0) it holds at every pinned parameter. (MF) (`W3/C4-M8.md` lines 210–211:
  every base, every s, |X|, |Y| ≥ 2, two fibres) is implied in full, with C = max(1000, K). **P16** (three or more prime
  factors) is answered with a constant free of ω for s ≥ 8 (172) and with K for s ≤ 7. **P17** (short blocks) is answered:
  by 168 at b ≤ 209 with 1000, and by 174 with K beyond.
- **The pinned parameters.** s = ⌊L/2⌋ ≤ 7 iff L ≤ 15 iff b ≤ 76, all below 210: **no pinned base lies in the strip with the
  undetermined K**; at the pinned parameters the constant is 1000 everywhere (168 for b ≤ 209, 172 from 210; s ≥ 21 there).
  If 168 fails and 174 stands, the 30 pinned bases with e = 1 below 82 (s ≤ 7, from b = 7) carry K instead.
- **C4.5's conditional verdict.** It needs the size bound with an absolute constant as b grows; that now holds at every base
  (not only along primes or bounded ω), so the trade-off of Proposition T extends to every rectangle on which the reduction
  applies, under C4.5's two [J] modelling assumptions. It remains a conditional statement about one route.
- **What remains open for conjecture 4.** Everything: the size bound is a statement about rectangles with equal windows;
  C4.22 records that (Q) contradicts nothing and the (Q_S) line is closed; the conditional route needs Proposition E and the
  Orthogonal Vectors conjecture; the proving side needs an algorithm (WQ / Theorem K, the query statements of C4.22 and
  pull request 170). Nothing about the actual lists follows.

## 6. What the record may state, and must not

**May state** (if 172's §§2–3 stand): *For every base b ≥ 2 and every block length 1 ≤ s ≤ 7 there is an absolute constant K
(not determined) such that every rectangle at e = 1 on which the cube window depends on the column alone ((W\*)) and which
has at least two columns satisfies |X|·|Y| ≤ K·b^(1/3)·b^s; at s = 1 there is moreover an absolute κ > 0 (not determined) with
|X|·|Y| ≤ b^(4/3 − κ) for all sufficiently large b (contributed; non-effective; proof by contradiction along a sequence of bases).*
**Must not state:** a value of K or κ, or that the 1000 of 168 or 172 extends to b ≥ 210, s ≤ 7; anything about the actual
lists or conjecture 4; that the Lean file proves the theorem (it checks seven integer implications, per the notes l. 597–606).

## 7. Slips; what runs

- None in the rules that I know of: no computation (none needed for a reading), no clock readings to pass time (three
  `date -u` readings, each in a working call). Python on ivory only for text replacement in this report.
- Two of my draft lines (the gap list of §1) were garbled when first written and corrected before the report was final.

## 8. §4 line by line (notes lines 285–367), added at the director's request

Re-derived by hand from the notes alone (12:41:19 UTC); CHECK-A and CHECK-B not opened for it. Notation: t = b^(1/3), μ = m/(tB),
h = bB/m, Z = m²/(bBM) ≤ b^(o(1)) by (5), n μ → ∞ along the sequence, s fixed, 2 ≤ s ≤ 7.

| Lines | Step | My derivation | Result |
|---|---|---|---|
| 287–288 | m ≥ b^(1/3), μ ≤ b^(−1/12) | n ≤ B and nμ > 1 give μ > 1/B, i.e. m > t; (3) (m ≤ b^(1/4)B, proved for 2 ≤ s ≤ 7, b large) gives μ ≤ b^(1/4 − 1/3) | holds |
| 289 | z = (y − y₀)/M, N = B/M | Y lies in one class mod M (M \| 3(y − y₀)/gcd(3, ·), §3) | holds |
| 297 | k = ⌈μ²bB·b^η/(Mv)²⌉, η = 1/36 | definition | — |
| 299 | k ≤ 1 + b^(4/3+η+o(1))/v² | μ²bB/M² = Z·b^(4/3)/M ≤ b^(4/3+o(1)) (M ≥ 1) | holds |
| 300 | k/m ≤ 1/m + b^(5/6 − s/2 + η + o(1)) = o(1) | **terse; written out:** k/m − 1/m ≤ μ²bB b^η/(M²m). With M ≥ 1 this is ≤ μ·b^(2/3+η); with M ≥ m²/(bB·b^(o(1))) (from Z ≤ b^(o(1))) it is ≤ b^(4/3+η+o(1))/(μ³B²). The minimum of A·μ and C/μ³ is ≤ A^(3/4)C^(1/4) = b^(5/6 + η + o(1))·B^(−1/2) = b^(5/6 − s/2 + η + o(1)); at s = 2 the exponent is −5/36. **Uses s ≥ 2.** | holds |
| 301–302 | a pair k places apart with k ≤ d ≤ kbB/(m − k) ≤ 2kh | the m − k spans x_(i+k) − x_i sum to ≤ k·(b − 1)B; d ≥ k for distinct integers; m − k ≥ m/2 as k/m = o(1) | holds |
| 303–305 | (1) for this pair, L = Mv, on length V/v; ε = 1/B; εR = o(1) "since s ≥ 2"; εV/v ≤ 1 | λ = 3d(Mv)²/(bB²), R = √(2bB/(3d))/(Mv); εR ≤ √(b/B) = b^((1−s)/2) → 0 **(uses s ≥ 2)**; V/v ≤ N ≤ B | holds |
| 307 | (6): n_*μ ≪ μ + (kZ/v)^(1/3)V/N + b^(−η/2) | 172 §3 with Nε ≤ 1: n_* = O(1 + (V/v)λ^(1/3) + R). μ(V/v)λ^(1/3) = 3^(1/3)V v^(−1/3) μ (dM²/(bB²))^(1/3); μ³·d/(bB²M) ≤ μ³·2kh/(bB²M) = 2kZ/B³ (using μ³hB/(bM) = Z, checked: (m³/(bB³))(bB/m)B/(bM) = m²/(bBM)); so the term is ≤ (6kZ/v)^(1/3)·VM/B. μR ≤ μ√(bB)/(Mv√k) ≤ b^(−η/2) by the choice of k. The O(1) and 8(V/v)ε ≤ 8 terms give O(μ). | holds |
| 311–314 | either V/N ≤ b^(−1/2+o(1)) or v > b^(1/2) makes (6) power-small | kZ/v ≤ b^(o(1))(1/v + b^(4/3+η)/v³). First: (b^(4/3+η))^(1/3)·b^(−1/2) = b^(49/108 − 1/2) = b^(−5/108). Second: b^((4/3+η−3/2)/3) = b^(−5/108) and b^(−1/6); μ ≤ b^(−1/12); b^(−η/2) = b^(−1/72). Summed over b^(o(1)) sets: still power-small. | holds |
| 318–321 | (1) with L = M, weight C ≤ b^(o(1)), resultant ℓ > 0: εR ≤ b^((1−s)/2+o(1)), R/N ≤ b^((1−s)/2+o(1)) | ε = C/B, R = √(2CbB/(3ℓ))/M ≤ √(2CbB)/M; εR ≤ C^(3/2)√(2b/B)/M; R/N = RM/B ≤ √(2CbB)/B **(both → 0 by s ≥ 2)** | holds |
| 321–323 | exceptional intervals negligible by (6) with v = 1; endpoint and error terms o(1) | Nε = C/M ≤ b^(o(1)), so 172 §3 consequence 1 with J = ⌈max(1, Nε)⌉ ≤ b^(o(1)) cells: the flat middle points lie in ≤ 12J intervals of length R, each with V/N ≤ R/N ≤ b^(−1/2+o(1)): (6), first case; the 2(J − 1) crossing triples, the two ends and 8Nε are b^(o(1)), times μ ≤ b^(−1/12): o(1) | holds |
| 325 | (7): nμ ≤ 3((ℓ/h)Z)^(1/3) + o(1) | the nonflat term: μ·2^(2/3)Nλ^(1/3) = 2^(2/3)3^(1/3)·μ(ℓB/(bM))^(1/3) and μ³ℓB/(bM) = (ℓ/h)Z; **2^(2/3)3^(1/3) = 12^(1/3) = 2.289, rounded up to 3** | holds (constant generous) |
| 327 | ℓ ≤ h/J, J = ⌈max(1, Z)⌉, impossible | then (ℓ/h)Z ≤ Z/J ≤ 1 and nμ ≤ 3 + o(1), against nμ → ∞ (the J here is not the cell count J of 172; a clash of names only) | holds |
| 331–336 | W = 8·2^ω; for a triple in a length-Wh interval with gaps a ≤ c and D = ⌈WJ⌉, 1 ≤ i ≤ D, 0 ≤ j ≤ D with \|ia − jc\| < c/D ≤ h/J | pigeonhole on the D + 1 residues of 0, a, …, Da mod c in D bins of length c/D; j ≤ ia/c + 1 ≤ D + 1, and j ≤ D since ia/c ≤ D and the residue difference is < c/D (if j = D + 1 then ia > Dc − c/D, impossible for i ≤ D, a ≤ c unless a = c, where i = j = 1 works); c ≤ Wh gives c/D ≤ h/J | holds |
| 336–337 | equality ia = jc compulsory; both primitive gaps ≤ D = b^(o(1)) | the combination ia − jc has weight i + j ≤ 2D = b^(o(1)) and 0 < ℓ < h/J would contradict (7); a/c = j/i gives a′ ≤ j, c′ ≤ i | holds |
| 338–340 | (8): ‖3ΔMz/(bB)‖ < K₁/B, K₁ = 4D | weights (c′, −a′ − c′, a′) applied to P_y − P_(y₀), which lies within 1/B of a constant on X: the error is < 2(a′ + c′)/B ≤ 4D/B; the weights kill constants and x, give Δ on x², and the x³ term of P_y is the same for y and y₀, so the result is 3(y − y₀)Δ/(bB) = 3ΔMz/(bB) | holds |
| 342–343 | U ≤ bB/M; if U < B/K₁, (8) forces equality | M \| bB (M \| G \| bB), so gcd(3ΔM, bB) ≥ M; a nonzero value has ‖·‖ ≥ 1/U > K₁/B | holds |
| 344–347 | cells of length ≤ B/(8K₁), O(1 + K₁/M) of them; the points (z, nearest ordinate) collinear | determinant of three points = (z₂ − z₁)(e₃ − e₁) − (z₃ − z₁)(e₂ − e₁), \|e_i\| < K₁/B: **< 4K₁·(B/(8K₁))/B = 1/2, not the printed 2(K₁/B)·B/(8K₁) = 1/4**; still < 1, so zero | holds with this correction |
| 347–351 | singletons charged directly; the slope's denominator v ≤ B/(8K₁) < U; \|θ − p/v\| ≥ 1/(vU); one residue mod v | b^(o(1)) singletons, times μ: o(1); v ≤ span of the cell; distinct rationals of denominators U ≠ v; integer ordinates on a line of slope p/v force one class mod v | holds |
| 353 | V ≤ 2K₁vU/B ≤ 2K₁bv/M | \|θ − p/v\|·\|z − z′\| ≤ \|e − e′\| < 2K₁/B; U ≤ bB/M | holds |
| 355–358 | v ≤ √b ⇒ V/N ≤ b^(−1/2+o(1)); else (6) second case; nμ = o(1), impossible; so (8) exact; gcd over columns gives q \| Δ | V/N ≤ 2K₁bv/B ≤ b^(3/2 − s + o(1)) ≤ b^(−1/2+o(1)) **(uses s ≥ 2)**; exact (8) for all y means bB \| Δ·3(y − y₀) for all y, so bB \| Δ·g′ with g′ = gcd of the 3(y − y₀), and since gcd(q, g′/G) = 1, q \| Δ | holds |
| 360–364 | ≤ 1 + m/W pieces of length ≤ Wh; m ≤ 2bB/√q + 2^ω(1 + m/W) ⇒ m ≤ 8bB/√q, Z ≤ 192 | the prefix interval has length < bB = mh; 172 §2 per piece, Σ 2V_i/√q ≤ 2bB/√q, 2^(ω(q)) ≤ 2^(ω(b)); with W = 8·2^ω: (7/8)m ≤ 2bB/√q + 2^ω, so m ≤ (16/7)bB/√q + (8/7)2^ω ≤ 8bB/√q as bB/√q ≥ √(bB) ≥ b^(3/2) ≫ 2^ω; Z ≤ 64bB/(qM) = 64G/M ≤ 192 (G ≤ 3M) | holds (8 is generous; 16/7 + o(1) suffices) |
| 366–367 | smallest gap ≤ 2h; (7) bounds nμ absolutely | the least consecutive gap is ≤ (b − 1)B/(m − 1) ≤ 2h; (7) with ℓ ≤ 2h, C = 1: nμ ≤ 3(2·192)^(1/3) + o(1) = 3·384^(1/3) + o(1) = 21.80 + o(1), against nμ → ∞ | holds |

**Where s enters §4:** s ≥ 2 at lines 300 (k/m), 305 (εR), 320–321 (εR, R/N) and 355 (V/N); **s ≤ 7 nowhere** (only the
finiteness of the set of s, §1). **Cited:** 172 §3 consequence 1 (lines 303–307, 318–323), with εR ≤ 1/24 eventually and
Nε ≤ 1 (line 305) or Nε = C/M ≤ b^(o(1)) (lines 318–323), inside its statement; 172 §2 covering lemma (line 362), inside;
C4.21 §§1–2 only through (5), inside (§3 above). **Result: §4 holds; no gap.** Constants: the determinant bound is 1/2
(printed 1/4), harmless; 12^(1/3) ≈ 2.29 ≤ 3, 8bB/√q, Z ≤ 192 and 3·384^(1/3) ≈ 21.8 are right (generous).
