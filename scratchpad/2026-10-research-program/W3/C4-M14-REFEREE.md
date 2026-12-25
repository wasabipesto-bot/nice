# Referee report on W3/C4-M14.md (Propositions A1–A3; the profile of two-fibre rectangles; Proposition I, Corollary I, Theorem L)

Brief: `W3/BRIEF-C4M14-REF.md`. Files: `W3/c4m14-ref/`. M4 folder: `w3-c4m-ref/m14`.

## 0. What I read

- `W3/BRIEF-C4M14-REF.md`: read whole.
- `W3/C4-M14.md` (213 lines, the state of 20:46 UTC): read whole.
- `W3/C4-M11.md` §2 (Steps 1–4, Theorem S2, lines 59–114): reread whole for this job.
- `W3/C4-M11-AUDIT.md`: read in part, through grep, for what it covered (lines 13–14, 56, 89–92).
- The director's lead `W3/BRIEF-C4M14.md` and the author's files `W3/c4m14/`: not read.

**No finding.** No failing step, no counterexample, no disagreement with the author's profile, and no rectangle near
30·B·b^(1/3).
- My own exact profile (close-by-one) equals the author's table in every entry at the seven sets I reached.
- Theorem S2's second form holds at every column pair of 11 prime sets.
- Propositions A1 and A2: 0 failures.

**On the proofs: no failing step.**
- The second form of Theorem S2, on which Proposition I and Theorem L rest, **was proved and covered** in C4-M11 for every
  prime (2 and 3 included), every s ≥ 2 and every δ, by my report and by the audit (§2).
- Propositions A1–A3, Proposition I, Corollary I and Theorem L are proved.
- Small points:
  - in Theorem L, ⌈2w′⌉ = 1, not ≤ 2, so 22 can be 17.3;
  - "T₀ ≈ 18·p^(3/4)B^(3/4)" is ≈ 27 at p = 3;
  - the pinned-parameter sentence holds for pinned prime bases with e = 1, the first being b = 73.

## 1. Verdicts

| Statement | Verdict |
|---|---|
| Theorem S2, second form (the ground) | Proved in C4-M11 for every prime, every s ≥ 2 and every δ; covered by my C4-M11 report and by the audit. |
| Proposition A1 | Proved (every interval of t; 24, 16, 12, 24). |
| Proposition A2 | Proved; the class constants 29/3 and 350 are right. |
| Proposition A3 | Proved; 20A/3 is right. |
| Proposition I | Proved; c_p ≤ 284 for p ≠ 3, c₃ = 646.3. |
| Corollary I | Proved. |
| Theorem L | Proved. ⌈2w′⌉ = 1 (22 → 17.3 possible). |
| Range sentences of Theorem L | Right, with two notes: ≈ 27 at p = 3; the theorem has content once T₀ ≤ min(N_x, 30B), earlier than T₀ ≤ B; the pinned sentence holds for e = 1 bases, the first being b = 73. |
| [C] the profile | Confirmed: my own program equals the author's m(r), m₁(r), last r and maxima at all 7 sets I reached. The closed-set counts differ by exactly 1 at every set (see §4). |
| [C] the six new rows; "m(6) = 3 at (31, 2), (37, 2)" | Consistent with my exact triple maxima of C4-M12 (8 at (31, 2), 7 at (37, 2), 5 at (29, 2) and (7, 4), 3 at (11, 3)). The correction is right. |
| m(2) against p | Right: no monotone trend, and the data do not decide growth. |
| Brute-force cross-check | Accepted as reported (not rerun). |
| Dated notes at ll. 197, 210 | Right: 17.3 (at p = 3) and 77.3; 27.3 at p = 3; the exact instance condition and its two hand checks; pinned e = 1 from b = 73. |
| [C] second form, A1, A2 on exact data | 0 failures at 11 prime sets. The second form is very weak here (largest class/bound 0.0202). A1's true maximum is 1, against 24. |

## 2. The second form of Theorem S2 (the ground of Proposition I and Theorem L)

**Was the second form proved and covered, for every prime, every s ≥ 2 and every δ? Yes.** I reread C4-M11 §2 for this
job, step by step:
- **Step 1** (lines 59–65): for any two columns y < y′ of a (W\*) rectangle, δ ∈ [1, B − 1], the phase
  f = (3δ/(pB))x² + (3δσ/(pB²))x is within 1/B of a fixed point mod 1 for every x ∈ X. Its reduced denominator is
  **q = pB/gcd(3δ, pB)**, stated for every δ, with q = p^(s+1−v) for p ≠ 3 and q = 3^(s−v) for p = 3. It uses no fibre
  and no restriction on p. (I derived Step 1 from Lemma 0 directly in my C4-M11 report.)
- **Step 2** (lines 67–74): the Fejér majorant with K = ⌊B/2⌋ (≥ 2 for B ≥ 4, i.e. s ≥ 2 at p = 2). Valid for every p.
- **Step 3** (lines 76–89): Lemma W2, |S_h|² ≤ 2N_x²/q′_h + N_x(9 + 6 ln pB). It uses only q′ ≤ pB and N_x ≥ pB/2, true for
  every p ≥ 2.
- **Step 4** (lines 91–96): Lemma G, with **γ_p = 1 + p^(−1/2) for every odd p (3 included) and γ₂ = 1 + √2**. The p = 2
  case is treated separately (gcd(2h, 2^m) ≤ 2gcd(h, 2^m)).
- **Theorem S2** (lines 99–105) states **both forms explicitly**:
  - the first, (π²/(4K))(N_x + 2(K − 1)(√2γ_pN_x/√q + √(N_x(9 + 6 ln pB))));
  - the second, (π²/4)(N_x/K + 2√2γ_pN_x/√q + 2√(N_x(9 + 6 ln pB)));
  - the step between them, (K − 1)/K < 1, is written on line 105.
  - The second form is exactly (π²/4)(A₀ + 2√2γ_pN_x/√q) with A₀ = N_x/K + E′, as C4-M14 uses it. The hypotheses are
    b = p prime and s ≥ 2. There is no hypothesis on δ beyond δ ≥ 1, i.e. two distinct columns.
- **Covered by my C4-M11 report:** "The first and second forms are right", with every step checked for every prime. My
  tests there checked the first form, which is stronger, against the exact two-column count at 23 prime sets (p = 2, 3 and
  others).
- **Covered by the audit** (`W3/C4-M11-AUDIT.md`): its verdict table lists "Theorem S2, first form; second form: proved as
  stated", and its tests check "first form ≤ second form ≤ 30·B" in every set.
- So Proposition I and Theorem L rest on a statement that two readers checked, for p = 2, p = 3 and p ≥ 5 alike.
- My new test of the second form against the true largest class at every column pair is in §4.

## 3. The proofs, step by step

**Proposition A1.**
- α = β = 1, P = 2, Π = h², Q = 2h², Λ = bB/(6h²) = B/(6t), w = 2/(3t). (B − 1 + w)/Λ = 6t + (4 − 6t)/B. I recomputed it.
- The intervals of t:
  - t ∈ [4/3, 4]: the value is < 24 (≤ 24 − 20/B), so the first factor is ≤ 24, and ⌈4/(3t)⌉ = 1.
  - [2/3, 4/3): 6t < 8 and (4 − 6t)/B ≤ 0, so the first factor is ≤ 8, and ⌈4/(3t)⌉ = 2. Product 16.
  - [4/9, 2/3): the value is < 4 (B > 1), so the first factor is ≤ 4, and ⌈4/(3t)⌉ = 3. Product 12.
  - [1/4, 4/9): the first factor is ≤ 4, and ⌈4/(3t)⌉ ≤ ⌈16/3⌉ = 6. Product 24.
- **Proved** at every base and every s ≥ 1, as are the existence remark and 720·b^s with S2.

**Proposition A2.**
- Lemma Y3's second form with Q = ΠP and (g₁ + g₂)/h = P. The expansion has cross term (3ΠP/b)(4b/(3Π)) = 4P.
  1 + 2P/B ≤ 2 when P ≤ B/2. **Proved.**
- The class: 4A + 3A + (8/3)A = (29/3)A per b^(1/3), plus 2. With S2: 30((29/3)A + 2) = 350 at A = 1. **Right.**
- "A = 8 contains A1's class": b/4 ≥ b^(2/3)/8, 2 ≤ 8b^(1/3), 8b ≤ 8b^(4/3). "A = 1 for b ≥ 512": 8b ≤ b^(4/3) iff b ≥ 512.
  **Right.**

**Proposition A3.**
- Lemma X3's second form, expanded. The cross term is 4(b − 1)P′ ≤ 4bP′. The class gives (20A/3)·b + 3A + 2. **Proved.**
- The remark (MF only for |Y| ≤ C·b^(s−2/3), and the floor 8(b − 1)) is right.

**Proposition I.**
- The second form plus |X| ≥ (π²/2)A₀ gives (π²/4)A₀ ≤ |X|/2, hence |X| ≤ √2π²γ_pN_x/√q. **Right.**
- p ≠ 3: N_x/√q = (p − 1)p^((s−1+v)/2) = ((p − 1)/p)·B·p^(−(s−1−v)/2). I recomputed it. Squaring gives
  p^(s−1−v) ≤ 2π⁴γ_p²((p − 1)/p)²L².
- p = 3: N_x/√q = 2B·3^(−(s−v)/2), so 3^(s−v) ≤ 8π⁴γ₃²L², and divide by 3.
- p | 3δ enters only through v = v_p(δ), with the extra factor 3 at p = 3 in q. **Right.**
- **The constants:**
  - c₂ = 2π⁴(1 + √2)²/4 = 283.9;
  - c₃ = (8/3)π⁴(1 + 3^(−1/2))² = 646.3;
  - c₅ = 261.1, c₇ = 271.8, c₁₁ = 272.7, c₁₃ = 270.9;
  - c_p → 2π⁴ = 194.8.
  - All rechecked.
- **c_p ≤ 284 for every p ≠ 3: right.**
  - (1 + p^(−1/2))²(1 − 1/p)² is 1.457 at p = 2. Over the odd primes it peaks between 7 and 13 at about 1.40 (1.4000 at
    p = 11). For large p it decreases to 1.
  - So the maximum over p ≠ 3 is c₂ = 283.9, and c_p ≤ 273 for p ≥ 5.
- **Proved.**

**Corollary I.** Proposition I for every pair of Y. μ = the least valuation gives p^μ ≥ p^(s−1)/(c_pL²) = B/(p·c_pL²). All
columns lie in one class mod p^μ (Lemma V), so |Y| ≤ B/p^μ ≤ p·c_pL². **Proved.**

**Theorem L.**
- (1) By Corollary I, p^(μ+1) ≥ B/(c_pL²).
- (2) Σσ_i = (y_n + y_(n−1)) − (y₂ + y₁) ≤ 2(B − 1), so some σ < 2B/(n − 2). Its gaps and their gcd k are nonzero multiples
  of p^μ. **Right.**
- (3) Lemma X3's first form, bounded by (3Q′(p − 1)/(pB) + 1 + 2σ/(kB))·⌈2w′⌉, the floor dropped.
  - Q′ = h₁h₂σ/k ≤ (σ/2)²σ/p^μ = σ³/(4p^μ). **Right.**
  - The three estimates follow, using σ³ < 8B³/(n − 2)³.
  - ⌈2w′⌉: 2w′ = 4pB/(3h₁h₂) ≤ 4pB/(3p^(2μ)) ≤ 4p³c_p²L⁴/(3B) ≤ 1, by the second part of T₀. **Right.**
  - **In fact ⌈2w′⌉ = 1 there**, not only ≤ 2: 0 < 2w′ ≤ 1. The author's "≤ 1 + 2w′ ≤ 2" loses a factor 2, harmlessly.
    With ⌈2w′⌉ = 1, step (4) gives (n − 2)³ ≤ 12(p − 1)c_pL³ (using |X| ≥ 10), and the constant 22 becomes 17.3, the
    p = 3 case.
- (4) |X| ≤ 12(p − 1)c_pL²B/(n − 2)³ + 10.
  - The second part of T₀ gives |X| ≥ (4c_p²p³/3)^(1/4)B^(3/4) ≥ 25·B^(3/4) ≥ 20, since c_p ≥ 194.8 and p ≥ 2.
  - Hence |X| − 10 ≥ |X|/2, and (n − 2)³ ≤ 24(p − 1)c_pL³. **Right.**
- (5) The constants: (24·283.9)^(1/3) = 18.96, (24·273)^(1/3) = 18.71, (48·646.3)^(1/3) = 31.43 = 21.79·3^(1/3). All are
  ≤ 22p^(1/3). Then |X||Y| ≤ 2|X| + 22p^(1/3)B ≤ 60B + 22p^(1/3)B ≤ 82·b^(s+1/3). **Right.**
- **Proved.** Primality enters through Theorem S2, Lemma G and Lemma V (columns in one class mod p^μ). s ≥ 2 is S2's
  hypothesis. There is no fibre hypothesis.
- **The range sentences.**
  - "T₀ ≈ 18·p^(3/4)B^(3/4)": the second part is (4/3)^(1/4)√c_p·p^(3/4)B^(3/4) = 15.0 … 18.1·p^(3/4)B^(3/4) for p ≠ 3, and
    27.3·p^(3/4)B^(3/4) at p = 3. **"≈ 18" is right except at p = 3.**
  - "T₀ ≤ B iff B ≥ (4/3)c_p²p³": right for the second part. The values s ≥ 11 (p = 5), 9 (7), 8 (11), 6 (p ≥ 47) and
    5 (p ≥ 317) agree with my table in §5.
  - **The statement has content earlier than T₀ ≤ B.** It needs only T₀ ≤ min(N_x, 30B), since |X| ≤ N_x = (p − 1)B and
    |X| ≤ 30B. My table in §5 gives the exact first s per p.
  - **"At the pinned parameters (s ≈ b/10) … once b ≥ 60".**
    - The pinned parameters give L = ⌊(b + 3)/5⌋, s = ⌊L/2⌋, and e = 1 only for L odd.
    - The prime bases with e = 1 near the threshold: 53 (L = 11, s = 5, where 53^5 < (4/3)c²53³, so not covered). The next
      is 73 (L = 15, s = 7, covered); 61, 67 and 71 have L even, so e = 0, and Theorem L does not apply to them.
    - So the sentence is right if read "every pinned prime base b ≥ 60 with e = 1". The first such base is b = 73.

## 4. Tests

My programs, my own, run on the M4 from the pinned definition, all exact:
- **`prof.c`:** close-by-one over columns. Every closed X (|X| ≥ 2, |Y(X)| ≥ 1) is generated exactly once, and m(r), m₁(r)
  are maxima over closed X with |Y(X)| ≥ r.
  - **The closure argument is right.** Any (W\*) rectangle X × Y with |Y| ≥ r has X inside the closed set X̄ =
    ∩_{y∈Y} (window class of X at y). Y(X̄) ⊇ Y, and X̄ meets two fibres if X does. So the maximum over closed sets equals
    the maximum over all rectangles.
- **`s2f.c`:** Theorem S2's second form at every column pair, Propositions A1 and A2.
- **`fam14.c`:** the range table of Theorem L and a p = 2 family.

**My profile against the author's table** (`runA.out`; s and b as in the table; all values exact):

| (b, s) | closed sets (mine / author) | m(2) … m(6), m(8) | last r | max m·r/(B b^(1/3)) | m₁(2), m₁(3), m₁(4), m₁(6) | max m₁·r/(B b^(1/3)) |
|---|---|---|---|---|---|---|
| (7, 2) | 15,910 / 15,911 | 6 4 2 2 2 2 | 12 | 0.2560 (r = 12) | 15 5 3 2 | 0.3201 (r = 2) |
| (11, 2) | 222,145 / 222,146 | 5 4 2 2 2 2 | 9 | 0.0669 (r = 9) | 18 6 4 2 | 0.1338 (r = 2) |
| (13, 2) | 637,060 / 637,061 | 5 3 2 2 2 2 | 18 | 0.0906 (r = 18) | 27 8 7 2 | 0.1359 (r = 2) |
| (17, 2) | 3,061,786 / 3,061,787 | 5 3 3 2 2 2 | 13 | 0.0350 (r = 13) | 12 9 3 2 | 0.0458 (r = 17) |
| (5, 3) | 50,349 / 50,350 | 4 3 2 2 2 2 | 12 | 0.1123 (r = 12) | 13 9 4 3 | 0.1263 (r = 3) |
| (7, 3) | 792,211 / 792,212 | 5 4 3 2 2 2 | 18 | 0.0549 (r = 18) | 35 13 6 6 | 0.1067 (r = 2) |
| (5, 4) | 1,309,092 / 1,309,093 | 4 3 2 2 2 2 | 15 | 0.0281 (r = 15) | 26 20 20 13 | 0.0936 (r = 5) |

- **Every m(r), m₁(r), last r and maximum agrees.**
- The closed-set count is one larger in the author's table at every set. Mine counts closed X with |X| ≥ 2 and
  |Y(X)| ≥ 1. A constant +1 suggests the author also counts one extra node, most likely the top (all prefixes, Y = ∅).
  This does not affect any m(r). It should be said in the record or explained.
- **"Exact" is justified**, by the closure argument (above) and by two independent enumerations.
- My C4-M12 exact maxima of common columns of two-fibre triples are consistent with the author's new rows: if a triple has
  c columns, then m(c) ≥ 3, with m(c + 1) = 2 when nothing larger exists.
  - (31, 2): 8, so m(6) = m(8) = 3.
  - (37, 2): 7, so m(6) = 3 and m(8) = 2.
  - (29, 2) and (7, 4): 5, so m(5) = 3 and m(6) = 2.
  - (11, 3): 3, so m(3) = 3 and m(4) = 2.
- I did not run (29, 2) … (5, 5) myself; they are too large for my enumeration in minutes.

**Theorem S2's second form at every column pair** (`runB.out`; the largest joint class at the pair against
(π²/4)(A₀ + 2√2γ_pN_x/√q)):

| (p, s) | column pairs | failures | largest class/bound by v = v_p(δ) | mutant N_x/(2√q) fails |
|---|---|---|---|---|
| (2, 6) | 2,016 | 0 | v = 0: 0.0145; 1: 0.0104; 2: 0.0068; 3: 0.0058; 4: 0.0032; 5: 0.0102 | 34 |
| (3, 4) | 3,240 | 0 | 0.0146, 0.0039, 0.0020, 0.0124 | 0 |
| (5, 3) | 7,750 | 0 | 0.0132, 0.0032, 0.0022 | 4 |
| (7, 2) | 1,176 | 0 | **0.0202** (class 15), 0.0030 | 12 |
| (11, 2) | 7,260 | 0 | 0.0113, 0.0017 | 1 |
| (13, 2) | 14,196 | 0 | 0.0129, 0.0016 | 2 |
| (17, 2), (19, 2), (23, 2) | 41,616; 64,980; 139,656 | 0 | ≤ 0.0062 | 0 |
| (7, 3) | 58,653 | 0 | 0.0166, 0.0036, 0.0013 | 5 |
| (5, 4) | 195,000 | 0 | 0.0111, 0.0017, 0.0010, 0.0029 | 4 |

- **The second form is weak at these sizes: the true classes are at most 2 % of it**, i.e. the bound exceeds them by a
  factor ≥ 49.
- No class meets Proposition I's hypothesis |X| ≥ (π²/2)A₀ (497 at (2, 6) up to 8,831 at (23, 2)). So, as the author says,
  Proposition I has no instance here.
- The mutant "|X| ≤ N_x/(2√q)" (main term with constant 1/2, no error terms) fails in 7 of 11 sets (1 to 34 pairs). It
  does not fail at (3, 4), (17, 2), (19, 2) or (23, 2).

**Proposition A1** (every x and every h with b/4 ≤ h² ≤ 4b), same 11 sets: 122 to 81,382 progressions per set, 0 failures
of the piecewise bound, **largest |Y′| = 1 in every set** (against 12–24). No mutant of the constant is in reach; only
"|Y′| ≤ 0" fails (12 to 164 progressions).

**Proposition A2** (every triple with gaps ≤ G, G = 6 to 30): up to 648,700 triples per set, 0 failures. The largest
true/bound is 0.0955, at (7, 2). The mutant "(1 + 2P/B)(1 + 4b/(3Π))" (the 4P and lattice terms dropped) fails in 9 of 11
sets; not at (23, 2) and (5, 4), where G = 6.

## 5. Is Theorem L tested anywhere?

**Not on exact data in reach.** At every set I can enumerate, T₀ exceeds the largest class by far (§4). So Theorem L, like
Proposition I, has no instance there. It rests on two refereed statements (Theorem S2's second form, Lemma X3) and a
pigeonhole (step 2).

**A family where its hypothesis holds** (Lemma T, proved in C4-M10):
- At p = 2, the columns jB/4 (t = 4) have windows ⌊B·R/128⌋ with R = (4x + j)³ mod 128, which depends on x mod 32 only.
- So X = {x ∈ [B, 2B) : x ≡ x₀ (mod 32)} × {0, B/4, B/2, 3B/4} is a (W\*) rectangle with |X| = B/32 (one fibre, since 0 ∈ Y).
- Its |X| ≥ T₀ ≈ 30·B^(3/4) from about s = 40 on.
- Theorem L's conclusion |Y| ≤ 2 + 17.3·2^(1/3)·32 is then trivially consistent with |Y| = 4. But Y(X) over all 2^40
  columns is out of reach, so it is not checked.
- `fam14` checks the family at s = 6 … 12 from the pinned definition (four equal windows on all of X; Y(X) exactly), and
  computes from which s its |X| ≥ T₀.

**The p = 2 family on exact data** (`fam14`, part (b)):
- At s = 6 … 12, every x ≡ 5 (mod 32) in [B, 2B) has the same windows at 0, B/4, B/2, 3B/4. This is checked from the
  pinned definition, exactly.
- |Y(X)| = 4 exactly (all columns scanned), and |X| = B/32 = 2 … 128.
- |X| ≥ T₀ first at s = 40 (computed). At s ≤ 12, T₀ = 689 … 15,590 is far above |X|.
- **What it shows:** Theorem L's hypothesis can be met by a real (W\*) rectangle once s ≥ 40 (at p = 2), and the family's
  Y(X) is exactly {0, B/4, B/2, 3B/4} as far as computed.
- **What it does not show:** a check of Theorem L's conclusion at s ≥ 40, where Y(X) cannot be enumerated. The conclusion
  |Y| ≤ 2 + 17.3·2^(1/3)·32 ≈ 700 is then consistent with |Y| = 4 if the family's Y(X) stays as it is at s ≤ 12.

**The range table** (`fam14`, part (a); the least s at which Theorem L can have an instance, T₀ ≤ min(N_x, 30B), and the
least s with T₀ ≤ B):
- p = 2: 20, 20; p = 3: 13, 16; p = 5: 7, 11; p = 7: 6, 9; p = 11, 13, 17: 4, 8;
- p = 19 … 43: 3, 7; p = 47 … 101: 3, 6.
- **These confirm the author's dated note:** T₀ ≤ B at s ≥ 11 (p = 5), 9 (7), 8 (11), 6 (p ≥ 47). Instances are possible at
  b = 43 from s = 3 (so at s = 4, as the author computed by hand), and not at b = 23 with s = 2 (from s = 3 only).
- At the pinned parameters with e = 1: b = 43 (s = 4) and b = 53 (s = 5) admit instances. T₀ ≤ B holds from b = 73 on.
  **Both of the author's corrected sentences are right.**

## 6. My opinions

**(i) A pair count in y, and the middle range.** *My opinion.*
- The form C·(√(pB/d) + √(B ln B)) is the natural one:
  - √(pB/d) is the length of one run (Lemma RUN);
  - √(B ln B) is the Weyl error over B terms.
- **It is not provable with the line's present tools.** In y the phase 3dy(Bm + y)/(pB²) has quadratic coefficient
  3d/(pB²), whose denominator is ≈ pB², much larger than the square of the number of terms B². So Lemma Q fails, as the
  author of C4-M11 §3 found.
- What is needed is van der Corput's first-derivative test with stationary phase, and Dirichlet approximation uniformly in
  h. These are classical, but explicit constants would be a new piece of work.
- One correction to the range: for d = 1 the first term √(pB) dominates √(B ln B) whenever p > ln B. So the range where
  (MF) would follow is |X| ≲ c·p^(1/3)·B^(1/2)/(√p + √(ln B)), not c·p^(1/3)√(B/ln B) in general.
- **With such a pair count, the remaining problem is the middle range** from about B^(1/2) (up to p and log factors) to
  T₀ ≈ 18p^(3/4)B^(3/4). I agree it would then be the true remaining problem at prime bases (with s = 1 and composite
  bases still outside).

**(ii) Lowering T₀ with triples y_i, y_(i+j), y_(i+2j).** *My opinion.*
- Taking every j-th column raises the gaps to ≥ j·p^μ and the span to σ ≲ 2jB/n. In Lemma X3 the first factor grows like
  j³ and ⌈2w′⌉ shrinks like 1/j². Balancing gives |Y| ≲ j·(…)·L with the constraint j²p^(2μ) ≳ pB.
- Following the exponents through, the threshold where |Y| ≲ C·p^(1/3)·L survives stays at |X| ≍ p^(3/4)B^(3/4) (up to
  constants). The B^(3/4) comes from needing h₁h₂ ≳ pB from the valuation alone, and a larger j only trades a factor in Q′
  against ⌈2w′⌉.
- So the constant in T₀ may improve, but not the exponent 3/4. Lowering the exponent needs either a stronger Proposition I
  (the exponent 2 in L) or a Lemma X3 with more than three columns.
- This is a sketch, not checked in detail.

**(iii) What the profile says.** *My opinion.*
- The exact data say that two-fibre rectangles at prime bases are tiny: m(2) ≤ 12, m(r) ≤ 3 for r ≥ 3. The largest
  two-fibre X with |Y| ≥ 2 is ≤ 12 against b^(1/3) ≈ 1.9–3.3 (§4).
- **"A two-fibre rectangle with |Y| ≥ 2 has |X| ≤ C·b^(1/3)" is worth aiming at.** It would give (MF) for two-fibre
  rectangles at once, since |Y| ≤ B.
- Nothing in the line contradicts it at prime bases:
  - the large two-fibre families (b = 21 and 24, C4-M9 and C4-M10) are at composite bases;
  - the large one-fibre classes (m₁) do not count;
  - the pair counts (|Y| up to about √B) have |X| = 2;
  - the record triples of C4-M12 have |X| = 3.
- But the data reach only p ≤ 37 at s = 2 and small p at s ≥ 3. A weaker and more robust target is |X| ≤ C·b^(1/3) for
  two-fibre rectangles with |Y| ≥ 3, where the pairs drop out.
- *After the new rows (opinion):* m(2) = 12 at p = 31 (3.8·b^(1/3)) and 9 at p = 37 (2.7·b^(1/3)). These are single jumps,
  not a trend. The statement still looks right with a constant near 4, but these are the sets that would first refute it,
  so they should be watched at the next primes ≡ 1 (mod 3).

## 7. What the record may state

- Proposition A1 (≤ 24 common columns for x, x + h, x + 2h with b/4 ≤ h² ≤ 4b, every base and s), Propositions A2, A3,
  Proposition I (c_p ≤ 284 for p ≠ 3, c₃ = 646.3), Corollary I and Theorem L are proved.
  - Theorem L: at a prime base with s ≥ 2, any fibres, |X| ≥ T₀ implies |Y| ≤ 2 + 22·p^(1/3)·B/|X| and
    |X||Y| ≤ 82·b^(s+1/3).
  - They rest on Theorem S2's second form, which was proved and covered for every prime, every s ≥ 2 and every δ.
- Theorem L and Proposition I have no instance in any enumerable set. Their hypothesis holds in constructed one-fibre
  families at large s (p = 2, s ≳ 40).
- [C] Two independent exact enumerations agree on the profile m(r), m₁(r) at seven sets; the author's six larger sets are
  consistent with the referee's exact triple maxima.
  - Two-fibre rectangles: m(2) ≤ 12 (at (31, 2)), m(r) ≤ 3 for r ≥ 3, and m(6) = 3 only at (31, 2) and (37, 2).
  - The largest m(r)·r/(B·b^(1/3)) is 0.256.
- The provable constants of Theorem L are 17.3 and 77.3·b^(s+1/3); the stated 22 and 82 remain valid.
- Theorem L can have an instance once T₀ ≤ min(N_x, 30B), e.g. b = 43 from s = 3. T₀ ≤ B needs s ≥ 3 + log_p(10⁵) roughly.
  At pinned prime bases with e = 1 it holds from b = 73 on.
- [C] Theorem S2's second form: 0 failures at every column pair of 11 prime sets; the true classes are ≤ 2 % of it.

## 8. Not covered; slips; what runs

**Coverage.**
- The brief: read whole.
- `C4-M14.md`: read whole in its 20:46 state. Of the final state (250 lines) I read the new parts: lines 105–154 (§2 with
  the six rows and the cross-check) and lines 195–221 (the dated notes). I also read the §0 lines found by grep (lines 35,
  42–44).
- `C4-M11.md` §2: reread whole. `C4-M11-AUDIT.md`: read in part.

**Slips.**
- A first version of `runB.sh` waited in a sleep loop for runA's compile. I replaced it before the start; the loop never
  ran.
- I looked once at each run, at 21:26:39 UTC, after both due times. Both had finished.
- Nothing was copied to the M4 from outside the program directory, and nothing was computed on ivory. No action was
  declined.

**What runs.**
- runA (driver 63046) and runB (driver 63047): finished. Program PIDs are in `runA.pids` and `runB.pids` in `W3/c4m14-ref/`.
- **Nothing of mine runs** (`ps -p` over all recorded PIDs, 21:27 UTC). Nothing is left on the M4 but my folder's files.
