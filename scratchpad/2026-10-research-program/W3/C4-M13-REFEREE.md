# Referee report on W3/C4-M13.md (second differences: Lemma 1, Identities 1 and 2, Lemmas Y3 and X3, Corollaries X3* and Y3*)

Brief: `W3/BRIEF-C4M13-REF.md`. Files: `W3/c4m13-ref/`. M4 folder: `w3-c4m-ref/m13`.

## 0. What I read

- `W3/BRIEF-C4M13-REF.md`: read whole.
- `W3/C4-M13.md` (194 lines): read whole.
- `W3/BRIEF-C4M13.md` (the director's lead): not read.
- The author's files in `W3/c4m13/`: not read.
- Not reread in this job: Theorem S2 (`C4-M11.md`), Proposition U and Lemma 2C (`C4-M8.md` §5), which I refereed before.
- `W3/BRIEF-C4M-REF.md`, `-C4M11-REF.md`, `-C4M12-REF.md`: not reread (their rules are restated in the brief).

**No finding.**
- Every [P] statement is proved.
- My exact tests at 20 sets, prime and composite bases, s = 1 … 8, seven of them with B > 125, found 0 failures of
  Identities 1 and 2, Lemmas Y3 and X3, and Corollaries Y3\* and X3\*. Lemma X3 ran over every column triple, up to
  40,495,000 triples per set.
- The family checks by program: 2 columns against Lemma Y3's 809 at b = 21, and 82 prefixes against Lemma X3's 328 at
  b = 24.
- No rectangle at a prime base comes near 30·b^(s+1/3).

**The wording correction** (now made by the author's dated notes): Lemmas Y3 and X3 say nothing
"when", not "exactly when", the clusters overlap. Their counts already exceed the trivial bound much earlier, while the
lattice condition can still restrict there.

**A remark of mine (from Lemma X3, §5 (ii)):** three columns in arithmetic progression with difference k, k² ∈ [B/4, 4B],
give |X| ≤ 165·b at every base and every s. That is better than Corollary X3\*; Lemma X3 can never give less than about
8(b − 1). The author's second reading (dated note at line 102) sharpens this to 24(16b/3 + 1) ≤ 140·b, and **140·b is
right**: ⌊6k²(b − 1)/(bB) + 4/B⌋ ≤ ⌊24 − 20/b⌋ ≤ 23, using k² ≤ 4B and B ≥ b.

## 1. Verdicts

| Statement | Verdict |
|---|---|
| Lemma 1 (a), (b) | Proved; open interval; c depends on the two columns only. |
| The weights; reduced against unreduced | Right; the reduced forms are stronger. |
| Identity 1 | Proved, at every base and every s; only Lemma 1 (a) is used. |
| Identity 2 | Proved, at every base and every s; only Lemma 1 (b) is used. |
| Lemma Y3 | Proved. "Says nothing **exactly** when g₁ + g₂ ≥ hB/4" is not right: read "when". The count exceeds B already when 3Q ≥ bB, and the lattice condition can still restrict there (b = 21: δ ≡ 0, ±6 mod 49). |
| Lemma X3 | Proved; the same correction (the count exceeds (b − 1)B when 3Q′ > bB²). |
| Corollary X3\* | Proved (every base); "> 4" is a sufficient form of > 3.89. |
| Corollary Y3\* | Proved. The \|Y\| bound holds at every base; primality, s ≥ 2 and \|Y\| ≥ 2 enter only through S2. It is a statement of the form (MF) for its class, with an absolute constant, also at the pinned parameters. |
| Uniformity in s | Right. |
| Third differences | Right: identically 0, nothing gained. |
| §3: where the sketch breaks; "best exponent s + 4/3" | Fair; I see no proof of a smaller exponent in general. |
| [C] tests | Confirmed at 20 sets (B up to 625): 0 failures; largest true/bound 0.231 (Y3) and **0.500** (X3; the author's 0.25 was for B ≤ 125). |

## 2. The proofs, step by step

**Lemma 1.**
- (a) Equal windows mean ⌊T′⌋ ≡ ⌊T⌋ (mod B). The fractional parts lie in [0, 1), so T′ − T ∈ Bℤ + (−1, 1), an **open**
  interval. **Right.**
- (b) On a (W\*) rectangle, ⌊T(x, y)⌋ ≡ w_y and ⌊T(x, y′)⌋ ≡ w_{y′} (mod B) for every x ∈ X. So c = w_{y′} − w_y depends
  on the two columns only. **Right.**

**The weights.**
- For u₂ = u₁ + mα and u₃ = u₂ + mβ: β − P + α = 0 and βu₁ − Pu₂ + αu₃ = 0. I recomputed both.
- βu₁² − Pu₂² + αu₃² = m²αβP, and Σ|weights| = 2P. **Right.**
- **Reduced against unreduced:** multiplying "v ∈ Mℤ + (−r, r)" by k gives kv ∈ kMℤ + (−kr, kr) ⊂ Mℤ + (−kr, kr). So the
  brief's unreduced forms follow from the reduced ones, and the reduced ones are stronger. **Right.**
- The degenerate cases are covered by the general formula:
  - α = β = 1 (equal gaps) gives P = 2;
  - k or h equal to a gap means α = 1 or β = 1.

**Identity 1.**
- G(y) = T(x + d, y) − T(x, y) = (3dBn² + 3d²B²n + d³B³)/N with n = xB + y. Its coefficient of y² is 3dB/N = 3d/(bB).
- The linear and constant terms in y are annihilated by the weights. So βG(y₁) − PG(y₂) + αG(y₃) = 3dk²αβP/(bB) exactly.
- By Lemma 1 (a), each G(y_i) ∈ Bℤ + (−1, 1). The weighted sum lies in Bℤ + (−2P, 2P), **open**, since each error is
  strictly below 1 in size.
- Times bB: **3dk²αβP ∈ bB²ℤ + (−2PbB, 2PbB). Proved.**
- Nothing is used beyond Lemma 1 (a): no fibre, no primality, any b ≥ 2, any s ≥ 1 (B = b allowed), and no condition on
  the size of B.

**Identity 2.**
- D(x) = T(x, y′) − T(x, y) = (3δn² + 3δ²n + δ³)/N. Its coefficient of x² is 3δB²/N = 3δ/b.
- The weights give 3δh²αβP/b. By Lemma 1 (b), D(x_i) ∈ c + Bℤ + (−1, 1), and Σweights = 0 removes c.
- Times b: **3δh²αβP ∈ bBℤ + (−2Pb, 2Pb), open. Proved.** Only Lemma 1 (b) is used.

**Lemma Y3.**
- Identity 2 with α = g₁/h, β = g₂/h gives h²αβP = Q = g₁g₂(g₁ + g₂)/h, and 2Pb/(3Q) = 2b/(3g₁g₂) = w. I recomputed it.
- **j ≥ 0:** for δ ≥ 0, a j ≤ −1 would need δ < w − Λ ≤ w, and then j = 0 also works. So j ≥ 0 can always be chosen.
  **Right.**
- **The count.**
  - Put y₀ = min Y′. The map y ↦ y − y₀ is injective into [0, B − 1].
  - For each image, jΛ < (B − 1) + w, so 0 ≤ j ≤ ⌊(B − 1 + w)/Λ⌋, giving ⌊…⌋ + 1 values of j.
  - An open interval of length 2w holds at most ⌈2w⌉ integers. This holds also when 2w is an integer (exactly 2w), and
    when 2w < 1 (one).
  - **Right.**
- The second form: B/Λ = 3Q/b and w/Λ = 2(g₁ + g₂)/(hB). **Right.**
- **"Says nothing exactly when g₁ + g₂ ≥ hB/4": the word "exactly" is not right.** The clause mixes two things.
  - (⇐) is right: 2w ≥ Λ makes the intervals (jΛ − w, jΛ + w) cover [0, ∞), so the lattice condition admits every
    integer.
  - **As a count**, the bound is ≥ ⌊(B − 1)/Λ⌋ + 1, which exceeds B as soon as Λ < 1, i.e. 3Q > bB. That happens long
    before g₁ + g₂ ≥ hB/4. The author's own b = 21 check is such a case: the bound is 809 > B = 441.
  - **As a structure**, the lattice condition can still say something when the count says nothing. At b = 21, Λ = 49/90
    and w = 7/405, so |90δ − 49j| < 1.56. This holds only for δ ≡ 0, ±6 (mod 49): 3 residues of 49.
  - It can also say nothing with 2w < Λ, for instance when Λ = 1/m: then every integer δ is a lattice point (j = mδ).
  - The record should read "**says nothing when** g₁ + g₂ ≥ hB/4; its count exceeds B already when 3Q ≥ bB".
- **The lemma itself is proved.**

**Lemma X3.**
- Identity 1 for each pair of X′ (the three columns are common to every pair): |3Q′d − jbB²| < 2P′bB, and w′ = 2bB/(3h₁h₂).
- The prefixes lie in [B, bB − 1], so the differences lie in [0, (b − 1)B − 1]. The count is as in Y3.
- **Proved.** The same correction to "exactly" applies: the count exceeds (b − 1)B as soon as Λ′ < 1, i.e. 3Q′ > bB².

**Corollary X3\*.**
- With h₁, h₂ ∈ [B^(1/3), 2B^(1/3)]: Q′ ≤ h₁h₂(h₁ + h₂) ≤ 16B.
- The first factor is ≤ 3Q′(b − 1)/(bB) + 2(h₁ + h₂)/(kB) + 1 ≤ 48 + 8/B^(2/3) + 1 ≤ 49.5 (B ≥ 64).
- ⌈2w′⌉ ≤ 2w′ + 1 = 4bB/(3h₁h₂) + 1 ≤ (4/3)bB^(1/3) + 1 ≤ (7/3)bB^(1/3).
- So |X′| ≤ (350/3)b^(1+s/3). It is below 30·b^s iff b^(2s/3−1) > 350/90 = 3.89, so "> 4" is a sufficient form.
  **Proved**, at every base.

**Corollary Y3\*.**
- z₀, z_J, z_(2J) have gaps ≥ J ≥ b^(1/3), since the prefixes are distinct integers. g₁ + g₂ ≤ ℓ.
- Q ≤ g₁g₂(g₁ + g₂) ≤ (g₁ + g₂)³/4 ≤ ℓ³/4, so 3Q/b ≤ (3/4)C₀³.
- 2(g₁ + g₂)/(hB) ≤ 2ℓ/B ≤ 1, using ℓ ≤ B/2.
- w ≤ 2b/(3J²) ≤ (2/3)b^(1/3), so ⌈2w⌉ ≤ (4/3)b^(1/3) + 1 ≤ (7/3)b^(1/3).
- Hence |Y| ≤ ((3/4)C₀³ + 2)(7/3)b^(1/3).
- Then Theorem S2 (prime b, s ≥ 2, |Y| ≥ 2) gives |X| ≤ 30·b^s, and 30·7/3 = 70.
- C₀ = 4: (3/4)·64 + 2 = 50, giving 3500. 2J + 1 distinct prefixes need ℓ ≥ 2J, and 2J ≤ 4b^(1/3) since J ≤ b^(1/3) + 1 ≤ 2b^(1/3).
- **Proved.**
- **The bound on |Y| alone holds at every base and every s with ℓ ≤ B/2.** Primality, s ≥ 2 and |Y| ≥ 2 enter only through
  Theorem S2.

**Uniformity in s.**
- Every constant is absolute, and s enters only through B.
- **Corollary Y3\* is a statement of the form (MF), with an absolute constant, for its class** (prime b, s ≥ 2, X with
  2⌈b^(1/3)⌉ + 1 prefixes within C₀b^(1/3), C₀ fixed). This holds also at the pinned parameters (s ≈ b/10). **Right.**

**Third differences (§5).**
- n³ = x³B³ + 3x²yB² + 3xy²B + y³ has no monomial of degree ≥ 2 in both x and y.
- The second difference in x kills x⁰ and x¹. Then the x³ term depends on x only and is killed by the y-weights (Σμ = 0).
  The x² term is linear in y and is killed by the second difference in y.
- **Identically 0. Right.**
- The window side gives Σλμ·frac ∈ Bℤ + (−4PP′, 4PP′), which 0 satisfies. Since the left side is a fixed function of
  the data with no unknown phase, the condition excludes nothing.
- **Right: nothing is gained.**
- The author's remark that pure third differences were not pursued is honest. In my opinion they also give nothing new for
  one pair: the third difference of the quadratic G vanishes, so Lemma 1 gives only a relation among the wrap integers of
  G, i.e. Identity 1's j for overlapping triples. This is not checked.

## 3. The author's account of where the sketch breaks (§3)

**The three points.**
- **X side.** Theorem S2 gives |X| ≤ 30·b^s over (b − 1)b^s prefixes, so the average gap is ≥ (b − 1)/30.
  - A consecutive triple with gaps ≍ b gives Q ≍ b³ and a Y3 bound ≍ 3Q/b ≍ b².
  - That is ≥ B at s = 2 and useless as a count for |Y| ≥ b^(1/3) at any s.
  - **Right.** A good triple (gaps ≍ b^(1/3)) needs a cluster, which is Corollary Y3\*'s case.
- **Y side.** The pigeonhole on (y_i, y_(i+j), y_(i+2j)) controls the span and the smallest gap, not the product h₁h₂ beyond
  j². The optimisation the author reports (5s/3 + 1/2) is labelled [J], and its direction is right. I did not redo the
  constant.
- **X in an interval of length C·B.** Identity 1 with d ≤ C·B still wraps modulo bB², because 3dQ′ can reach
  3CB·Q′ ≫ bB² for Q′ ≫ bB/C. **Right**, not proved.

**"The best exponent I can prove in general is still s + 4/3."** This is a fair statement. I do not see a smaller exponent
from S2, F1, C2′, Y3 and X3 together:
- Y3 needs clustered X;
- X3 needs a triple of columns with h₁h₂(h₁ + h₂) ≲ B and h₁h₂ large;
- neither is forced in general;
- the class-by-class sum (C2′) pays the factor p that gives s + 4/3.

## 4. Tests

My programs, my own, run on the M4 from the pinned definition, all exact:
- **`id3.c`:** Identities 1 and 2 (reduced), Lemma Y3, Corollary Y3\*'s bound on |Y|, Lemma X3 (exhaustive over every
  column triple) and Corollary X3\*, each with its mutant.
- **`fam13.c`:** the two family checks.

**Sets** (`runA.out`, `runB.out`):
- (b, s) = (7, 1), (13, 1), (21, 1), (30, 1), (5, 2), (6, 2), (7, 2), (10, 2), (3, 3), (4, 3), (5, 3), (2, 6), (2, 8);
- **with B > 125:** (12, 2), (13, 2), (6, 3), (7, 3), (5, 4), (21, 2), (24, 2).
- Primes and composite bases are both included.
- I1: pairs with d ≤ capP. I2: every column pair, every joint class. Y3: prefix triples with span ≤ capT. X3: **every**
  column triple, exhaustive. The caps are in `runA.sh` and `runB.sh`.

| (b, s) | I1 cases | I2 cases | Y3 triples (largest ratio) | X3 column triples (largest ratio, where) | Y3\* cases | X3\* cases |
|---|---|---|---|---|---|---|
| (7, 1) | 116 | 226 | 2,807 (**0.231**: 10, 14, 18; \|Y\| = 3) | 35 (0.033) | 0 | 0 |
| (13, 1) | 2,241 | 4,014 | 69,515 (0.200) | 286 (0.039) | 10 | 0 |
| (21, 1) | 18,668 | 33,827 | 799,261 (0.125) | 1,330 (0.042) | 391 | 0 |
| (30, 1) | 76,753 | 102,556 | 3,466,175 (0.100) | 4,060 (0.042) | 183 | 0 |
| (5, 2) | 776 | 260 | 11,018 (0.100) | 2,300 (0.057) | 26 | 0 |
| (6, 2) | 10,547 | 11,448 | 43,646 (0.083) | 7,140 (0.238: 0, 12, 24) | 96 | 0 |
| (7, 2) | 15,424 | 13,903 | 75,230 (0.133) | 18,424 (0.052) | 461 | 0 |
| (10, 2) | 38,084 | 113,445 | 10,778 (0.083) | 161,700 (0.059) | 16 | 2,150 |
| (12, 2) | 86,403 | 1,214,677 | 4,914 (0.077) | 487,344 (**0.500**: 0, 48, 96; \|X\| = 44) | 12 | 3,200 |
| (13, 2) | 70,555 | 434,647 | 14,722 (0.111) | 790,244 (0.030) | 123 | 5,472 |
| (21, 2) | 86,649 | 28,849,398 | 3,150 (0.125) | 14,197,260 (**0.500**: 0, 147, 294; \|X\| = 140) | 2,725 | 26,752 |
| (24, 2) | 131,465 | 78,994,458 | 408 (0.063) | 31,684,800 (**0.500**: 0, 192, 384; \|X\| = 184) | 34 | 35,264 |
| (3, 3) | 697 | 736 | 2,982 (0.057) | 2,925 (0.250: 0, 9, 18) | 0 | 0 |
| (4, 3) | 6,421 | 6,589 | 43,934 (0.083) | 41,664 (0.083) | 288 | 1,300 |
| (5, 3) | 35,935 | 13,106 | 15,606 (0.100) | 317,750 (0.083) | 16 | 3,960 |
| (6, 3) | 124,425 | 970,784 | 3,725 (0.063) | 1,656,360 (**0.500**: 0, 72, 144; \|X\| = 60) | 15 | 9,702 |
| (7, 3) | 60,446 | 841,314 | 30,639 (0.100) | 6,666,891 (0.083) | 2,982 | 20,608 |
| (5, 4) | 44,986 | 1,705,894 | 7,910 (0.100) | 40,495,000 (0.167: 0, 125, 250) | 37 | 48,519 |
| (2, 6) | 919 | 608 | 10,328 (0.083) | 41,664 (0.200) | 60 | 1,300 |
| (2, 8) | 32,257 | 53,120 | 94,336 (0.083) | 2,763,520 (0.222) | 253 | 8,532 |

**Results.**
- **0 failures of every statement in every set**: I1, I2, Y3, Corollary Y3\*'s |Y| bound (6,729 cases), X3 and
  Corollary X3\* (166,759 cases).
- **Sharpness.**
  - Lemma Y3: the largest true/bound is 0.231, at (7, 1) with the prefixes 10, 14, 18 in arithmetic progression.
  - Lemma X3: **0.500**, at four of the sets with B > 125: (12, 2), (6, 3), (21, 2), (24, 2). In each case the columns
    are 0, B/k, 2B/k (an arithmetic progression through the column 0), so the class lies in one fibre (Corollary W0).
  - The author's "≤ 0.25 everywhere" holds in his sets (B ≤ 125). At B > 125 it is 0.5.
  - Corollaries Y3\* and X3\* are far from sharp (≤ 0.026 and ≤ 0.002).
- **The family checks by program** (`fam13`, first lines of `runA.out`):
  - b = 21, s = 2: the triple 442, 460, 505 has exactly the common columns {147, 294}, i.e. 2. Lemma Y3's exact bound is
    809 (gaps 18, 45, h = 9, Q = 5670). Ratio 0.0025.
  - b = 24, s = 2: the largest class with equal windows at 64, 192, 320 has 82 prefixes, the same at 64, 192, 320, 448.
    Lemma X3's exact bound for 64, 192, 320 is 328 (Q′ = 32768). Ratio 0.25.
  - **Both are as the report says.**
- **Mutants.**
  - I1 with half the interval fails in every set (2 to 1,903).
  - I2 with half the interval fails in 15 of 20 sets; not at (7, 1), (5, 2), (3, 3), (2, 6), (2, 8).
  - **My Y3 and X3 mutants (w halved) fail nowhere**: the counts are too loose for that change to bite. The author's
    one-cluster mutants do fail in his runs. I report mine as non-failing mutants.

## 5. My opinions

**(i) What Y3 and X3 leave for (MF) at prime bases.** *My opinion.*
- Beyond Corollary Y3\*, the lemmas apply to every triple. So a two-fibre rectangle is bounded as soon as X has **some**
  triple, or Y has **some** column triple, whose bound is below the target.
- The author's last paragraph of §3 lists only the two special triples (a cluster of 2J + 1 prefixes, and column gaps in
  [B^(1/3), 2B^(1/3)]). **So it is a sufficient description of what is left, not a complete one.**
- The exact residue: prime b, s ≥ 2, |Y| > C·b^(1/3), |X| > C·b^(s+1/3)/|Y|, and **every** triple of X has Lemma Y3's count
  ≥ |Y|, and **every** triple of Y has Lemma X3's count ≥ |X|.
- Three further points belong in the list:
  - the structural lattice conditions of Y3 and X3 bind even where the counts say nothing (see the b = 21 example in
    §2), so the residue is smaller than the count description suggests;
  - Corollary X3\* is not the best use of X3: columns in arithmetic progression with difference ≍ √B give |X| ≤ 165·b
    (see (ii));
  - composite bases and s = 1 are outside, as the report says.

**(ii) Dense Y confining X without the lattice term.** *My opinion.*
- In Identity 1, a pair (x, x + d) with 3dQ′ + 2P′bB < bB² cannot wrap: j = 0 is forced, hence d < w′. So for any three
  columns, **two prefixes of X are either within w′ of each other or at least Λ′ − w′ apart.** This is provable and clean;
  it is the j = 0 part of Lemma X3 stated as a gap law.
- The lattice term itself (the number of clusters) does not go away.
- But it is small when the three columns are in **arithmetic progression**, and this is better than Corollary X3\*.
  - The product of the two leading factors of Lemma X3 is (3Q′(b − 1)/(bB))·(4bB/(3h₁h₂)) = 4(b − 1)(h₁ + h₂)/k. This is
    ≥ 8(b − 1), with equality exactly when h₁ = h₂ = k.
  - Take y, y + k, y + 2k with B/4 ≤ k² ≤ 4B. Then Q′ = 2k². The first factor is ≤ 24 + 1 + 4/B ≤ 26, and ⌈2w′⌉ ≤ 16b/3 + 1.
  - So **|X| ≤ 26(16b/3 + 1) ≤ 165·b**, at every base and every s. This follows from Lemma X3 alone; I derived it here and
    it is not checked by another reader.
  - Corollary X3\* (gaps ≍ B^(1/3)) gives only (350/3)·b^(1+s/3).
- **X3 can never give less than about 8(b − 1).** A two-fibre rectangle whose Y contains a 3-AP with difference ≍ √B
  therefore has |X||Y| ≤ 165·b·|Y| ≤ 165·b^(s+1).
  - That is exponent s + 1, better than s + 4/3, but for that class only.
  - For (MF), dense Y (|Y| ≍ B) would need |X| ≲ b^(1/3), and X3's floor 8b misses that by b^(2/3).
- **So the hard region is not only "sparse X with sparse Y".** It also includes dense Y with |X| between b^(1/3) and 8b,
  where X3 is at its floor. The cleanest provable statements in the direction of the brief's thought are the gap law
  above and the 3-AP bound |X| ≤ 165·b.

**(iii) What leg 14 should aim at.** *My opinion.*
- I would keep the target of my C4-M12 report: **for two-fibre rectangles at prime bases, |X| ≤ C·b^(s+1/3)/|Y|**, in the
  residue of (i).
- The route I would try first is a **two-dimensional exponential sum** over (x, y) ∈ X × Y. Identities 1 and 2 are the
  (1, 2) and (2, 1) mixed differences of the same phase T(x, y), and Theorem S2 is the (2, 0) count along one column
  pair. A Fejér majorant in both variables, with Weyl differencing once in x and once in y, would see |X| and |Y|
  together, which none of the one-dimensional counts can.
- A narrower, checkable target for leg 14: the **pure third difference in y for one pair of prefixes**, to bound the
  number of runs of common columns of a pair (the pair count left open since leg 9). If it bounds the runs by a constant,
  Lemma RUN would give the pair count ≲ √(pB/d), and with Identity 2 a bound on |Y| for two-fibre rectangles.

## 6. What the record may state

- **Identities 1 and 2** hold at every base b ≥ 2 and every s ≥ 1, with no fibre or primality hypothesis:
  3dk²αβP ∈ bB²ℤ + (−2PbB, 2PbB) for two prefixes with three common columns, and 3δh²αβP ∈ bBℤ + (−2Pb, 2Pb) for three
  prefixes of a (W\*) rectangle at two of its columns. Both are reduced forms, stronger than the unreduced ones.
- **Lemmas Y3 and X3** are proved, with exact counts.
  - Each says nothing when the clusters overlap (g₁ + g₂ ≥ hB/4, resp. h₁ + h₂ ≥ kB/4).
  - The counts exceed the trivial bound already when 3Q ≥ bB (resp. 3Q′ > bB²).
  - "Exactly when" should read "when".
- **Corollary X3\*** is proved: |X′| ≤ (350/3)·b^(1+s/3) for three columns with gaps in [B^(1/3), 2B^(1/3)], B ≥ 64.
- **Corollary Y3\*** is proved: at a prime base with s ≥ 2, a (W\*) rectangle with |Y| ≥ 2 whose X has 2⌈b^(1/3)⌉ + 1
  prefixes within C₀·b^(1/3) (≤ B/2) has |X||Y| ≤ 70((3/4)C₀³ + 2)·b^(s+1/3). The bound on |Y| holds at every base. All
  constants are absolute.
- Mixed differences of order ≥ 2 in both variables vanish identically.
- The best exponent proved in general at prime bases remains s + 4/3.
- From Lemma X3 (stated by the referee and checked by the author as a second reader):
  - the gap law: every difference of two prefixes of X′ is < w′ or > Λ′ − w′;
  - three columns in arithmetic progression with difference k, B/4 ≤ k² ≤ 4B, give |X′| ≤ 24(16b/3 + 1) ≤ 140·b at every
    base and s.
  - I agree with the author's 140·b: ⌊6k²(b − 1)/(bB) + 4/B⌋ ≤ ⌊24 − 20/b⌋ ≤ 23, using k² ≤ 4B and B ≥ b.
- [C] 0 failures at 20 exact sets (B ≤ 625). The largest true/bound is 0.231 for Y3 and 0.5 for X3, the latter at
  column progressions through 0 (one fibre).
- The author's five dated notes ("when" in three places, "sufficient, not complete", and the second reading of §5 (ii))
  are right.

## 7. Not covered; slips; what runs

**Not covered.**
- Exhaustive I1 and Y3 at the larger sets: there the prefix caps (d ≤ capP, span ≤ capT) apply, as stated in the table's
  scripts.
- Pure third differences.
- The director's lead `BRIEF-C4M13.md` and the author's files: not read.

**Slips.**
- My Y3 and X3 mutants do not fail. A one-cluster mutant, as the author used, would have been the better choice.
- I looked once at each run, at 20:23:45 UTC, after both due times. Both had finished.
- Nothing was copied to the M4 from outside the program directory, and nothing was computed on ivory. No action was
  declined by the harness.

**What runs.**
- runA (driver 61793) and runB (driver 61794): finished. Program PIDs are in `runA.pids` and `runB.pids` in `W3/c4m13-ref/`.
- **Nothing of mine runs, and nothing is left on the M4 except my folder's files.** `ps -p` over all recorded PIDs found
  none, at 20:24 UTC.
